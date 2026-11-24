from pathlib import Path
import sys

bp = Path('import/black-parrot')
sub = Path('import/black-parrot-subsystems')
core_f = bp / 'bp_top/flist.vcs'
zconfig = 'cosim/black-parrot-example/v/bp_common_pkg.sv'
lines = []
for raw in core_f.read_text().splitlines():
    line = raw.strip().replace('$BP_DIR', str(bp))
    if not line or line.startswith('#'):
        continue
    if line.endswith('/bp_common_pkg.sv'):
        line = zconfig
    lines.append(line)
extra = [
    bp / 'bp_be/src/v/bp_be_fase.sv',
    bp / 'external/basejump_stl/bsg_cache/bsg_cache_to_axi_ordering.sv',
    bp / 'external/basejump_stl/bsg_cache/bsg_cache_to_axi_tx.sv',
    bp / 'external/basejump_stl/bsg_cache/bsg_cache_to_axi_rx.sv',
    bp / 'external/basejump_stl/bsg_cache/bsg_cache_to_axi.sv',
    sub / 'axi/v/bsg_axil_fifo_client.sv',
    sub / 'axi/v/bsg_axil_fifo_master.sv',
    sub / 'blackparrot/v/bp_axil_client.sv',
    sub / 'blackparrot/v/bp_axil_master.sv',
    sub / 'blackparrot/v/bp_axi_top.sv',
    'a7/rtl/a7_boot.sv',
    'a7/rtl/a7_subsystem.sv',
]
lines = list(dict.fromkeys(lines + list(map(str, extra))))
if sys.argv[1:] == ['--fpga']:
    stl = bp / 'external/basejump_stl'
    hard = stl / 'hard/ultrascale_plus'
    # The upstream ZynqParrot Vivado build selects by matching file basename.
    replacements = {
        source.name: str(source) for source in hard.glob('bsg_*/*.sv')
    }
    replacements['bsg_popcount.sv'] = 'a7/rtl/bsg_popcount_ultrascale.sv'
    generic_bit_mask = str(stl / 'bsg_mem/bsg_mem_1rw_sync_mask_write_bit_synth.sv')
    lines = [
        replacements.get(Path(line).name, line) if line.startswith(str(stl)) else line
        for line in lines if line != generic_bit_mask
    ]
    lines.append(str(stl / 'bsg_mem/bsg_mem_1rw_sync_mask_write_bit_from_1r1w.sv'))
elif sys.argv[1:]:
    raise SystemExit('usage: sources.py [--fpga]')
for line in lines:
    source = line[len('+incdir+'):] if line.startswith('+incdir+') else line
    if not Path(source).exists():
        raise FileNotFoundError(line)
print('\n'.join(lines))
