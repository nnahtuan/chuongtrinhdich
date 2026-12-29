.text
.globl main
main:
    addi s0, sp, -4
    j L183
L2:
    addi sp, sp, -28
    lw t0, -16(s0)
    snez t0, t0
    sw t0, -4(sp)
    beqz t0, L179
    addi sp, sp, -16
    lw t0, -16(s0)
    addi t0, t0, -1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -20(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 6
    lw t1, -20(s0)
    sub t0, t0, t1
    lw t1, -24(s0)
    sub t0, t0, t1
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 28
    addi t1, sp, -4
    lw t0, -12(s0)
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L69
    sw t0, -8(t1)
    mv s0, t1
    j L2
L69:
    lw t0, -12(s0)
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -12(s0)
    lw t0, -16(t0)
    addi t1, t0, 1
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    li a0, 10
    li a7, 11
    ecall
    lw t0, -12(s0)
    lw a0, -16(t0)
    li a7, 1
    ecall
    lw a0, -16(s0)
    li a7, 1
    ecall
    lw a0, -20(s0)
    li a7, 1
    ecall
    lw a0, -24(s0)
    li a7, 1
    ecall
    addi sp, sp, -16
    lw t0, -16(s0)
    addi t0, t0, -1
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 6
    lw t1, -20(s0)
    sub t0, t0, t1
    lw t1, -24(s0)
    sub t0, t0, t1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -24(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 28
    addi t1, sp, -4
    lw t0, -12(s0)
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L179
    sw t0, -8(t1)
    mv s0, t1
    j L2
L179:
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L183:
    addi sp, sp, -36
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
L210:
    li t1, 4
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L362
    addi t0, s0, -16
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
L249:
    li t1, 4
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L303
    li a0, 32
    li a7, 11
    ecall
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
    j L249
L303:
    addi sp, sp, 4
    addi t0, s0, -32
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li a7, 12
    ecall
    mv t1, a0
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw a0, -32(s0)
    li a7, 11
    ecall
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
    j L210
L362:
    addi sp, sp, 4
    li t1, 1
    sw t1, -24(s0)
    li t1, 2
    sw t1, -28(s0)
    addi t0, s0, -20
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 2
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L419:
    li t1, 4
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L506
    li t1, 0
    sw t1, -16(s0)
    addi sp, sp, -16
    lw t0, -20(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -24(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -28(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 28
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L469
    sw t0, -8(t1)
    mv s0, t1
    j L2
L469:
    li a0, 10
    li a7, 11
    ecall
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
    j L419
L506:
    addi sp, sp, 4
    li a7, 10
    ecall
