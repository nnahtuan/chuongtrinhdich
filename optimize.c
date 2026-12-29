/*
 * Ver 2 - Tối ưu cửa sổ (peephole).
 *
 * Chạy sau compile() và trước serialize(). Mỗi luật nhìn vài lệnh liền nhau, gặp cụm
 * thừa thì sửa hoặc đánh dấu xóa. Lặp lại tới khi không luật nào áp dụng được nữa,
 * vì dọn chỗ này có thể làm lộ ra chỗ khác.
 *
 * Nguyên tắc an toàn:
 *  - Không xóa hẳn lệnh khỏi mảng (nhãn là chỉ số lệnh), chỉ đặt cờ deleted.
 *  - Không áp dụng luật vắt qua nhãn: chỗ khác có thể nhảy vào giữa cụm.
 *  - Chỉ coi một lần đẩy là thừa khi nó được pop 4 hoặc 8 byte. Đối số của lời gọi
 *    được "pop" từ 16 byte trở lên và hàm được gọi vẫn đọc chúng, nên không đụng tới.
 */

#include <limits.h>
#include <string.h>
#include "optimize.h"

#define MAX_SCAN 12                /* số lệnh tối đa một luật nhìn về phía sau */
#define SAFE_BRANCH_DISTANCE 500   /* 500 lệnh x tối đa 8 byte < 4 KiB (tầm của beqz) */

static CodeBlock* cb;

/******************* Hàm phụ ******************************/

static Instruction* at(int i) { return &cb->code[i]; }

static void removeInst(int i) { at(i)->deleted = 1; }

static int fitsImm(long long v) { return v >= -2048 && v <= 2047; }

/* Lệnh còn sống kế tiếp trong cùng khối; -1 nếu gặp nhãn hoặc hết mã */
static int next(int i) {
  if (i < 0) return -1;
  for (i++; i < cb->codeSize; i++) {
    if (cb->labels[i]) return -1;
    if (!at(i)->deleted) return i;
  }
  return -1;
}

static int isOp(int i, RiscvOp op) { return i >= 0 && at(i)->op == op; }

/* op rd, rs1, imm */
static int isImmOp(int i, RiscvOp op, RiscvReg rd, RiscvReg rs1, int imm) {
  return isOp(i, op) && at(i)->rd == rd && at(i)->rs1 == rs1 && at(i)->imm == imm;
}

static int isAddSp(int i, int imm) { return isImmOp(i, RV_ADDI, REG_SP, REG_SP, imm); }

/* sw r, imm(sp) */
static int isStoreSp(int i, int imm) {
  return isOp(i, RV_SW) && at(i)->rs2 == REG_SP && at(i)->imm == imm;
}

/* lw r, imm(sp) */
static int isLoadSp(int i, int imm) {
  return isOp(i, RV_LW) && at(i)->rs1 == REG_SP && at(i)->imm == imm;
}

static int uses(Instruction* p, RiscvReg r) { return p->rs1 == r || p->rs2 == r; }
static int defines(Instruction* p, RiscvReg r) { return p->rd == r; }

static int isControl(Instruction* p) {
  return p->op == RV_J || p->op == RV_BNEZ || p->op == RV_BEQZ ||
         p->op == RV_JR || p->op == RV_ECALL;
}

/* Lệnh tính toán bình thường: không rẽ nhánh, không ecall, không đụng tới sp */
static int isPlain(int i) {
  Instruction* p;
  if (i < 0) return 0;
  p = at(i);
  return !isControl(p) && !uses(p, REG_SP) && !defines(p, REG_SP);
}

/* Giá trị trong thanh ghi tạm r có còn được đọc sau lệnh i không?
   codegen.c không bao giờ giữ giá trị trong t0-t2 qua nhãn hoặc lệnh nhảy. */
static int isDeadAfter(int i, RiscvReg r) {
  while ((i = next(i)) >= 0) {
    if (uses(at(i), r)) return 0;
    if (defines(at(i), r) || isControl(at(i))) return 1;
  }
  return 1;
}

/******************* Nhóm 1: bỏ mv, dùng thẳng s0 ******************************/

