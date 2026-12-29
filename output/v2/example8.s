.text
.globl main
main:
    addi s0, sp, -4
    li t2, -4044
    add sp, sp, t2
    addi t0, s0, -20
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
    li t2, -4028
    add t0, s0, t2
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 0
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L79:
    lw t0, -20(s0)
    addi t1, t0, -1
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L376
    li t2, -4032
    add t0, s0, t2
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 0
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L128:
    lw t0, -16(s0)
    addi t1, t0, -1
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L341
    li t2, -4036
    add t0, s0, t2
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 0
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L177:
    lw t0, -24(s0)
    addi t1, t0, -1
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L306
    addi t0, s0, -28
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t2, -4028
    add t2, s0, t2
    lw t0, 0(t2)
    li t1, 100
    mul t1, t0, t1
    lw t0, 0(sp)
    add t0, t0, t1
    sw t0, 0(sp)
    li t2, -4032
    add t2, s0, t2
    lw t0, 0(t2)
    li t1, 10
    mul t1, t0, t1
    lw t0, 0(sp)
    add t0, t0, t1
    li t2, -4036
    add t2, s0, t2
    lw t1, 0(t2)
    add t0, t0, t1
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
    j L177
L306:
    addi sp, sp, 4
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
    j L128
L341:
    addi sp, sp, 4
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
    j L79
L376:
    addi sp, sp, 4
    li t2, -4040
    add t0, s0, t2
    li t1, 0
    sw t1, 0(t0)
    li t2, -4028
    add t0, s0, t2
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 0
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L420:
    lw t0, -20(s0)
    addi t1, t0, -1
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L736
    li t2, -4032
    add t0, s0, t2
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 0
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L469:
    lw t0, -16(s0)
    addi t1, t0, -1
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L701
    li t2, -4036
    add t0, s0, t2
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t1, 0
    neg t0, t0
    slli t0, t0, 2
    sw t1, 0(t0)
    lw t0, 0(sp)
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    addi sp, sp, -4
    sw t0, 0(sp)
L518:
    lw t0, -24(s0)
    addi t1, t0, -1
    lw t0, 0(sp)
    slt t0, t1, t0
    xori t0, t0, 1
    sw t0, 0(sp)
    addi sp, sp, 4
    beqz t0, L666
    li t2, -4040
    add t0, s0, t2
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t2, -4040
    add t2, s0, t2
    lw t0, 0(t2)
    addi sp, sp, -4
    sw t0, 0(sp)
    addi t0, s0, -28
    srli t0, t0, 2
    neg t0, t0
    addi sp, sp, -4
    sw t0, 0(sp)
    li t2, -4028
    add t2, s0, t2
    lw t0, 0(t2)
    li t1, 100
    mul t1, t0, t1
    lw t0, 0(sp)
    add t0, t0, t1
    sw t0, 0(sp)
    li t2, -4032
    add t2, s0, t2
    lw t0, 0(t2)
    li t1, 10
    mul t1, t0, t1
    lw t0, 0(sp)
    add t0, t0, t1
    li t2, -4036
    add t2, s0, t2
    lw t1, 0(t2)
    add t0, t0, t1
    neg t0, t0
    slli t0, t0, 2
    lw t0, 0(t0)
    sw t0, 0(sp)
    mv t1, t0
    lw t0, 4(sp)
    add t0, t0, t1
    addi sp, sp, 4
    sw t0, 0(sp)
    mv t1, t0
    lw t0, 4(sp)
    addi sp, sp, 8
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
    j L518
L666:
    addi sp, sp, 4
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
    j L469
L701:
    addi sp, sp, 4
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
    j L420
L736:
    addi sp, sp, 4
    li t2, -4040
    add t2, s0, t2
    lw a0, 0(t2)
    li a7, 1
    ecall
    li a7, 10
    ecall
