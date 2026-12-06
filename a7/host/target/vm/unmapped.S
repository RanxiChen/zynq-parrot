    .text
    .globl _start
_start:
    li t0, 0x30000000
fault:
    ld t1, 0(t0)
    li a0, 1
    li a7, 93
    ecall