/* mv t0, s0 ; lw t0, X(t0)   ->  lw t0, X(s0)      (tương tự với addi) */
static int ruleBaseRegister(int i) {
  int j = next(i), k;
  RiscvReg r = at(i)->rd;

  if (at(i)->op != RV_MV || at(i)->rs1 != REG_S0 || j < 0) return 0;
  if (at(j)->op == RV_LI && at(j)->rd != r) {
    /* offset lớn: mv t0, s0 ; li t2, N ; add x, t0, t2  ->  li t2, N ; add x, s0, t2 */
    k = next(j);
    if (!isOp(k, RV_ADD)) return 0;
  } else {
    k = j;
    if (at(k)->op != RV_LW && at(k)->op != RV_ADDI) return 0;
  }
  if (at(k)->rs1 != r || at(k)->rs2 == r) return 0;
  if (at(k)->rd != r && !isDeadAfter(k, r)) return 0;
  at(k)->rs1 = REG_S0;
  removeInst(i);
  return 1;
}

/* <tính> t0 ; mv t1, t0      ->  <tính> t1         (khi t0 không dùng nữa) */
static int ruleRetarget(int i) {
  int j = next(i);
  RiscvReg r = at(i)->rd;

  if (!isOp(j, RV_MV) || at(j)->rs1 != r || isControl(at(i))) return 0;
  if (r != REG_T0 && r != REG_T1) return 0;
  if (at(j)->rd == REG_S0 || !isDeadAfter(j, r)) return 0;
  at(i)->rd = at(j)->rd;
  removeInst(j);
  return 1;
}

/******************* Nhóm 2: bỏ đẩy/lấy thừa trên ngăn xếp ******************************/

/* addi sp, sp, -4 ; <lệnh không đụng sp>  ->  đổi chỗ, để addi nằm sát lệnh sw của nó */
static int ruleSinkPush(int i) {
  int j = next(i);
  Instruction tmp;

  if (!isAddSp(i, -4) || !isPlain(j)) return 0;
  tmp = *at(i);
  *at(i) = *at(j);
  *at(j) = tmp;
  return 1;
}

/* sw r, 0(sp) ; ... ; lw x, 0(sp)  ->  giá trị vẫn còn trong r, thay lw bằng mv (hoặc bỏ) */
static int ruleForwardLoad(int i) {
  int j = i, n;
  RiscvReg r = at(i)->rs1;

  if (!isStoreSp(i, 0)) return 0;
  for (n = 0; n < MAX_SCAN; n++) {
    j = next(j);
    if (isLoadSp(j, 0)) {
      if (at(j)->rd == r) removeInst(j);
      else {
        at(j)->op = RV_MV;
        at(j)->rs1 = r;
        at(j)->imm = 0;
      }
      return 1;
    }
    if (!isPlain(j) || at(j)->op == RV_SW || defines(at(j), r)) return 0;
  }
  return 0;
}

/* sw r, 0(sp) ; ... ; sw x, 0(sp)  ->  bỏ lệnh ghi đầu vì bị ghi đè trước khi có ai đọc */
static int ruleDeadStore(int i) {
  int j = i, n;

  if (!isStoreSp(i, 0)) return 0;
  for (n = 0; n < MAX_SCAN; n++) {
    j = next(j);
    if (isStoreSp(j, 0)) {
      removeInst(i);
      return 1;
    }
    if (!isPlain(j) || at(j)->op == RV_SW) return 0;
  }
  return 0;
}

/* addi sp, sp, -4 ; sw r, 0(sp) ; ... ; addi sp, sp, 4|8
   Ô vừa đẩy không ai đọc -> bỏ lần đẩy, các offset ở giữa giảm 4 và bớt 4 byte khi pop */
static int ruleDeadPush(int i) {
  int s = next(i), j, n, end = -1, after;

  if (!isAddSp(i, -4) || !isStoreSp(s, 0)) return 0;
  for (j = s, n = 0; n < MAX_SCAN; n++) {
    j = next(j);
    if (isAddSp(j, 4) || isAddSp(j, 8)) { end = j; break; }
    if (!isPlain(j) && !isLoadSp(j, 4)) return 0;
  }
  if (end < 0) return 0;

  after = next(end);
  if (isOp(after, RV_BNEZ) || isOp(after, RV_BEQZ)) {
    /* Giá trị điều kiện của IF/WHILE/FOR: vẫn ghi ra ô đó để giữ nguyên "giá trị sót lại"
       như máy ngăn xếp gốc (example4: hàm SUM không gán kết quả nên in ra chính ô này). */
    if (at(end)->imm != 4 || next(s) != end) return 0;
    at(s)->imm = -4;
    removeInst(i);
    removeInst(end);
    return 1;
  }

  for (j = next(s); j != end; j = next(j))
    if (isLoadSp(j, 4)) at(j)->imm = 0;
  at(end)->imm -= 4;
  if (at(end)->imm == 0) removeInst(end);
  removeInst(i);
  removeInst(s);
  return 1;
}

