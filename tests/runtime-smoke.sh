#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-linux}"

usage() {
  printf 'Usage: %s [linux|linux-delphi|Win32|Win64]\n' "$0" >&2
}

run_linux() {
  "$ROOT/build-fpc.sh" tests/runtimesmoke.pas >/dev/null
  "$ROOT/bin/linux/runtimesmoke"
}

run_windows() {
  local platform="$1"

  "$ROOT/build.sh" tests/runtimesmoke.pas "$platform" >/dev/null
  "$ROOT/bin/$platform/runtimesmoke.exe"
}

case "$TARGET" in
  linux-delphi)
    source "$ROOT/tests/linux-delphi.sh"
    dir="$ROOT/.build/linux-delphi"
    compile_linux_delphi "$ROOT/tests/runtimesmoke.pas" "$dir" "$dir/units"
    "$dir/runtimesmoke"
    ;;
  linux|Linux|fpc|FPC)
    run_linux
    ;;
  Win32|win32)
    run_windows Win32
    ;;
  Win64|win64)
    run_windows Win64
    ;;
  *)
    usage
    exit 1
    ;;
esac
