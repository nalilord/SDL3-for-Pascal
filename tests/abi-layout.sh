#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLATFORM="${1:-linux}"
BUILD_ROOT="$ROOT/.build/abi-layout"
WORK_DIR="$BUILD_ROOT/${PLATFORM,,}"
UNIT_DIR="$WORK_DIR/units"
BIN_DIR="$WORK_DIR/bin"
SRC_DIR="$WORK_DIR/src"
OUT_DIR="$WORK_DIR/out"

BDS_STUDIO_ROOT="${BDS_STUDIO_ROOT:-/mnt/c/Program Files (x86)/Embarcadero/Studio}"
BDS_VERSION="${BDS_VERSION:-}"
source "$ROOT/tests/header-settings.sh"
SDL3_INCLUDE_DIR="$include_root"

mkdir -p "$UNIT_DIR" "$BIN_DIR" "$SRC_DIR" "$OUT_DIR"

type_list() {
  cat <<'EOF'
SDL_AppResult
SDL_ArrayOrder
SDL_AsyncIOOutcome
SDL_AudioDeviceEvent
SDL_AudioDeviceID
SDL_AudioFormat
SDL_AudioSpec
SDL_BitmapOrder
SDL_BlendFactor
SDL_BlendMode
SDL_BlendOperation
SDL_CameraDeviceEvent
SDL_CameraID
SDL_CameraPosition
SDL_CameraSpec
SDL_Capitalization
SDL_ChromaLocation
SDL_ClipboardEvent
SDL_Color
SDL_ColorPrimaries
SDL_ColorRange
SDL_Colorspace
SDL_ColorType
SDL_CommonEvent
SDL_DateTime
SDL_DialogFileFilter
SDL_DisplayEvent
SDL_DisplayID
SDL_DisplayMode
SDL_DisplayOrientation
SDL_DropEvent
SDL_EnumerationResult
SDL_Event
SDL_EventAction
SDL_EventType
SDL_FColor
SDL_FileDialogType
SDL_Finger
SDL_FingerID
SDL_FlashOperation
SDL_FlipMode
SDL_Folder
SDL_FPoint
SDL_FRect
SDL_GamepadAxis
SDL_GamepadAxisEvent
SDL_GamepadBinding
SDL_GamepadBindingType
SDL_GamepadButton
SDL_GamepadButtonEvent
SDL_GamepadButtonLabel
SDL_GamepadDeviceEvent
SDL_GamepadSensorEvent
SDL_GamepadTouchpadEvent
SDL_GamepadType
SDL_GlobFlags
SDL_GPUBlitInfo
SDL_GPUBlitRegion
SDL_GPUBufferBinding
SDL_GPUBufferCreateInfo
SDL_GPUBufferLocation
SDL_GPUBufferRegion
SDL_GPUBufferUsageFlags
SDL_GPUColorComponentFlags
SDL_GPUColorTargetBlendState
SDL_GPUColorTargetDescription
SDL_GPUColorTargetInfo
SDL_GPUComputePipelineCreateInfo
SDL_GPUDepthStencilState
SDL_GPUDepthStencilTargetInfo
SDL_GPUIndexedIndirectDrawCommand
SDL_GPUIndirectDispatchCommand
SDL_GPUIndirectDrawCommand
SDL_GPUGraphicsPipelineCreateInfo
SDL_GPUGraphicsPipelineTargetInfo
SDL_GPUMultisampleState
SDL_GPURasterizerState
SDL_GPUSamplerCreateInfo
SDL_GPUShaderCreateInfo
SDL_GPUShaderFormat
SDL_GPUStencilOpState
SDL_GPUStorageBufferReadWriteBinding
SDL_GPUStorageTextureReadWriteBinding
SDL_GPUTextureCreateInfo
SDL_GPUTextureLocation
SDL_GPUTextureRegion
SDL_GPUTextureSamplerBinding
SDL_GPUTextureTransferInfo
SDL_GPUTransferBufferCreateInfo
SDL_GPUTransferBufferLocation
SDL_GPUVertexAttribute
SDL_GPUVertexBufferDescription
SDL_GPUVertexInputState
SDL_GPUViewport
SDL_GUID
SDL_HapticCondition
SDL_HapticConstant
SDL_HapticCustom
SDL_HapticDirection
SDL_HapticEffect
SDL_HapticID
SDL_HapticLeftRight
SDL_HapticPeriodic
SDL_HapticRamp
SDL_HintPriority
SDL_HitTestResult
SDL_InitFlags
SDL_IOStreamInterface
SDL_InitState
SDL_JoyAxisEvent
SDL_JoyBallEvent
SDL_JoyBatteryEvent
SDL_JoyButtonEvent
SDL_JoyDeviceEvent
SDL_JoyHatEvent
SDL_JoystickConnectionState
SDL_JoystickID
SDL_JoystickType
SDL_KeyboardDeviceEvent
SDL_KeyboardEvent
SDL_KeyboardID
SDL_Keycode
SDL_Keymod
SDL_Locale
SDL_LogCategory
SDL_LogPriority
SDL_MatrixCoefficients
SDL_MessageBoxButtonData
SDL_MessageBoxButtonFlags
SDL_MessageBoxColor
SDL_MessageBoxColorScheme
SDL_MessageBoxColorType
SDL_MessageBoxData
SDL_MessageBoxFlags
SDL_MouseButtonEvent
SDL_MouseButtonFlags
SDL_MouseDeviceEvent
SDL_MouseID
SDL_MouseMotionEvent
SDL_MouseWheelDirection
SDL_MouseWheelEvent
SDL_Palette
SDL_PackedLayout
SDL_PackedOrder
SDL_PathInfo
SDL_PathType
SDL_PenAxis
SDL_PenAxisEvent
SDL_PenButtonEvent
SDL_PenDeviceType
SDL_PenID
SDL_PenInputFlags
SDL_PenMotionEvent
SDL_PenProximityEvent
SDL_PenTouchEvent
SDL_PixelFormat
SDL_PixelFormatDetails
SDL_PixelType
SDL_Point
SDL_PowerState
SDL_PropertiesID
SDL_PropertyType
SDL_QuitEvent
SDL_Rect
SDL_RendererLogicalPresentation
SDL_RenderEvent
SDL_ScaleMode
SDL_Scancode
SDL_SensorEvent
SDL_SensorID
SDL_SensorType
SDL_StorageInterface
SDL_Surface
SDL_SurfaceFlags
SDL_SystemCursor
SDL_SystemTheme
SDL_TextEditingEvent
SDL_TextEditingCandidatesEvent
SDL_TextInputEvent
SDL_TextInputType
SDL_TextureAccess
SDL_ThreadID
SDL_ThreadPriority
SDL_ThreadState
SDL_TimeFormat
SDL_TimerID
SDL_TouchDeviceType
SDL_TouchFingerEvent
SDL_TouchID
SDL_TransferCharacteristics
SDL_TrayEntryFlags
SDL_UserEvent
SDL_Vertex
SDL_VirtualJoystickDesc
SDL_VirtualJoystickSensorDesc
SDL_VirtualJoystickTouchpadDesc
SDL_WindowEvent
SDL_WindowFlags
SDL_WindowID
EOF
}

