{
  Config.Ini - Section-aware INI file parser and writer preserving spaces after '='.
  Role: Lightweight console/non-VCL API (uses Classes.TStringList).
  For Delphi VCL compatibility (TCustomIniFile/TMemIniFile), use gui.inifiles in libs/gui.
}
unit Config.Ini;

interface

uses
  Classes;

type
  TIniSection = class
  private
    FName: string;
    FKeys: TStringList;
    FVals: TStringList;
  public
    constructor Create(const AName: string);
    destructor Destroy; override;
    function IndexOfKey(const AKey: string): Int;
    property Name: string read FName;
    property Keys: TStringList read FKeys;
    property Vals: TStringList read FVals;
  end;

  TIniFile = class
  private
    FSections: array of TIniSection;
    FFilePath: string;
    function FindSection(const ASection: string): TIniSection;
    function EnsureSection(const ASection: string): TIniSection;
  public
    constructor Create(const AFilePath: string = '');
    destructor Destroy; override;
    procedure Clear;
    procedure LoadFromText(const AText: string);
    function LoadFromFile(const APath: string = ''): Boolean;
    function ToText(): string;
    function SaveToFile(const APath: string = ''): Boolean;

    function SectionExists(const ASection: string): Boolean;
    function ValueExists(const ASection, AKey: string): Boolean;
    function ReadString(const ASection, AKey: string;
      const ADefault: string = ''): string;
    procedure WriteString(const ASection, AKey, AValue: string);
    function ReadInt(const ASection, AKey: string; ADefault: Int64 = 0): Int64;
    procedure WriteInt(const ASection, AKey: string; AValue: Int64);
    function ReadBool(const ASection, AKey: string;
      ADefault: Boolean = False): Boolean;
    procedure WriteBool(const ASection, AKey: string; AValue: Boolean);
    procedure ReadSection(const ASection: string; ADest: TStringList);
    procedure ReadSectionValues(const ASection: string; ADest: TStringList);
    procedure ReadSections(ADest: TStringList);
    procedure DeleteKey(const ASection, AKey: string);
    procedure EraseSection(const ASection: string);

    property FilePath: string read FFilePath write FFilePath;
  end;

implementation

uses
  SysUtils, StrUtils, Streams;

function UnquoteIniVal(const AVal: string): string;
var
  N: Int;
begin
  Result := Trim(AVal);
  N := Length(Result);
  if (N >= 2) and (UInt8(Result[0]) = 34) and (UInt8(Result[N - 1]) = 34) then
    Result := Copy(Result, 1, N - 2);
end;

constructor TIniSection.Create(const AName: string);
begin
  inherited Create();
  FName := AName;
  FKeys := TStringList.Create();
  FVals := TStringList.Create();
end;

destructor TIniSection.Destroy;
begin
  FVals.Free();
  FKeys.Free();
  inherited Destroy();
end;

function TIniSection.IndexOfKey(const AKey: string): Int;
var
  I: Int;
begin
  for I := 0 to FKeys.Count - 1 do
    if SameText(FKeys.Strings[I], AKey) then Exit(I);
  Result := -1;
end;

constructor TIniFile.Create(const AFilePath: string = '');
begin
  inherited Create();
  FFilePath := AFilePath;
  SetLength(FSections, 0);
  if (FFilePath <> '') and FileExists(FFilePath) then
    LoadFromFile(FFilePath);
end;

destructor TIniFile.Destroy;
begin
  Clear();
  inherited Destroy();
end;

procedure TIniFile.Clear;
var
  I: Int;
begin
  for I := 0 to Length(FSections) - 1 do
    FSections[I].Free();
  SetLength(FSections, 0);
end;

function TIniFile.FindSection(const ASection: string): TIniSection;
var
  I: Int;
begin
  for I := 0 to Length(FSections) - 1 do
    if SameText(FSections[I].Name, ASection) then Exit(FSections[I]);
  Result := nil;
end;

function TIniFile.EnsureSection(const ASection: string): TIniSection;
var
  N: Int;
