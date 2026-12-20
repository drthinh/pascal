{
  GUI IniFiles - Clean-Room Object Pascal INI Configuration File Classes
  Provides TCustomIniFile, TIniFile and TMemIniFile (UTF-8 without BOM).
  Role: Delphi VCL stateful API (used by libs/delphi IniFiles / System.IniFiles).
  For lightweight console/non-VCL code, prefer Config.Ini in libs/stdlib_ext.
}
unit gui.inifiles;

interface

uses
  gui.win32,
  gui.classes;

type
  TIniEntry = record
    Key: string;
    Value: string;
  end;

  TIniSection = record
    Name: string;
    Entries: array of TIniEntry;
  end;

  TCustomIniFile = class
  private
    FFileName: string;
  protected
    FSections: array of TIniSection;
    function FindSection(const ASection: string): Int;
    function EnsureSection(const ASection: string): Int;
    function FindKey(ASecIdx: Int; const AIdent: string): Int;
    procedure ParseContent(const AText: string);
    function RenderContent(): string;
    procedure LoadFromDisk;
    procedure SaveToDisk;
  public
    constructor Create(const AFileName: string); virtual;
    function ReadString(const ASection, AIdent, ADefault: string): string; virtual;
    procedure WriteString(const ASection, AIdent, AValue: string); virtual;
    function ReadInteger(const ASection, AIdent: string; ADefault: Int64): Int64; virtual;
    procedure WriteInteger(const ASection, AIdent: string; AValue: Int64); virtual;
    function ReadBool(const ASection, AIdent: string; ADefault: Boolean): Boolean; virtual;
    procedure WriteBool(const ASection, AIdent: string; AValue: Boolean); virtual;
    function ReadFloat(const ASection, AIdent: string; ADefault: Float64): Float64; virtual;
    procedure WriteFloat(const ASection, AIdent: string; AValue: Float64); virtual;
    procedure ReadSection(const ASection: string; AStrings: TStringItems); virtual;
    procedure ReadSections(AStrings: TStringItems); virtual;
    procedure ReadSectionValues(const ASection: string; AStrings: TStringItems); virtual;
    function SectionExists(const ASection: string): Boolean; virtual;
    function ValueExists(const ASection, AIdent: string): Boolean; virtual;
    procedure DeleteKey(const ASection, AIdent: string); virtual;
    procedure EraseSection(const ASection: string); virtual;
    procedure UpdateFile; virtual; abstract;
    property FileName: string read FFileName;
  end;

  TIniFile = class (TCustomIniFile)
  public
    constructor Create(const AFileName: string); override;
    procedure WriteString(const ASection, AIdent, AValue: string); override;
    procedure DeleteKey(const ASection, AIdent: string); override;
    procedure EraseSection(const ASection: string); override;
    procedure UpdateFile; override;
  end;

  TMemIniFile = class (TCustomIniFile)
  public
    constructor Create(const AFileName: string); override;
    procedure UpdateFile; override;
    procedure Clear;
    procedure SetStrings(AList: TStringItems);
    procedure GetStrings(AList: TStringItems);
  end;

implementation

function TrimAscii(const S: string): string;
var
  A, B: Int;
begin
  A := 0;
  B := Length(S) - 1;
  while (A <= B) and (UInt32(S[A]) <= 32) do Inc(A);
  while (B >= A) and (UInt32(S[B]) <= 32) do Dec(B);
  if B < A then Exit('');
  Result := Copy(S, A, B - A + 1);
end;

function SameAscii(const A, B: string): Boolean;
begin
  Result := UpperAsciiStr(A) = UpperAsciiStr(B);
end;

{ TCustomIniFile }

constructor TCustomIniFile.Create(const AFileName: string);
begin
  inherited Create();
  FFileName := AFileName;
  SetLength(FSections, 0);
end;

function TCustomIniFile.FindSection(const ASection: string): Int;
var
  I: Int;
begin
  for I := 0 to Length(FSections) - 1 do
    if SameAscii(FSections[I].Name, ASection) then
      Exit(I);
  Result := -1;
end;

function TCustomIniFile.EnsureSection(const ASection: string): Int;
var
  N: Int;
begin
  Result := FindSection(ASection);
  if Result >= 0 then Exit;
  N := Length(FSections);
  SetLength(FSections, N + 1);
  FSections[N].Name := ASection;
  SetLength(FSections[N].Entries, 0);
  Result := N;
end;

function TCustomIniFile.FindKey(ASecIdx: Int; const AIdent: string): Int;
var
  I: Int;