offset_list() {
  cat <<'EOF'
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|asyncio|asyncio
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|type|type_
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|result|result
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|buffer|buffer
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|offset|offset
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|bytes_requested|bytes_requested
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|bytes_transferred|bytes_transferred
SDL_AsyncIOOutcome|TSDL_AsyncIOOutcome|userdata|userdata
SDL_AudioDeviceEvent|TSDL_AudioDeviceEvent|type|type_
SDL_AudioDeviceEvent|TSDL_AudioDeviceEvent|timestamp|timestamp
SDL_AudioDeviceEvent|TSDL_AudioDeviceEvent|which|which
SDL_AudioDeviceEvent|TSDL_AudioDeviceEvent|recording|recording
SDL_AudioSpec|TSDL_AudioSpec|format|format
SDL_AudioSpec|TSDL_AudioSpec|channels|channels
SDL_AudioSpec|TSDL_AudioSpec|freq|freq
SDL_CameraDeviceEvent|TSDL_CameraDeviceEvent|type|type_
SDL_CameraDeviceEvent|TSDL_CameraDeviceEvent|timestamp|timestamp
SDL_CameraDeviceEvent|TSDL_CameraDeviceEvent|which|which
SDL_CameraSpec|TSDL_CameraSpec|format|format
SDL_CameraSpec|TSDL_CameraSpec|colorspace|colorspace
SDL_CameraSpec|TSDL_CameraSpec|width|width
SDL_CameraSpec|TSDL_CameraSpec|height|height
SDL_CameraSpec|TSDL_CameraSpec|framerate_numerator|framerate_numerator
SDL_CameraSpec|TSDL_CameraSpec|framerate_denominator|framerate_denominator
SDL_ClipboardEvent|TSDL_ClipboardEvent|type|type_
SDL_ClipboardEvent|TSDL_ClipboardEvent|timestamp|timestamp
SDL_ClipboardEvent|TSDL_ClipboardEvent|owner|owner
SDL_ClipboardEvent|TSDL_ClipboardEvent|num_mime_types|n_mime_types
SDL_ClipboardEvent|TSDL_ClipboardEvent|mime_types|mime_types
SDL_Color|TSDL_Color|r|r
SDL_Color|TSDL_Color|g|g
SDL_Color|TSDL_Color|b|b
SDL_Color|TSDL_Color|a|a
SDL_CommonEvent|TSDL_CommonEvent|type|type_
SDL_CommonEvent|TSDL_CommonEvent|reserved|reserved
SDL_CommonEvent|TSDL_CommonEvent|timestamp|timestamp
SDL_DateTime|TSDL_DateTime|year|year
SDL_DateTime|TSDL_DateTime|month|month
SDL_DateTime|TSDL_DateTime|day|day
SDL_DateTime|TSDL_DateTime|hour|hour
SDL_DateTime|TSDL_DateTime|minute|minute
SDL_DateTime|TSDL_DateTime|second|second
SDL_DateTime|TSDL_DateTime|nanosecond|nanosecond
SDL_DateTime|TSDL_DateTime|day_of_week|day_of_week
SDL_DateTime|TSDL_DateTime|utc_offset|utc_offset
SDL_DialogFileFilter|TSDL_DialogFileFilter|name|name
SDL_DialogFileFilter|TSDL_DialogFileFilter|pattern|pattern
SDL_DisplayEvent|TSDL_DisplayEvent|type|type_
SDL_DisplayEvent|TSDL_DisplayEvent|timestamp|timestamp
SDL_DisplayEvent|TSDL_DisplayEvent|displayID|displayID
SDL_DisplayEvent|TSDL_DisplayEvent|data1|data1
SDL_DisplayEvent|TSDL_DisplayEvent|data2|data2
SDL_DisplayMode|TSDL_DisplayMode|displayID|displayID
SDL_DisplayMode|TSDL_DisplayMode|format|format
SDL_DisplayMode|TSDL_DisplayMode|w|w
SDL_DisplayMode|TSDL_DisplayMode|h|h
SDL_DisplayMode|TSDL_DisplayMode|pixel_density|pixel_density
SDL_DisplayMode|TSDL_DisplayMode|refresh_rate|refresh_rate
SDL_DisplayMode|TSDL_DisplayMode|refresh_rate_numerator|refresh_rate_numerator
SDL_DisplayMode|TSDL_DisplayMode|refresh_rate_denominator|refresh_rate_denominator
SDL_DisplayMode|TSDL_DisplayMode|internal|internal
SDL_DropEvent|TSDL_DropEvent|type|type_
SDL_DropEvent|TSDL_DropEvent|timestamp|timestamp
SDL_DropEvent|TSDL_DropEvent|windowID|windowID
SDL_DropEvent|TSDL_DropEvent|x|x
SDL_DropEvent|TSDL_DropEvent|y|y
SDL_DropEvent|TSDL_DropEvent|source|source
SDL_DropEvent|TSDL_DropEvent|data|data
SDL_Event|TSDL_Event|type|type_
SDL_Event|TSDL_Event|common|common
SDL_Event|TSDL_Event|display|display
SDL_Event|TSDL_Event|window|window
SDL_Event|TSDL_Event|key|key
SDL_Event|TSDL_Event|edit|edit
SDL_Event|TSDL_Event|edit_candidates|edit_candidates
SDL_Event|TSDL_Event|text|text
SDL_Event|TSDL_Event|motion|motion
SDL_Event|TSDL_Event|button|button
SDL_Event|TSDL_Event|wheel|wheel
SDL_Event|TSDL_Event|jaxis|jaxis
SDL_Event|TSDL_Event|jball|jball
SDL_Event|TSDL_Event|jhat|jhat
SDL_Event|TSDL_Event|jbutton|jbutton
SDL_Event|TSDL_Event|jdevice|jdevice
SDL_Event|TSDL_Event|jbattery|jbattery
SDL_Event|TSDL_Event|gaxis|gaxis
SDL_Event|TSDL_Event|gbutton|gbutton
SDL_Event|TSDL_Event|gdevice|gdevice
SDL_Event|TSDL_Event|gtouchpad|gtouchpad
SDL_Event|TSDL_Event|gsensor|gsensor
SDL_Event|TSDL_Event|adevice|adevice
SDL_Event|TSDL_Event|cdevice|cdevice
SDL_Event|TSDL_Event|sensor|sensor
SDL_Event|TSDL_Event|quit|quit
SDL_Event|TSDL_Event|user|user
SDL_Event|TSDL_Event|tfinger|tfinger
SDL_Event|TSDL_Event|pproximity|pproximity
SDL_Event|TSDL_Event|ptouch|ptouch
SDL_Event|TSDL_Event|pmotion|pmotion
SDL_Event|TSDL_Event|pbutton|pbutton
SDL_Event|TSDL_Event|paxis|paxis
SDL_Event|TSDL_Event|render|render
SDL_Event|TSDL_Event|drop|drop
SDL_Event|TSDL_Event|clipboard|clipboard
SDL_Event|TSDL_Event|padding|padding
SDL_FColor|TSDL_FColor|r|r
SDL_FColor|TSDL_FColor|g|g
SDL_FColor|TSDL_FColor|b|b
SDL_FColor|TSDL_FColor|a|a
SDL_Finger|TSDL_Finger|id|id
SDL_Finger|TSDL_Finger|x|x
SDL_Finger|TSDL_Finger|y|y
SDL_Finger|TSDL_Finger|pressure|pressure
SDL_FPoint|TSDL_FPoint|x|x
SDL_FPoint|TSDL_FPoint|y|y
SDL_FRect|TSDL_FRect|x|x
SDL_FRect|TSDL_FRect|y|y
SDL_FRect|TSDL_FRect|w|w
SDL_FRect|TSDL_FRect|h|h
SDL_GamepadAxisEvent|TSDL_GamepadAxisEvent|type|type_
SDL_GamepadAxisEvent|TSDL_GamepadAxisEvent|timestamp|timestamp
SDL_GamepadAxisEvent|TSDL_GamepadAxisEvent|which|which
SDL_GamepadAxisEvent|TSDL_GamepadAxisEvent|axis|axis
SDL_GamepadAxisEvent|TSDL_GamepadAxisEvent|value|value
SDL_GamepadButtonEvent|TSDL_GamepadButtonEvent|type|type_
SDL_GamepadButtonEvent|TSDL_GamepadButtonEvent|timestamp|timestamp
SDL_GamepadButtonEvent|TSDL_GamepadButtonEvent|which|which
SDL_GamepadButtonEvent|TSDL_GamepadButtonEvent|button|button
SDL_GamepadButtonEvent|TSDL_GamepadButtonEvent|down|down
SDL_GamepadDeviceEvent|TSDL_GamepadDeviceEvent|type|type_
SDL_GamepadDeviceEvent|TSDL_GamepadDeviceEvent|timestamp|timestamp
SDL_GamepadDeviceEvent|TSDL_GamepadDeviceEvent|which|which
SDL_GamepadSensorEvent|TSDL_GamepadSensorEvent|type|type_
SDL_GamepadSensorEvent|TSDL_GamepadSensorEvent|timestamp|timestamp
SDL_GamepadSensorEvent|TSDL_GamepadSensorEvent|which|which
SDL_GamepadSensorEvent|TSDL_GamepadSensorEvent|sensor|sensor
SDL_GamepadSensorEvent|TSDL_GamepadSensorEvent|data|data
SDL_GamepadSensorEvent|TSDL_GamepadSensorEvent|sensor_timestamp|sensor_timestamp
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|type|type_
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|timestamp|timestamp
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|which|which
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|touchpad|touchpad
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|finger|finger
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|x|x
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|y|y
SDL_GamepadTouchpadEvent|TSDL_GamepadTouchpadEvent|pressure|pressure
SDL_GUID|TSDL_GUID|data|data
SDL_KeyboardDeviceEvent|TSDL_KeyboardDeviceEvent|type|type_
SDL_KeyboardDeviceEvent|TSDL_KeyboardDeviceEvent|timestamp|timestamp
SDL_KeyboardDeviceEvent|TSDL_KeyboardDeviceEvent|which|which
SDL_KeyboardEvent|TSDL_KeyboardEvent|type|type_
SDL_KeyboardEvent|TSDL_KeyboardEvent|timestamp|timestamp
SDL_KeyboardEvent|TSDL_KeyboardEvent|windowID|windowID
SDL_KeyboardEvent|TSDL_KeyboardEvent|which|which
SDL_KeyboardEvent|TSDL_KeyboardEvent|scancode|scancode
SDL_KeyboardEvent|TSDL_KeyboardEvent|key|key
SDL_KeyboardEvent|TSDL_KeyboardEvent|mod|mod_
SDL_KeyboardEvent|TSDL_KeyboardEvent|raw|raw
SDL_KeyboardEvent|TSDL_KeyboardEvent|down|down
SDL_KeyboardEvent|TSDL_KeyboardEvent|repeat|repeat_
SDL_Locale|TSDL_Locale|language|language
SDL_Locale|TSDL_Locale|country|country
SDL_MessageBoxButtonData|TSDL_MessageBoxButtonData|flags|flags
SDL_MessageBoxButtonData|TSDL_MessageBoxButtonData|buttonID|buttonID
SDL_MessageBoxButtonData|TSDL_MessageBoxButtonData|text|text
SDL_MessageBoxColor|TSDL_MessageBoxColor|r|r
SDL_MessageBoxColor|TSDL_MessageBoxColor|g|g
SDL_MessageBoxColor|TSDL_MessageBoxColor|b|b
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|type|type_
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|timestamp|timestamp
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|windowID|windowID
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|which|which
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|button|button
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|down|down
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|clicks|clicks
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|x|x
SDL_MouseButtonEvent|TSDL_MouseButtonEvent|y|y
SDL_MouseDeviceEvent|TSDL_MouseDeviceEvent|type|type_
SDL_MouseDeviceEvent|TSDL_MouseDeviceEvent|timestamp|timestamp
SDL_MouseDeviceEvent|TSDL_MouseDeviceEvent|which|which
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|type|type_
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|timestamp|timestamp
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|windowID|windowID
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|which|which
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|state|state
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|x|x
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|y|y
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|xrel|xrel
SDL_MouseMotionEvent|TSDL_MouseMotionEvent|yrel|yrel
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|type|type_
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|timestamp|timestamp
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|windowID|windowID
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|which|which
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|x|x
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|y|y
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|direction|direction
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|mouse_x|mouse_x
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|mouse_y|mouse_y
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|integer_x|integer_x
SDL_MouseWheelEvent|TSDL_MouseWheelEvent|integer_y|integer_y
SDL_Palette|TSDL_Palette|ncolors|ncolors
SDL_Palette|TSDL_Palette|colors|colors
SDL_Palette|TSDL_Palette|version|version
SDL_Palette|TSDL_Palette|refcount|refcount
SDL_PathInfo|TSDL_PathInfo|type|type_
SDL_PathInfo|TSDL_PathInfo|size|size
SDL_PathInfo|TSDL_PathInfo|create_time|create_time
SDL_PathInfo|TSDL_PathInfo|modify_time|modify_time
SDL_PathInfo|TSDL_PathInfo|access_time|access_time
SDL_PenAxisEvent|TSDL_PenAxisEvent|type|type_
SDL_PenAxisEvent|TSDL_PenAxisEvent|timestamp|timestamp
SDL_PenAxisEvent|TSDL_PenAxisEvent|windowID|windowID
SDL_PenAxisEvent|TSDL_PenAxisEvent|which|which
SDL_PenAxisEvent|TSDL_PenAxisEvent|pen_state|pen_state
SDL_PenAxisEvent|TSDL_PenAxisEvent|x|x
SDL_PenAxisEvent|TSDL_PenAxisEvent|y|y
SDL_PenAxisEvent|TSDL_PenAxisEvent|axis|axis
SDL_PenAxisEvent|TSDL_PenAxisEvent|value|value
SDL_PenButtonEvent|TSDL_PenButtonEvent|type|type_
SDL_PenButtonEvent|TSDL_PenButtonEvent|timestamp|timestamp
SDL_PenButtonEvent|TSDL_PenButtonEvent|windowID|windowID
SDL_PenButtonEvent|TSDL_PenButtonEvent|which|which
SDL_PenButtonEvent|TSDL_PenButtonEvent|pen_state|pen_state
SDL_PenButtonEvent|TSDL_PenButtonEvent|x|x
SDL_PenButtonEvent|TSDL_PenButtonEvent|y|y
SDL_PenButtonEvent|TSDL_PenButtonEvent|button|button
SDL_PenButtonEvent|TSDL_PenButtonEvent|down|down
SDL_PenMotionEvent|TSDL_PenMotionEvent|type|type_
SDL_PenMotionEvent|TSDL_PenMotionEvent|timestamp|timestamp
SDL_PenMotionEvent|TSDL_PenMotionEvent|windowID|windowID
SDL_PenMotionEvent|TSDL_PenMotionEvent|which|which
SDL_PenMotionEvent|TSDL_PenMotionEvent|pen_state|pen_state
SDL_PenMotionEvent|TSDL_PenMotionEvent|x|x
SDL_PenMotionEvent|TSDL_PenMotionEvent|y|y
SDL_PenProximityEvent|TSDL_PenProximityEvent|type|type_
SDL_PenProximityEvent|TSDL_PenProximityEvent|timestamp|timestamp
SDL_PenProximityEvent|TSDL_PenProximityEvent|windowID|windowID
SDL_PenProximityEvent|TSDL_PenProximityEvent|which|which
SDL_PenTouchEvent|TSDL_PenTouchEvent|type|type_
SDL_PenTouchEvent|TSDL_PenTouchEvent|timestamp|timestamp
SDL_PenTouchEvent|TSDL_PenTouchEvent|windowID|windowID
SDL_PenTouchEvent|TSDL_PenTouchEvent|which|which
SDL_PenTouchEvent|TSDL_PenTouchEvent|pen_state|pen_state
SDL_PenTouchEvent|TSDL_PenTouchEvent|x|x
SDL_PenTouchEvent|TSDL_PenTouchEvent|y|y
SDL_PenTouchEvent|TSDL_PenTouchEvent|eraser|eraser
SDL_PenTouchEvent|TSDL_PenTouchEvent|down|down
SDL_Point|TSDL_Point|x|x
SDL_Point|TSDL_Point|y|y
SDL_QuitEvent|TSDL_QuitEvent|type|type_
SDL_QuitEvent|TSDL_QuitEvent|timestamp|timestamp
SDL_Rect|TSDL_Rect|x|x
SDL_Rect|TSDL_Rect|y|y
SDL_Rect|TSDL_Rect|w|w
SDL_Rect|TSDL_Rect|h|h
SDL_RenderEvent|TSDL_RenderEvent|type|type_
SDL_RenderEvent|TSDL_RenderEvent|timestamp|timestamp
SDL_RenderEvent|TSDL_RenderEvent|windowID|windowID
SDL_SensorEvent|TSDL_SensorEvent|type|type_
SDL_SensorEvent|TSDL_SensorEvent|timestamp|timestamp
SDL_SensorEvent|TSDL_SensorEvent|which|which
SDL_SensorEvent|TSDL_SensorEvent|data|data
SDL_SensorEvent|TSDL_SensorEvent|sensor_timestamp|sensor_timestamp
SDL_Surface|TSDL_Surface|flags|flags
SDL_Surface|TSDL_Surface|format|format
SDL_Surface|TSDL_Surface|w|w
SDL_Surface|TSDL_Surface|h|h
SDL_Surface|TSDL_Surface|pitch|pitch
SDL_Surface|TSDL_Surface|pixels|pixels
SDL_Surface|TSDL_Surface|refcount|refcount
SDL_TextEditingCandidatesEvent|TSDL_TextEditingCandidatesEvent|type|type_
SDL_TextEditingCandidatesEvent|TSDL_TextEditingCandidatesEvent|timestamp|timestamp
SDL_TextEditingCandidatesEvent|TSDL_TextEditingCandidatesEvent|windowID|windowID
SDL_TextEditingCandidatesEvent|TSDL_TextEditingCandidatesEvent|candidates|candidates
SDL_TextEditingCandidatesEvent|TSDL_TextEditingCandidatesEvent|num_candidates|num_candidates
SDL_TextEditingCandidatesEvent|TSDL_TextEditingCandidatesEvent|selected_candidate|selected_candidate
SDL_TextEditingCandidatesEvent|TSDL_TextEditingCandidatesEvent|horizontal|horizontal
SDL_TextEditingEvent|TSDL_TextEditingEvent|type|type_
SDL_TextEditingEvent|TSDL_TextEditingEvent|timestamp|timestamp
SDL_TextEditingEvent|TSDL_TextEditingEvent|windowID|windowID
SDL_TextEditingEvent|TSDL_TextEditingEvent|text|text
SDL_TextEditingEvent|TSDL_TextEditingEvent|start|start
SDL_TextEditingEvent|TSDL_TextEditingEvent|length|length
SDL_TextInputEvent|TSDL_TextInputEvent|type|type_
SDL_TextInputEvent|TSDL_TextInputEvent|timestamp|timestamp
SDL_TextInputEvent|TSDL_TextInputEvent|windowID|windowID
SDL_TextInputEvent|TSDL_TextInputEvent|text|text
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|type|type_
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|timestamp|timestamp
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|touchID|touchID
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|fingerID|fingerID
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|x|x
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|y|y
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|dx|dx
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|dy|dy
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|pressure|pressure
SDL_TouchFingerEvent|TSDL_TouchFingerEvent|windowID|windowID
SDL_UserEvent|TSDL_UserEvent|type|type_
SDL_UserEvent|TSDL_UserEvent|timestamp|timestamp
SDL_UserEvent|TSDL_UserEvent|windowID|windowID
SDL_UserEvent|TSDL_UserEvent|code|code
SDL_UserEvent|TSDL_UserEvent|data1|data1
SDL_UserEvent|TSDL_UserEvent|data2|data2
SDL_Vertex|TSDL_Vertex|position|position
SDL_Vertex|TSDL_Vertex|color|color
SDL_Vertex|TSDL_Vertex|tex_coord|tex_coord
SDL_WindowEvent|TSDL_WindowEvent|type|type_
SDL_WindowEvent|TSDL_WindowEvent|timestamp|timestamp
SDL_WindowEvent|TSDL_WindowEvent|windowID|windowID
SDL_WindowEvent|TSDL_WindowEvent|data1|data1
SDL_WindowEvent|TSDL_WindowEvent|data2|data2
SDL_GamepadBinding|TSDL_GamepadBinding|input_type|input_type
SDL_GamepadBinding|TSDL_GamepadBinding|input|input
SDL_GamepadBinding|TSDL_GamepadBinding|output_type|output_type
SDL_GamepadBinding|TSDL_GamepadBinding|output|output
EOF
  if [[ -n "$pen_define" ]]; then
    echo 'SDL_PenProximityEvent|TSDL_PenProximityEvent|pen_state|pen_state'
  fi
  if [[ "$pen_define" == SDL3_PEN_3_4_18 ]]; then
    local name
    for name in Proximity Touch Motion Button Axis; do
      echo "SDL_Pen${name}Event|TSDL_Pen${name}Event|device_type|device_type"
    done
  fi
}

