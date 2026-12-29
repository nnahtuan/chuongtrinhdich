.text
.globl main
main:
    addi s0, sp, -4
    j L78
L2:
    j L3
L3:
    addi sp, sp, -24
    mv t0, s0
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 10
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t1, 0(s0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    addi sp, sp, -4
    sw t1, 0(sp)
    jr t0
L25:
    j L26
L26:
    addi sp, sp, -64
    mv t0, s0
    addi t0, t0, -60
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 97
    addi sp, sp, -4
    sw t0, 0(sp)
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
    addi sp, sp, -16
    li t0, 10
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    addi t0, t0, -60
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 24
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
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L78:
    addi sp, sp, -420
    addi sp, sp, -16
    li t0, 10
    addi sp, sp, -4
    sw t0, 0(sp)
    addi sp, sp, 20
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L92
    sw t0, -8(t1)
    mv s0, t1
    j L25
L92:
    li a7, 10
    ecall
