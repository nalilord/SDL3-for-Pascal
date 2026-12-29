#!/usr/bin/env bash
# Compare actual Delphi Mach-O references and ELF imports with the matching release binaries.
set -euo pipefail
export LC_ALL=C

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
probes="${PROBE_ROOT:-$root/.build/probes}"
nm="${LLVM_NM:-llvm-nm}"
if [[ $# != 3 || ( "$1" != apple && "$1" != android ) ]]; then
  echo 'Usage: bash tests/target-imports.sh apple SDL3.xcframework SDL3_ttf.xcframework' >&2
  echo '       bash tests/target-imports.sh android arm64/libSDL3.so arm64/libSDL3_ttf.so' >&2
  exit 2
fi
command -v "$nm" >/dev/null || { echo "Missing llvm-nm. Set LLVM_NM." >&2; exit 1; }

check_imports() {
  local lib="$1" obj="$dir/$1.o" binary="$2"
  local imports="$dir/$lib.imports" exports="$dir/$lib.exports" missing="$dir/$lib.missing"
  local file
  local -a arch=() dynamic=()
  if [[ "$platform" == android64 ]]; then
    dynamic=(-D)
    for file in "$obj" "$binary"; do
      if [[ ! -s "$file" || "$(od -An -tx1 -N6 "$file" | tr -d ' \n')" != 7f454c460201 ||
            "$(od -An -tx1 -j18 -N2 "$file" | tr -d ' \n')" != b700 ]]; then
        echo "Expected an AArch64 ELF file at $file" >&2
        exit 1
      fi
    done
  else
    arch=(-arch "$cpu")
    binary="$2/$slice/$lib.framework/$lib"
  fi
  [[ -s "$obj" ]] || { echo "Missing $obj. Run tests/compile-targets.sh first." >&2; exit 1; }
  [[ -s "$binary" ]] || { echo "Missing library $binary" >&2; exit 1; }
  # Keep the entire name, including any leading underscores. Delphi can
  # compile a unit whose external declarations cannot link on Apple.
  "$nm" "${arch[@]}" -u "$obj" | awk '$NF ~ /^_*(SDL_|TTF_)/ {print $NF}' | sort -u > "$imports"
  "$nm" "${arch[@]}" "${dynamic[@]}" -gU "$binary" |
    awk '$NF ~ /^_?(SDL_|TTF_)/ {sub(/@.*/, "", $NF); print $NF}' | sort -u > "$exports"
  if [[ ! -s "$imports" || ! -s "$exports" ]]; then
    echo "Missing imports or exports for $platform $lib" >&2
    exit 1
  fi
  comm -23 "$imports" "$exports" > "$missing"
  if [[ -s "$missing" ]]; then
    echo "FAIL: $platform $lib has $(wc -l < "$missing") unresolved symbols, including" >&2
    head -5 "$missing" >&2
    errors=1
  else
    echo "PASS: $platform $lib matched $(wc -l < "$imports") imports"
  fi
}

errors=0
if [[ "$1" == android ]]; then
  platform=android64
  dir="$probes/$platform"
  check_imports SDL3 "$2"
  check_imports SDL3_ttf "$3"
  exit "$errors"
fi
for platform in osxarm64 osx64 iosdevice64 iossimarm64; do
  dir="$probes/$platform"
  case "$platform" in
    osxarm64) cpu=arm64; slice=macos-arm64_x86_64 ;;
    osx64) cpu=x86_64; slice=macos-arm64_x86_64 ;;
    iosdevice64) cpu=arm64; slice=ios-arm64 ;;
    iossimarm64) cpu=arm64; slice=ios-arm64_x86_64-simulator ;;
  esac
  check_imports SDL3 "$2"
  check_imports SDL3_ttf "$3"
done
exit "$errors"
