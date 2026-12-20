{
  Config.Env - Process environment variables (Win32 UTF-16) and .env file loader/writer.
}
unit Config.Env;

interface

uses
  Classes;

type
  TEnvConfig = class
  private
    FKeys: TStringList;
    FVals: TStringList;
    function IndexOfKey(const AKey: string): Int;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Clear;
    function LoadFromText(const AText: string): Int;
    function LoadFromFile(const APath: string): Boolean;
    function SaveToFile(const APath: string): Boolean;
    function HasKey(const AKey: string): Boolean;
    function Get(const AKey: string; const ADefault: string = ''): string;
    procedure SetValue(const AKey, AValue: string);
    procedure Remove(const AKey: string);
    function Count(): Int;
    function KeyAt(AIndex: Int): string;
    function ValueAt(AIndex: Int): string;
    procedure ApplyToProcess(AOverwrite: Boolean = False);
  end;

function GetEnvVar(const AName: string; const ADefault: string = ''): string;
function SetEnvVar(const AName, AValue: string): Boolean;

implementation

uses
  SysUtils, StrUtils, Streams, Encoding.Utf16;

function env_GetEnvironmentVariableW(lpName, lpBuffer: Pointer; nSize: UInt32): UInt32;
  external 'kernel32' name 'GetEnvironmentVariableW';
function env_SetEnvironmentVariableW(lpName, lpValue: Pointer): Int32;
  external 'kernel32' name 'SetEnvironmentVariableW';

function ToWideZ(const S: string): string;
begin
  Result := Utf16Encode(S) + #0#0;
end;

function GetEnvVar(const AName: string; const ADefault: string = ''): string;
var
  WName, WBuf: string;
  Need, Got: UInt32;
begin
  if AName = '' then Exit(ADefault);
  WName := ToWideZ(AName);
  Need := env_GetEnvironmentVariableW(Pointer(WName), nil, 0);
  if Need = 0 then Exit(ADefault);
  SetLength(WBuf, Int(Need) * 2 + 4);
  Got := env_GetEnvironmentVariableW(Pointer(WName), Pointer(WBuf), Need);
  if Got = 0 then Exit(ADefault);
  Result := Utf16Decode(Pointer(WBuf), Int(Got));
end;

function SetEnvVar(const AName, AValue: string): Boolean;
var
  WName, WVal: string;
begin
  if AName = '' then Exit(False);
  WName := ToWideZ(AName);
  WVal := ToWideZ(AValue);
  Result := env_SetEnvironmentVariableW(Pointer(WName), Pointer(WVal)) <> 0;
end;

function StripOptionalQuotes(const AVal: string): string;
var
  N: Int;
begin
  Result := Trim(AVal);
  N := Length(Result);
  if N >= 2 then
  begin
    if ((UInt8(Result[0]) = 34) and (UInt8(Result[N - 1]) = 34)) or
       ((UInt8(Result[0]) = 39) and (UInt8(Result[N - 1]) = 39)) then
      Result := Copy(Result, 1, N - 2);
  end;
end;

constructor TEnvConfig.Create;
begin
  inherited Create();
  FKeys := TStringList.Create();
  FVals := TStringList.Create();
end;

destructor TEnvConfig.Destroy;
begin
  FVals.Free();
  FKeys.Free();
  inherited Destroy();
end;

procedure TEnvConfig.Clear;
begin
  FKeys.Clear();
  FVals.Clear();
end;

function TEnvConfig.IndexOfKey(const AKey: string): Int;
var
  I: Int;
begin
  for I := 0 to FKeys.Count - 1 do
    if SameText(FKeys.Strings[I], AKey) then Exit(I);
  Result := -1;
end;

function TEnvConfig.LoadFromText(const AText: string): Int;
var
  Lines: TStringList;
  I, EqPos: Int;
  Line, K, V: string;
