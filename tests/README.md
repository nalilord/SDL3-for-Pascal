# SDL3-for-Pascal Tests

Use a fresh checkout with FPC, Bash 4+, GCC, Perl, pkg-config, diffutils
and binutils on Linux. For Delphi targets run in WSL with the project on
a Windows drive. Supply your own SDL runtimes and headers. Windows DLLs
belong in `bin/Win32` and `bin/Win64`.

## Full check

Run the complete local test suite:

```sh
./tests/run-all.sh linux Win32 Win64
```

With no arguments, `run-all.sh` runs the Linux checks and any Windows checks
with a local `bin/<platform>/SDL3.dll`.

The full check runs:

- compile checks for the main units, examples, and tests
- ABI layout checks against C SDL3 headers
- export checks against the native shared libraries
- runtime smoke checks for safe SDL calls and a `cdecl` hint callback

## Compile checks

```sh
./tests/compile.sh linux
./tests/compile.sh Win32
./tests/compile.sh Win64
```

The Linux check uses FPC and links `tests/testver.pas`. Other programs are
compiled with `-Cn` so optional native libraries such as SDL3_image are not
required just to validate Pascal declarations.

### Delphi cross compilation

```sh
BDS_VERSION=37.0 bash tests/compile-targets.sh
# Or limit the run to installed toolchains
BDS_VERSION=37.0 bash tests/compile-targets.sh win64 linux64 android64
```

The default matrix also includes Win32, both macOS CPUs, iOS ARM64 and
the ARM64 simulator. Each target has independent probes for C widths,
SDL3 with SDL3_ttf, and optional units. A missing compiler, release RTL,
incorrect alias width or failed unit import fails the run. These compile
checks do not link or launch applications.

To link and run on x86-64 WSL with Delphi, set `DELPHI_LINUX_SDK` to an
absolute directory on a Windows drive containing the target ELF libraries
under their linker names (`libc.so`, `libdl.so`, `libm.so`, `libpthread.so`,
`libgcc_s.so` and `libSDL3.so`). The compiler also uses its release RTL.
Install the matching SDL3 runtime and headers in WSL.

```sh
BDS_VERSION=37.0 bash tests/run-all.sh linux-delphi
```

## ABI layout

`abi-layout.sh` compares the Pascal declarations against the C SDL3 headers by
building a native C probe and a Pascal probe, then diffing their `sizeof` and
`offsetof` output.

Linux/FPC:

```sh
./tests/abi-layout.sh linux
```

Delphi from WSL:

```sh
./tests/abi-layout.sh Win32
./tests/abi-layout.sh Win64
```

The Windows checks use C++Builder for the C probe and Delphi for the Pascal
probe. Set `BDS_VERSION`, `BDS_STUDIO_ROOT`, `DCC32`, `DCC64`, `BCC32`, or
`BCC64` if the auto-detected compiler is not the one you want. Set
`SDL3_INCLUDE_DIR` to the directory containing `SDL3/SDL.h` to test against a
specific SDL3 header version. This also applies to the Linux checks.
The probe scripts detect pen fields in those headers and rebuild the Pascal
units. For an application, use the default for 3.4.4, define
`SDL3_PEN_3_4_16` for proximity state in 3.4.16 or `SDL3_PEN_3_4_18` for
that state plus device type in 3.4.18 and 3.4.20. Rebuild all units with
the same define and deploy the matching runtime. The defines cover only
the pen record layouts.

### Verified 29 December 2026

| Toolchain | SDL 3.4.4 header comparisons | SDL 3.4.20 header comparisons |
| --- | ---: | ---: |
| Delphi 37 Win32 and Win64, each | 514 passed | Unchecked |
| FPC 3.2.2 Linux x86-64 | 514 passed | 520 passed |
| Delphi 37 Linux x86-64 | 514 passed | 520 passed |

The Linux checks ran on Gentoo under WSL2. The runtime smoke tests passed
on both Windows targets with SDL 3.4.4 and both Linux compilers with
SDL 3.4.20. The optional gfx runtime was unavailable. Apple and Android
targets have no native layout evidence here.

