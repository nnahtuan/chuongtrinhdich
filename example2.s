.text
.globl main
main:
    addi s0, sp, -4
    j L86
L2:
    j L3
L3:
    addi sp, sp, -20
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
    seqz t0, t0
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t0, 0(sp)
    addi sp, sp, 4
    bnez t0, L21
    j L36
L21:
    mv t0, s0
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
    j L79
L36:
    mv t0, s0
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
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
    addi sp, sp, 20
    addi t1, sp, -4
    mv t0, s0
    lw t0, -12(t0)
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L68
    sw t0, -8(t1)
    mv s0, t1
    j L2
L68:
    lw t1, 0(sp)
    lw t0, 4(sp)
    mul t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
L79:
    lw t1, 0(s0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    addi sp, sp, -4
    sw t1, 0(sp)
    jr t0
L86:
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
L113:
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
    bnez t0, L126
    j L181
L126:
    li a0, 10
    li a7, 11
    ecall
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
    la t0, L143
    sw t0, -8(t1)
    mv s0, t1
    j L2
L143:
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
    j L113
L181:
    addi sp, sp, 4
    li a7, 10
    ecall
