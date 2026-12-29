unit ctypesprobe;

{$I sdl.inc}

interface

// Probe aliases independently so a missing platform unit cannot mask an ABI error.
{$DEFINE WANT_CWCHAR_T}
{$I ctypes.inc}

{$IF (SizeOf(cint32) <> 4) OR (Low(cint32) >= 0)}
  {$MESSAGE ERROR 'cint32 must be signed and 32 bits wide'}
{$ENDIF}
{$IF (SizeOf(cuint32) <> 4) OR (Low(cuint32) <> 0) OR (SizeOf(DWord) <> 4)}
  {$MESSAGE ERROR 'cuint32 and DWord must be unsigned and 32 bits wide'}
{$ENDIF}
{$IF (SizeOf(cint) <> 4) OR (SizeOf(cuint) <> 4)}
  {$MESSAGE ERROR 'C int must be 32 bits wide'}
{$ENDIF}
{$IF (SizeOf(csize_t) <> SizeOf(Pointer)) OR (Low(csize_t) <> 0)}
  {$MESSAGE ERROR 'size_t must be unsigned and pointer sized'}
{$ENDIF}
{$IF (SizeOf(cintptr_t) <> SizeOf(Pointer)) OR (SizeOf(cuintptr_t) <> SizeOf(Pointer))}
  {$MESSAGE ERROR 'Incorrect C pointer-sized integer aliases'}
{$ENDIF}
{$IF DEFINED(MSWINDOWS) OR (SizeOf(Pointer) = 4)}
  {$IF (SizeOf(clong) <> 4) OR (SizeOf(culong) <> 4)}
    {$MESSAGE ERROR 'Expected 32-bit C long'}
  {$ENDIF}
{$ELSE}
  {$IF (SizeOf(clong) <> 8) OR (SizeOf(culong) <> 8)}
    {$MESSAGE ERROR 'Expected 64-bit C long'}
  {$ENDIF}
{$ENDIF}

implementation

end.
