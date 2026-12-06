# ctrl-v1 接口说明

微码版 `NulCPUCtrlMPMicrocode` 和 FSM 版 `NulCPUCtrlMP` 共用下列接口，均由 BOOM `bac4e496` 导出。两版各接一个 RV64 hart，控制器没有 BOOM 模块依赖。对于其他核，适配器须提供可安全停驻的整数寄存器直访和 M 态注入，并满足控制流、CSR 和内存操作的语义。固定配置使用 Sv39、PMP 和硬浮点初始化。

## 处理器侧

下表的方向以控制器为参照。Verilog 中的信号名在表内名称前加 `io_cpu_0_`。所有握手均在 `clock` 上升沿采样。

| 接口组 | 信号 | 方向 | 位宽 | 含义与握手 |
|---|---|---|---:|---|
| 执行控制 | `inited` | 输入 | 1 | 核启动且首次停稳后拉高。控制器等待此信号，然后通过寄存器与注入接口配置 PMP 和 FP 状态。BOOM 在启动标记退休且完成排空后置位，保持到复位。 |
| 执行控制 | `priv` | 输入 | 2 | 当前架构特权级，U 为 0，S 为 1，M 为 3。控制器记录前一拍，从 U 离开且控制器处于运行态时置一位待取事件并请求停取指。 |
| 执行控制 | `ext_itr` | 输出 | 1 | HALT 发出请求脉冲。BOOM 在非 M 态锁存请求，转入 M 态后清除。HALT 的 ACK 确认控制器接收请求，适配器仍须等核心排空才允许后两组接口完成操作。 |
| 执行控制 | `stop_fetch` | 输出 | 1 | 在 HALT、事件停驻，以及检测到 U 态退出的当拍拉高。适配器应阻止正常指令继续进入后端，并允许已有操作排空。 |
| 寄存器访问 | `regacc_rd`、`regacc_wt` | 输出 | 各 1 | 一次读或写请求，互斥。控制器在 `regacc_busy=1` 期间维持请求和对应参数。 |
| 寄存器访问 | `regacc_idx` | 输出 | 5 | 整数逻辑寄存器号 x0–x31。重命名核应读写已提交映射，并保持 x0 语义。 |
| 寄存器访问 | `regacc_wdata`、`regacc_rdata` | 输出、输入 | 各 64 | 写数据在请求期间有效。读结果在该读请求的完成沿有效。 |
| 寄存器访问 | `regacc_busy` | 输入 | 1 | 请求有效且该信号为 0 的上升沿表示该次读写完成。保持请求期间，同一写操作只能提交一次。BOOM 在 `sReply` 给出完成，读请求此前经过 `sRead`，写在停驻时提交。 |
| 指令注入 | `inst64`、`inst64_raw` | 输出 | 1、32 | 有效位和完整 32 位 RISC-V 指令。名字中的 64 指 RV64。控制器持续给出该指令直到 `inst64_ready=1`。 |
| 指令注入 | `inst64_ready` | 输入 | 1 | 与 `inst64` 同高的上升沿接受一次注入。BOOM 仅在停驻并且取指端注入口可接收、无直访请求、未处于 Debug 时接受。它随后进入执行阶段并撤下 ready。 |
| 指令注入 | `inst64_flush` | 输出 | 1 | 控制器发出等待执行结束的标志。对于普通注入，只有在下一次读写可安全进行、结果及副作用已经就绪时才允许 `inst64_busy=0`。 |
| 指令注入 | `inst64_busy` | 输入 | 1 | 注入通路尚不能结束等待时置 1。BOOM 从离开 `sPark` 到再次停稳一直置 1，涵盖退休、排空和清空前端。注入异常停在 `sFault`，不会产生成功完成。 |
| 指令注入 | `inst64_nowait` | 输出 | 1 | 两版在 REDIR 的 `mret` 注入处置 1，并在接受时将控制器切换到运行态。随后的 REDIR 尾步骤绕过普通的 busy 等待。 |

