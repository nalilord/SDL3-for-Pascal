#!/usr/bin/env bash
# Compile-only probes for Delphi targets installed on the Windows side of WSL.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
studio="${BDS_STUDIO_ROOT:-/mnt/c/Program Files (x86)/Embarcadero/Studio}/${BDS_VERSION:-37.0}"
units="$(wslpath -w "$root/units")"
failures=0
if (( $# == 0 )); then
  set -- win32 win64 linux64 osxarm64 osx64 android64 iosdevice64 iossimarm64
fi
cd "$root/tests"
for target in "$@"; do
  target=${target,,}
  case "$target" in
    win32) compiler=dcc32 ;;
    win64) compiler=dcc64 ;;
    android64) compiler=dccaarm64 ;;
    iosdevice64) compiler=dcciosarm64 ;;
    linux64|osxarm64|osx64|iossimarm64) compiler="dcc$target" ;;
    *) echo "Unknown Delphi target $target" >&2; exit 2 ;;
  esac
  rtl="$studio/lib/$target/release"
  dcc="$studio/bin/$compiler.exe"
  if [[ ! -x "$dcc" || ! -d "$rtl" ]]; then
    echo "Missing compiler or release RTL for $target under $studio" >&2
    failures=1
    continue
  fi
  output="$root/.build/probes/$target"
  mkdir -p "$output"
  out="$(wslpath -w "$output")"
  for unit in ctypesprobe importsprobe optionalunitsprobe; do
    if "$dcc" --no-config -Q -B "-U$units;$(wslpath -w "$rtl")" "-I$units" \
      "-NSSystem;Winapi;Posix;Macapi;iOSapi;Androidapi" "-N0$out" "-NU$out" "-E$out" \
      "$unit.pas" </dev/null >"$output/$unit.log" 2>&1; then
      echo "PASS: $target $unit"
    else
      echo "FAIL: $target $unit (see $output/$unit.log)" >&2
      grep -m 5 -Ei 'error:|fatal:' "$output/$unit.log" >&2 || head -n 5 "$output/$unit.log" >&2
      failures=1
    fi
  done
done
exit "$failures"
