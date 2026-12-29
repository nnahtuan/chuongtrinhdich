/* 
 * @copyright (c) 2008, Hedspi, Hanoi University of Technology
 * @author Huu-Duc Nguyen
 * @version 1.0
 */

#include <stdio.h>
#include "reader.h"
#include "codegen.h"

#define CODE_SIZE 100000
extern SymTab* symtab;

extern Object* readiFunction;
extern Object* readcFunction;
extern Object* writeiProcedure;
extern Object* writecProcedure;
extern Object* writelnProcedure;

CodeBlock* codeBlock;

/* Phát một lệnh RISC-V vào bộ đệm mã hiện tại */
static Instruction* emitOp(RiscvOp op, RiscvReg rd, RiscvReg rs1, RiscvReg rs2,
                           WORD imm, CodeAddress target) {
  return emitRiscv(codeBlock, op, rd, rs1, rs2, imm, target);
}

/* Đẩy giá trị trong thanh ghi lên đỉnh ngăn xếp (sp giảm 4 byte) */
static void emitPush(RiscvReg reg) {
  emitOp(RV_ADDI, REG_SP, REG_SP, REG_NONE, -4, DC_VALUE);
  emitOp(RV_SW, REG_NONE, reg, REG_SP, 0, DC_VALUE);
}

/* Lấy giá trị ở đỉnh ngăn xếp vào thanh ghi (sp tăng 4 byte) */
static void emitPop(RiscvReg reg) {
  emitOp(RV_LW, reg, REG_SP, REG_NONE, 0, DC_VALUE);
  emitOp(RV_ADDI, REG_SP, REG_SP, REG_NONE, 4, DC_VALUE);
}

/* Cộng thanh ghi với hằng số nguyên có xét giới hạn 12-bit có dấu của RV32I */
static void emitAddImm(RiscvReg rd, RiscvReg rs, int imm) {
  if (imm == 0) {
    if (rd != rs) {
      emitOp(RV_MV, rd, rs, REG_NONE, 0, DC_VALUE);
    }
    return;
  }
  if (imm >= -2048 && imm <= 2047) {
    emitOp(RV_ADDI, rd, rs, REG_NONE, imm, DC_VALUE);
  } else {
    emitOp(RV_LI, REG_T2, REG_NONE, REG_NONE, imm, DC_VALUE);
    emitOp(RV_ADD, rd, rs, REG_T2, 0, DC_VALUE);
  }
}

/* Nạp một word tại địa chỉ (baseReg + byteOffset), xử lý cả offset ngoài 12-bit */
static void emitLoadOffset(RiscvReg rd, RiscvReg baseReg, int byteOffset) {
  if (byteOffset >= -2048 && byteOffset <= 2047) {
    emitOp(RV_LW, rd, baseReg, REG_NONE, byteOffset, DC_VALUE);
  } else {
    emitOp(RV_LI, REG_T2, REG_NONE, REG_NONE, byteOffset, DC_VALUE);
    emitOp(RV_ADD, REG_T2, baseReg, REG_T2, 0, DC_VALUE);
    emitOp(RV_LW, rd, REG_T2, REG_NONE, 0, DC_VALUE);
  }
}

/* Tìm địa chỉ nền của frame cách frame hiện tại `level` mức theo static link */
static void emitBase(int level, RiscvReg reg) {
  int i;
  emitOp(RV_MV, reg, REG_S0, REG_NONE, 0, DC_VALUE);
  for (i = 0; i < level; i++) {
    /* Static link nằm tại offset 3 (-12 byte so với con trỏ frame s0) */
    emitOp(RV_LW, reg, reg, REG_NONE, -4 * STATIC_LINK_OFFSET, DC_VALUE);
  }
}

/* Chuyển địa chỉ byte 4-byte-aligned sang chỉ số từ: W = -(B >> 2) để cộng chỉ số mảng theo word */
static void emitByteToWordAddr(RiscvReg reg) {
  emitOp(RV_SRLI, reg, reg, REG_NONE, 2, DC_VALUE);
  emitOp(RV_NEG, reg, reg, REG_NONE, 0, DC_VALUE);
}

