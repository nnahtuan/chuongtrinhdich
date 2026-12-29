.text
.globl main
main:
    addi s0, sp, -4
    j L368
L2:
    j L340
L3:
    addi sp, sp, -28
    li t1, 0
    sw t1, -24(s0)
    addi t0, s0, -20
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 1
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L46:
    lw t1, -16(s0)
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L119
    addi t0, s0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -24(s0)
    lw t1, -20(s0)
    add t1, t0, t1
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi t1, t0, 1
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    j L46
L119:
    addi sp, sp, 4
    lw t0, -24(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -12(s0)
    lw t0, -12(t0)
    lw t1, -24(t0)
    lw t0, 0(sp)
    add t0, t0, t1
    sw t0, 0(sp)
    mv a0, t0
    addi sp, sp, 4
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, -12(s0)
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -24(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -12(s0)
    lw t0, -12(t0)
    lw t1, -24(t0)
    lw t0, 0(sp)
    add t0, t0, t1
    sw t0, 0(sp)
    mv t1, t0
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
    addi sp, sp, -44
    lw t0, -16(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 20
    addi t1, sp, -4
    lw t0, -12(s0)
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L190
    sw t0, -8(t1)
    mv s0, t1
    j L3
L190:
    lw t0, -20(s0)
    li t1, 0
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    addi t0, s0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 1
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L229:
    lw t1, -16(s0)
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L305
    lw t0, -20(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -20(s0)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    lw t1, -24(s0)
    add t1, t0, t1
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    addi sp, sp, -4
    sw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi t1, t0, 1
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    j L229
L305:
    addi sp, sp, 4
    lw t0, -20(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -20(s0)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -12(s0)
    lw t0, -12(t0)
    lw t1, -24(t0)
    lw t0, 0(sp)
    add t0, t0, t1
    sw t0, 0(sp)
    mv t1, t0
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
    addi sp, sp, -40
    lw t0, -16(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi t0, s0, -20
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
    addi t0, s0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li a7, 5
    ecall
    mv t1, a0
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    addi t0, s0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li a7, 5
    ecall
    mv t1, a0
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    addi sp, sp, -16
    lw t0, -16(s0)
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