pascal_var_name() {
  printf 'V_%s' "${1//[^A-Za-z0-9_]/_}"
}

generate_c_probe() {
  local source="$1"
  {
    printf '#include <stddef.h>\n'
    printf '#include <stdio.h>\n'
    printf '#include <SDL3/SDL.h>\n\n'
    printf '#define PRINT_SIZE(type) printf("sizeof|%%s|%%zu\\n", #type, sizeof(type))\n'
    printf '#define PRINT_OFFSET(type, field) printf("offsetof|%%s|%%s|%%zu\\n", #type, #field, offsetof(type, field))\n\n'
    printf 'int main(void) {\n'
    while IFS= read -r type_name; do
      [[ -n "$type_name" ]] && printf '  PRINT_SIZE(%s);\n' "$type_name"
    done < <(type_list)
    while IFS='|' read -r c_type _pas_type c_field _pas_field; do
      [[ -n "$c_type" ]] && printf '  PRINT_OFFSET(%s, %s);\n' "$c_type" "$c_field"
    done < <(offset_list)
    printf '  return 0;\n}\n'
  } > "$source"
}

generate_pascal_probe() {
  local source="$1"
  {
    printf 'program sdl_abi_layout_probe;\n\n'
    printf '{$APPTYPE CONSOLE}\n\n'
    printf 'uses\n'
    printf '  SDL3;\n\n'
    printf 'procedure PrintSize(const TypeName: AnsiString; Size: NativeUInt);\n'
    printf 'begin\n'
    printf "  Writeln('sizeof|', string(TypeName), '|', Size);\n"
    printf 'end;\n\n'
    printf 'procedure PrintOffset(const TypeName, FieldName: AnsiString; Offset: NativeUInt);\n'
    printf 'begin\n'
    printf "  Writeln('offsetof|', string(TypeName), '|', string(FieldName), '|', Offset);\n"
    printf 'end;\n\n'
    printf 'function PtrOffset(BasePtr, FieldPtr: Pointer): NativeUInt;\n'
    printf 'begin\n'
    printf '  Result := NativeUInt(FieldPtr) - NativeUInt(BasePtr);\n'
    printf 'end;\n\n'
    printf 'var\n'
    local -A declared_vars=()
    while IFS='|' read -r _c_type pas_type _c_field _pas_field; do
      if [[ -n "$pas_type" && -z "${declared_vars[$pas_type]:-}" ]]; then
        declared_vars[$pas_type]=1
        printf '  %s: %s;\n' "$(pascal_var_name "$pas_type")" "$pas_type"
      fi
    done < <(offset_list)
    printf '\nbegin\n'
    while IFS= read -r type_name; do
      [[ -n "$type_name" ]] && printf "  PrintSize('%s', SizeOf(T%s));\n" "$type_name" "$type_name"
    done < <(type_list)
    while IFS='|' read -r c_type pas_type c_field pas_field; do
      if [[ -n "$c_type" ]]; then
        local var_name
        var_name="$(pascal_var_name "$pas_type")"
        printf "  PrintOffset('%s', '%s', PtrOffset(@%s, @%s.%s));\n" "$c_type" "$c_field" "$var_name" "$var_name" "$pas_field"
      fi
    done < <(offset_list)
    printf 'end.\n'
  } > "$source"
}

