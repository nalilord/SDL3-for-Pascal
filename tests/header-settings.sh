# Shared by the native layout probes. Select the same headers for detection
# and compilation, including when a reference version is tested side by side.
include_root="${C_INCLUDE_PATH:-}"
include_root="${SDL3_INCLUDE_DIR:-${include_root%%:*}}"
if [[ -z "$include_root" ]]; then
  include_root="$(pkg-config --variable=includedir sdl3 2>/dev/null || true)"
  include_root="${include_root:-/usr/include}"
fi
if [[ -f "$include_root/SDL.h" && "${include_root##*/}" == SDL3 ]]; then
  include_root="${include_root%/SDL3}"
fi
events="$include_root/SDL3/SDL_events.h"
if [[ ! -f "$events" ]]; then
  echo "Missing $events. Set SDL3_INCLUDE_DIR to the SDL include directory." >&2
  exit 1
fi

pen_define=''
if grep -Eq 'SDL_PenDeviceType[[:space:]]+device_type' "$events"; then
  pen_define=SDL3_PEN_3_4_18
elif sed -n '/^typedef struct SDL_PenProximityEvent/,/^} SDL_PenProximityEvent;/p' "$events" | grep -q 'pen_state'; then
  pen_define=SDL3_PEN_3_4_16
fi
echo "SDL headers: $include_root (pen layout: ${pen_define:-3.4.4})"
