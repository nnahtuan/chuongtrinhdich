.text
.globl main
main:
    addi s0, sp, -4
    addi sp, sp, -28
    addi t0, s0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 24
    addi t1, t0, 6
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    li t1, 32
    sw t1, -20(s0)
    addi t0, s0, -24
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 25
    addi t1, t0, 13
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw a0, -16(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw a0, -20(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw a0, -24(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
