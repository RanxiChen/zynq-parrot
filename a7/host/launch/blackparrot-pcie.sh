#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
zfase=${ZFASE:-"$root/build/zfase"}
exec "$zfase" --pcie "${ZFASE_BAR:-/sys/bus/pci/devices/0000:02:00.0/resource0}" \
    "${ZFASE_H2C:-/dev/xdma0_h2c_0}" "${ZFASE_C2H:-/dev/xdma0_c2h_0}" --no-dma-pages "$@"
