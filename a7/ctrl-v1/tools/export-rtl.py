#!/usr/bin/env python3
"""Materialize portable copies of the standalone FPGA Verilog."""
import re
from pathlib import Path

root = Path(__file__).resolve().parent.parent
rtl_directory = root / "rtl"
rtl_directory.mkdir(exist_ok=True)
rom = "src/main/resources/fase_ctrl_microcode.hex"
for variant, module in (("fsm", "NulCPUCtrlMP"), ("microcode", "NulCPUCtrlMPMicrocode")):
    source = root / "generated" / variant / f"{module}.v"
    portable, edits = re.subn(
        r'\$readmemh\("[^"]+/fase_ctrl_microcode\.hex",',
        lambda _: f'$readmemh("{rom}",',
        source.read_text(),
    )
    assert edits == int(variant == "microcode")
    if edits:
        assert portable.index("$readmemh") > portable.index("`endif // SYNTHESIS")
    (rtl_directory / source.name).write_text(portable)