/* Khôi phục địa chỉ byte từ chỉ số từ W: B = (-W) << 2 */
static void emitWordToByteAddr(RiscvReg reg) {
  emitOp(RV_NEG, reg, reg, REG_NONE, 0, DC_VALUE);
  emitOp(RV_SLLI, reg, reg, REG_NONE, 2, DC_VALUE);
}

/* Sinh mã cho các phép toán hai ngôi số học (cộng, trừ, nhân, chia) */
static void emitBinaryArith(RiscvOp op) {
  emitOp(RV_LW, REG_T1, REG_SP, REG_NONE, 0, DC_VALUE);
  emitOp(RV_LW, REG_T0, REG_SP, REG_NONE, 4, DC_VALUE);
  emitOp(op, REG_T0, REG_T0, REG_T1, 0, DC_VALUE);
  emitOp(RV_ADDI, REG_SP, REG_SP, REG_NONE, 4, DC_VALUE);
  emitOp(RV_SW, REG_NONE, REG_T0, REG_SP, 0, DC_VALUE);
}

/* Chuẩn bị hai toán hạng cho phép so sánh: t0 = toán hạng trái, t1 = toán hạng phải */
static void emitComparePrologue(void) {
  emitOp(RV_LW, REG_T1, REG_SP, REG_NONE, 0, DC_VALUE);
  emitOp(RV_LW, REG_T0, REG_SP, REG_NONE, 4, DC_VALUE);
}

/* Ghi kết quả so sánh (0 hoặc 1 trong t0) lên đỉnh ngăn xếp */
static void emitCompareEpilogue(void) {
  emitOp(RV_ADDI, REG_SP, REG_SP, REG_NONE, 4, DC_VALUE);
  emitOp(RV_SW, REG_NONE, REG_T0, REG_SP, 0, DC_VALUE);
}

int computeNestedLevel(Scope* scope) {
  int level = 0;
  Scope* tmp = symtab->currentScope;
  while (tmp != scope) {
    tmp = tmp->outer;
    level++;
  }
  return level;
}

void genVariableAddress(Object* var) {
  int level = computeNestedLevel(VARIABLE_SCOPE(var));
  int offset = VARIABLE_OFFSET(var);
  genLA(level, offset);
}

void genVariableValue(Object* var) {
  int level = computeNestedLevel(VARIABLE_SCOPE(var));
  int offset = VARIABLE_OFFSET(var);
  genLV(level, offset);
}

void genParameterAddress(Object* param) {
  int level = computeNestedLevel(PARAMETER_SCOPE(param));
  int offset = PARAMETER_OFFSET(param);
  genLA(level, offset);
}

void genParameterValue(Object* param) {
  int level = computeNestedLevel(PARAMETER_SCOPE(param));
  int offset = PARAMETER_OFFSET(param);
  genLV(level, offset);
}

void genReturnValueAddress(Object* func) {
  int level = computeNestedLevel(FUNCTION_SCOPE(func));
  int offset = RETURN_VALUE_OFFSET;
  genLA(level, offset);
}

void genReturnValueValue(Object* func) {
  int level = computeNestedLevel(FUNCTION_SCOPE(func));
  int offset = RETURN_VALUE_OFFSET;
  genLV(level, offset);
}

void genPredefinedProcedureCall(Object* proc) {
  if (proc == writeiProcedure)
    genWRI();
  else if (proc == writecProcedure)
    genWRC();
  else if (proc == writelnProcedure)
    genWLN();
}

void genProcedureCall(Object* proc) {
  int level = computeNestedLevel(proc->procAttrs->scope->outer);
  genCALL(level, proc->procAttrs->codeAddress);
}

void genPredefinedFunctionCall(Object* func) {
  if (func == readiFunction)
    genRI();
  else if (func == readcFunction)
    genRC();
}

void genFunctionCall(Object* func) {
  int level = computeNestedLevel(func->funcAttrs->scope->outer);
  genCALL(level, func->funcAttrs->codeAddress);
}

/* Lấy địa chỉ (dạng chỉ số từ) của ô nhớ ở (level, offset) và đẩy lên ngăn xếp */
void genLA(int level, int offset) {
  emitBase(level, REG_T0);
  emitAddImm(REG_T0, REG_T0, -4 * offset);
  emitByteToWordAddr(REG_T0);
  emitPush(REG_T0);
}

