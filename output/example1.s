.text
.globl main
main:
    addi s0, sp, -4
    j L2
L2:
    addi sp, sp, -16
    li a7, 10
    ecall