/* addi sp, sp, a ; addi sp, sp, -a  ->  bỏ cả hai */
static int ruleCancelSp(int i) {
  int j = next(i);
  if (j < 0 || !isAddSp(i, at(i)->imm) || !isAddSp(j, -at(i)->imm)) return 0;
  removeInst(i);
  removeInst(j);
  return 1;
}

/* mv t1, t0 ; lw t0, 0(sp) ; add t0, t0, t1  ->  lw t1, 0(sp) ; add t0, t0, t1
   (cộng và nhân có tính giao hoán) */
static int ruleCommute(int i) {
  int j = next(i), k = next(j);

  if (at(i)->op != RV_MV || at(i)->rd != REG_T1 || at(i)->rs1 != REG_T0) return 0;
  if (!isLoadSp(j, 0) || at(j)->rd != REG_T0) return 0;
  if (!isOp(k, RV_ADD) && !isOp(k, RV_MUL)) return 0;
  if (at(k)->rd != REG_T0 || at(k)->rs1 != REG_T0 || at(k)->rs2 != REG_T1) return 0;
  if (!isDeadAfter(k, REG_T1)) return 0;
  at(j)->rd = REG_T1;
  removeInst(i);
  return 1;
}

/******************* Nhóm 3: bỏ đổi địa chỉ byte <-> word ******************************/

/* srli t0, 2 ; neg t0 ; <giữa> ; neg t0 ; slli t0, 2  ->  <giữa>
   Nếu <giữa> có cộng chỉ số mảng (word) vào t0 thì đổi thành trừ 4*chỉ_số (byte). */
static int ruleAddressRoundTrip(int i) {
  int n1 = next(i), j, k, n, index = -1;
  Instruction* p;

  if (!isImmOp(i, RV_SRLI, REG_T0, REG_T0, 2) || !isOp(n1, RV_NEG) || at(n1)->rd != REG_T0) return 0;
  for (j = n1, n = 0; n < MAX_SCAN; n++) {
    j = next(j);
    if (!isPlain(j)) return 0;
    p = at(j);
    if (p->op == RV_NEG && p->rd == REG_T0 && p->rs1 == REG_T0) break;
    if (!uses(p, REG_T0) && !defines(p, REG_T0)) continue;
    /* chỉ chấp nhận đúng một phép cộng chỉ số vào t0 */
    if (index >= 0 || p->rd != REG_T0 || p->rs1 != REG_T0) return 0;
    if (p->op == RV_ADDI && fitsImm(-4LL * p->imm)) index = j;
    else if (p->op == RV_ADD && p->rs2 == REG_T1 && isDeadAfter(j, REG_T1)) index = j;
    else return 0;
  }
  if (n == MAX_SCAN) return 0;
  k = next(j);
  if (!isImmOp(k, RV_SLLI, REG_T0, REG_T0, 2)) return 0;
  /* phép cộng phải nằm sát neg, để t1 không bị ghi đè trước phép trừ */
  if (index >= 0 && next(index) != j) return 0;

  removeInst(i);
  removeInst(n1);
  removeInst(j);
  removeInst(k);
  if (index >= 0) {
    if (at(index)->op == RV_ADDI) at(index)->imm *= -4;
    else {
      /* Thay add bằng hai lệnh: slli t1, t1, 2 (chỗ của add) ; sub t0, t0, t1 (chỗ của neg) */
      *at(j) = *at(index);
      at(j)->op = RV_SUB;
      p = at(index);
      p->op = RV_SLLI; p->rd = REG_T1; p->rs1 = REG_T1; p->rs2 = REG_NONE; p->imm = 2;
    }
  }
  return 1;
}

