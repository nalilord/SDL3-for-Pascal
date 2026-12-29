#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_REL="${1:-examples/primitives.pas}"
PROJECT_REL="${PROJECT_REL#./}"
PROJECT_PATH="$ROOT/$PROJECT_REL"
PROJECT_DIR="$(dirname "$PROJECT_PATH")"
PROJECT_FILE="$(basename "$PROJECT_PATH")"
PLATFORM="${2:-${DELPHI_PLATFORM:-Win64}}"
PROJECT_DIR_WIN="$(wslpath -w "$PROJECT_DIR")"
ROOT_WIN="$(wslpath -w "$ROOT")"
UNITS_DIR_WIN="$(wslpath -w "$ROOT/units")"
CUSTOM_DEFINES="${DELPHI_DEFINES:-}"
DELPHI_NAMESPACES="${DELPHI_NAMESPACES:-System;Winapi}"

BDS_STUDIO_ROOT="${BDS_STUDIO_ROOT:-/mnt/c/Program Files (x86)/Embarcadero/Studio}"
BDS_VERSION="${BDS_VERSION:-}"
BIN_ROOT="${DELPHI_BIN_ROOT:-$ROOT/bin}"
DCU_ROOT="${DELPHI_DCU_ROOT:-$ROOT/.build/delphi}"

if [[ -z "$BDS_VERSION" ]]; then
  BDS_VERSION="$(
    find "$BDS_STUDIO_ROOT" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null |
      sort -V |
      tail -n 1
  )"
fi

if [[ -z "$BDS_VERSION" ]]; then
  printf 'Delphi installation not found under: %s\n' "$BDS_STUDIO_ROOT" >&2
  printf 'Set BDS_STUDIO_ROOT or BDS_VERSION.\n' >&2
  exit 1
fi

case "$PLATFORM" in
  Win32|win32)
    PLATFORM="Win32"
    DCC="${DCC32:-$BDS_STUDIO_ROOT/${BDS_VERSION}/bin/dcc32.exe}"
    DELPHI_LIB="${DELPHI_LIB_WIN32:-$BDS_STUDIO_ROOT/${BDS_VERSION}/lib/win32/release}"
    ;;
  Win64|win64)
    PLATFORM="Win64"
    DCC="${DCC64:-$BDS_STUDIO_ROOT/${BDS_VERSION}/bin/dcc64.exe}"
    DELPHI_LIB="${DELPHI_LIB_WIN64:-$BDS_STUDIO_ROOT/${BDS_VERSION}/lib/win64/release}"
    ;;
  *)
    printf 'Unsupported Delphi platform: %s\n' "$PLATFORM" >&2
    printf 'Use Win32 or Win64.\n' >&2
    exit 1
    ;;
esac

PROJECT_NAME="$(basename "${PROJECT_FILE%.*}")"
OUT_DIR="$BIN_ROOT/$PLATFORM"
DCU_DIR="$DCU_ROOT/$PLATFORM/dcu"
OUT_DIR_WIN="$(wslpath -w "$OUT_DIR")"
DCU_DIR_WIN="$(wslpath -w "$DCU_DIR")"
DELPHI_LIB_WIN="$(wslpath -w "$DELPHI_LIB")"
DEFINE_SET="PLATFORM_${PLATFORM}"

if [[ -n "$CUSTOM_DEFINES" ]]; then
  DEFINE_SET="${DEFINE_SET};${CUSTOM_DEFINES}"
fi

SEARCH_PATH_WIN="${PROJECT_DIR_WIN};${UNITS_DIR_WIN};${DELPHI_LIB_WIN}"
INCLUDE_PATH_WIN="${PROJECT_DIR_WIN};${UNITS_DIR_WIN}"

if [[ ! -f "$PROJECT_PATH" ]]; then
  printf 'Project not found: %s\n' "$PROJECT_REL" >&2
  exit 1
fi

if [[ ! -x "$DCC" ]]; then
  printf 'Compiler not found: %s\n' "$DCC" >&2
  printf 'Set DCC32/DCC64, BDS_STUDIO_ROOT, or BDS_VERSION to match your Delphi installation.\n' >&2
  exit 1
fi

mkdir -p "$OUT_DIR" "$DCU_DIR"

cd "$PROJECT_DIR"
"$DCC" \
  --no-config \
  -B \
  -CC \
  -NS"$DELPHI_NAMESPACES" \
  -U"$SEARCH_PATH_WIN" \
  -I"$INCLUDE_PATH_WIN" \
  -N0"$DCU_DIR_WIN" \
  -NU"$DCU_DIR_WIN" \
  -D"$DEFINE_SET" \
  -E"$OUT_DIR_WIN" \
  "$PROJECT_FILE"

if [[ -f "$ROOT/bin/$PLATFORM/SDL3.dll" && "$OUT_DIR" != "$ROOT/bin/$PLATFORM" ]]; then
  cp -n "$ROOT/bin/$PLATFORM/SDL3.dll" "$OUT_DIR/"
fi

printf 'Built %s for %s in %s\n' "$PROJECT_NAME" "$PLATFORM" "$OUT_DIR"
