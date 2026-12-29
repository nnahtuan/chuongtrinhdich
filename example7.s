.text
.globl main
main:
    addi s0, sp, -4
    j L2
L2:
    addi sp, sp, -20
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
L29:
    li t0, 7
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
    bnez t0, L42
    j L87
L42:
    li a0, 10
    li a7, 11
    ecall
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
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
    j L29
L87:
    addi sp, sp, 4
    li a7, 10
    ecall
