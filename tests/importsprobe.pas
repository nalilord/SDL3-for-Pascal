unit importsprobe;

interface

uses
  SDL3, SDL3_ttf;

{$IF (SizeOf(TSDL_Event) <> 128) OR (SizeOf(TSDL_WindowID) <> 4)}
  {$MESSAGE ERROR 'Incorrect SDL event or window ID size'}
{$ENDIF}
{$IF (SizeOf(TSDL_GamepadBindingType) <> 4) OR (SizeOf(TSDL_GamepadAxis) <> 4) OR (SizeOf(TSDL_GamepadBinding) <> 32)}
  {$MESSAGE ERROR 'Incorrect gamepad enum or binding size'}
{$ENDIF}
{$IF SizeOf(Pointer) = 8}
  {$IF (SizeOf(TSDL_TouchFingerEvent) <> 56) OR (SizeOf(TSDL_TextInputEvent) <> 32) OR (SizeOf(TSDL_DropEvent) <> 48)}
    {$MESSAGE ERROR 'Incorrect SDL finger, text or drop event size'}
  {$ENDIF}
  {$IF (SizeOf(TSDL_MouseWheelEvent) <> 56) OR (SizeOf(TSDL_KeyboardEvent) <> 40) OR (SizeOf(TSDL_Surface) <> 48)}
    {$MESSAGE ERROR 'Incorrect SDL wheel, keyboard or surface size'}
  {$ENDIF}
{$ENDIF}

implementation

end.
