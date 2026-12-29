.text
.globl main
main:
    addi s0, sp, -4
    j L368
L2:
    j L340
L3:
    j L4
L4:
    addi sp, sp, -28
    mv t0, s0
    addi t0, t0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    mv t0, s0
    addi t0, t0, -20
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
L46:
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, 4
    bnez t0, L60
    j L119
L60:
    mv t0, s0
    addi t0, t0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    j L46
L119:
    addi sp, sp, 4
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -12(t0)
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv t0, s0
    lw t0, -12(t0)
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -12(t0)
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L173:
    j L174
L174:
    addi sp, sp, -28
    addi sp, sp, -16
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 20
    addi t1, sp, -4
    mv t0, s0
    lw t0, -12(t0)
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L190
    sw t0, -8(t1)
    mv s0, t1
    j L3
L190:
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    mv t0, s0
    addi t0, t0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
L229:
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, 4
    bnez t0, L243
    j L305
L243:
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    j L229
L305:
    addi sp, sp, 4
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -12(t0)
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L340:
    addi sp, sp, -24
    addi sp, sp, -16
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    addi t0, t0, -20
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 24
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L361
    sw t0, -8(t1)
    mv s0, t1
    j L173
L361:
    lw t1, 0(s0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    addi sp, sp, -4
    sw t1, 0(sp)
    jr t0
L368:
    addi sp, sp, -28
    mv t0, s0
    addi t0, t0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li a7, 5
    ecall
    addi sp, sp, -4
    sw a0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    mv t0, s0
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li a7, 5
    ecall
    addi sp, sp, -4
    sw a0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    addi sp, sp, -16
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 20
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L415
    sw t0, -8(t1)
    mv s0, t1
    j L2
L415:
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
