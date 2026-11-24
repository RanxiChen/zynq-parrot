# Reused board and UART sources

The unchanged ctrl-v1 RTL and ROM are read from a separate checkout of
e800ccfee757300f903a0def5abd435dc9174804. The A7 source tree does not contain
ported copies of the controller.

The files in this directory match the following paths at the Cheshire KCU105
handoff commit b2c7b2c8b48ae4ae164a0239f9ac97a8f8b1b23c.

| Files | Original directory |
| --- | --- |
| cheshire_fase_uart.sv, uart_primitives.v, fase_byte_fifo.v, fase_stage1_bar.v, fase_stage1_reset.v | hw/fase/ |
| create_kcu105_ddr.tcl, create_kcu105_pcie.tcl | target/xilinx/scripts/ |
| fase_uart.xdc, fase_pcie.xdc | target/xilinx/constraints/ |
| fase_pcie_clocks.v | target/xilinx/src/ |

The A7 KCU105 pin subset in a7/board/kcu105.xdc is derived from
target/xilinx/constraints/kcu105.xdc. The pcie-reset.c tool and
validate-board.py in a7/handoff/ are reused and adapted, respectively, from
the same commit under handoff/.