## Apple and Android binary imports

After the Delphi compile matrix, compare the emitted object references with
the actual SDL and TTF releases. The check needs Bash, LLVM's `llvm-nm`,
the two extracted Apple XCFrameworks or the two Android ARM64 shared objects
from the Android AARs. Set `LLVM_NM` to select the tool and `PROBE_ROOT`
to inspect a different object tree.

```sh
bash tests/target-imports.sh apple /sdk/SDL3.xcframework /sdk/SDL3_ttf.xcframework
bash tests/target-imports.sh android /sdk/arm64-v8a/libSDL3.so /sdk/arm64-v8a/libSDL3_ttf.so
```

With Delphi 37, [SDL 3.4.4](https://github.com/libsdl-org/SDL/releases/tag/release-3.4.4)
and [TTF 3.2.2](https://github.com/libsdl-org/SDL_ttf/releases/tag/release-3.2.2),
1,145 core and 117 TTF imports matched on each of macOS ARM64, macOS x86-64,
iOS ARM64, iOS Simulator ARM64 and Android ARM64. The Apple check preserves
the Mach-O leading underscore. Delphi targets that already decorate C imports
previously emitted two leading underscores. The binding now follows the RTL's
`UNDERSCOREIMPORTNAME` conditional. Native linking, ABI and startup still need
their own validation.

## Export symbols

`export-symbols.sh` verifies every Pascal `external ..._LibName` declaration
resolves to an exported symbol in the matching native library. Core SDL3 is
required. SDL3_image, SDL3_mixer, SDL3_ttf, and SDL3_gfx are checked when their
native libraries are available and skipped otherwise. Explicit macOS
symbol-name clauses are also checked for mismatches.

```sh
./tests/export-symbols.sh linux
./tests/export-symbols.sh Win32
./tests/export-symbols.sh Win64
```

To check one library group:

```sh
./tests/export-symbols.sh linux core
./tests/export-symbols.sh linux image
./tests/export-symbols.sh Win64 ttf
```

Set one of these variables to test a specific native library:

```sh
SDL3_LIB_PATH=/path/to/libSDL3.so ./tests/export-symbols.sh linux core
SDL3_IMAGE_LIB_PATH=/path/to/libSDL3_image.so ./tests/export-symbols.sh linux image
SDL3_MIXER_LIB_PATH=/path/to/libSDL3_mixer.so ./tests/export-symbols.sh linux mixer
SDL3_TTF_LIB_PATH=/path/to/libSDL3_ttf.so ./tests/export-symbols.sh linux ttf
SDL3_GFX_LIB_PATH=/path/to/libSDL3_gfx.so ./tests/export-symbols.sh linux gfx
```

When running more than one target at once, prefer target-specific overrides:

```sh
SDL3_MIXER_LINUX_LIB_PATH=/path/to/libSDL3_mixer.so ./tests/run-all.sh linux Win32 Win64
SDL3_MIXER_WIN32_LIB_PATH=/path/to/SDL3_mixer.dll ./tests/export-symbols.sh Win32 mixer
SDL3_MIXER_WIN64_LIB_PATH=/path/to/SDL3_mixer.dll ./tests/export-symbols.sh Win64 mixer
```

The legacy form still works for core SDL3:

```sh
./tests/export-symbols.sh linux /path/to/libSDL3.so
```

Set `REQUIRE_OPTIONAL_LIBS=1` to make missing optional native libraries fail
instead of skip during the default `all` check.

## Runtime smoke

`runtime-smoke.sh` builds and runs `runtimesmoke.pas`. The program calls safe
SDL functions, checks error/hint APIs, initializes SDL with no subsystems, and
verifies a `cdecl` hint callback is invoked correctly.

```sh
./tests/runtime-smoke.sh linux
./tests/runtime-smoke.sh Win32
./tests/runtime-smoke.sh Win64
```
