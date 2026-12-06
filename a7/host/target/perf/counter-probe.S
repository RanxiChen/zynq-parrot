    .text
    .globl _start
_start:
    rdcycle t0
    rdinstret t1
    nop
    nop
    rdinstret t2
    rdcycle t3
    li a0, 1
    bgeu t1, t2, done
    bgeu t0, t3, done
    li a0, 0
done:
    li a7, 93
    ecall
