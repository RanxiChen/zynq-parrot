#include <stdint.h>
#include <stdio.h>

struct Sample {
    long number;
    long result;
    uint64_t cycles;
};

static struct Sample timed_call(long number, long arg0, long arg1, long arg2)
{
    register long a0 asm("a0") = arg0;
    register long a1 asm("a1") = arg1;
    register long a2 asm("a2") = arg2;
    register long a7 asm("a7") = number;
    uint64_t before, after;
    asm volatile (
        "rdcycle %[before]\n\t"
        "ecall\n\t"
        "rdcycle %[after]"
        : [before] "=&r" (before), [after] "=&r" (after), "+r" (a0)
        : "r" (a1), "r" (a2), "r" (a7)
        : "memory"
    );
    return (struct Sample){number, a0, after - before};
}

int main(void)
{
    char byte = 'A';
    int64_t timeval[2];
    const struct Sample write = timed_call(64, 1, (long)&byte, 1);
    const struct Sample read = timed_call(63, 0, (long)&byte, 1);
    const struct Sample brk = timed_call(214, 0, 0, 0);
    const struct Sample time = timed_call(169, (long)timeval, 0, 0);
    const struct Sample unknown = timed_call(4095, 0, 0, 0);
    if (write.result != 1 || read.result != 1 || byte != 'Z' || brk.result <= 0 ||
        time.result != 0 || unknown.result != -38)
        return 1;
    puts("\nnumber,result,cycles");
    const struct Sample samples[] = {write, read, brk, time, unknown};
    for (unsigned i = 0; i < sizeof(samples) / sizeof(samples[0]); ++i) {
        if (!samples[i].cycles)
            return 2;
        printf("%ld,%ld,%llu\n", samples[i].number, samples[i].result,
               (unsigned long long)samples[i].cycles);
    }
    return 0;
}
