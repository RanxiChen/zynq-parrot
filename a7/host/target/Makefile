RISCV_PREFIX ?= riscv64-unknown-elf-
CC := $(RISCV_PREFIX)gcc
BUILD ?= ../build/target
COREMARK ?= ../third_party/coremark
ARCH := -march=rv64gc -mabi=lp64d
CFLAGS := $(ARCH) -O2 -g -Wall -Wextra
CORE_FILES := core_list_join.c core_main.c core_matrix.c core_state.c core_util.c
CORE_SRC := $(addprefix $(COREMARK)/,$(CORE_FILES))

.PHONY: all
all: $(BUILD)/demo.elf $(BUILD)/read_input.elf $(BUILD)/coremark.elf $(BUILD)/pressure.elf $(BUILD)/syscall_cycles.elf

$(BUILD):
	mkdir -p "$@"

$(BUILD)/%.elf: %.c | $(BUILD)
	$(CC) $(CFLAGS) -Werror -static -Wl,-Map,$(@:.elf=.map) -o "$@" "$<"

$(BUILD)/coremark.elf: coremark/core_portme.c coremark/core_portme.h $(CORE_SRC) $(COREMARK)/coremark.h | $(BUILD)
	$(CC) $(CFLAGS) -static -Icoremark -I$(COREMARK) -Wl,-Map,$(@:.elf=.map) -o "$@" $(CORE_SRC) $<

# Use PolyBench's upstream stack-array and cache-flush options with newlib.
POLYBENCH ?= ../third_party/polybench
POLYBENCH_DATASET ?= MINI
POLYBENCH_BUILD ?= $(BUILD)/polybench-$(POLYBENCH_DATASET)
POLYBENCH_UTIL := $(POLYBENCH)/utilities
POLYBENCH_KERNELS := linear-algebra/blas/gemm linear-algebra/kernels/2mm \
    linear-algebra/kernels/atax linear-algebra/solvers/lu linear-algebra/solvers/cholesky \
    stencils/jacobi-2d stencils/fdtd-2d datamining/correlation
POLYBENCH_FLAGS := -D$(POLYBENCH_DATASET)_DATASET -DPOLYBENCH_STACK_ARRAYS \
    -DPOLYBENCH_NO_FLUSH_CACHE -fstack-usage -ffunction-sections -fdata-sections -Wl,--gc-sections

.PHONY: polybench
polybench: $(foreach kernel,$(notdir $(POLYBENCH_KERNELS)),\
    $(POLYBENCH_BUILD)/$(kernel)-time.elf $(POLYBENCH_BUILD)/$(kernel)-dump.elf)

$(POLYBENCH_BUILD):
	mkdir -p "$@"

define polybench_rule
$(POLYBENCH_BUILD)/$(notdir $(1))-$(2).elf: $(POLYBENCH)/$(1)/$(notdir $(1)).c \
    $(POLYBENCH)/$(1)/$(notdir $(1)).h $(POLYBENCH_UTIL)/polybench.c \
    $(POLYBENCH_UTIL)/polybench.h Makefile | $(POLYBENCH_BUILD)
	$$(CC) $$(CFLAGS) -static $$(POLYBENCH_FLAGS) -D$(3) -I$$(POLYBENCH_UTIL) \
	    -I$$(POLYBENCH)/$(1) -o "$$@" $$(filter %.c,$$^) -lm
endef
$(foreach kernel,$(POLYBENCH_KERNELS),$(eval $(call polybench_rule,$(kernel),time,POLYBENCH_TIME)))
$(foreach kernel,$(POLYBENCH_KERNELS),$(eval $(call polybench_rule,$(kernel),dump,POLYBENCH_DUMP_ARRAYS)))
