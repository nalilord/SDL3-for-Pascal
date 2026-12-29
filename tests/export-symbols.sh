#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-linux}"
BUILD_ROOT="$ROOT/.build/export-symbols"
WORK_DIR="$BUILD_ROOT/${TARGET,,}"

mkdir -p "$WORK_DIR"

usage() {
  printf 'Usage: %s [linux|Win32|Win64] [all|core|image|mixer|ttf|gfx] [library-path]\n' "$0" >&2
  printf '       %s [linux|Win32|Win64] [library-path]\n' "$0" >&2
}

group_label() {
  case "$1" in
    core) printf 'SDL3' ;;
    image) printf 'SDL3_image' ;;
    mixer) printf 'SDL3_mixer' ;;
    ttf) printf 'SDL3_ttf' ;;
    gfx) printf 'SDL3_gfx' ;;
  esac
}

group_libname_const() {
  case "$1" in
    core) printf 'SDL_LibName' ;;
    image) printf 'IMG_LibName' ;;
    mixer) printf 'MIX_LibName' ;;
    ttf) printf 'TTF_LibName' ;;
    gfx) printf 'GFX_LibName' ;;
  esac
}

group_env_var() {
  case "$1" in
    core) printf 'SDL3_LIB_PATH' ;;
    image) printf 'SDL3_IMAGE_LIB_PATH' ;;
    mixer) printf 'SDL3_MIXER_LIB_PATH' ;;
    ttf) printf 'SDL3_TTF_LIB_PATH' ;;
    gfx) printf 'SDL3_GFX_LIB_PATH' ;;
  esac
}

target_group_env_var() {
  local target="$1"
  local group="$2"
  local suffix

  case "$target" in
    linux|Linux) suffix="LINUX" ;;
    Win32|win32) suffix="WIN32" ;;
    Win64|win64) suffix="WIN64" ;;
  esac

  case "$group" in
    core) printf 'SDL3_%s_LIB_PATH' "$suffix" ;;
    image) printf 'SDL3_IMAGE_%s_LIB_PATH' "$suffix" ;;
    mixer) printf 'SDL3_MIXER_%s_LIB_PATH' "$suffix" ;;
    ttf) printf 'SDL3_TTF_%s_LIB_PATH' "$suffix" ;;
    gfx) printf 'SDL3_GFX_%s_LIB_PATH' "$suffix" ;;
  esac
}

group_linux_lib_name() {
  case "$1" in
    core) printf 'libSDL3.so' ;;
    image) printf 'libSDL3_image.so' ;;
    mixer) printf 'libSDL3_mixer.so' ;;
    ttf) printf 'libSDL3_ttf.so' ;;
    gfx) printf 'libSDL3_gfx.so' ;;
  esac
}

group_linux_lib_glob() {
  case "$1" in
    core) printf 'libSDL3.so*' ;;
    image) printf 'libSDL3_image.so*' ;;
    mixer) printf 'libSDL3_mixer.so*' ;;
    ttf) printf 'libSDL3_ttf.so*' ;;
    gfx) printf 'libSDL3_gfx.so*' ;;
  esac
}

group_windows_dll() {
  case "$1" in
    core) printf 'SDL3.dll' ;;
    image) printf 'SDL3_image.dll' ;;
    mixer) printf 'SDL3_mixer.dll' ;;
    ttf) printf 'SDL3_ttf.dll' ;;
    gfx) printf 'SDL3_gfx.dll' ;;
  esac
}

group_sources() {
  case "$1" in
    core) printf '%s\0' "$ROOT/units/SDL3.pas" "$ROOT"/units/SDL_*.inc ;;
    image) printf '%s\0' "$ROOT/units/SDL3_image.pas" ;;
    mixer) printf '%s\0' "$ROOT/units/SDL3_mixer.pas" ;;
    ttf) printf '%s\0' "$ROOT/units/SDL3_ttf.pas" ;;
    gfx) printf '%s\0' "$ROOT/units/SDL3_gfx.pas" "$ROOT"/units/SDL3_*.inc ;;
  esac
}