prepare_windows_headers() {
  # C++Builder needs a Windows-readable include directory.
  copied_headers="$(mktemp -d "$WORK_DIR/headers.XXXXXX")"
  trap 'rm -r -- "$copied_headers"' EXIT
  cp -R "$SDL3_INCLUDE_DIR/SDL3" "$copied_headers/"
}

detect_bds_version() {
  if [[ -n "$BDS_VERSION" ]]; then
    printf '%s\n' "$BDS_VERSION"
    return
  fi

  find "$BDS_STUDIO_ROOT" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null |
    sort -V |
    tail -n 1
}

run_linux() {
  local c_source="$SRC_DIR/abi-layout.c"
  local pas_source="$SRC_DIR/abi-layout.pas"
  local c_exe="$BIN_DIR/abi-layout-c"
  local pas_exe="$BIN_DIR/abi-layout-pas"
  local c_out="$OUT_DIR/c.txt"
  local pas_out="$OUT_DIR/pascal.txt"
  local flags=()

  generate_c_probe "$c_source"
  generate_pascal_probe "$pas_source"

  gcc -std=c23 -Wall -Wpedantic -Werror -I"$include_root" -o "$c_exe" "$c_source"
  if [[ "$PLATFORM" == linux-delphi ]]; then
    source "$ROOT/tests/linux-delphi.sh"
    if [[ -n "$pen_define" ]]; then flags+=("-D$pen_define"); fi
    pas_exe="$BIN_DIR/abi-layout"
    compile_linux_delphi "$pas_source" "$BIN_DIR" "$UNIT_DIR" "${flags[@]}"
  else
    if [[ -n "$pen_define" ]]; then flags+=("-d$pen_define"); fi
    fpc -B -Mdelphi -v0e "${flags[@]}" -Fu"$ROOT/units" -FU"$UNIT_DIR" -FE"$BIN_DIR" -o"$pas_exe" "$pas_source"
  fi

  "$c_exe" | sort > "$c_out"
  "$pas_exe" | sort > "$pas_out"

  diff -u "$c_out" "$pas_out"
}

