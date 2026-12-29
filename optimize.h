#ifndef __OPTIMIZE_H__
#define __OPTIMIZE_H__

#include "instructions.h"

/* Ver 2: tối ưu cửa sổ (peephole) trên danh sách lệnh RISC-V đã sinh xong */
void optimizeCode(CodeBlock* codeBlock);

#endif