declared_symbols() {
  local libname="$1"
  shift

  LIBNAME="$libname" \
  perl -ne '
    BEGIN {
      $libname = $ENV{"LIBNAME"};
    }
    if ($ARGV ne $last_file) {
      $last_file = $ARGV;
      $current = undef;
      $collecting = 0;
      $external = "";
    }
    next if /^\s*\/\//;
    if (/^\s*(?:function|procedure)\s+([A-Za-z_][A-Za-z0-9_]*)\b/) {
      $current = $1;
    }
    if (/\bexternal\s+\Q$libname\E\b/) {
      $collecting = 1;
      $external = $_;
    } elsif ($collecting) {
      $external .= $_;
    }
    if ($collecting && /;/) {
      $symbol = $current;
      if ($external =~ /\bname\b.*\{\$ELSE\}\s*'\''([^'\'']+)'\''/s) {
        $symbol = $1;
      }
      print "$symbol\n" if defined $symbol and length $symbol;
      $collecting = 0;
      $external = "";
    }
  ' "$@" | sort -u
}

check_explicit_names() {
  local libname="$1"
  local errors="$2"
  shift 2

  LIBNAME="$libname" \
  perl -ne '
    BEGIN {
      $libname = $ENV{"LIBNAME"};
    }
    if ($ARGV ne $last_file) {
      $last_file = $ARGV;
      $line_number = 0;
      $current = undef;
      $collecting = 0;
      $start_line = 0;
      $external = "";
    }
    $line_number++;
    next if /^\s*\/\//;
    if (/^\s*(?:function|procedure)\s+([A-Za-z_][A-Za-z0-9_]*)\b/) {
      $current = $1;
    }
    if (/\bexternal\s+\Q$libname\E\b/) {
      $collecting = 1;
      $start_line = $line_number;
      $external = $_;
    } elsif ($collecting) {
      $external .= $_;
    }
    if ($collecting && /;/) {
      if ($external =~ /\{\$ELSE\}/) {
        $collecting = 0;
        $external = "";
        next;
      }
      unless ($external =~ /\bname\b.*?'\''([^'\'']+)'\''/s) {
        $collecting = 0;
        $external = "";
        next;
      }
      $raw = $1;
      $external = $raw;
      $external =~ s/^_+//;
      if (defined $current && $external ne $current) {
        print "$ARGV:$start_line: $current uses explicit name $raw\n";
      }
      $collecting = 0;
      $external = "";
    }
  ' "$@" > "$errors"

  if [[ -s "$errors" ]]; then
    cat "$errors" >&2
    return 1
  fi
}

find_linux_library() {
  local group="$1"
  local lib_name lib

  lib_name="$(group_linux_lib_name "$group")"
  lib="$(
    ldconfig -p 2>/dev/null |
      awk -v lib_name="$lib_name" 'index($0, lib_name) { print $NF; exit }'
  )"

  if [[ -z "$lib" ]]; then
    lib="$(
      find /usr/lib /usr/lib64 /usr/local/lib -maxdepth 3 -type f -name "$(group_linux_lib_glob "$group")" 2>/dev/null |
        head -n 1
    )"
  fi

  printf '%s\n' "$lib"
}

