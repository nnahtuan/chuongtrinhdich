.text
.globl main
main:
    addi s0, sp, -4
    j L386
L2:
    j L3
L3:
    addi sp, sp, -24
    mv t0, s0
    lw t0, -12(t0)
    addi t0, t0, -56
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
L47:
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -56(t0)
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
    bnez t0, L62
    j L130
L62:
    mv t0, s0
    lw t0, -12(t0)
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    mul t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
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
    j L47
L130:
    addi sp, sp, 4
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L135:
    j L136
L136:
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
L163:
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -56(t0)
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
    bnez t0, L178
    j L248
L178:
    mv t0, s0
    lw t0, -12(t0)
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    mul t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    lw a0, 0(sp)
    addi sp, sp, 4
    li a7, 1
    ecall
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
    j L163
L248:
    addi sp, sp, 4
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    jr t0
L253:
    j L254
L254:
    addi sp, sp, -24
    mv t0, s0
    addi t0, t0, -20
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
    addi t0, t0, -16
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
L285:
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -12(t0)
    lw t0, -56(t0)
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
    bnez t0, L304
    j L379
L304:
    mv t0, s0
    addi t0, t0, -20
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -20(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -12(t0)
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
    lw t0, -16(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 1
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    mul t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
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
    mv t0, s0
    addi t0, t0, -16
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    mv t0, s0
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
    mv t0, s0
    addi t0, t0, -60
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 121
    addi sp, sp, -4
    sw t0, 0(sp)
    lw t1, 0(sp)
    lw t0, 4(sp)
    addi sp, sp, 8
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
L402:
    mv t0, s0
    lw t0, -60(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
    li t0, 121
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
    bnez t0, L419
    j L470
L419:
    addi sp, sp, -16
    addi sp, sp, 16
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L429
    sw t0, -8(t1)
    mv s0, t1
    j L2
L429:
    addi sp, sp, -16
    addi sp, sp, 16
    addi t1, sp, -4
    mv t0, s0
    sw s0, -4(t1)
    sw t0, -12(t1)
    la t0, L439
    sw t0, -8(t1)
    mv s0, t1
    j L135
L439:
    addi sp, sp, -16
    addi sp, sp, 16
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
    mv t0, s0
    addi t0, t0, -60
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
    j L402
L470:
    li a7, 10
    ecall
