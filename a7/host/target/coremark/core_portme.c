#include "coremark.h"

#include <stdlib.h>
#include <sys/time.h>

#ifdef A20_MEASURE
#include <stdint.h>
#include <unistd.h>
#endif

ee_u32 default_num_contexts = 1;
static CORE_TICKS start;
static CORE_TICKS stop;

#ifdef A20_MEASURE
static uint64_t measurement[3] __attribute__((aligned(32)));

static uint64_t cycle_now(void)
{
    uint64_t value;
    asm volatile("rdcycle %0" : "=r"(value) :: "memory");
    return value;
}

static void marker(unsigned number, uintptr_t argument)
{
    register unsigned long a7 asm("a7") = number;
    register unsigned long a0 asm("a0") = argument;
    asm volatile("ecall" : "+r"(a0) : "r"(a7) : "memory");
}

void start_time(void)
{
    marker(0x5a20, 0);
    start = cycle_now();
}

void stop_time(void)
{
#ifdef A20_NORMAL_CALL
    struct timeval time;
    if (gettimeofday(&time, NULL) != 0)
        exit(21);
#endif
#if defined(A20_EMPTY_CALLS) && A20_EMPTY_CALLS > 0
    for (unsigned i = 0; i < A20_EMPTY_CALLS; ++i)
        if (write(STDOUT_FILENO, "", 0) != 0)
            exit(21);
#endif
    stop = cycle_now();
    measurement[0] = start;
    measurement[1] = stop;
    measurement[2] = 0; /* CoreMark reports actual iterations and CRC to stdout. */
    marker(0x5a21, (uintptr_t)measurement);
}
#else
static CORE_TICKS clock_us(void)
{
    struct timeval time;
    if (gettimeofday(&time, NULL) != 0) {
        fputs("CoreMark timer failed\n", stderr);
        exit(21);
    }
    return (CORE_TICKS)time.tv_sec * 1000000 + (CORE_TICKS)time.tv_usec;
}

void start_time(void)
{
    start = clock_us();
}

void stop_time(void)
{
    stop = clock_us();
}

#endif

CORE_TICKS get_time(void)
{
    if (stop < start) {
        fputs("CoreMark timer went backward\n", stderr);
        exit(22);
    }
    return stop - start;
}

secs_ret time_in_secs(CORE_TICKS ticks)
{
#ifdef A20_MEASURE
    return (secs_ret)ticks / 50000000;
#else
    return (secs_ret)ticks / 1000000;
#endif
}

void portable_init(core_portable *port, int *argc, char *argv[])
{
    (void)argc;
    (void)argv;
    port->portable_id = 1;
}

void portable_fini(core_portable *port)
{
    port->portable_id = 0;
}