begin
  Result := FindSection(ASection);
  if Result <> nil then Exit;
  Result := TIniSection.Create(ASection);
  N := Length(FSections);
  SetLength(FSections, N + 1);
  FSections[N] := Result;
end;

procedure TIniFile.LoadFromText(const AText: string);
var
  Lines: TStringList;
  I, EqPos, N: Int;
  Line, CurSec, K, V: string;
begin
  Clear();
  CurSec := '';
  Lines := TStringList.Create();
  try
    Lines.SetText(AText);
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines.Strings[I]);
      if (I = 0) and (Length(Line) >= 3) and
        (UInt8(Line[0]) = $EF) and (UInt8(Line[1]) = $BB) and (UInt8(Line[2]) = $BF) then
        Line := Trim(Copy(Line, 3, Length(Line) - 3));
      if Line = '' then Continue;
      if (UInt8(Line[0]) = 35) or (UInt8(Line[0]) = 59) then Continue; { '#' or ';' }
      N := Length(Line);
      if (UInt8(Line[0]) = 91) and (UInt8(Line[N - 1]) = 93) then { '[...]' }
      begin
        CurSec := Trim(Copy(Line, 1, N - 2));
        EnsureSection(CurSec);
        Continue;
      end;
      EqPos := Pos('=', Line);
      if EqPos <= 0 then Continue;
      K := Trim(Copy(Line, 0, EqPos));
      V := UnquoteIniVal(Copy(Line, EqPos + 1, N - (EqPos + 1)));
      if K <> '' then
        WriteString(CurSec, K, V);
    end;
  finally
    Lines.Free();
  end;
end;

function TIniFile.LoadFromFile(const APath: string = ''): Boolean;
var
  UsePath, Txt: string;
  FS: TFileInputStream;
  Sz: Int64;
begin
  if APath <> '' then UsePath := APath else UsePath := FFilePath;
  if (UsePath = '') or (not FileExists(UsePath)) then Exit(False);
  FFilePath := UsePath;
  FS := TFileInputStream.Create(UsePath);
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
  LoadFromText(Txt);
  Result := True;
end;

function TIniFile.ToText(): string;
var
  SB: TStringBuilder;
  I, J: Int;
  Sec: TIniSection;
begin
  SB := TStringBuilder.Create();
  try
    for I := 0 to Length(FSections) - 1 do
    begin
      Sec := FSections[I];
      if I > 0 then SB.AppendByte(10);
      if Sec.Name <> '' then
      begin
        SB.AppendByte(91);
        SB.Append(Sec.Name);
        SB.AppendByte(93);
        SB.AppendByte(10);
      end;
      for J := 0 to Sec.Keys.Count - 1 do
      begin
        SB.Append(Sec.Keys.Strings[J]);
        SB.AppendByte(61);
        SB.Append(Sec.Vals.Strings[J]);
        SB.AppendByte(10);
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function TIniFile.SaveToFile(const APath: string = ''): Boolean;
var
  UsePath, Txt: string;
  FS: TFileOutputStream;
begin
  if APath <> '' then UsePath := APath else UsePath := FFilePath;
  if UsePath = '' then Exit(False);
  FFilePath := UsePath;
  Txt := ToText();
  FS := TFileOutputStream.Create(UsePath);
  try
    if Length(Txt) > 0 then
      FS.Write(PChar(Pointer(Txt)), Length(Txt));
    FS.Flush();
    Result := True;
  finally
    FS.Close();
    FS.Free();
  end;
end;

function TIniFile.SectionExists(const ASection: string): Boolean;
begin
  Result := FindSection(ASection) <> nil;
end;

function TIniFile.ValueExists(const ASection, AKey: string): Boolean;
var
  Sec: TIniSection;
begin
  Sec := FindSection(ASection);
  if Sec = nil then Exit(False);
  Result := Sec.IndexOfKey(AKey) >= 0;
end;

function TIniFile.ReadString(const ASection, AKey: string;
  const ADefault: string = ''): string;
