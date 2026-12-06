#ifndef ZFASE_CORE_PORTME_H
#define ZFASE_CORE_PORTME_H

#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

#define HAS_FLOAT 1
#define HAS_STDIO 1
#define HAS_PRINTF 1
#define COMPILER_VERSION "GCC " __VERSION__
#define COMPILER_FLAGS "-march=rv64gc -mabi=lp64d -O2 -static"
#define MEM_LOCATION "Static"
#define SEED_METHOD SEED_ARG
#define MEM_METHOD MEM_STATIC
#define MULTITHREAD 1
#define MAIN_HAS_NOARGC 0
#define MAIN_HAS_NORETURN 0
#define ee_printf printf
#define align_mem(x) ((void *)(((uintptr_t)(x) + 3) & ~(uintptr_t)3))

typedef int16_t ee_s16;
typedef uint16_t ee_u16;
typedef int32_t ee_s32;
typedef double ee_f32;
typedef uint8_t ee_u8;
typedef uint32_t ee_u32;
typedef uintptr_t ee_ptr_int;
typedef size_t ee_size_t;
typedef uint64_t CORE_TICKS;

typedef struct CORE_PORTABLE {
    ee_u8 portable_id;
} core_portable;

extern ee_u32 default_num_contexts;
void portable_init(core_portable *port, int *argc, char *argv[]);
void portable_fini(core_portable *port);

#endif
