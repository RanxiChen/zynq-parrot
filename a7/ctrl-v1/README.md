# FASE 控制器 ctrl-v1

单核发布版。微码控制器与 FSM 控制器各支持相同的 16 个操作码，并共用 [INTERFACE.md](INTERFACE.md) 的端口和帧定义。

| 内容 | 位置 |
|---|---|
| FSM Verilog | `rtl/NulCPUCtrlMP.v` |
| 微码 Verilog | `rtl/NulCPUCtrlMPMicrocode.v` |
| 控制 ROM | `src/main/resources/fase_ctrl_microcode.hex` |
| 可重生成的 Chisel 源码 | `src/main/scala/nulctrl/` |
| 逐文件校验和 | `SHA256SUMS` |

使用 Verilog 时只实例化其中一版。微码模块通过 `$readmemh` 读取 256 × 39 位控制 ROM。应从本包根目录启动仿真，或在工程的内存初始化设置中解析 `src/main/resources/fase_ctrl_microcode.hex`。运行中的软复位不重载 ROM。

## 从 Chisel 重新生成

在本包根目录，用 JDK 17、Scala 2.13.10、Chisel 3.6.1 与 sbt 1.3.13 运行以下命令。Scala 和 Chisel 版本由 `build.sbt` 固定。若上层 Chisel 工程指定独立的 ROM 位置，可通过 JVM 属性 `-Dfase.ctrl.rom=/absolute/path/to/fase_ctrl_microcode.hex` 指定，否则从工作目录下的 `src/main/resources` 查找。

```sh
sbt 'runMain nulctrl.Emit fsm generated/fsm' 'runMain nulctrl.Emit microcode generated/microcode'
python3 tools/export-rtl.py
sha256sum -c SHA256SUMS
```

## 来源

BOOM `bac4e496a8da9c3f85b2b179440fbb1784e39bc1` 中 `src/main/scala/v3/common/{FasePorts,NulCtrlMP,NulCtrlMPMicrocode}.scala` 及控制 ROM。将 BOOM 链接包装从 FSM 文件移出，给微码 ROM 路径增加可移植的默认位置和可覆盖参数，清理源码行尾空格。控制逻辑、帧格式、操作码和 ROM 内容均沿用该提交。原许可证随包附带。