run_windows() {
  local platform="$1"
  local bds_version
  local dcc
  local bcc
  local delphi_lib
  local include_root
  local c_source="$SRC_DIR/abi-layout.c"
  local pas_source="$SRC_DIR/abi-layout.pas"
  local c_exe="$BIN_DIR/abi-layout-c.exe"
  local pas_exe="$BIN_DIR/abi-layout.exe"
  local c_out="$OUT_DIR/c.txt"
  local pas_out="$OUT_DIR/pascal.txt"

  bds_version="$(detect_bds_version)"
  if [[ -z "$bds_version" ]]; then
    printf 'Delphi installation not found under: %s\n' "$BDS_STUDIO_ROOT" >&2
    exit 1
  fi

  case "$platform" in
    Win32|win32)
      dcc="${DCC32:-$BDS_STUDIO_ROOT/$bds_version/bin/dcc32.exe}"
      bcc="${BCC32:-$BDS_STUDIO_ROOT/$bds_version/bin/bcc32c.exe}"
      delphi_lib="${DELPHI_LIB_WIN32:-$BDS_STUDIO_ROOT/$bds_version/lib/win32/release}"
      ;;
    Win64|win64)
      dcc="${DCC64:-$BDS_STUDIO_ROOT/$bds_version/bin/dcc64.exe}"
      bcc="${BCC64:-$BDS_STUDIO_ROOT/$bds_version/bin/bcc64.exe}"
      delphi_lib="${DELPHI_LIB_WIN64:-$BDS_STUDIO_ROOT/$bds_version/lib/win64/release}"
      ;;
    *)
      printf 'Unsupported Windows platform: %s\n' "$platform" >&2
      exit 1
      ;;
  esac

  if [[ ! -x "$dcc" ]]; then
    printf 'Delphi compiler not found: %s\n' "$dcc" >&2
    exit 1
  fi
  if [[ ! -x "$bcc" ]]; then
    printf 'C/C++ compiler not found: %s\n' "$bcc" >&2
    exit 1
  fi

  generate_c_probe "$c_source"
  generate_pascal_probe "$pas_source"
  prepare_windows_headers
  include_root="$copied_headers"

  if [[ "${platform,,}" == "win32" ]]; then
    "$bcc" -q -w- -I"$(wslpath -w "$include_root")" -o"$(wslpath -w "$c_exe")" "$(wslpath -w "$c_source")" > "$OUT_DIR/c-build.log"
  else
    "$bcc" -q -I"$(wslpath -w "$include_root")" -o "$(wslpath -w "$c_exe")" "$(wslpath -w "$c_source")" > "$OUT_DIR/c-build.log" 2>&1
  fi

  local flags=()
  if [[ -n "$pen_define" ]]; then flags+=("-D$pen_define"); fi
  "$dcc" "${flags[@]}" \
    --no-config \
    -Q \
    -B \
    -CC \
    "-NSSystem;Winapi" \
    -U"$(wslpath -w "$ROOT/units");$(wslpath -w "$delphi_lib")" \
    -I"$(wslpath -w "$ROOT/units")" \
    -NU"$(wslpath -w "$UNIT_DIR")" \
    -E"$(wslpath -w "$BIN_DIR")" \
    "$(wslpath -w "$pas_source")" > "$OUT_DIR/pascal-build.log"

  "$c_exe" | sort > "$c_out"
  "$pas_exe" | sort > "$pas_out"

  diff -u "$c_out" "$pas_out"
}

case "$PLATFORM" in
  linux|Linux|fpc|FPC|linux-delphi)
    run_linux
    ;;
  Win32|win32|Win64|win64)
    run_windows "$PLATFORM"
    ;;
  *)
    printf 'Usage: %s [linux|linux-delphi|Win32|Win64]\n' "$0" >&2
    exit 1
    ;;
esac

printf 'ABI layout check passed for %s\n' "$PLATFORM"