/* addi t0, s0, X ; ... ; lw r, 0(t0) | sw r, 0(t0)  ->  truy cập thẳng X(s0) */
static int ruleDirectAccess(int i) {
  int j = i, n;
  Instruction* p = at(i);

  if (p->op != RV_ADDI || p->rs1 != REG_S0 || p->rd != REG_T0) return 0;
  for (n = 0; n < MAX_SCAN; n++) {
    j = next(j);
    if (!isPlain(j)) return 0;
    if (uses(at(j), REG_T0) || defines(at(j), REG_T0)) break;
  }
  if (n == MAX_SCAN || !fitsImm((long long)p->imm + at(j)->imm)) return 0;
  if (at(j)->op == RV_LW && at(j)->rs1 == REG_T0) {
    if (at(j)->rd != REG_T0 && !isDeadAfter(j, REG_T0)) return 0;
    at(j)->rs1 = REG_S0;
  } else if (at(j)->op == RV_SW && at(j)->rs2 == REG_T0 && at(j)->rs1 != REG_T0) {
    if (!isDeadAfter(j, REG_T0)) return 0;
    at(j)->rs2 = REG_S0;
  } else return 0;
  at(j)->imm += p->imm;
  removeInst(i);
  return 1;
}

/******************* Nhóm 4: hằng số ******************************/

static int log2Exact(int v) {
  int k;
  for (k = 0; k < 31; k++) if (v == (1 << k)) return k;
  return -1;
}

/* li t1, c ; add t0, t0, t1  ->  addi t0, t0, c    (tương tự: sub, mul lũy thừa 2) */
static int ruleImmediate(int i) {
  int j = next(i), c = at(i)->imm, k;
  Instruction* q;

  if (at(i)->op != RV_LI || at(i)->rd != REG_T1 || j < 0) return 0;
  q = at(j);
  if (q->rs2 != REG_T1 || q->rs1 == REG_T1 || q->rd != q->rs1) return 0;
  if (!isDeadAfter(j, REG_T1)) return 0;

  if (q->op == RV_ADD && fitsImm(c)) { q->op = RV_ADDI; q->imm = c; }
  else if (q->op == RV_SUB && fitsImm(-(long long)c)) { q->op = RV_ADDI; q->imm = -c; }
  else if (q->op == RV_MUL && (k = log2Exact(c)) >= 0) { q->op = RV_SLLI; q->imm = k; }
  else if (q->op == RV_DIV && c == 1) { q->op = RV_ADDI; q->imm = 0; }
  else return 0;
  q->rs2 = REG_NONE;
  removeInst(i);
  return 1;
}

/* Cộng 0 hoặc dịch 0 bit là lệnh không làm gì */
static int ruleNoEffect(int i) {
  Instruction* p = at(i);
  if ((p->op != RV_ADDI && p->op != RV_SLLI) || p->rd != p->rs1 || p->imm != 0) return 0;
  removeInst(i);
  return 1;
}

/* li t0, a ; <phép tính với hằng>  ->  li t0, kết_quả   (tính luôn lúc dịch) */
static int ruleFoldConstant(int i) {
  int j = next(i), k;
  unsigned a, b, v;
  Instruction *p = at(i), *q;

  if (p->op != RV_LI || p->rd != REG_T0 || j < 0) return 0;
  q = at(j);
  a = (unsigned)p->imm;                       /* unsigned: tràn số quay vòng 32 bit như RV32 */
  if (q->rd == REG_T0 && q->rs1 == REG_T0) {
    if (q->op == RV_NEG) v = 0u - a;
    else if (q->op == RV_ADDI) v = a + (unsigned)q->imm;
    else if (q->op == RV_SLLI) v = a << q->imm;
    else return 0;
    p->imm = (int)v;
    removeInst(j);
    return 1;
  }
  if (q->op != RV_LI || q->rd != REG_T1) return 0;
  k = next(j);
  if (k < 0 || at(k)->rd != REG_T0 || at(k)->rs1 != REG_T0 || at(k)->rs2 != REG_T1) return 0;
  if (!isDeadAfter(k, REG_T1)) return 0;
  b = (unsigned)q->imm;
  switch (at(k)->op) {
  case RV_ADD: v = a + b; break;
  case RV_SUB: v = a - b; break;
  case RV_MUL: v = a * b; break;
  case RV_DIV:
    /* Không gộp x/0 và INT_MIN/-1, để nguyên cho lúc chạy */
    if (q->imm == 0 || (p->imm == INT_MIN && q->imm == -1)) return 0;
    v = (unsigned)(p->imm / q->imm);
    break;
  default: return 0;
  }
  p->imm = (int)v;
  removeInst(j);
  removeInst(k);
  return 1;
}

