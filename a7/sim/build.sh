#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
profile=$1
out=$(realpath -m "${2:-../build/$profile}")
mkdir -p "$out"

# In Verilator 5.028 the deferred immediate check can observe stale combinational
# results. Recheck at the active clock edge in the simulation copy only.
source_args=()
if [[ "${A7_FPGA_MODELS:-0}" == 1 ]]; then
    source_args+=(--fpga)
fi
python3 a7/sources.py "${source_args[@]}" > "$out/sources.f"
ptr=import/black-parrot/external/basejump_stl/bsg_misc/bsg_circular_ptr.sv
python3 - "$ptr" "$out" <<'PY'
from pathlib import Path
import sys

original = Path(sys.argv[1])
directory = Path(sys.argv[2])
text = original.read_text()
before = 'always_comb\n            begin\n              assert final('
assert text.count(before) == 1
copy = directory / original.name
copy.write_text(text.replace(before, 'always @(posedge clk)\n            begin\n              assert (', 1))
manifest = directory / 'sources.f'
files = []
for line in manifest.read_text().splitlines():
    if line.startswith('+incdir+'):
        files.append('+incdir+' + str(Path(line[8:]).resolve()))
    else:
        files.append(str((copy if line == str(original) else Path(line)).resolve()))
manifest.write_text('\n'.join(files) + '\n')
PY
rtl_args=()
case "$profile" in
  p1) top=a7_subsystem; test=p1.cpp ;;
  fsm|microcode|fsm-fast|microcode-fast)
    top=a7_run
    test=uart.cpp
    [[ "$profile" == fsm* ]] && rtl_args+=(-Gfsm_p=1)
    uart=a7/reuse/uart_primitives.v
    if [[ "$profile" == *-fast ]]; then
      # Preserve serial pin transitions, sampling and both hardware FIFO stages.
      # Only the two divider reload values change in the simulation copy.
      python3 - "$uart" "$out/uart_primitives_fast.v" <<'UART'
from pathlib import Path
import sys

source = Path(sys.argv[1]).read_text()
assert source.count("cntReg <= 20'h6c") == 2
assert source.count("cntReg <= 20'ha2") == 1
source = source.replace("cntReg <= 20'h6c", "cntReg <= 20'h0b")
source = source.replace("cntReg <= 20'ha2", "cntReg <= 20'h11")
Path(sys.argv[2]).write_text(source)
UART
      uart="$out/uart_primitives_fast.v"
    fi
    realpath "$uart" a7/reuse/cheshire_fase_uart.sv \
      a7/ctrl-v1/rtl/NulCPUCtrlMP.v a7/ctrl-v1/rtl/NulCPUCtrlMPMicrocode.v \
      a7/rtl/a7_fase_system.sv a7/rtl/a7_run.sv >> "$out/sources.f"
    ;;
  bar)
    top=a7_run
    test=bar.cpp
    rtl_args+=(+define+A7_SIM_BAR)
    realpath a7/ctrl-v1/rtl/NulCPUCtrlMP.v a7/ctrl-v1/rtl/NulCPUCtrlMPMicrocode.v \
      a7/board/a7_pcie_mailbox.sv a7/reuse/fase_byte_fifo.v \
      a7/reuse/fase_stage1_bar.v a7/reuse/fase_stage1_reset.v \
      a7/rtl/a7_fase_system.sv a7/rtl/a7_run.sv >> "$out/sources.f"
    ;;
  *) echo "unknown profile $profile" >&2; exit 2 ;;
esac
exec verilator --cc --exe --build -j 4 -O3 -MAKEFLAGS "OPT_FAST=-O3" --assert -Wno-fatal +define+BP_FASE \
  --top-module "$top" --Mdir "$out" -f "$out/sources.f" "${rtl_args[@]}" \
  -CFLAGS '-std=c++20' "$PWD/a7/sim/$test"
