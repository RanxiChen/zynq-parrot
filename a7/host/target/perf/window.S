#ifndef CALLS
#define CALLS 0
#endif
#ifndef ITERATIONS
#define ITERATIONS 200000
#endif
    .text
    .globl _start
_start:
    li a7, 0x5a20
    ecall
    rdcycle s0
    li s1, 0
    li s2, ITERATIONS
    beqz s2, 2f
1:
    add s1, s1, s2
    addi s2, s2, -1
    bnez s2, 1b
2:
#ifdef NORMAL_CALL
    li a0, 1
    la a1, message
    li a2, 1
    li a7, 64
    ecall
    li t0, 1
    bne a0, t0, fail
#endif
#if CALLS > 0
    li s3, CALLS
3:
    li a0, 1
    li a1, 0
    li a2, 0
    li a7, 64
    ecall
    bnez a0, fail
    addi s3, s3, -1
    bnez s3, 3b
#endif
    rdcycle t1
    la a0, results
    sd s0, 0(a0)
    sd t1, 8(a0)
    sd s1, 16(a0)
    li a7, 0x5a21
    ecall
    li a0, 0
    j exit
fail:
    li a0, 1
exit:
    li a7, 93
    ecall
    unimp

#ifdef NORMAL_CALL
    .section .rodata
message:
    .byte 10
#endif
    .bss
    .balign 8
results:
    .space 24
