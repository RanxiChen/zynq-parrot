    .text
    .globl _start
_start:
#if defined(RO_WRITE) || defined(NX_FETCH) || defined(SUPERVISOR_READ)
    la t0, test_data
#ifdef RO_WRITE
    sd zero, 0(t0)
#elif defined(NX_FETCH)
    jr t0
#else
    ld t1, 0(t0)
#endif
    j fail
#elif defined(REMAP)
    la a0, test_data
    la a1, replacement
    ld t0, 0(a0)
    li t1, 17
    bne t0, t1, fail
    li a7, 0x5a17
    ecall
    bnez a0, fail
    la t0, test_data
    ld t0, 0(t0)
    li t1, 29
    beq t0, t1, pass
    li t1, 17
    bne t0, t1, fail
    li a0, 2
    j exit
#else
#ifdef HEAP
    li a0, 0
    li a7, 214
    ecall
    mv s0, a0
    li s1, SPAN
    add a0, a0, s1
    mv s2, a0
    ecall
    bne a0, s2, fail
#else
    la s0, test_data
    li s1, SPAN
#endif
    li t0, 0
    li t1, 4096
1:
    add t2, s0, t0
    sd t0, 0(t2)
    add t0, t0, t1
    bltu t0, s1, 1b
    li t0, 0
2:
    add t2, s0, t0
    ld t3, 0(t2)
    bne t3, t0, fail
    add t0, t0, t1
    bltu t0, s1, 2b
    j pass
#endif
fail:
    li a0, 1
    j exit
pass:
    li a0, 0
exit:
    li a7, 93
    ecall
    unimp

#ifndef HEAP
    .section .data
    .balign 4096
    .globl test_data
test_data:
    .dword 17
    .balign 4096
replacement:
    .dword 29
#ifdef CROSS
    .section .bss
    .space SPAN
#endif
#endif
