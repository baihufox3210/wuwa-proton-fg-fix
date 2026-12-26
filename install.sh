#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")" && pwd)
source_proton=${1:-"$HOME/.steam/root/compatibilitytools.d/DW-Proton Latest"}
destination=${2:-"$HOME/.steam/root/compatibilitytools.d/DW-Proton-FG-Package"}
if [[ ! -f "$source_proton/proton" || ! -f "$source_proton/compatibilitytool.vdf" || ! -d "$source_proton/files/lib/wine/nvapi/x86_64-windows" ]]; then
  echo "Compatible Proton not found: $source_proton" >&2; exit 1
fi
if [[ -e "$destination" || -L "$destination" ]]; then
  echo "Destination exists; refusing to overwrite: $destination" >&2; exit 1
fi
mkdir -p -- "$(dirname -- "$destination")"
cp -a --reflink=auto -- "$source_proton" "$destination"
install -m 755 "$root/payload/nvapi64.dll" "$destination/files/lib/wine/nvapi/x86_64-windows/nvapi64.dll"
install -m 755 "$root/payload/nvcuda.dll" "$destination/files/lib/wine/x86_64-windows/nvcuda.dll"
python3 - "$destination/compatibilitytool.vdf" <<'PY'
import sys
p = sys.argv[1]
with open(p, encoding='utf-8') as f: s = f.read()
if 'DW-Proton Latest' not in s:
    raise SystemExit('DW-Proton Latest identifier not found; use the tested DW-Proton build.')
with open(p, 'w', encoding='utf-8') as f: f.write(s.replace('DW-Proton Latest', 'DW-Proton-FG-Package'))
PY
echo "Installed: $destination"
echo 'Restart Steam and select DW-Proton-FG-Package.'
