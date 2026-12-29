#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-linux}"
BUILD_ROOT="$ROOT/.build/compile"

CORE_UNITS=(
  units/SDL3.pas
  units/SDL3_image.pas
  units/SDL3_mixer.pas
  units/SDL3_ttf.pas
  units/SDL3_textengine.pas
  units/SDL3_gfx.pas
)

PROGRAMS=(
  tests/runtimesmoke.pas
  tests/testver.pas
  tests/testcpuinfo.pas
  tests/testaudiomacros.pas
  tests/testsdl3imageunit.pas
  examples/primitives.pas
)

usage() {
  printf 'Usage: %s [linux|Win32|Win64]\n' "$0" >&2
}

compile_linux() {
  local unit_dir="$BUILD_ROOT/linux/units"
  local bin_dir="$BUILD_ROOT/linux/bin"

  mkdir -p "$unit_dir" "$bin_dir"

  for source in "${CORE_UNITS[@]}" "${PROGRAMS[@]}"; do
    printf 'FPC compile: %s\n' "$source"
    fpc -B -Mdelphi -Cn -vw -Fuunits -FU"$unit_dir" -FE"$bin_dir" "$source" >/dev/null
  done

  printf 'FPC link: tests/testver.pas\n'
  "$ROOT/build-fpc.sh" tests/testver.pas >/dev/null
}

compile_delphi() {
  local platform="$1"

  for source in "${CORE_UNITS[@]}" "${PROGRAMS[@]}"; do
    printf 'Delphi %s compile: %s\n' "$platform" "$source"
    "$ROOT/build.sh" "$source" "$platform" >/dev/null
  done
}

cd "$ROOT"
case "$TARGET" in
  linux|Linux|fpc|FPC)
    compile_linux
    ;;
  Win32|win32)
    compile_delphi Win32
    ;;
  Win64|win64)
    compile_delphi Win64
    ;;
  *)
    usage
    exit 1
    ;;
esac

printf 'Compile check passed for %s\n' "$TARGET"
