/* 
 * @copyright (c) 2008, Hedspi, Hanoi University of Technology
 * @author Huu-Duc Nguyen
 * @version 1.0
 */

#ifndef __INSTRUCTIONS_H__
#define __INSTRUCTIONS_H__

#include <stdio.h>

#define TRUE 1
#define FALSE 0
#define DC_VALUE 0
#define INT_SIZE 1
#define CHAR_SIZE 1

typedef int WORD;
typedef int CodeAddress;

/* Các thanh ghi RISC-V (quy ước RV32IM / psABI) được dùng khi sinh mã */
typedef enum {
  REG_NONE = 0,
  REG_ZERO,
  REG_RA,
  REG_SP,
  REG_S0,
  REG_T0,
  REG_T1,
  REG_T2,
  REG_A0,
  REG_A7
} RiscvReg;

/* Tập lệnh hợp ngữ RISC-V (RV32IM) và lệnh giả hỗ trợ trên RARS */
typedef enum {
  RV_LI,
  RV_LA,
  RV_MV,
  RV_ADD,
  RV_ADDI,
  RV_SUB,
  RV_MUL,
  RV_DIV,
  RV_NEG,
  RV_SLLI,
  RV_SRLI,
  RV_SLT,
  RV_SEQZ,
  RV_SNEZ,
  RV_XORI,
  RV_LW,
  RV_SW,
  RV_J,
  RV_BNEZ,
  RV_BEQZ,
  RV_JR,
  RV_ECALL
} RiscvOp;

/* Cấu trúc biểu diễn một lệnh RISC-V trong bộ đệm mã */
struct Instruction_ {
  RiscvOp op;
  RiscvReg rd;
  RiscvReg rs1;
  RiscvReg rs2;
  WORD imm;
  CodeAddress target;
  unsigned char deleted;   /* 1 = đã bị optimize.c bỏ, không in ra */
};

typedef struct Instruction_ Instruction;

/* Bộ đệm lưu danh sách lệnh RISC-V và mảng đánh dấu vị trí đặt nhãn */
struct CodeBlock_ {
  Instruction* code;
  unsigned char* labels;
  int codeSize;
  int maxSize;
};

typedef struct CodeBlock_ CodeBlock;

CodeBlock* createCodeBlock(int maxSize);
void freeCodeBlock(CodeBlock* codeBlock);

Instruction* emitRiscv(CodeBlock* codeBlock, RiscvOp op,
                       RiscvReg rd, RiscvReg rs1, RiscvReg rs2,
                       WORD imm, CodeAddress target);
void markLabel(CodeBlock* codeBlock, CodeAddress addr);

void printInstruction(Instruction* instruction);
void printCodeBlock(CodeBlock* codeBlock);
void saveCode(CodeBlock* codeBlock, FILE* f);

#endif