begin
  Result := 0;
  Lines := TStringList.Create();
  try
    Lines.SetText(AText);
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines.Strings[I]);
      if Line = '' then Continue;
      if UInt8(Line[0]) = 35 then Continue; { '#' }
      if (Length(Line) > 7) and SameText(Copy(Line, 0, 7), 'export ') then
        Line := Trim(Copy(Line, 7, Length(Line) - 7));
      EqPos := Pos('=', Line);
      if EqPos <= 0 then Continue;
      K := Trim(Copy(Line, 0, EqPos));
      V := StripOptionalQuotes(Copy(Line, EqPos + 1, Length(Line) - (EqPos + 1)));
      if K <> '' then
      begin
        SetValue(K, V);
        Inc(Result);
      end;
    end;
  finally
    Lines.Free();
  end;
end;

function TEnvConfig.LoadFromFile(const APath: string): Boolean;
var
  FS: TFileInputStream;
  Sz: Int64;
  Txt: string;
begin
  if not FileExists(APath) then Exit(False);
  FS := TFileInputStream.Create(APath);
  try
    Sz := FS.Size();
    if Sz > 0 then
    begin
      SetLength(Txt, Int(Sz));
      FS.Read(PChar(Txt), Int(Sz));
    end
    else
      Txt := '';
  finally
    FS.Close();
    FS.Free();
  end;
  Clear();
  LoadFromText(Txt);
  Result := True;
end;

function TEnvConfig.SaveToFile(const APath: string): Boolean;
var
  SB: TStringBuilder;
  FS: TFileOutputStream;
  I: Int;
  OutTxt: string;
begin
  Result := False;
  SB := TStringBuilder.Create();
  try
    for I := 0 to FKeys.Count - 1 do
    begin
      SB.Append(FKeys.Strings[I]);
      SB.AppendByte(61);
      SB.Append(FVals.Strings[I]);
      SB.AppendByte(10);
    end;
    OutTxt := SB.ToString();
  finally
    SB.Free();
  end;
  FS := TFileOutputStream.Create(APath);
  try
    if Length(OutTxt) > 0 then
      FS.Write(PChar(Pointer(OutTxt)), Length(OutTxt));
    FS.Flush();
    Result := True;
  finally
    FS.Close();
    FS.Free();
  end;
end;

function TEnvConfig.HasKey(const AKey: string): Boolean;
begin
  Result := IndexOfKey(AKey) >= 0;
end;

function TEnvConfig.Get(const AKey: string; const ADefault: string = ''): string;
var
  Idx: Int;
begin
  Idx := IndexOfKey(AKey);
  if Idx >= 0 then Exit(FVals.Strings[Idx]);
  Result := ADefault;
end;

procedure TEnvConfig.SetValue(const AKey, AValue: string);
var
  Idx: Int;
begin
  if AKey = '' then Exit;
  Idx := IndexOfKey(AKey);
  if Idx >= 0 then
    FVals.Strings[Idx] := AValue
  else
  begin
    FKeys.Add(AKey);
    FVals.Add(AValue);
  end;
end;

procedure TEnvConfig.Remove(const AKey: string);
var
  Idx: Int;
begin
  Idx := IndexOfKey(AKey);
  if Idx >= 0 then
  begin
    FKeys.Delete(Idx);
    FVals.Delete(Idx);
  end;
end;

function TEnvConfig.Count(): Int;
begin
  Result := FKeys.Count;
end;

function TEnvConfig.KeyAt(AIndex: Int): string;
begin
  if (AIndex >= 0) and (AIndex < FKeys.Count) then
    Result := FKeys.Strings[AIndex]
  else
    Result := '';
end;

function TEnvConfig.ValueAt(AIndex: Int): string;
begin
  if (AIndex >= 0) and (AIndex < FVals.Count) then
    Result := FVals.Strings[AIndex]
  else
    Result := '';
end;

procedure TEnvConfig.ApplyToProcess(AOverwrite: Boolean = False);
var
  I: Int;
  Cur: string;
begin
  for I := 0 to FKeys.Count - 1 do
  begin
    if not AOverwrite then
    begin
      Cur := GetEnvVar(FKeys.Strings[I], #1);
      if Cur <> #1 then Continue;
    end;
    SetEnvVar(FKeys.Strings[I], FVals.Strings[I]);
  end;
end;

end.