/* Nạp giá trị tại (level, offset) và đẩy lên ngăn xếp */
void genLV(int level, int offset) {
  emitBase(level, REG_T0);
  emitLoadOffset(REG_T0, REG_T0, -4 * offset);
  emitPush(REG_T0);
}

/* Đẩy hằng số nguyên lên ngăn xếp */
void genLC(WORD constant) {
  emitOp(RV_LI, REG_T0, REG_NONE, REG_NONE, constant, DC_VALUE);
  emitPush(REG_T0);
}

/* Đọc gián tiếp: thay địa chỉ từ ở đỉnh ngăn xếp bằng giá trị tại địa chỉ đó */
void genLI(void) {
  emitOp(RV_LW, REG_T0, REG_SP, REG_NONE, 0, DC_VALUE);
  emitWordToByteAddr(REG_T0);
  emitOp(RV_LW, REG_T0, REG_T0, REG_NONE, 0, DC_VALUE);
  emitOp(RV_SW, REG_NONE, REG_T0, REG_SP, 0, DC_VALUE);
}

/* Cấp phát `delta` word trên ngăn xếp */
void genINT(int delta) {
  emitAddImm(REG_SP, REG_SP, -4 * delta);
}

/* Giải phóng `delta` word khỏi đỉnh ngăn xếp */
void genDCT(int delta) {
  emitAddImm(REG_SP, REG_SP, 4 * delta);
}

/* Nhảy không điều kiện tới nhãn `label` */
Instruction* genJ(CodeAddress label) {
  if (label != DC_VALUE) {
    markLabel(codeBlock, label);
  }
  return emitOp(RV_J, REG_NONE, REG_NONE, REG_NONE, 0, label);
}

/* Nhảy tới `label` nếu đỉnh ngăn xếp bằng 0 (false); dùng bnez + j để không giới hạn tầm nhảy */
Instruction* genFJ(CodeAddress label) {
  Instruction* bnezInst;
  Instruction* jInst;

  emitPop(REG_T0);
  bnezInst = emitOp(RV_BNEZ, REG_NONE, REG_T0, REG_NONE, 0, DC_VALUE);
  if (label != DC_VALUE) {
    markLabel(codeBlock, label);
  }
  jInst = emitOp(RV_J, REG_NONE, REG_NONE, REG_NONE, 0, label);

  bnezInst->target = getCurrentCodeAddress();
  markLabel(codeBlock, bnezInst->target);
  return jInst;
}

/* Kết thúc chương trình bằng lời gọi hệ thống Exit (a7 = 10) của RARS */
void genHL(void) {
  emitOp(RV_LI, REG_A7, REG_NONE, REG_NONE, 10, DC_VALUE);
  emitOp(RV_ECALL, REG_NONE, REG_NONE, REG_NONE, 0, DC_VALUE);
}

/* Lưu giá trị ở đỉnh ngăn xếp vào địa chỉ từ nằm ngay dưới nó, rồi pop cả hai */
void genST(void) {
  emitOp(RV_LW, REG_T1, REG_SP, REG_NONE, 0, DC_VALUE);
  emitOp(RV_LW, REG_T0, REG_SP, REG_NONE, 4, DC_VALUE);
  emitOp(RV_ADDI, REG_SP, REG_SP, REG_NONE, 8, DC_VALUE);
  emitWordToByteAddr(REG_T0);
  emitOp(RV_SW, REG_NONE, REG_T1, REG_T0, 0, DC_VALUE);
}

