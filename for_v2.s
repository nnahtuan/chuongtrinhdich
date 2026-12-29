.text
.globl main
main:
    addi s0, sp, -4
    addi sp, sp, -20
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
L29:
    li t1, 7
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L87
    li a0, 10
    li a7, 11
    ecall
    lw a0, -16(s0)
    li a7, 1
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
    j L29
L87:
    addi sp, sp, 4
    li a7, 10
    ecall
