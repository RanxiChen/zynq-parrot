#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
out=$(realpath -m "$1")
mkdir -p "$out"
verilator --binary --timing --assert -j 2 -Wno-fatal --top-module a7_board_test --Mdir "$out" \
    a7/board/a7_ddr_gate.sv a7/board/a7_pcie_mailbox.sv \
    a7/reuse/fase_stage1_bar.v a7/reuse/fase_stage1_reset.v a7/reuse/fase_byte_fifo.v \
    a7/sim/board-test.sv
exec "$out/Va7_board_test"