/* Gọi thủ tục hoặc hàm: thiết lập DL, RA, SL trong frame mới và nhảy tới `label` */
void genCALL(int level, CodeAddress label) {
  Instruction* laInst;

  /* Frame mới bắt đầu tại sp - 4 (tương ứng offset 0 của frame mới) */
  emitAddImm(REG_T1, REG_SP, -4);
  /* Tính static link vào t0 */
  emitBase(level, REG_T0);
  /* Lưu dynamic link (s0 cũ) và static link vào các ô dành riêng của frame mới */
  emitOp(RV_SW, REG_NONE, REG_S0, REG_T1, -4 * DYNAMIC_LINK_OFFSET, DC_VALUE);
  emitOp(RV_SW, REG_NONE, REG_T0, REG_T1, -4 * STATIC_LINK_OFFSET, DC_VALUE);
  /* Lưu địa chỉ trở về (nhãn ngay sau lệnh nhảy) vào ô RA của frame mới */
  laInst = emitOp(RV_LA, REG_T0, REG_NONE, REG_NONE, 0, DC_VALUE);
  emitOp(RV_SW, REG_NONE, REG_T0, REG_T1, -4 * RETURN_ADDRESS_OFFSET, DC_VALUE);
  /* Cập nhật frame pointer s0 sang frame mới và nhảy tới chương trình con */
  emitOp(RV_MV, REG_S0, REG_T1, REG_NONE, 0, DC_VALUE);
  markLabel(codeBlock, label);
  emitOp(RV_J, REG_NONE, REG_NONE, REG_NONE, 0, label);

  laInst->target = getCurrentCodeAddress();
  markLabel(codeBlock, laInst->target);
}

/* Thoát thủ tục: khôi phục sp, s0 và nhảy về địa chỉ trả về */
void genEP(void) {
  emitOp(RV_LW, REG_T0, REG_S0, REG_NONE, -4 * RETURN_ADDRESS_OFFSET, DC_VALUE);
  emitOp(RV_ADDI, REG_SP, REG_S0, REG_NONE, 4, DC_VALUE);
  emitOp(RV_LW, REG_S0, REG_S0, REG_NONE, -4 * DYNAMIC_LINK_OFFSET, DC_VALUE);
  emitOp(RV_JR, REG_NONE, REG_T0, REG_NONE, 0, DC_VALUE);
}

/* Thoát hàm: khôi phục sp, s0, giữ lại giá trị trả về trên đỉnh ngăn xếp và quay về */
void genEF(void) {
  emitOp(RV_LW, REG_T1, REG_S0, REG_NONE, -4 * RETURN_VALUE_OFFSET, DC_VALUE);
  emitOp(RV_LW, REG_T0, REG_S0, REG_NONE, -4 * RETURN_ADDRESS_OFFSET, DC_VALUE);
  emitOp(RV_ADDI, REG_SP, REG_S0, REG_NONE, 4, DC_VALUE);
  emitOp(RV_LW, REG_S0, REG_S0, REG_NONE, -4 * DYNAMIC_LINK_OFFSET, DC_VALUE);
  emitPush(REG_T1);
  emitOp(RV_JR, REG_NONE, REG_T0, REG_NONE, 0, DC_VALUE);
}

/* Đọc một ký tự (RARS ecall a7 = 12) và đẩy lên ngăn xếp */
void genRC(void) {
  emitOp(RV_LI, REG_A7, REG_NONE, REG_NONE, 12, DC_VALUE);
  emitOp(RV_ECALL, REG_NONE, REG_NONE, REG_NONE, 0, DC_VALUE);
  emitPush(REG_A0);
}

/* Đọc một số nguyên (RARS ecall a7 = 5) và đẩy lên ngăn xếp */
void genRI(void) {
  emitOp(RV_LI, REG_A7, REG_NONE, REG_NONE, 5, DC_VALUE);
  emitOp(RV_ECALL, REG_NONE, REG_NONE, REG_NONE, 0, DC_VALUE);
  emitPush(REG_A0);
}

/* In một ký tự từ đỉnh ngăn xếp (RARS ecall a7 = 11) */
void genWRC(void) {
  emitPop(REG_A0);
  emitOp(RV_LI, REG_A7, REG_NONE, REG_NONE, 11, DC_VALUE);
  emitOp(RV_ECALL, REG_NONE, REG_NONE, REG_NONE, 0, DC_VALUE);
}

/* In một số nguyên từ đỉnh ngăn xếp (RARS ecall a7 = 1) */
void genWRI(void) {
  emitPop(REG_A0);
  emitOp(RV_LI, REG_A7, REG_NONE, REG_NONE, 1, DC_VALUE);
  emitOp(RV_ECALL, REG_NONE, REG_NONE, REG_NONE, 0, DC_VALUE);
}

