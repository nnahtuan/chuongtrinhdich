/* 
 * @copyright (c) 2008, Hedspi, Hanoi University of Technology
 * @author Huu-Duc Nguyen
 * @version 1.0
 */

#include <stdio.h>
#include <stdlib.h>
#include "instructions.h"

/* Chuyển mã thanh ghi sang tên theo quy ước ABI của RISC-V */
static const char* regName(RiscvReg reg) {
  switch (reg) {
  case REG_ZERO: return "zero";
  case REG_RA:   return "ra";
  case REG_SP:   return "sp";
  case REG_S0:   return "s0";
  case REG_T0:   return "t0";
  case REG_T1:   return "t1";
  case REG_T2:   return "t2";
  case REG_A0:   return "a0";
  case REG_A7:   return "a7";
  default:       return "";
  }
}

/* Ghi một lệnh RISC-V ra luồng tệp hoặc màn hình */
static void writeInstruction(Instruction* inst, FILE* f) {
  switch (inst->op) {
  case RV_LI:
    fprintf(f, "li %s, %d", regName(inst->rd), inst->imm);
    break;
  case RV_LA:
    fprintf(f, "la %s, L%d", regName(inst->rd), inst->target);
    break;
  case RV_MV:
    fprintf(f, "mv %s, %s", regName(inst->rd), regName(inst->rs1));
    break;
  case RV_ADD:
    fprintf(f, "add %s, %s, %s", regName(inst->rd), regName(inst->rs1), regName(inst->rs2));
    break;
  case RV_ADDI:
    fprintf(f, "addi %s, %s, %d", regName(inst->rd), regName(inst->rs1), inst->imm);
    break;
  case RV_SUB:
    fprintf(f, "sub %s, %s, %s", regName(inst->rd), regName(inst->rs1), regName(inst->rs2));
    break;
  case RV_MUL:
    fprintf(f, "mul %s, %s, %s", regName(inst->rd), regName(inst->rs1), regName(inst->rs2));
    break;
  case RV_DIV:
    fprintf(f, "div %s, %s, %s", regName(inst->rd), regName(inst->rs1), regName(inst->rs2));
    break;
  case RV_NEG:
    fprintf(f, "neg %s, %s", regName(inst->rd), regName(inst->rs1));
    break;
  case RV_SLLI:
    fprintf(f, "slli %s, %s, %d", regName(inst->rd), regName(inst->rs1), inst->imm);
    break;
  case RV_SRLI:
    fprintf(f, "srli %s, %s, %d", regName(inst->rd), regName(inst->rs1), inst->imm);
    break;
  case RV_SLT:
    fprintf(f, "slt %s, %s, %s", regName(inst->rd), regName(inst->rs1), regName(inst->rs2));
    break;
  case RV_SEQZ:
    fprintf(f, "seqz %s, %s", regName(inst->rd), regName(inst->rs1));
    break;
  case RV_SNEZ:
    fprintf(f, "snez %s, %s", regName(inst->rd), regName(inst->rs1));
    break;
  case RV_XORI:
    fprintf(f, "xori %s, %s, %d", regName(inst->rd), regName(inst->rs1), inst->imm);
    break;
  case RV_LW:
    fprintf(f, "lw %s, %d(%s)", regName(inst->rd), inst->imm, regName(inst->rs1));
    break;
  case RV_SW:
    fprintf(f, "sw %s, %d(%s)", regName(inst->rs1), inst->imm, regName(inst->rs2));
    break;
  case RV_J:
    fprintf(f, "j L%d", inst->target);
    break;
  case RV_BNEZ:
    fprintf(f, "bnez %s, L%d", regName(inst->rs1), inst->target);
    break;
  case RV_BEQZ:
    fprintf(f, "beqz %s, L%d", regName(inst->rs1), inst->target);
    break;
  case RV_JR:
    fprintf(f, "jr %s", regName(inst->rs1));
    break;
  case RV_ECALL:
    fprintf(f, "ecall");
    break;
  }
}

/* Ghi toàn bộ chương trình hợp ngữ RISC-V ra luồng tệp hoặc màn hình */
static void writeCodeBlock(CodeBlock* codeBlock, FILE* f) {
  int i;
  fprintf(f, ".text\n");
  fprintf(f, ".globl main\n");
  fprintf(f, "main:\n");
  for (i = 0; i < codeBlock->codeSize; i++) {
    if (codeBlock->labels[i]) {
      fprintf(f, "L%d:\n", i);
    }
    if (codeBlock->code[i].deleted) continue;   /* nhãn vẫn in, lệnh thì bỏ qua */
    fprintf(f, "    ");
    writeInstruction(&(codeBlock->code[i]), f);
    fprintf(f, "\n");
  }
  if (codeBlock->labels[codeBlock->codeSize]) {
    fprintf(f, "L%d:\n", codeBlock->codeSize);
  }
}

CodeBlock* createCodeBlock(int maxSize) {
  CodeBlock* codeBlock = (CodeBlock*) malloc(sizeof(CodeBlock));

  codeBlock->code = (Instruction*) malloc(maxSize * sizeof(Instruction));
  codeBlock->labels = (unsigned char*) calloc((size_t)(maxSize + 1), sizeof(unsigned char));
  codeBlock->codeSize = 0;
  codeBlock->maxSize = maxSize;
  return codeBlock;
}

void freeCodeBlock(CodeBlock* codeBlock) {
  free(codeBlock->code);
  free(codeBlock->labels);
  free(codeBlock);
}

/* Thêm một lệnh RISC-V vào cuối bộ đệm và trả về con trỏ tới lệnh vừa thêm */
Instruction* emitRiscv(CodeBlock* codeBlock, RiscvOp op,
                       RiscvReg rd, RiscvReg rs1, RiscvReg rs2,
                       WORD imm, CodeAddress target) {
  Instruction* bottom;

  if (codeBlock->codeSize >= codeBlock->maxSize) {
    fprintf(stderr, "Loi: Bo dem ma RISC-V bi day!\n");
    exit(-1);
  }

  bottom = codeBlock->code + codeBlock->codeSize;
  bottom->op = op;
  bottom->rd = rd;
  bottom->rs1 = rs1;
  bottom->rs2 = rs2;
  bottom->imm = imm;
  bottom->target = target;
  bottom->deleted = 0;
  codeBlock->codeSize++;
  return bottom;
}

/* Đánh dấu một vị trí lệnh cần sinh nhãn nhảy */
void markLabel(CodeBlock* codeBlock, CodeAddress addr) {
  if (addr >= 0 && addr <= codeBlock->maxSize) {
    codeBlock->labels[addr] = 1;
  }
}

void printInstruction(Instruction* inst) {
  writeInstruction(inst, stdout);
}

void printCodeBlock(CodeBlock* codeBlock) {
  writeCodeBlock(codeBlock, stdout);
}

void saveCode(CodeBlock* codeBlock, FILE* f) {
  writeCodeBlock(codeBlock, f);
}