/******************* Nhóm 5: lệnh nhảy ******************************/

/* Từ lệnh i tới vị trí addr có còn lệnh sống nào không? */
static int nothingUntil(int i, int addr) {
  if (addr <= i) return 0;
  for (i++; i < addr; i++) if (!at(i)->deleted) return 0;
  return 1;
}

/* bnez t0, A ; j B ; A:  ->  beqz t0, B     (chỉ khi B đủ gần) */
static int ruleBranch(int i) {
  int j = next(i), distance;

  if (at(i)->op != RV_BNEZ || !isOp(j, RV_J)) return 0;
  if (!nothingUntil(j, at(i)->target)) return 0;
  distance = at(j)->target - i;
  if (distance < 0) distance = -distance;
  if (distance > SAFE_BRANCH_DISTANCE) return 0;
  at(i)->op = RV_BEQZ;
  at(i)->target = at(j)->target;
  removeInst(j);
  return 1;
}

/* j L ; L:  ->  bỏ, vì chạy tiếp cũng tới đó */
static int ruleJumpToNext(int i) {
  if (at(i)->op != RV_J || !nothingUntil(i, at(i)->target)) return 0;
  removeInst(i);
  return 1;
}

/******************* Điều khiển ******************************/

/* Đánh dấu lại nhãn: chỉ giữ nhãn mà một lệnh còn sống đang trỏ tới */
static void rebuildLabels(void) {
  int i;
  memset(cb->labels, 0, (size_t)(cb->maxSize + 1));
  for (i = 0; i < cb->codeSize; i++) {
    Instruction* p = at(i);
    if (!p->deleted && (p->op == RV_J || p->op == RV_BNEZ || p->op == RV_BEQZ || p->op == RV_LA))
      cb->labels[p->target] = 1;
  }
}

typedef int (*Rule)(int i);

static Rule rules[] = {
  ruleBaseRegister, ruleRetarget,
  ruleSinkPush, ruleForwardLoad, ruleDeadStore, ruleDeadPush, ruleCancelSp,
  ruleAddressRoundTrip, ruleDirectAccess,
  ruleImmediate, ruleNoEffect, ruleFoldConstant,
  ruleBranch, ruleJumpToNext
};

/* Gộp các lệnh chỉnh sp liền nhau. Chạy sau cùng vì các luật trên cần nhận ra "-4" */
static void mergeSpAdjust(void) {
  int i, j;
  for (i = 0; i < cb->codeSize; i++) {
    if (at(i)->deleted || !isAddSp(i, at(i)->imm)) continue;
    while ((j = next(i)) >= 0 && isAddSp(j, at(j)->imm) && fitsImm((long long)at(i)->imm + at(j)->imm)) {
      at(i)->imm += at(j)->imm;
      removeInst(j);
    }
    if (at(i)->imm == 0) removeInst(i);
  }
}

void optimizeCode(CodeBlock* codeBlock) {
  int i, r, changed;
  int ruleCount = sizeof(rules) / sizeof(rules[0]);

  cb = codeBlock;
  do {
    changed = 0;
    rebuildLabels();
    for (i = 0; i < cb->codeSize; i++)
      for (r = 0; r < ruleCount && !at(i)->deleted; r++)
        if (rules[r](i)) changed = 1;
    /* ruleCommute chỉ chạy khi các luật khác đã hết việc: làm sớm sẽ che mất cụm
       "sw t0 ; ... ; lw t0" mà ruleForwardLoad dọn được tốt hơn */
    if (!changed)
      for (i = 0; i < cb->codeSize; i++)
        if (!at(i)->deleted && ruleCommute(i)) changed = 1;
  } while (changed);
  mergeSpAdjust();
  rebuildLabels();
}
