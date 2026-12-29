.text
.globl main
main:
    addi s0, sp, -4
    j L386
L2:
    addi sp, sp, -24
    lw t0, -12(s0)
    addi t0, t0, -56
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
L47:
    lw t0, -12(s0)
    lw t1, -56(t0)
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L130
    lw t0, -12(s0)
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    lw t1, -16(s0)
    add t0, t0, t1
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
    j L47
L130:
    addi sp, sp, 4
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L135:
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
L163:
    lw t0, -12(s0)
    lw t1, -56(t0)
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L248
    lw t0, -12(s0)
    addi t0, t0, -16
    lw t1, -16(s0)
    slli t1, t1, 2
    sub t0, t0, t1
    lw a0, 0(t0)
    li a7, 1
    ecall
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
    j L163
L248:
    addi sp, sp, 4
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L253:
    addi sp, sp, -24
    li t1, 0
    sw t1, -20(s0)
    li t1, 1
    sw t1, -16(s0)
L285:
    lw t0, -16(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -12(s0)
    lw t1, -56(t0)
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L379
    addi t0, s0, -20
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -20(s0)
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -12(s0)
    addi t0, t0, -16
    lw t1, -16(s0)
    slli t1, t1, 2
    sub t0, t0, t1
    lw t1, 0(t0)
    lw t0, 0(sp)
    add t0, t0, t1
    sw t0, 0(sp)
    mv t1, t0
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    addi t0, s0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t0, -16(s0)
    addi t1, t0, 1
    lw t0, 0(sp)
    addi sp, sp, 4
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    j L285
L379:
    lw t1, 0(s0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    addi sp, sp, -4
    sw t1, 0(sp)
    jr t0
L386:
    addi sp, sp, -64
    li t1, 121
    sw t1, -60(s0)
L402:
    lw t0, -60(s0)
    addi t0, t0, -121
    seqz t0, t0
    sw t0, -4(sp)
    beqz t0, L470
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L429
    sw t0, -8(t1)
    mv s0, t1
    j L2
L429:
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L439
    sw t0, -8(t1)
    mv s0, t1
    j L135
L439:
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L449
    sw t0, -8(t1)
    mv s0, t1
    j L253
L449:
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
    addi t0, s0, -60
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
    j L402
L470:
    li a7, 10
    ecall