BOOM 的核侧逻辑消费 `inst64`、`inst64_raw` 并自行跟踪执行，未消费 `inst64_flush` 或 `inst64_nowait`。裸控制器保留这两个输出。BOOM 通过识别 `mret` 指令，等待它退休和排空后，从捕获的重定向 PC 恢复正常取指。REDIR 的 ACK 因此早于某些核侧恢复动作完成。其他核需核对这种交接方式以及注入异常时的超时或复位路径。

`NEXT` 消费一位待取事件。事件来自运行态下的 U 态退出，控制器通过注入读取 `mcause`、`mepc` 和 `mtval`。事件参数取 `mtval` 低 48 位，Host 单独用 REGRD 读取 a7。直接用 INST 发送 `mret` 不会执行 REDIR 对控制器运行状态的更新。

## 链路侧

| 信号 | 方向 | 位宽 | 功能 |
|---|---|---:|---|
| `io_rx_bits`、`io_rx_valid` | 输入 | 8、1 | 适配器送来的请求字节及有效位。 |
| `io_rx_ready` | 输出 | 1 | 控制器当前可接收一个请求字节。 |
| `io_tx_bits`、`io_tx_valid` | 输出 | 8、1 | 控制器送出的回包字节及有效位。 |
| `io_tx_ready` | 输入 | 1 | 适配器当前可接收一个回复字节。 |
| `io_dbg_sta` | 输出 | 8 | bit 7 为控制器初始化标志，bit 6 为非法操作码错误，bits 5:0 为错误码。FSM 初始化结束后还可能处于短暂等待态，继续以 `rx_ready` 为准。 |

每拍在 `valid && ready` 时传一个字节。发送端在背压期间应保持 `valid` 和当前字节，直到握手。帧边界由低 5 位 OP 的固定长度和状态机识别。Host 逐个提交命令并读完整回复。ACK 是原首字节，数值字段均为小端。PGRD、PGWT 的首字节高 3 位是页内 512 B 段号 `OFF`。其余命令首字节的高位应填 0。所有请求里的 ID 字节填 0，当前单核实现不根据 ID 选核。保留高字段宽度是为了沿用现有帧。

| OP | 命令 | 首字节之后的请求字段 | 请求总字节 | ACK 后的回复字段 | 回复总字节 |
|---:|---|---|---:|---|---:|
| 0 | NEXT | — | 1 | ID8、CAUSE8、PC48、ARG48 | 15 |
| 1 | HALT | ID8 | 2 | — | 1 |
| 3 | MMU | ID8、ASID16、PPN40 | 9 | — | 1 |
| 4 | REDIR | ID8、PC48 | 8 | — | 1 |
| 5 | FTLB | ID8 | 2 | — | 1 |
| 7 | SYNCI | ID8 | 2 | — | 1 |
| 8 | REGRD | ID8、REG16 | 4 | DATA64 | 9 |
| 9 | REGWT | ID8、REG16、DATA64 | 12 | — | 1 |
| 10 | MEMRD | ID8、PA48 | 8 | DATA64 | 9 |
| 11 | MEMWT | ID8、PA48、DATA64 | 16 | — | 1 |
| 12 | PGRD | ID8、PPN40 | 7 | DATA 512 B | 513 |
| 14 | PGWT | ID8、PPN40、DATA 512 B | 519 | — | 1 |
| 16 | CLK | — | 1 | 总时钟周期计数 64 位 | 9 |
| 17 | UCLK | ID8 | 2 | `priv==0` 的时钟周期计数 64 位 | 9 |
| 20 | PGZERO | ID8、PPN40 | 7 | — | 1 |
| 30 | INST | ID8、INST32 | 6 | — | 1 |

