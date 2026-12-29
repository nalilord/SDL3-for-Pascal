# Compile a Linux x86-64 program with Delphi from WSL. The SDK directory
# contains the target ELF libraries, exposed to the Windows linker.
compile_linux_delphi() {
  local source="$1" out="$2" units="$3"
  shift 3
  local studio="${BDS_STUDIO_ROOT:-/mnt/c/Program Files (x86)/Embarcadero/Studio}/${BDS_VERSION:-37.0}"
  local dcc="${DCCLINUX64:-$studio/bin/dcclinux64.exe}"
  local rtl="${DELPHI_LIB_LINUX64:-$studio/lib/linux64/release}"
  local sdk="${DELPHI_LINUX_SDK:?Set DELPHI_LINUX_SDK to a flat directory of Linux x86-64 linker inputs}"
  if [[ "$(uname -m)" != x86_64 || ! -x "$dcc" || ! -d "$rtl" || ! -d "$sdk" ]]; then
    echo "Expected x86-64 WSL, dcclinux64, release RTL and Linux SDK" >&2
    return 1
  fi
  local pas winrtl
  pas="$(wslpath -w "$ROOT/units")"
  winrtl="$(wslpath -w "$rtl")"
  mkdir -p "$out" "$units"
  "$dcc" --no-config -Q -B -NSSystem "-U$pas;$winrtl" "-I$pas" \
    "-NU$(wslpath -w "$units")" "-E$(wslpath -w "$out")" \
    "--libpath:$winrtl;$(wslpath -w "$sdk")" "$@" "$(wslpath -w "$source")" </dev/null
}