begin
  if (ASecIdx < 0) or (ASecIdx >= Length(FSections)) then Exit(-1);
  for I := 0 to Length(FSections[ASecIdx].Entries) - 1 do
    if SameAscii(FSections[ASecIdx].Entries[I].Key, AIdent) then
      Exit(I);
  Result := -1;
end;

procedure TCustomIniFile.ParseContent(const AText: string);
var
  I, Start, L, CurSec, EqPos, KIdx, M: Int;
  Line, SecName, KName, KVal: string;
  Clean: string;
begin
  SetLength(FSections, 0);
  Clean := AText;
  if (Length(Clean) >= 3) and (Clean[0] = $EF) and (Clean[1] = $BB) and (Clean[2] = $BF) then
    Clean := Copy(Clean, 3, Length(Clean) - 3);
  CurSec := -1;
  L := Length(Clean);
  Start := 0;
  I := 0;
  while I <= L do
  begin
    if (I = L) or (Clean[I] = 10) then
    begin
      Line := TrimAscii(Copy(Clean, Start, I - Start));
      Start := I + 1;
      if Line <> '' then
      begin
        if (Line[0] = Ord(';')) or (Line[0] = Ord('#')) then
        begin
          { comment ignored }
        end
        else if (Line[0] = Ord('[')) and (Line[Length(Line) - 1] = Ord(']')) then
        begin
          SecName := TrimAscii(Copy(Line, 1, Length(Line) - 2));
          if SecName <> '' then
            CurSec := EnsureSection(SecName);
        end
        else
        begin
          EqPos := Pos('=', Line);
          if EqPos > 0 then
          begin
            KName := TrimAscii(Copy(Line, 0, EqPos));
            KVal := TrimAscii(Copy(Line, EqPos + 1, Length(Line) - (EqPos + 1)));
            if KName <> '' then
            begin
              if CurSec < 0 then
                CurSec := EnsureSection('');
              KIdx := FindKey(CurSec, KName);
              if KIdx >= 0 then
                FSections[CurSec].Entries[KIdx].Value := KVal
              else
              begin
                M := Length(FSections[CurSec].Entries);
                SetLength(FSections[CurSec].Entries, M + 1);
                FSections[CurSec].Entries[M].Key := KName;
                FSections[CurSec].Entries[M].Value := KVal;
              end;
            end;
          end;
        end;
      end;
    end;
    Inc(I);
  end;
end;

function TCustomIniFile.RenderContent(): string;
var
  I, J: Int;
begin
  Result := '';
  for I := 0 to Length(FSections) - 1 do
  begin
    if FSections[I].Name <> '' then
      Result := Result + '[' + FSections[I].Name + ']' + #13#10;
    for J := 0 to Length(FSections[I].Entries) - 1 do
      Result := Result + FSections[I].Entries[J].Key + '=' +
        FSections[I].Entries[J].Value + #13#10;
    Result := Result + #13#10;
  end;
end;

procedure TCustomIniFile.LoadFromDisk;
var
  WF: TWideBuf;
  H: Pointer;
  Sz, Got: UInt32;
  Buf: string;
begin
  SetLength(FSections, 0);
  if FFileName = '' then Exit;
  WF := Utf8ToWide(FFileName);
  H := CreateFileW(WidePtr(WF), GENERIC_READ, FILE_SHARE_READ, nil,
    OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nil);
  if H = Pointer(Int64(-1)) then Exit;
  try
    Sz := GetFileSize(H, nil);
    if (Sz > 0) and (Sz < $10000000) then
    begin
      SetLength(Buf, Int(Sz));
      Got := 0;
      if ReadFile(H, PChar(Buf), Sz, @Got, nil) <> 0 then
      begin
        if Got < Sz then
          Buf := Copy(Buf, 0, Int(Got));
        ParseContent(Buf);
      end;
    end;
  finally
    CloseHandle(H);
  end;
end;

procedure TCustomIniFile.SaveToDisk;
var
  WF: TWideBuf;
  H: Pointer;
  Data: string;
  Written: UInt32;
