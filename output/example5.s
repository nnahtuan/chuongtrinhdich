.text
.globl main
main:
    addi s0, sp, -4
    j L11
    j L3
L3:
    addi sp, sp, -20
    lw t1, 0(s0)
    lw t0, -8(s0)
    addi sp, s0, 4
    lw s0, -4(s0)
    addi sp, sp, -4
    sw t1, 0(sp)
    jr t0
L11:
    addi sp, sp, -16
    li a7, 10
    ecall