windows_exports() {
  local dll="$1"

  objdump -p "$dll" |
    awk '
      /^\[Ordinal\/Name Pointer\] Table/ { in_names = 1; next }
      in_names && /^[[:space:]]*\[/ { print $NF }
    ' |
    sort -u
}

linux_exports() {
  local lib="$1"

  nm -D --defined-only "$lib" |
    awk '{ print $NF }' |
    sed 's/@.*//' |
    sort -u
}

resolve_library() {
  local target="$1"
  local group="$2"
  local explicit="${3:-}"
  local dll env_var target_env_var

  if [[ -n "$explicit" ]]; then
    printf '%s\n' "$explicit"
    return
  fi

  target_env_var="$(target_group_env_var "$target" "$group")"
  if [[ -n "${!target_env_var:-}" ]]; then
    printf '%s\n' "${!target_env_var}"
    return
  fi

  env_var="$(group_env_var "$group")"
  if [[ -n "${!env_var:-}" ]]; then
    printf '%s\n' "${!env_var}"
    return
  fi

  case "$target" in
    linux|Linux)
      find_linux_library "$group"
      ;;
    Win32|win32)
      dll="$(group_windows_dll "$group")"
      printf '%s\n' "$ROOT/bin/Win32/$dll"
      ;;
    Win64|win64)
      dll="$(group_windows_dll "$group")"
      printf '%s\n' "$ROOT/bin/Win64/$dll"
      ;;
    *)
      return 1
      ;;
  esac
}

exports_for_target() {
  local target="$1"
  local library="$2"

  case "$target" in
    linux|Linux) linux_exports "$library" ;;
    Win32|win32|Win64|win64) windows_exports "$library" ;;
    *) return 1 ;;
  esac
}

is_required_group() {
  local group="$1"
  local requested="$2"

  [[ "$group" == "core" || "$requested" != "all" || "${REQUIRE_OPTIONAL_LIBS:-0}" == "1" ]]
}

check_group() {
  local target="$1"
  local group="$2"
  local requested="$3"
  local explicit="${4:-}"
  local label libname library group_dir declared exported missing errors
  local sources=()

  label="$(group_label "$group")"
  libname="$(group_libname_const "$group")"
  group_dir="$WORK_DIR/$group"
  declared="$group_dir/declared.txt"
  exported="$group_dir/exported.txt"
  missing="$group_dir/missing.txt"
  errors="$group_dir/explicit-name-errors.txt"
  mkdir -p "$group_dir"

  mapfile -d '' -t sources < <(group_sources "$group")
  library="$(resolve_library "$target" "$group" "$explicit")"

  if [[ -z "$library" || ! -f "$library" ]]; then
    if is_required_group "$group" "$requested"; then
      printf '%s shared library not found for %s: %s\n' "$label" "$target" "${library:-<none>}" >&2
      printf 'Set %s or pass a library path for this group.\n' "$(group_env_var "$group")" >&2
      return 1
    fi

    printf 'SKIP: %s export symbol check for %s (native library not found)\n' "$label" "$target"
    return 0
  fi

  check_explicit_names "$libname" "$errors" "${sources[@]}"
  declared_symbols "$libname" "${sources[@]}" > "$declared"
  exports_for_target "$target" "$library" > "$exported"
  comm -23 "$declared" "$exported" > "$missing"

  if [[ -s "$missing" ]]; then
    printf 'Missing %s exports for %s (%s):\n' "$label" "$target" "$library" >&2
    cat "$missing" >&2
    return 1
  fi

  printf 'Export symbol check passed for %s on %s (%s)\n' "$label" "$target" "$library"
}

case "$TARGET" in
  linux|Linux|Win32|win32|Win64|win64) ;;
  *)
    usage
    exit 1
    ;;
esac

REQUESTED="${2:-all}"
EXPLICIT_LIBRARY="${3:-}"
LIB_GROUPS=()

case "$REQUESTED" in
  all)
    LIB_GROUPS=(core image mixer ttf gfx)
    ;;
  core|image|mixer|ttf|gfx)
    LIB_GROUPS=("$REQUESTED")
    ;;
  -*)
    usage
    exit 1
    ;;
  *)
    LIB_GROUPS=(core)
    EXPLICIT_LIBRARY="$REQUESTED"
    REQUESTED=core
    ;;
esac

if [[ -n "$EXPLICIT_LIBRARY" && "${#LIB_GROUPS[@]}" -ne 1 ]]; then
  printf 'A library path can only be passed when checking one library group.\n' >&2
  usage
  exit 1
fi

for group in "${LIB_GROUPS[@]}"; do
  check_group "$TARGET" "$group" "$REQUESTED" "$EXPLICIT_LIBRARY"
done
