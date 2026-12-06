# BlackParrot on KCU105（本分支说明）

本分支 `kcu105-blackparrot` 是在上游 [ZynqParrot](https://github.com/black-parrot-hdk/zynq-parrot) 基础上，把单核 BlackParrot 移植到 Xilinx **KCU105**（xcku040）开发板的版本。上游原有内容保留不变，原 README 见下文。

## 这个分支做了什么

- 基于上游提交 `88e2198`，新增改动全部位于 `a7/` 目录（`a7` 为开发时的目录代号），未修改上游原有文件。
- BlackParrot 核心沿用上游 `bp_axi_top → bp_processor → bp_unicore` 单核结构，运行在 50 MHz，外接板载 DDR4。
- 板级外壳：DDR4、时钟与复位、PCIe（BAR 方式访问）、UART、KCU105 引脚约束和 Vivado 构建脚本。
- 核心内接入了 FASE 运行控制接口。为此修改了两个子模块，改动已放在作者的 fork 中：
  - `import/black-parrot` → [RanxiChen/black-parrot](https://github.com/RanxiChen/black-parrot) 分支 `kcu105-blackparrot`
  - `import/black-parrot-subsystems` → [RanxiChen/black-parrot-subsystems](https://github.com/RanxiChen/black-parrot-subsystems) 分支 `kcu105-blackparrot`

## 目录

| 目录 | 内容 |
|---|---|
| `a7/rtl/` | BlackParrot 子系统、启动与运行控制 |
| `a7/board/` | KCU105 顶层、DDR/PCIe 封装、引脚约束、Vivado 构建脚本 |
| `a7/reuse/` | 从 KCU105 板级工程复用的 PCIe/DDR/UART 源文件，来源见 `a7/reuse/README.md` |
| `a7/sim/` | 仿真测试台 |
| `a7/handoff/` | 上板交付与验证脚本 |

## 获取代码

```bash
git clone -b kcu105-blackparrot https://github.com/RanxiChen/zynq-parrot.git
cd zynq-parrot
git submodule update --init --recursive
```

## 当前状态与已知限制

- 本分支对应的硬件镜像已在 KCU105 实板上完成回归测试。
- 程序数据通过 PCIe BAR 传输，整页 DMA 未启用。
- 构建依赖 FASE 控制器 RTL 与微码 ROM，脚本从同级目录 `../ctrl-v1` 读取，该部分**尚未公开**，因此本仓库暂不能独立构建出比特流。
- 主机端软件尚未公开。
- `a7/board/build.sh`、`a7/handoff/`、`a7/sim/` 中的部分脚本包含开发机上的绝对路径（Vivado 安装位置等），使用前需按本地环境修改。

以上限制将在后续版本中整理。

---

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
  