var
  Sec: TIniSection;
  Idx: Int;
begin
  Sec := FindSection(ASection);
  if Sec = nil then Exit(ADefault);
  Idx := Sec.IndexOfKey(AKey);
  if Idx >= 0 then Exit(Sec.Vals.Strings[Idx]);
  Result := ADefault;
end;

procedure TIniFile.WriteString(const ASection, AKey, AValue: string);
var
  Sec: TIniSection;
  Idx: Int;
begin
  if AKey = '' then Exit;
  Sec := EnsureSection(ASection);
  Idx := Sec.IndexOfKey(AKey);
  if Idx >= 0 then
    Sec.Vals.Strings[Idx] := AValue
  else
  begin
    Sec.Keys.Add(AKey);
    Sec.Vals.Add(AValue);
  end;
end;

function TIniFile.ReadInt(const ASection, AKey: string; ADefault: Int64 = 0): Int64;
var
  S: string;
begin
  S := Trim(ReadString(ASection, AKey, ''));
  if S = '' then Exit(ADefault);
  Result := StrToInt64Def(S, ADefault);
end;

procedure TIniFile.WriteInt(const ASection, AKey: string; AValue: Int64);
begin
  WriteString(ASection, AKey, IntToStr(AValue));
end;

function TIniFile.ReadBool(const ASection, AKey: string;
  ADefault: Boolean = False): Boolean;
var
  S: string;
begin
  S := LowerCase(Trim(ReadString(ASection, AKey, '')));
  if S = '' then Exit(ADefault);
  if (S = '1') or (S = 'true') or (S = 'yes') or (S = 'on') then Exit(True);
  if (S = '0') or (S = 'false') or (S = 'no') or (S = 'off') then Exit(False);
  Result := ADefault;
end;

procedure TIniFile.WriteBool(const ASection, AKey: string; AValue: Boolean);
begin
  if AValue then WriteString(ASection, AKey, 'true')
  else WriteString(ASection, AKey, 'false');
end;

procedure TIniFile.ReadSection(const ASection: string; ADest: TStringList);
var
  Sec: TIniSection;
  I: Int;
begin
  if ADest = nil then Exit;
  ADest.Clear();
  Sec := FindSection(ASection);
  if Sec = nil then Exit;
  for I := 0 to Sec.Keys.Count - 1 do
    ADest.Add(Sec.Keys.Strings[I]);
end;

procedure TIniFile.ReadSectionValues(const ASection: string; ADest: TStringList);
var
  Sec: TIniSection;
  I: Int;
begin
  if ADest = nil then Exit;
  ADest.Clear();
  Sec := FindSection(ASection);
  if Sec = nil then Exit;
  for I := 0 to Sec.Keys.Count - 1 do
    ADest.Add(Sec.Keys.Strings[I] + '=' + Sec.Vals.Strings[I]);
end;

procedure TIniFile.ReadSections(ADest: TStringList);
var
  I: Int;
begin
  if ADest = nil then Exit;
  ADest.Clear();
  for I := 0 to Length(FSections) - 1 do
    if FSections[I].Name <> '' then
      ADest.Add(FSections[I].Name);
end;

procedure TIniFile.DeleteKey(const ASection, AKey: string);
var
  Sec: TIniSection;
  Idx: Int;
begin
  Sec := FindSection(ASection);
  if Sec = nil then Exit;
  Idx := Sec.IndexOfKey(AKey);
  if Idx >= 0 then
  begin
    Sec.Keys.Delete(Idx);
    Sec.Vals.Delete(Idx);
  end;
end;

procedure TIniFile.EraseSection(const ASection: string);
var
  I, J, N: Int;
begin
  N := Length(FSections);
  for I := 0 to N - 1 do
  begin
    if SameText(FSections[I].Name, ASection) then
    begin
      FSections[I].Free();
      for J := I to N - 2 do
        FSections[J] := FSections[J + 1];
      SetLength(FSections, N - 1);
      Exit;
    end;
  end;
end;

end.