- NEXT 的事件核号为 0。已 HALT 且无待取事件时，ID 回 `0xff`，Host 应忽略其余事件字段。运行期间若无事件，NEXT 可一直等待。
- REG16 只消费低 5 位，只访问整数寄存器。MEMRD、MEMWT 用注入的 LD、SD 操作，以 8 B 对齐的物理地址使用。MMU 写 Sv39 的 `satp`。页段地址为 `(PPN << 12) | (OFF << 9)`，PGZERO 从页首写零 4 KiB。
- 主程序运行期间使用 NEXT、HALT 和计数命令。寄存器、内存、地址空间和一般注入操作需要核心停驻。控制器的硬件状态机未对每个命令单独做停驻前置检查。
- 未定义操作码进入错误态，无 ACK。恢复时复位控制器及其链接队列，并从完整新帧开始。解析器没有帧中途重新同步的机制。FSM 的 PGRD 可在数据全部就绪前发 ACK。适配器须以完整 513 B 回复作为事务边界。

### BOOM 两种适配器的连接

- UART 在控制器前接 512 字节请求 FIFO、后接 64 字节回复 FIFO。串行 `Rx.channel` 进请求 FIFO，回复 FIFO 驱动 `Tx.channel`。在 BOOM 使用 50 MHz 和 460800 baud。RX 同步外部引脚后采样起始位与 8 个低位先行数据位。TX 发一个起始位、八个数据位和两个停止位，无奇偶校验。串口引脚无反压信号，Host 应按请求回复事务节奏发送。
- PCIe 的 BAR AXI4-Lite 事务经 AXI 时钟转换器进入 CPU 域的 `fase_stage1_bar`。BAR 的请求字节 FIFO 通过 `req_{bits,valid,ready}` 喂入同一路请求 FIFO，`resp_{bits,valid,ready}` 从同一路回复 FIFO 回到 BAR 的回复字节 FIFO。BAR 和裸控制器之间只交换字节，PCIe 的整页 XDMA 另经 SoC 一致性入口。
- 双链路包装使用 `use_uart` 选择两组握手，只有所选链路能收发。BOOM 板级仅在 FASE 复位过程中切换。其他字节流适配器在同一接口上实现各自的缓冲和跨时钟传递。

## 时钟和复位

- 裸模块使用单个上升沿 `clock` 与同步高有效 `reset`。CPU 侧握手和 RX/TX 字节流均须与此时钟同步。外部异步源应在适配器内完成 CDC。BOOM 的 UART RX 使用两级同步，PCIe BAR 使用 AXI CDC，BAR 的字节握手已在 50 MHz CPU 域。
- 控制器复位时清除协议状态、待取事件和计数器，随后等待核心 `inited`。微码 ROM 在仿真启动或 FPGA 初始化时装入，控制器复位不重载 ROM。微码页缓存的数据存储没有逐字复位，正常命令在回读前先写入对应有效数据。
- BOOM 的软复位先隔离相关 AXI 通路，再复位 SoC 侧核心、控制器及包装 FIFO，同时清空 BAR 字节队列。BAR 和 XDMA 保持板级静态复位域。链路恢复须等控制器初始化并以各自的握手或就绪状态接收新帧。

## 源码依据与接入待核实项

- 发布包的 `src/main/scala/nulctrl/FasePorts.scala`、`NulCtrlMP.scala`、`NulCtrlMPMicrocode.scala` 和同目录生成的两份 `rtl/*.v` 可核对端口及行为。
- BOOM 核侧时序依据 `bac4e496:src/main/scala/v3/exu/core.scala` 中 `if (p(BoomFaseKey))` 的状态机，以及 `common/tile.scala` 的连线。本版链接包装在 A1 BOOM 工作树的 `common/NulCtrlMPWithLink.scala`，PCIe 与复位依据 FPGA `acf5d776:board/kcu105/{fase_stage1_bar.v,fase_stage1_reset.v,fase-pcie.tcl,fase-stage1.tcl}`。
- CVA6 和 Breeze 需分别核实首次停驻 `inited`、U 态退出和 HALT 的 M 态接管、整数寄存器完成沿、注入的退休和访存有序、`mret` 恢复、PMP/FP/CSR 初始化假设，以及复位、CDC 和注入异常的处理。JTAG 的时钟传递和字节缓冲由后续适配任务核实。
