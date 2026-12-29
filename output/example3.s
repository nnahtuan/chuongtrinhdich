.text
.globl main
main:
    addi s0, sp, -4
    j L183
L2:
    j L3
L3:
    addi sp, sp, -28
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    sub t0, t0, t1
    snez t0, t0
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, 4
    bnez t0, L21
    j L179
L21:
    addi sp, sp, -16
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    sub t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 6
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    sub t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    sub t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    addi sp, sp, 28
    addi t1, sp, -4
    mv t0, s0
    lw t0, -12(t0)
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L69
    sw t0, -8(t1)
    mv s0, t1
    j L2
L69:
    mv t0, s0
    lw t0, -12(t0)
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -16(t0)
    addi sp, sp, -4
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
    li a0, 10
    li a7, 11
    ecall
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
    addi sp, sp, -16
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    sub t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    li t0, 6
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    sub t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    sub t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 28
    addi t1, sp, -4
    mv t0, s0
    lw t0, -12(t0)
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
L210:
    li t0, 4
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
    bnez t0, L223
    j L362
L223:
    mv t0, s0
    addi t0, t0, -16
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
L249:
    li t0, 4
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
    bnez t0, L262
    j L303
L262:
    li t0, 32
    addi sp, sp, -4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 11
    ecall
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
    j L249
L303:
    addi sp, sp, 4
    mv t0, s0
    addi t0, t0, -32
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li a7, 12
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
    lw t0, -32(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 11
    ecall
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
    j L210
L362:
    addi sp, sp, 4
    mv t0, s0
    addi t0, t0, -24
    srli t0, t0, 2
    neg t0, t0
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
    mv t0, s0
    addi t0, t0, -28
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 2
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
    li t0, 2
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
L419:
    li t0, 4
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
    bnez t0, L432
    j L506
L432:
    mv t0, s0
    addi t0, t0, -16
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
    addi sp, sp, -16
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -24(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -28(t0)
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
    j L419
L506:
    addi sp, sp, 4
    li a7, 10
    ecall
