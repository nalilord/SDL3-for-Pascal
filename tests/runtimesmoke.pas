{
  This file is part of:

    SDL3 for Pascal
    (https://github.com/PascalGameDevelopment/SDL3-for-Pascal)
    SPDX-License-Identifier: Zlib
}

program runtimesmoke;

{$APPTYPE CONSOLE}

uses
  SDL3,
  SysUtils;

const
  HINT_NAME: AnsiString = 'SDL3_PASCAL_RUNTIME_SMOKE';
  ERROR_TEXT: AnsiString = 'runtime-smoke-error';

var
  CallbackCount: Integer = 0;
  LastUserData: Pointer = nil;
  LastHintName: AnsiString = '';
  LastOldValue: AnsiString = '';
  LastNewValue: AnsiString = '';

function CStr(Value: PAnsiChar): AnsiString;
begin
  if Value = nil then
    Result := ''
  else
    Result := AnsiString(Value);
end;

procedure Fail(const Msg: string);
begin
  Writeln('FAIL: ', Msg);
  Halt(1);
end;

procedure Check(Condition: Boolean; const Msg: string);
begin
  if not Condition then
    Fail(Msg);
end;

procedure HintChanged(userdata: Pointer; name: PAnsiChar; oldValue: PAnsiChar;
  newValue: PAnsiChar); cdecl;
begin
  Inc(CallbackCount);
  LastUserData := userdata;
  LastHintName := CStr(name);
  LastOldValue := CStr(oldValue);
  LastNewValue := CStr(newValue);
end;

var
  Version: Integer;
  CountAfterRemove: Integer;
  UserData: Pointer;

begin
  Version := SDL_GetVersion;
  Check(Version > 0, 'SDL_GetVersion returned 0');
  Check(SDL_GetRevision <> nil, 'SDL_GetRevision returned nil');
  Check(SDL_GetPlatform <> nil, 'SDL_GetPlatform returned nil');

  Check(SDL_ClearError, 'SDL_ClearError failed');
  Check(not SDL_SetError(PAnsiChar(ERROR_TEXT)), 'SDL_SetError should return false');
  Check(CStr(SDL_GetError) = ERROR_TEXT, 'SDL_GetError did not return the set error');

  Check(SDL_SetHint(PAnsiChar(HINT_NAME), '0'), 'SDL_SetHint failed');
  Check(not SDL_GetHintBoolean(PAnsiChar(HINT_NAME), True),
    'SDL_GetHintBoolean did not read false value');

  UserData := Pointer(NativeUInt($1234));
  Check(SDL_AddHintCallback(PAnsiChar(HINT_NAME), HintChanged, UserData),
    'SDL_AddHintCallback failed');
  Check(CallbackCount >= 1, 'SDL_AddHintCallback did not invoke initial callback');
  Check(LastUserData = UserData, 'hint callback userdata mismatch');
  Check(LastHintName = HINT_NAME, 'hint callback name mismatch');

  Check(SDL_SetHint(PAnsiChar(HINT_NAME), '1'), 'SDL_SetHint update failed');
  Check(CallbackCount >= 2, 'hint callback was not invoked on update');
  Check(LastNewValue = '1', 'hint callback new value mismatch');
  Check(SDL_GetHintBoolean(PAnsiChar(HINT_NAME), False),
    'SDL_GetHintBoolean did not read true value');

  SDL_RemoveHintCallback(PAnsiChar(HINT_NAME), HintChanged, UserData);
  CountAfterRemove := CallbackCount;
  Check(SDL_SetHint(PAnsiChar(HINT_NAME), '0'), 'SDL_SetHint after remove failed');
  Check(CallbackCount = CountAfterRemove,
    'SDL_RemoveHintCallback did not remove callback');

  Check(SDL_Init(0), 'SDL_Init(0) failed: ' + string(CStr(SDL_GetError)));
  SDL_Quit;

  Writeln('PASS: SDL runtime smoke test');
end.