/* Xuống dòng bằng cách in ký tự ASCII 10 (RARS ecall a7 = 11) */
void genWLN(void) {
  emitOp(RV_LI, REG_A0, REG_NONE, REG_NONE, 10, DC_VALUE);
  emitOp(RV_LI, REG_A7, REG_NONE, REG_NONE, 11, DC_VALUE);
  emitOp(RV_ECALL, REG_NONE, REG_NONE, REG_NONE, 0, DC_VALUE);
}

void genAD(void) { emitBinaryArith(RV_ADD); }
void genSB(void) { emitBinaryArith(RV_SUB); }
void genML(void) { emitBinaryArith(RV_MUL); }
void genDV(void) { emitBinaryArith(RV_DIV); }

void genNEG(void) {
  emitOp(RV_LW, REG_T0, REG_SP, REG_NONE, 0, DC_VALUE);
  emitOp(RV_NEG, REG_T0, REG_T0, REG_NONE, 0, DC_VALUE);
  emitOp(RV_SW, REG_NONE, REG_T0, REG_SP, 0, DC_VALUE);
}

void genCV(void) {
  emitOp(RV_LW, REG_T0, REG_SP, REG_NONE, 0, DC_VALUE);
  emitPush(REG_T0);
}

void genEQ(void) {
  emitComparePrologue();
  emitOp(RV_SUB, REG_T0, REG_T0, REG_T1, 0, DC_VALUE);
  emitOp(RV_SEQZ, REG_T0, REG_T0, REG_NONE, 0, DC_VALUE);
  emitCompareEpilogue();
}

void genNE(void) {
  emitComparePrologue();
  emitOp(RV_SUB, REG_T0, REG_T0, REG_T1, 0, DC_VALUE);
  emitOp(RV_SNEZ, REG_T0, REG_T0, REG_NONE, 0, DC_VALUE);
  emitCompareEpilogue();
}

void genGT(void) {
  emitComparePrologue();
  emitOp(RV_SLT, REG_T0, REG_T1, REG_T0, 0, DC_VALUE);
  emitCompareEpilogue();
}

void genGE(void) {
  emitComparePrologue();
  emitOp(RV_SLT, REG_T0, REG_T0, REG_T1, 0, DC_VALUE);
  emitOp(RV_XORI, REG_T0, REG_T0, REG_NONE, 1, DC_VALUE);
  emitCompareEpilogue();
}

void genLT(void) {
  emitComparePrologue();
  emitOp(RV_SLT, REG_T0, REG_T0, REG_T1, 0, DC_VALUE);
  emitCompareEpilogue();
}

void genLE(void) {
  emitComparePrologue();
  emitOp(RV_SLT, REG_T0, REG_T1, REG_T0, 0, DC_VALUE);
  emitOp(RV_XORI, REG_T0, REG_T0, REG_NONE, 1, DC_VALUE);
  emitCompareEpilogue();
}

void updateJ(Instruction* jmp, CodeAddress label) {
  jmp->target = label;
  markLabel(codeBlock, label);
}

void updateFJ(Instruction* jmp, CodeAddress label) {
  jmp->target = label;
  markLabel(codeBlock, label);
}

CodeAddress getCurrentCodeAddress(void) {
  return codeBlock->codeSize;
}

int isPredefinedFunction(Object* func) {
  return ((func == readiFunction) || (func == readcFunction));
}

int isPredefinedProcedure(Object* proc) {
  return ((proc == writeiProcedure) || (proc == writecProcedure) || (proc == writelnProcedure));
}

void initCodeBuffer(void) {
  codeBlock = createCodeBlock(CODE_SIZE);
  /* Khởi tạo con trỏ frame s0 = sp - 4 cho chương trình chính (offset 0 tại sp - 4) */
  emitAddImm(REG_S0, REG_SP, -4);
}

void printCodeBuffer(void) {
  printCodeBlock(codeBlock);
}

void cleanCodeBuffer(void) {
  freeCodeBlock(codeBlock);
}

int serialize(char* fileName) {
  FILE* f;

  f = fopen(fileName, "w");
  if (f == NULL) return IO_ERROR;
  saveCode(codeBlock, f);
  fclose(f);
  return IO_SUCCESS;
}
