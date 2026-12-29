#!/usr/bin/env bash
# Read-only chip fingerprint for a directory of JLab firmware files.
# Usage: ./scan.sh /path/to/firmware-dir
# Looks only at cleartext strings in firmware you supply; writes to nothing.
# (No `set -e`: grep returning "no match" is normal here and must not abort the scan.)
set -u

dir="${1:-.}"
[ -d "$dir" ] || { echo "usage: $0 <dir-of-firmware>"; exit 1; }

shopt -s nullglob
scan_one() {
  local label="$1"; shift
  local files=("$@")
  # Real chip markers. JieLi die (AC###N) + platform (BRxx); other vendors by name/family.
  # Note: 'BR22'/'JL-BR22' is a library tag in every JieLi image, not a chip -> excluded.
  local hits sdk
  hits=$(strings -n 3 "${files[@]}" 2>/dev/null \
    | grep -aoiE 'AC[0-9]{3,4}[A-Z]?|BR[0-9]{2}|RTL[0-9]{4}|Realtek|AB[0-9]{4}|Airoha|BES[0-9]{4}|nRF[0-9]{4}|Nordic' \
    | grep -aviE '^BR22$' \
    | tr 'a-z' 'A-Z' | sort | uniq -c | sort -rn | head -6)
  sdk=$(strings -n 4 "${files[@]}" 2>/dev/null \
    | grep -aoiE 'JLBTSDK|SDKJUMP|BR[0-9]{2}_(BLE|EDR)_UPDATE' | sort -u | tr '\n' ' ')
  printf '### %s\n' "$label"
  [ -n "$hits" ] && echo "$hits" | sed 's/^/    /' || echo "    (no chip marker in cleartext)"
  [ -n "$sdk" ] && echo "    sdk/partitions: $sdk"
  echo
}

# One group per immediate subdirectory, else the directory itself.
subdirs=("$dir"/*/)
if [ "${#subdirs[@]}" -gt 0 ]; then
  for d in "${subdirs[@]}"; do
    mapfile -t f < <(find "$d" -maxdepth 2 -type f \
      \( -iname '*.ufw' -o -iname '*.bin' -o -iname '*.bfu' -o -iname '*.dfu' -o -iname '*.img' \) 2>/dev/null)
    [ "${#f[@]}" -eq 0 ] && continue
    scan_one "$(basename "$d")" "${f[@]}"
  done
else
  mapfile -t f < <(find "$dir" -maxdepth 1 -type f 2>/dev/null)
  scan_one "$(basename "$dir")" "${f[@]}"
fi
