#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGETS=("$@")

if [[ "${#TARGETS[@]}" -eq 0 ]]; then
  TARGETS=(linux)
  if [[ -f "$ROOT/bin/Win32/SDL3.dll" ]]; then
    TARGETS+=(Win32)
  fi
  if [[ -f "$ROOT/bin/Win64/SDL3.dll" ]]; then
    TARGETS+=(Win64)
  fi
fi

for target in "${TARGETS[@]}"; do
  if [[ "$target" == linux-delphi ]]; then
    "$ROOT/tests/compile-targets.sh" linux64
    "$ROOT/tests/abi-layout.sh" linux-delphi
    "$ROOT/tests/export-symbols.sh" linux
    "$ROOT/tests/runtime-smoke.sh" linux-delphi
    continue
  fi
  printf '\n== %s compile ==\n' "$target"
  "$ROOT/tests/compile.sh" "$target"

  printf '\n== %s ABI layout ==\n' "$target"
  "$ROOT/tests/abi-layout.sh" "$target"

  printf '\n== %s exports ==\n' "$target"
  "$ROOT/tests/export-symbols.sh" "$target"

  printf '\n== %s runtime smoke ==\n' "$target"
  "$ROOT/tests/runtime-smoke.sh" "$target"
done

printf '\nAll requested checks passed: %s\n' "${TARGETS[*]}"