begin
  if FFileName = '' then Exit;
  Data := RenderContent();
  WF := Utf8ToWide(FFileName);
  H := CreateFileW(WidePtr(WF), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if H = Pointer(Int64(-1)) then Exit;
  try
    Written := 0;
    if Length(Data) > 0 then
      WriteFile(H, PChar(Data), UInt32(Length(Data)), @Written, nil);
  finally
    CloseHandle(H);
  end;
end;

function TCustomIniFile.ReadString(const ASection, AIdent, ADefault: string): string;
var
  SI, KI: Int;
begin
  SI := FindSection(ASection);
  KI := FindKey(SI, AIdent);
  if KI < 0 then Exit(ADefault);
  Result := FSections[SI].Entries[KI].Value;
end;

procedure TCustomIniFile.WriteString(const ASection, AIdent, AValue: string);
var
  SI, KI, M: Int;
begin
  SI := EnsureSection(ASection);
  KI := FindKey(SI, AIdent);
  if KI >= 0 then
    FSections[SI].Entries[KI].Value := AValue
  else
  begin
    M := Length(FSections[SI].Entries);
    SetLength(FSections[SI].Entries, M + 1);
    FSections[SI].Entries[M].Key := AIdent;
    FSections[SI].Entries[M].Value := AValue;
  end;
end;

function TCustomIniFile.ReadInteger(const ASection, AIdent: string; ADefault: Int64): Int64;
var
  S: string;
begin
  S := ReadString(ASection, AIdent, '');
  if S = '' then Exit(ADefault);
  Result := StrToIntTiny(S, ADefault);
end;

procedure TCustomIniFile.WriteInteger(const ASection, AIdent: string; AValue: Int64);
begin
  WriteString(ASection, AIdent, IntToStrTiny(AValue));
end;

function TCustomIniFile.ReadBool(const ASection, AIdent: string; ADefault: Boolean): Boolean;
var
  S: string;
begin
  S := UpperAsciiStr(TrimAscii(ReadString(ASection, AIdent, '')));
  if (S = '1') or (S = 'TRUE') or (S = 'YES') then Exit(True);
  if (S = '0') or (S = 'FALSE') or (S = 'NO') then Exit(False);
  Result := ADefault;
end;

procedure TCustomIniFile.WriteBool(const ASection, AIdent: string; AValue: Boolean);
begin
  if AValue then WriteString(ASection, AIdent, '1')
  else WriteString(ASection, AIdent, '0');
end;

function TCustomIniFile.ReadFloat(const ASection, AIdent: string; ADefault: Float64): Float64;
var
  S: string;
  I, N, DotPos: Int;
  Neg: Boolean;
  IntPart, FracDiv, FracPart: Float64;
  C: UInt32;
begin
  S := TrimAscii(ReadString(ASection, AIdent, ''));
  N := Length(S);
  if N = 0 then Exit(ADefault);
  I := 0;
  Neg := False;
  if S[0] = Ord('-') then begin Neg := True; Inc(I); end
  else if S[0] = Ord('+') then Inc(I);
  if I >= N then Exit(ADefault);
  DotPos := -1;
  IntPart := 0.0;
  FracPart := 0.0;
  FracDiv := 1.0;
  while I < N do
  begin
    C := UInt32(S[I]);
    if (C = Ord('.')) and (DotPos < 0) then
      DotPos := I
    else if (C >= 48) and (C <= 57) then
    begin
      if DotPos < 0 then
        IntPart := IntPart * 10.0 + Float64(C - 48)
      else
      begin
        FracDiv := FracDiv * 10.0;
        FracPart := FracPart + Float64(C - 48) / FracDiv;
      end;
    end
    else
      Exit(ADefault);
    Inc(I);
  end;
  Result := IntPart + FracPart;
  if Neg then Result := -Result;
end;

procedure TCustomIniFile.WriteFloat(const ASection, AIdent: string; AValue: Float64);
var
  Neg: Boolean;
  AbsV: Float64;
  Wh, Fr: Int64;
  FrStr: string;
begin
  Neg := AValue < 0.0;
  if Neg then AbsV := -AValue else AbsV := AValue;
  Wh := Trunc(AbsV);
  Fr := Trunc((AbsV - Float64(Wh)) * 1000000.0 + 0.5);
  if Fr >= 1000000 then
  begin
    Inc(Wh);
    Fr := Fr - 1000000;
  end;
  if Fr = 0 then
    FrStr := ''
  else
  begin
    FrStr := IntToStrTiny(Fr);
    while Length(FrStr) < 6 do
      FrStr := '0' + FrStr;
    while (Length(FrStr) > 0) and (FrStr[Length(FrStr) - 1] = Ord('0')) do
      FrStr := Copy(FrStr, 0, Length(FrStr) - 1);
  end;
  if FrStr <> '' then
    FrStr := IntToStrTiny(Wh) + '.' + FrStr
  else
    FrStr := IntToStrTiny(Wh);
  if Neg and (Wh > 0) then FrStr := '-' + FrStr
  else if Neg and (Fr > 0) then FrStr := '-' + FrStr;
  WriteString(ASection, AIdent, FrStr);
end;

procedure TCustomIniFile.ReadSection(const ASection: string; AStrings: TStringItems);
var
  SI, I: Int;
begin
  if AStrings = nil then Exit;
  AStrings.Clear();
  SI := FindSection(ASection);
  if SI < 0 then Exit;
  for I := 0 to Length(FSections[SI].Entries) - 1 do
    AStrings.Add(FSections[SI].Entries[I].Key);
end;

procedure TCustomIniFile.ReadSections(AStrings: TStringItems);
var
  I: Int;
begin
  if AStrings = nil then Exit;
  AStrings.Clear();
  for I := 0 to Length(FSections) - 1 do
    if FSections[I].Name <> '' then
      AStrings.Add(FSections[I].Name);
end;

procedure TCustomIniFile.ReadSectionValues(const ASection: string; AStrings: TStringItems);
var
  SI, I: Int;
begin
  if AStrings = nil then Exit;
  AStrings.Clear();
  SI := FindSection(ASection);
  if SI < 0 then Exit;
  for I := 0 to Length(FSections[SI].Entries) - 1 do
    AStrings.Add(FSections[SI].Entries[I].Key + '=' + FSections[SI].Entries[I].Value);
end;

function TCustomIniFile.SectionExists(const ASection: string): Boolean;
begin
  Result := FindSection(ASection) >= 0;
end;

function TCustomIniFile.ValueExists(const ASection, AIdent: string): Boolean;
var
  SI: Int;
begin
  SI := FindSection(ASection);
  Result := FindKey(SI, AIdent) >= 0;
end;

procedure TCustomIniFile.DeleteKey(const ASection, AIdent: string);
var
  SI, KI, I, N: Int;
begin
  SI := FindSection(ASection);
  KI := FindKey(SI, AIdent);
  if KI < 0 then Exit;
  N := Length(FSections[SI].Entries);
  for I := KI to N - 2 do
    FSections[SI].Entries[I] := FSections[SI].Entries[I + 1];
  SetLength(FSections[SI].Entries, N - 1);
end;

procedure TCustomIniFile.EraseSection(const ASection: string);
var
  SI, I, N: Int;
begin
  SI := FindSection(ASection);
  if SI < 0 then Exit;
  N := Length(FSections);
  for I := SI to N - 2 do
    FSections[I] := FSections[I + 1];
  SetLength(FSections, N - 1);
end;

{ TIniFile }

constructor TIniFile.Create(const AFileName: string);
begin
  inherited Create(AFileName);
  LoadFromDisk();
end;

procedure TIniFile.WriteString(const ASection, AIdent, AValue: string);
begin
  inherited WriteString(ASection, AIdent, AValue);
  SaveToDisk();
end;

procedure TIniFile.DeleteKey(const ASection, AIdent: string);
begin
  inherited DeleteKey(ASection, AIdent);
  SaveToDisk();
end;

procedure TIniFile.EraseSection(const ASection: string);
begin
  inherited EraseSection(ASection);
  SaveToDisk();
end;

procedure TIniFile.UpdateFile;
begin
  SaveToDisk();
end;

{ TMemIniFile }

constructor TMemIniFile.Create(const AFileName: string);
begin
  inherited Create(AFileName);
  if AFileName <> '' then
    LoadFromDisk();
end;

procedure TMemIniFile.UpdateFile;
begin
  SaveToDisk();
end;

procedure TMemIniFile.Clear;
begin
  SetLength(FSections, 0);
end;

procedure TMemIniFile.SetStrings(AList: TStringItems);
var
  S: string;
  I: Int;
begin
  Clear();
  if AList = nil then Exit;
  S := '';
  for I := 0 to AList.Count() - 1 do
    S := S + AList.GetString(I) + #10;
  ParseContent(S);
end;

procedure TMemIniFile.GetStrings(AList: TStringItems);
var
  I, J: Int;
begin
  if AList = nil then Exit;
  AList.Clear();
  for I := 0 to Length(FSections) - 1 do
  begin
    if FSections[I].Name <> '' then
      AList.Add('[' + FSections[I].Name + ']');
    for J := 0 to Length(FSections[I].Entries) - 1 do
      AList.Add(FSections[I].Entries[J].Key + '=' + FSections[I].Entries[J].Value);
  end;
end;

end.
