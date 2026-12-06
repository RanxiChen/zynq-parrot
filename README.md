# BlackParrot + FASE on KCU105

本分支把单核 [BlackParrot](https://github.com/black-parrot/black-parrot) RV64 处理器移植到 Xilinx **KCU105**（xcku040）开发板，并接入 **FASE** 运行平台。接入后，处理器不需要操作系统，就能运行用标准 newlib 工具链编译的普通 C 程序，例如 CoreMark 和 PolyBench。`printf`、读输入、计时这类系统调用由 PCIe 另一端的电脑代为完成。

仓库基于 [ZynqParrot](https://github.com/black-parrot-hdk/zynq-parrot) 上游提交 `88e2198`。本工作的全部内容放在 `a7/` 目录下，上游原有文件没有改动。上游原 README 保留在本文末尾。

---

## 1. FASE 是什么

在 FPGA 上验证一颗新处理器时，要让它跑真实程序，通常有两条路：

- **启动 Linux**：需要完整的特权态、中断、外设和设备树。调试周期长，处理器早期很难走通。
- **写裸机程序**：要为每颗核单独写启动代码和 I/O 驱动，现成程序也要移植。

FASE 走第三条路：**目标程序照常发起系统调用，由硬件把处理器停住，交给电脑处理，处理完再让处理器接着跑。**

```
  电脑（Linux）                               KCU105 FPGA
┌──────────────────────┐   PCIe    ┌───────────────────────────────────────┐
│ Host 运行时 zfase     │◄─────────►│ PCIe 端点（XDMA IP，只用 BAR 寄存器）   │
│  · 装载 ELF、建页表   │  (或UART) │        │ 命令/回复字节流                │
│  · 实现系统调用       │           │        ▼                               │
│  · 计时与追踪         │           │ FASE 控制器 ctrl-v1（16 条命令，微码） │
└──────────────────────┘           │        │ 核侧三组接口                   │
                                   │        ▼                               │
                                   │ BlackParrot 单核（RV64GC，Sv39）        │
                                   │        │ AXI4                          │
                                   │        ▼                               │
                                   │ 板载 DDR4（目标程序内存）               │
                                   └───────────────────────────────────────┘
```

分工如下：

- **处理器核**只多出三组小接口，用来停住、读写寄存器和注入一条指令。核不知道系统调用是什么。
- **控制器**收到命令帧后操作处理器，再返回结果。它只懂"读寄存器""写内存""恢复运行"这类原子操作，与系统调用编号和 ABI 无关。
- **Host 软件**负责全部语义：装载 ELF、搭建 Sv39 地址空间，实现 `read`、`write`、`brk`、`fstat`、`gettimeofday`、`exit` 等调用。

这样一来，同一个控制器和同一套 Host 软件可以接不同的处理器核。每颗核只需补上三组接口。

### 1.1 核侧三组接口

| 接口 | 信号 | 作用 |
|---|---|---|
| 执行控制 | `inited`、`priv`、`stop_fetch`、`ext_itr` | 核离开用户态时，控制器关闭正常取指，等流水线排空、停稳 |
| 整数寄存器直访 | `regacc_rd/wt/idx/wdata/rdata/busy` | 直接读写 x0–x31 的架构状态 |
| 指令注入 | `inst64`、`inst64_ready/busy` 等 | 让核执行一条指定指令，例如 LD/SD 访存、写 CSR、`mret` |

只有整数寄存器能直接访问。内存、CSR、页表等其他状态，都靠"借一个整数寄存器 + 注入一条指令"间接读写，所以接口很小。

### 1.2 控制器命令

| OP | 命令 | 作用 |
|---:|---|---|
| 0 | NEXT | 取一个待处理事件（原因、PC、参数） |
| 1 | HALT | 停住处理器 |
| 3 | MMU | 写 `satp` |
| 4 | REDIR | 跳到指定 PC 恢复运行（内部注入 `mret`） |
| 5 | FTLB | 刷新 TLB |
| 7 | SYNCI | 指令同步（`fence.i`） |
| 8 / 9 | REGRD / REGWT | 读 / 写一个整数寄存器 |
| 10 / 11 | MEMRD / MEMWT | 读 / 写 8 B 内存 |
| 12 / 14 | PGRD / PGWT | 读 / 写 512 B 内存段 |
| 16 / 17 | CLK / UCLK | 总周期数 / 用户态周期数 |
| 20 | PGZERO | 一页清零 |
| 30 | INST | 注入任意一条指令 |

帧格式：首字节的低 5 位是 OP，后面是定长字段。回复的首字节为 ACK（原首字节回显），后面是数据。

控制器有两种等价实现：状态机版（`NulCPUCtrlMP.v`）和微码版（`NulCPUCtrlMPMicrocode.v`，配 256×39 位控制 ROM）。两者命令集、帧格式和功能完全相同，板上镜像使用微码版。端口和帧定义见 [`a7/ctrl-v1/INTERFACE.md`](a7/ctrl-v1/INTERFACE.md)。

### 1.3 一次程序运行

**启动**

1. Host 打开链路，发 HALT 停住处理器。
2. Host 解析 ELF，为各段、堆和栈分配物理页，并建立 Sv39 页表。
3. 用 PGZERO、PGWT、MEMWT 把这些页写进 DDR。
4. 用 MMU 设置 `satp`，用 REGWT 设置栈指针，再发 FTLB 和 SYNCI。
5. 用 REDIR 跳到 ELF 入口，处理器从这里开始在用户态运行。

**一次 `write(1, buf, n)`**

```
BlackParrot               控制器                         Host
  │ 执行 ecall              │                              │
  │ 陷入 M 态 ─────────────►│ 关取指，等排空停稳           │
  │                         │◄──────────── NEXT ───────────│
  │                         │── 原因、PC ─────────────────►│
  │                         │◄──────── REGRD a7, a0–a2 ────│ 调用号 64 = write
  │                         │◄──────── PGRD / MEMRD ───────│ 读出 buf
  │                         │                              │ 在电脑上输出
  │                         │◄──────── REGWT a0 = n ───────│
  │ 注入 mret，从 ecall+4 继续 ◄── REDIR PC+4 ─────────────│
```

接管是精确的：处理器停在 `ecall` 处，前面的指令都已提交，后面的还没开始。程序调用 `exit` 后，Host 停住处理器，并以它的退出码结束。

---

## 2. BlackParrot 上做了什么

### 2.1 核内改动

核内改动放在子模块 fork 的 `kcu105-blackparrot` 分支上，用 `BP_FASE` 宏开关：

- [`import/black-parrot`](https://github.com/RanxiChen/black-parrot/tree/kcu105-blackparrot)：13 个文件，+454/−10 行；
- [`import/black-parrot-subsystems`](https://github.com/RanxiChen/black-parrot-subsystems/tree/kcu105-blackparrot)：1 个文件，+34 行。

| 位置 | 改动 |
|---|---|
| `bp_be/src/v/bp_be_fase.sv`（新增） | 接管、指令注入、故障和恢复的握手 |
| `bp_be_scheduler.sv` | 暂停正常发射，接入单条注入指令和整数寄存器直访；停住后复用寄存器堆的同步端口 |
| `bp_be_detector.sv`、`bp_be_scoreboard.sv`、`bp_be_calculator_top.sv` | 导出停稳判据：FE/BE 队列空、无未完成操作、已退休 |
| `bp_be_csr.sv` | 接受控制器初始化时写入的 PMP CSR（不实现 PMP 功能） |
| `bp_fe_controller.sv`、`bp_fe_top.sv` | 按 `stop_fetch` 门控正常取指 |
| `bp_be_top.sv`、`bp_core_minimal.sv`、`bp_unicore*.sv`、`bp_processor.sv`、`bp_axi_top.sv` | 把 FASE 端口逐层引出到 AXI 顶层 |

注入的指令复用 BlackParrot 原有的 FE→BE 队列和译码，不另加执行通路。控制器本身一行未改，与 BOOM、CVA6 上使用的是同一份代码。

### 2.2 板级实现

| 模块 | 说明 |
|---|---|
| `a7/board/a7_kcu105.sv` | 板级顶层：125 MHz 参考时钟分频成 50 MHz 核时钟，接复位、DDR4 和链路 |
| `a7/board/a7_ddr_gate.sv` | BP 地址 `0x8000_0000–0xFFFF_FFFF` 映射到 DDR 偏移 `0–0x7FFF_FFFF`；DDR 校准完成前隔离请求 |
| `a7/rtl/a7_subsystem.sv` | 包装上游 `bp_axi_top`（单核 `bp_unicore`），连接启动器和 FASE 端口 |
| `a7/rtl/a7_boot.sv` | 上电后经 BP 的 AXI-Lite 配置口写入接管桩，设置起始 PC、解冻处理器 |
| `a7/rtl/a7_fase_system.sv` | 实例化控制器（状态机或微码版），接到核侧接口 |
| `a7/board/a7_pcie_link.sv`、`a7_pcie_mailbox.sv` | XDMA 端点：BAR 映射到命令/回复 FIFO 和会话软复位寄存器 |
| `a7/reuse/` | DDR4（MIG）、XDMA、UART、字节 FIFO 等板级模块，复用自本项目的 Cheshire/KCU105 板级工程，来源见 [`a7/reuse/README.md`](a7/reuse/README.md) |
| `a7/sources.py`、`a7/rtl/bsg_popcount_ultrascale.sv` | Vivado 适配：选用 BaseJump 的 UltraScale 实现和掩码 RAM 后端，以静态加法树替代 Vivado 无法展开的递归 popcount，HardFloat 按 SystemVerilog 编译 |

**链路**：每个镜像只接一条链路，构建时选定。

- `pcie`：正式形态，命令和数据都经 PCIe BAR 传输。
- `uart`：用来说明控制器与链路无关。

**为什么 PCIe 只用 BAR**：XDMA 直接写 DDR 时，不会使 BlackParrot 的缓存失效，处理器可能读到旧数据。所以本版本把 XDMA 的数据口接到错误应答，所有数据都经控制器、由处理器自己的访存写入。Host 运行时须加 `--no-dma-pages`。BOOM、CVA6 版本的整页数据走 XDMA，平台在两种情况下都能工作。

---

## 3. 目录

```
a7/
├── board/      KCU105 顶层、DDR/PCIe 封装、引脚约束、Vivado 构建脚本
├── rtl/        BlackParrot 子系统、启动器、FASE 子系统
├── reuse/      复用的 DDR / PCIe / UART 板级模块
├── ctrl-v1/    FASE 控制器：Verilog、微码 ROM、Chisel 源码、接口文档
├── host/       Host 运行时 zfase、目标程序、PolyBench、回归脚本
├── sim/        Verilator 联合仿真（UART / PCIe BAR）
├── handoff/    上板打包与验收脚本、PCIe 软复位工具 pcie-reset.c
└── sources.py  生成 BlackParrot 源文件清单
```

---

## 4. 构建与运行

### 4.1 环境

- Vivado 2022.2（构建所用版本）
- Linux 主机，带 Xilinx XDMA 驱动（[dma_ip_drivers](https://github.com/Xilinx/dma_ip_drivers)），用来访问 `/dev/xdma0_*`
- `riscv64-unknown-elf-gcc`（newlib），CMake，C++17 编译器，Python 3

### 4.2 获取代码

```bash
git clone https://github.com/RanxiChen/zynq-parrot.git
cd zynq-parrot
git submodule update --init --recursive
```

### 4.3 构建 FPGA 镜像

```bash
VIVADO=/path/to/Vivado/2022.2/bin/vivado a7/board/build.sh pcie build/pcie
# 产物：build/pcie/a7-pcie.bit、a7-pcie.ltx
# 串口版本：a7/board/build.sh uart build/uart
```

### 4.4 构建 Host 和目标程序

```bash
cd a7/host
cmake -S . -B build/host -DCMAKE_BUILD_TYPE=Release
cmake --build build/host -j
make -C target RISCV_PREFIX=riscv64-unknown-elf-   # 产物在 build/target/*.elf
gcc -O2 -o build/pcie-reset ../handoff/pcie-reset.c
```

CoreMark 需要把 [EEMBC CoreMark](https://github.com/eembc/coremark) 放到 `a7/host/third_party/coremark`。

### 4.5 上板运行（PCIe）

1. 主机关机时，给 KCU105 上电，烧写 `a7-pcie.bit`。
2. 启动主机，确认 `lspci` 能看到 Xilinx 端点，`/dev/xdma0_user` 已出现。
3. 运行：

```bash
sudo build/pcie-reset /dev/xdma0_user          # 会话软复位，等控制器就绪
sudo build/host/zfase \
    --pcie /dev/xdma0_user /dev/xdma0_h2c_0 /dev/xdma0_c2h_0 \
    --poll spin --no-dma-pages \
    build/target/demo.elf
```

> 注意：主机开着时不要重新烧写 FPGA。PCIe 端点消失会导致主机异常，应关机后再烧写。

串口版本把 `--pcie ...` 换成 `--uart /dev/ttyUSBx`，也不需要 `--no-dma-pages`。其他运行选项见 [`a7/host/README.md`](a7/host/README.md)。

### 4.6 仿真

`a7/sim/build.sh` 用 Verilator 搭建 BlackParrot、控制器和链路的联合仿真，可以用同一个 Host 驱动：

```bash
a7/sim/build.sh microcode build/sim-uart    # 或 fsm / bar
```

---

## 5. 验证结果

以下结果都在 KCU105 实板上测得。镜像为本分支 PCIe 版本，50 MHz、微码控制器；Host 为 `a7/host` 中的版本。

| 测试 | 结果 |
|---|---|
| 完整回归矩阵：demo、read_input、CoreMark、虚拟内存用例、8 个 PolyBench MEDIUM 内核、3 个真实 I/O 程序，各含计时与逐事件计数运行 | 364 / 364 通过 |
| PolyBench 输出数组转储（104 次） | 与 Spike + pk 参考逐字节一致 |
| 长时间运行：10 万次小写、1 MiB 双向 I/O、60 万次迭代 CoreMark（约 75 分钟） | 全部通过 |
| 会话软复位后重新运行（4 轮） | 通过 |
| 串口版本 CoreMark（2000 次迭代） | 通过，132.77 Iter/s |

---

## 6. 来源与许可证

- 外层仓库：[ZynqParrot](https://github.com/black-parrot-hdk/zynq-parrot)，BSD-3-Clause，见 `LICENSE`。
- BlackParrot 及子系统：各自上游许可证，改动在作者的 fork 中。
- FASE 控制器（`a7/ctrl-v1`）：提取自 BOOM 上的 FASE 实现，附带 BSD-3-Clause 与 SiFive Apache-2.0 许可证，来源提交见其 README。
- FASE 方法：[FASE: FPGA-Assisted Syscall Emulation for Rapid Early-Stage Processor Performance Evaluation](https://arxiv.org/abs/2509.08405)。
- PolyBench/C 4.2.1-beta：原始发布包，见 `a7/host/third_party/polybench`。

---

<details>
<summary>上游 ZynqParrot 原 README</summary>


# ZynqParrot Co-simulation / Co-emulation Environment

ZynqParrot enables rapid design iteration of Accelerators on Zynq FPGAs.
Additionally, it is considered a meta-repository of the BlackParrot processor [BlackParrot](https://www.github.com/black-parrot/black-parrot) and HammerBlade Manycore [HammerBlade](https://www.github.com/bespoke-silicon-group/bsg_manycore).

## Guides
** Note: These guides are written for old versions of ZynqParrot. Please raise issues with updates! **
See [Tynqer with PYNQ](https://docs.google.com/document/d/1U9XIxLkjbI1vQR5hxjk8SzqqQ3sM2hCMUXfoK3tGwBU/edit#heading=h.souq55b38m0y) for an introduction to using Zynq and Vivado. We highly suggest that you use the ethernet connection to the board.

See [The ZynqParrot Co-simulation Development Flow](https://docs.google.com/document/d/1mBLb9BgQSIv25p59MPj0a4c-TfvwlfqXeuFlZFBVzAY/edit) for the architecture of the BSG ZynqParrot shell and how it is integrated with BlackParrot.

## Repository Overview

- **cosim/** contains a set of cosimulation examples of increasing complexity. These examples can be
  run on various simulators as well as Zynq-based FPGAs, which is ideal for prototyping accelerators.
- **software/** contains software infrastructure for generating tests used in cosimulation
  examples. For example, RISC-V compilers and programs for the BlackParrot RISC-V processor.
- **docker/** contains files needed for a Docker-based simulation environment

For most users, the following makefile targets will be the most useful:

    make prep_lite;     # minimal set of simulation preparation
    make prep;          # standard preparation
    make prep_bsg;      # additional preparation for BSG users

There are also common Makefile targets to maintain the repository:

    make checkout;       # checkout submodules. Should be done before building tools
    make help;           # prints information about documented targets
    make bleach_all;     # wipes the whole repo clean. Use with caution

And some lesser tested, maintenance operations

    make clean;          # cleans up submodule working directory
    make tidy;           # unpatches submodules
    make bleach;         # deinitializes submodules

## Getting Started

See the [cosim](https://github.com/black-parrot-hdk/zynq-parrot/tree/master/cosim) directory for a list of cosimulation examples.

See the [software](https://github.com/black-parrot-hdk/zynq-parrot/tree/master/software) directory to set up a development environment for ZynqParrot. This is intended for developers and not needed to run the examples themselves.

# Suggested projects for contributors:

- We would like to support OpenOCD to our Zynq Shell. 
    - One route:
        - We could use an open-source standin for the Xilinx AXI-to-JTAG debug bridge
        - We could then OpenOCD over AXI on Zynq: https://review.openocd.org/c/openocd/+/6594
    - Another route (probably better):
        - Use https://github.com/chipsalliance/rocket-chip/blob/master/src/main/resources/csrc/remote\_bitbang.cc
        - Rewrite remote\_bitbang\_t::execute\_command() to just use memory mapped addresses for Zynq.
        - Hookup the corresponding memory mapped signals to zynq.
  

</details>
