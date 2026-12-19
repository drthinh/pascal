{
  pasfmt 2.1.0 — Clean-room gofmt-style Object Pascal Formatter & Style Checker
  Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)
  Wave 1 (2.1.0) safety & structure fixes:
  - Tabs inside string literals / asm are preserved byte-for-byte (never rewritten)
  - Nested routines indent correctly (begin aligned with its own procedure/function)
  - Statement body after a multi-line condition indents from the statement start
  - --stdin / '-' input, atomic file replace (tmp + MoveFileEx), .dpr/.lpr/.dpk support
  - '// pasfmt:off' ... '// pasfmt:on' regions are copied verbatim
  - Token-equivalence verification before any write (--no-verify to skip)
  Features:
  - UTF-8 BOM stripping, CRLF/CR->LF normalization, trailing whitespace removal
  - Single blank-line collapsing, guaranteed single LF at EOF, long-line check
  - Lexer-aware lowercase reserved Pascal keywords & canonical token spacing
    (binary ops, unary +/-, generic <...>, deref/ptr ^, @, :, ;, ., .., parens)
  - Structural block indentation (program/unit, uses/type/const/var, class/record/object,
    begin/end, try/finally/except, repeat/until, case/of, multi-line continuations)
    while preserving strings, multi-line comments, directives, and asm..end verbatim
  - CLI modes compatible with gofmt: -w/--write/--fix, --check, -l/--list, -d/--diff,
    --stdout, --indent=N, --no-indent, --strict, --max-line=N
}
program pasfmt;

uses
  SysUtils, StrUtils, Classes, Streams;

const
  PASFMT_VERSION = '2.1.0';
  MOVEFILE_REPLACE_EXISTING = 1;
  STD_INPUT_HANDLE_N = -10;
  PASFMT_AUTHOR = 'Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)';
  FILE_ATTRIBUTE_DIRECTORY = $10;
  INVALID_HANDLE_VALUE_U64 = UInt64($FFFFFFFFFFFFFFFF);
  MAX_BLOCK_STACK = 256;

type
  TWin32FileAttrData = record
    DwFileAttributes: UInt32;
    FtCreationTimeLo: UInt32;
    FtCreationTimeHi: UInt32;
    FtLastAccessTimeLo: UInt32;
    FtLastAccessTimeHi: UInt32;
    FtLastWriteTimeLo: UInt32;
    FtLastWriteTimeHi: UInt32;
    NFileSizeHigh: UInt32;
    NFileSizeLow: UInt32;
  end;

  TWin32FindDataW = record
    DwFileAttributes: UInt32;
    FtCreationTimeLo: UInt32;
    FtCreationTimeHi: UInt32;
    FtLastAccessTimeLo: UInt32;
    FtLastAccessTimeHi: UInt32;
    FtLastWriteTimeLo: UInt32;
    FtLastWriteTimeHi: UInt32;
    NFileSizeHigh: UInt32;
    NFileSizeLow: UInt32;
    DwReserved0: UInt32;
    DwReserved1: UInt32;
    CFileName: array[0..259] of UInt16;
    CAlternateFileName: array[0..13] of UInt16;
  end;

  TWideBuf = array of UInt16;

  TTokKind = (tkIdent, tkNumber, tkString, tkComment, tkDirective, tkOp, tkAsmRaw);

  TLineTok = record
    Kind: TTokKind;
    Text: string;
    Low: string;
    IsKw: Boolean;
    IsUnary: Boolean;
    IsGeneric: Boolean;
    IsPrefixCaret: Boolean;
    PrevWasDot: Boolean;
  end;
  TTokArray = array of TLineTok;

  TParsedLine = record
    RawLine: string;
    LeadingSpaces: Int32;
    StartsInComment: Boolean;
    StartsInAsm: Boolean;
    Origin: Int32;
    Toks: TTokArray;
  end;
  TParsedLineArray = array of TParsedLine;
  TBoolArray = array of Boolean;
  TInt32Array = array of Int32;

  TIndentKind = (
    ikSection,
    ikRoutine,
    ikClass,
    ikRecord,
    ikBegin,
    ikTry,
    ikRepeat,
    ikCase,
    ikAsm
  );

  TBlockEntry = record
    Kind: TIndentKind;
    BaseIndent: Int32;
    BodyIndent: Int32;
    Sec: Int32;
  end;

  TFormatOpts = record
    MaxLineLen: Int32;
    IndentWidth: Int32;
    DoIndent: Boolean;
    Verify: Boolean;
    SplitStmts: Boolean;
    BlankRules: Boolean;
    Wrap: Boolean;
    SortUses: Boolean;
    Align: Boolean;
    RangeFrom: Int32;
    RangeTo: Int32;
  end;

  TFileCheckStats = record
    HadBom: Boolean;
    CrlfCount: Int32;
    CrOnlyCount: Int32;
    TabCount: Int32;
    TrailingWsLines: Int32;
    MultiBlankCount: Int32;
    NoFinalNewline: Boolean;
    UpperKwCount: Int32;
    SpacingLines: Int32;
    IndentLines: Int32;
    LongLineCount: Int32;
    FirstLongLine: Int32;
    Changed: Boolean;
    VerifyError: string;
  end;

function SetConsoleOutputCP(wCodePageID: UInt32): Int32;
external 'kernel32' name 'SetConsoleOutputCP';
function GetFileAttributesExW(lpFileName: Pointer; fInfoLevelId: Int32;
  lpFileInformation: Pointer): Int32;
external 'kernel32' name 'GetFileAttributesExW';
function FindFirstFileW(lpFileName: Pointer; lpFindFileData: Pointer): Pointer;
external 'kernel32' name 'FindFirstFileW';
function FindNextFileW(hFindFile: Pointer; lpFindFileData: Pointer): Int32;
external 'kernel32' name 'FindNextFileW';
function FindClose(hFindFile: Pointer): Int32;
external 'kernel32' name 'FindClose';
function MoveFileExW(lpExistingFileName: Pointer; lpNewFileName: Pointer;
  dwFlags: UInt32): Int32;
external 'kernel32' name 'MoveFileExW';
function DeleteFileW(lpFileName: Pointer): Int32;
external 'kernel32' name 'DeleteFileW';
function GetStdHandle(nStdHandle: Int32): Pointer;
external 'kernel32' name 'GetStdHandle';
function ReadFile(hFile: Pointer; lpBuffer: Pointer; nNumberOfBytesToRead: UInt32;
  lpNumberOfBytesRead: Pointer; lpOverlapped: Pointer): Int32;
external 'kernel32' name 'ReadFile';

function Utf8ToWide(const S: string): TWideBuf;
var
  I, N, Cap, OutLen: Int;
  B, B2, B3, B4, Cp: UInt32;
begin
  N := Length(S);
  Cap := N + 2;
  SetLength(Result, Cap);
  OutLen := 0;
  I := 0;
  while I < N do
  begin
    B := UInt32(S[I]) and $FF;
    if B < $80 then
    begin
      Cp := B;
      Inc(I);
    end
    else if (B and $E0) = $C0 then
    begin
      if I + 1 < N then B2 := UInt32(S[I + 1]) and $3F else B2 := 0;
      Cp := ((B and $1F) shl 6) or B2;
      I := I + 2;
    end
    else if (B and $F0) = $E0 then
    begin
      if I + 1 < N then B2 := UInt32(S[I + 1]) and $3F else B2 := 0;
      if I + 2 < N then B3 := UInt32(S[I + 2]) and $3F else B3 := 0;
      Cp := ((B and $0F) shl 12) or (B2 shl 6) or B3;
      I := I + 3;
    end
    else
    begin
      if I + 1 < N then B2 := UInt32(S[I + 1]) and $3F else B2 := 0;
      if I + 2 < N then B3 := UInt32(S[I + 2]) and $3F else B3 := 0;
      if I + 3 < N then B4 := UInt32(S[I + 3]) and $3F else B4 := 0;
      Cp := ((B and $07) shl 18) or (B2 shl 12) or (B3 shl 6) or B4;
      I := I + 4;
    end;
    if OutLen + 3 >= Cap then
    begin
      Cap := Cap * 2 + 8;
      SetLength(Result, Cap);
    end;
    if Cp <= $FFFF then
    begin
      Result[OutLen] := UInt16(Cp);
      Inc(OutLen);
    end
    else
    begin
      Cp := Cp - $10000;
      Result[OutLen] := UInt16($D800 + (Cp shr 10));
      Result[OutLen + 1] := UInt16($DC00 + (Cp and $3FF));
      OutLen := OutLen + 2;
    end;
  end;
  Result[OutLen] := 0;
  SetLength(Result, OutLen + 1);
end;

function WideToUtf8(const AW: array of UInt16): string;
var
  SB: TStringBuilder;
  I, Len: Int;
  W, W2, Cp: UInt32;
begin
  Len := Length(AW);
  SB := TStringBuilder.Create();
  try
    I := 0;
    while (I < Len) and (AW[I] <> 0) do
    begin
      W := UInt32(AW[I]);
      Inc(I);
      if (W >= $D800) and (W <= $DBFF) and (I < Len) and (AW[I] <> 0) then
      begin
        W2 := UInt32(AW[I]);
        if (W2 >= $DC00) and (W2 <= $DFFF) then
        begin
          Cp := $10000 + (((W - $D800) shl 10) or (W2 - $DC00));
          Inc(I);
          SB.AppendByte(Byte($F0 or (Cp shr 18)));
          SB.AppendByte(Byte($80 or ((Cp shr 12) and $3F)));
          SB.AppendByte(Byte($80 or ((Cp shr 6) and $3F)));
          SB.AppendByte(Byte($80 or (Cp and $3F)));
          Continue;
        end;
      end;
      if W < $80 then
        SB.AppendByte(Byte(W))
      else if W < $800 then
      begin
        SB.AppendByte(Byte($C0 or (W shr 6)));
        SB.AppendByte(Byte($80 or (W and $3F)));
      end
      else
      begin
        SB.AppendByte(Byte($E0 or (W shr 12)));
        SB.AppendByte(Byte($80 or ((W shr 6) and $3F)));
        SB.AppendByte(Byte($80 or (W and $3F)));
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function IsDirPath(const APath: string): Boolean;
var
  W: TWideBuf;
  Attr: TWin32FileAttrData;
begin
  W := Utf8ToWide(APath);
  if GetFileAttributesExW(@W[0], 0, @Attr) = 0 then Exit(False);
  Result := (Attr.DwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0;
end;

function IsPascalSourceFile(const AName: string): Boolean;
var
  Ext: string;
begin
  Ext := LowerCase(ExtractFileExt(AName));
  Result := (Ext = '.pas') or (Ext = '.pp') or (Ext = '.inc') or
    (Ext = '.dpr') or (Ext = '.lpr') or (Ext = '.dpk');
end;

function IsExcludedDirName(const AName: string; AIncludeUpstream: Boolean): Boolean;
var
  Low: string;
begin
  Low := LowerCase(AName);
  if (Low = '.git') or (Low = '.pbuild-cache') or (Low = '.test-work') or
    (Low = '.blaise-test-work') or (Low = 'bin') or (Low = 'release') then
    Exit(True);
  if not AIncludeUpstream then
  begin
    if (Low = 'blaise-master') or (Low = 'tools/opdebugger-master') or
      (Low = 'synedit-master') or (Low = 'scintilla') or (Low = 'lexilla') or
      (Low = 'hexagram-master') or (Low = 'blaiseui-master') or (Low = 'wscite') then
      Exit(True);
  end;
  Result := False;
end;

function JoinWinPath(const ADir, AName: string): string;
begin
  if ADir = '' then Exit(AName);
  if (ADir[Length(ADir) - 1] = '\') or (ADir[Length(ADir) - 1] = '/') then
    Result := ADir + AName
  else
    Result := ADir + '\' + AName;
end;

procedure CollectPascalFiles(const ARoot: string; AIncludeUpstream: Boolean;
  AFiles: TStringList);
var
  Pattern: string;
  W: TWideBuf;
  FD: TWin32FindDataW;
  H: Pointer;
  Name, Child: string;
  IsDir, KeepGoing: Boolean;
begin
  if not IsDirPath(ARoot) then
  begin
    if FileExists(ARoot) and IsPascalSourceFile(ARoot) then
      AFiles.Add(ARoot);
    Exit;
  end;

  Pattern := JoinWinPath(ARoot, '*');
  W := Utf8ToWide(Pattern);
  H := FindFirstFileW(@W[0], @FD);
  if UInt64(H) = INVALID_HANDLE_VALUE_U64 then Exit;
  try
    KeepGoing := True;
    while KeepGoing do
    begin
      Name := WideToUtf8(FD.CFileName);
      if (Name <> '.') and (Name <> '..') then
      begin
        IsDir := (FD.DwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0;
        Child := JoinWinPath(ARoot, Name);
        if IsDir then
        begin
          if not IsExcludedDirName(Name, AIncludeUpstream) then
            CollectPascalFiles(Child, AIncludeUpstream, AFiles);
        end
        else if IsPascalSourceFile(Name) then
          AFiles.Add(Child);
      end;
      KeepGoing := (FindNextFileW(H, @FD) <> 0);
    end;
  finally
    FindClose(H);
  end;
end;

{ .pasfmt.ini project config, searched upward from ADir to the filesystem root.
  CLI options always override ini values. }
type
  TPasfmtIni = record
    Indent: Int32;
    MaxLine: Int32;
    KeywordCase: Int32; // 0=lower, 1=upper, 2=preserve
    AlignConst: Boolean;
    SortUses: Boolean;
    WrapLongLines: Boolean;
    EolLf: Boolean;
    ExcludeDirs: string;
    HasFile: Boolean;
  end;

function IniTrim(const S: string): string;
var
  K: Int32;
begin
  Result := S;
  K := Length(Result);
  while (K > 0) and ((Byte(Result[K]) = 32) or (Byte(Result[K]) = 9)) do Dec(K);
  if K < Length(Result) then Result := Copy(Result, 1, K);
  K := 1;
  while (K <= Length(Result)) and ((Byte(Result[K]) = 32) or (Byte(Result[K]) = 9)) do Inc(K);
  if K > 1 then Result := Copy(Result, K, Length(Result) - K + 1);
end;

function IniToBool(const S: string; out ARes: Boolean): Boolean;
var
  T: string;
begin
  Result := False;
  T := LowerCase(IniTrim(S));
  if (T = '1') or (T = 'true') or (T = 'yes') or (T = 'on') then begin ARes := True; Result := True; end
  else if (T = '0') or (T = 'false') or (T = 'no') or (T = 'off') then begin ARes := False; Result := True; end;
end;

function IniGetLineValue(const ALines: TStringList; const ASection, AKey: string; out AVal: string): Boolean;
var
  I, N: Int32;
  CurSec, L, K, T: string;
  P: Int32;
begin
  Result := False;
  CurSec := '';
  N := ALines.Count;
  for I := 0 to N - 1 do
  begin
    L := IniTrim(ALines.Strings[I]);
    if (L = '') or (Byte(L[1]) = Ord('#')) or (Byte(L[1]) = Ord(';')) then Continue;
    if (Byte(L[1]) = Ord('[')) then
    begin
      P := Pos(']', L);
      if P > 0 then CurSec := IniTrim(Copy(L, 2, P - 2));
      Continue;
    end;
    P := Pos('=', L);
    if P > 0 then
    begin
      K := IniTrim(Copy(L, 1, P - 1));
      T := IniTrim(Copy(L, P + 1, Length(L) - P));
      if (LowerCase(CurSec) = LowerCase(ASection)) and (LowerCase(K) = LowerCase(AKey)) then
      begin
        AVal := T;
        Exit(True);
      end;
    end;
  end;
end;

function FindPasfmtIni(const ADir: string; out AFoundPath: string): Boolean;
var
  Cur, Test: string;
  P: Int32;
begin
  Result := False;
  Cur := ADir;
  while Cur <> '' do
  begin
    Test := JoinWinPath(Cur, '.pasfmt.ini');
    if FileExists(Test) then begin AFoundPath := Test; Exit(True); end;
    if (Length(Cur) <= 3) and (((Length(Cur) >= 2) and (Cur[2] = ':')) or (Cur = '/')) then Break;
    if Length(Cur) > 3 then
    begin
      if (Cur[Length(Cur)] = '\') or (Cur[Length(Cur)] = '/') then Cur := Copy(Cur, 1, Length(Cur) - 1);
      P := 0;
      for I := Length(Cur) downto 1 do if (Cur[I] = '\') or (Cur[I] = '/') then begin P := I; Break; end;
      if P > 0 then Cur := Copy(Cur, 1, P - 1) else Cur := '';
    end
    else
      Cur := '';
  end;
end;

procedure LoadPasfmtIni(const ADir: string; out ACfg: TPasfmtIni);
var
  Ini: TStringList;
  Path: string;
  V: string;
  IV: Int32;
begin
  ACfg.Indent := 2;
  ACfg.MaxLine := 120;
  ACfg.KeywordCase := 0;
  ACfg.AlignConst := False;
  ACfg.SortUses := False;
  ACfg.WrapLongLines := False;
  ACfg.EolLf := True;
  ACfg.ExcludeDirs := 'vendor,generated';
  ACfg.HasFile := False;
  if not FindPasfmtIni(ADir, Path) then Exit;
  ACfg.HasFile := True;
  Ini := TStringList.Create();
  try
    Ini.LoadFromFile(Path);
    if IniGetLineValue(Ini, 'pasfmt', 'indent', V) and TryStrToInt(V, IV) and (IV >= 1) and (IV <= 8) then
      ACfg.Indent := IV;
    if IniGetLineValue(Ini, 'pasfmt', 'max_line', V) and TryStrToInt(V, IV) and (IV >= 0) then
      ACfg.MaxLine := IV;
    if IniGetLineValue(Ini, 'pasfmt', 'keyword_case', V) then
    begin
      if LowerCase(V) = 'upper' then ACfg.KeywordCase := 1
      else if LowerCase(V) = 'preserve' then ACfg.KeywordCase := 2
      else ACfg.KeywordCase := 0;
    end;
    if IniGetLineValue(Ini, 'pasfmt', 'align_const', V) then IniToBool(V, ACfg.AlignConst);
    if IniGetLineValue(Ini, 'pasfmt', 'sort_uses', V) then IniToBool(V, ACfg.SortUses);
    if IniGetLineValue(Ini, 'pasfmt', 'wrap_long_lines', V) then IniToBool(V, ACfg.WrapLongLines);
    if IniGetLineValue(Ini, 'pasfmt', 'eol', V) then ACfg.EolLf := LowerCase(V) = 'lf';
    if IniGetLineValue(Ini, 'pasfmt', 'exclude', V) then ACfg.ExcludeDirs := V;
  finally
    Ini.Free();
  end;
end;

procedure ApplyPasfmtIni(const ACfg: TPasfmtIni; var AOpts: TFormatOpts);
begin
  if ACfg.Indent > 0 then AOpts.IndentWidth := ACfg.Indent;
  if ACfg.MaxLine >= 0 then AOpts.MaxLineLen := ACfg.MaxLine;
  AOpts.Align := ACfg.AlignConst;
  AOpts.SortUses := ACfg.SortUses;
  AOpts.Wrap := ACfg.WrapLongLines;
end;

function ReadRawBytes(const APath: string): string;
var
  FS: TFileInputStream;
  Sz: Int;
begin
  Result := '';
  FS := TFileInputStream.Create(APath);
  try
    Sz := Int(FS.Size());
    if Sz > 0 then
    begin
      SetLength(Result, Sz);
      FS.Read(PChar(Pointer(Result)), Sz);
    end;
  finally
    FS.Free();
  end;
end;

procedure WriteRawBytes(const APath, AData: string);
var
  FS: TFileOutputStream;
begin
  FS := TFileOutputStream.Create(APath);
  try
    if Length(AData) > 0 then
      FS.Write(PChar(Pointer(AData)), Length(AData));
    FS.Flush();
  finally
    FS.Close();
    FS.Free();
  end;
end;

{ Write to <path>.pasfmt.tmp first, then atomically replace the target so an
  interrupted run can never leave a truncated source file behind. }
function WriteRawBytesAtomic(const APath, AData: string): Boolean;
var
  Tmp: string;
  WT, WD: TWideBuf;
begin
  Tmp := APath + '.pasfmt.tmp';
  try
    WriteRawBytes(Tmp, AData);
  except
    Exit(False);
  end;
  WT := Utf8ToWide(Tmp);
  WD := Utf8ToWide(APath);
  if MoveFileExW(@WT[0], @WD[0], MOVEFILE_REPLACE_EXISTING) = 0 then
  begin
    DeleteFileW(@WT[0]);
    Exit(False);
  end;
  Result := True;
end;

function ReadStdinBytes(): string;
var
  H: Pointer;
  Buf: array of Byte;
  Got: UInt32;
  I: Int;
  SB: TStringBuilder;
begin
  H := GetStdHandle(STD_INPUT_HANDLE_N);
  SetLength(Buf, 65536);
  SB := TStringBuilder.Create();
  try
    while True do
    begin
      Got := 0;
      if ReadFile(H, @Buf[0], 65536, @Got, nil) = 0 then Break;
      if Got = 0 then Break;
      for I := 0 to Int(Got) - 1 do
        SB.AppendByte(Buf[I]);
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function IsIdentStart(B: Byte): Boolean;
begin
  Result := ((B >= Ord('A')) and (B <= Ord('Z'))) or
    ((B >= Ord('a')) and (B <= Ord('z'))) or
    (B = Ord('_'));
end;

function IsDigitByte(B: Byte): Boolean;
begin
  Result := (B >= Ord('0')) and (B <= Ord('9'));
end;

function IsHexByte(B: Byte): Boolean;
begin
  Result := IsDigitByte(B) or ((B >= Ord('a')) and (B <= Ord('f'))) or
    ((B >= Ord('A')) and (B <= Ord('F')));
end;

function IsIdentCont(B: Byte): Boolean;
begin
  Result := IsIdentStart(B) or IsDigitByte(B);
end;

function IsFormatReservedKw(const ALowTok: string): Boolean;
begin
  Result :=
    (ALowTok = 'unit') or (ALowTok = 'program') or (ALowTok = 'library') or
    (ALowTok = 'interface') or (ALowTok = 'implementation') or
    (ALowTok = 'initialization') or (ALowTok = 'finalization') or
    (ALowTok = 'uses') or (ALowTok = 'type') or (ALowTok = 'var') or
    (ALowTok = 'const') or (ALowTok = 'resourcestring') or (ALowTok = 'threadvar') or
    (ALowTok = 'begin') or (ALowTok = 'end') or
    (ALowTok = 'if') or (ALowTok = 'then') or (ALowTok = 'else') or
    (ALowTok = 'for') or (ALowTok = 'to') or (ALowTok = 'downto') or (ALowTok = 'do') or
    (ALowTok = 'while') or (ALowTok = 'repeat') or (ALowTok = 'until') or
    (ALowTok = 'case') or (ALowTok = 'of') or
    (ALowTok = 'try') or (ALowTok = 'finally') or (ALowTok = 'except') or
    (ALowTok = 'on') or (ALowTok = 'raise') or
    (ALowTok = 'procedure') or (ALowTok = 'function') or
    (ALowTok = 'constructor') or (ALowTok = 'destructor') or (ALowTok = 'property') or
    (ALowTok = 'class') or (ALowTok = 'record') or (ALowTok = 'object') or
    (ALowTok = 'set') or (ALowTok = 'array') or (ALowTok = 'file') or
    (ALowTok = 'packed') or (ALowTok = 'inherited') or
    (ALowTok = 'and') or (ALowTok = 'or') or (ALowTok = 'xor') or (ALowTok = 'not') or
    (ALowTok = 'div') or (ALowTok = 'mod') or (ALowTok = 'shl') or (ALowTok = 'shr') or
    (ALowTok = 'in') or (ALowTok = 'is') or (ALowTok = 'as') or (ALowTok = 'nil') or
    (ALowTok = 'with') or (ALowTok = 'goto') or (ALowTok = 'label') or
    (ALowTok = 'inline') or (ALowTok = 'asm');
end;

function IsControlOrOpKw(const ALow: string): Boolean;
begin
  Result :=
    (ALow = 'then') or (ALow = 'else') or (ALow = 'do') or (ALow = 'to') or
    (ALow = 'downto') or (ALow = 'of') or (ALow = 'and') or (ALow = 'or') or
    (ALow = 'xor') or (ALow = 'not') or (ALow = 'in') or (ALow = 'is') or
    (ALow = 'as') or (ALow = 'div') or (ALow = 'mod') or (ALow = 'shl') or
    (ALow = 'shr') or (ALow = 'if') or (ALow = 'while') or (ALow = 'until') or
    (ALow = 'case') or (ALow = 'on') or (ALow = 'raise') or (ALow = 'return');
end;

function IsBinaryOpStr(const S: string): Boolean;
begin
  Result :=
    (S = ':=') or (S = '+=') or (S = '-=') or (S = '*=') or (S = '/=') or
    (S = '=') or (S = '<>') or (S = '<=') or (S = '>=') or
    (S = '<') or (S = '>') or (S = '+') or (S = '-') or (S = '*') or (S = '/');
end;

var
  GTabHits: Int32;

function RepeatSpaces(N: Int32): string;
var
  I: Int32;
  SB: TStringBuilder;
begin
  if N <= 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
      SB.AppendByte(32);
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function TabsToSpaces(const S: string): string;
var
  I: Int;
  Has: Boolean;
  SB: TStringBuilder;
begin
  Has := False;
  for I := 0 to Length(S) - 1 do
    if Byte(S[I]) = 9 then
  begin
    Has := True;
    Break;
  end;
  if not Has then Exit(S);
  SB := TStringBuilder.Create();
  try
    for I := 0 to Length(S) - 1 do
      if Byte(S[I]) = 9 then
    begin
      SB.Append('  ');
      Inc(GTabHits);
    end
    else
      SB.AppendByte(Byte(S[I]));
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

procedure PushTok(var AToks: TTokArray; AKind: TTokKind; const AText: string;
  APrevWasDot: Boolean; var AUpperKwCount: Int32);
var
  N: Int;
  T: TLineTok;
begin
  T.Kind := AKind;
  T.Text := AText;
  if AKind = tkComment then
    T.Text := TabsToSpaces(AText);
  if AKind = tkIdent then
    T.Low := LowerCase(AText)
  else if AKind = tkOp then
    T.Low := AText
  else
    T.Low := '';
  T.PrevWasDot := APrevWasDot;
  T.IsKw := (AKind = tkIdent) and (not APrevWasDot) and IsFormatReservedKw(T.Low);
  if T.IsKw and (T.Text <> T.Low) then
  begin
    T.Text := T.Low;
    Inc(AUpperKwCount);
  end;
  T.IsUnary := False;
  T.IsGeneric := False;
  T.IsPrefixCaret := False;
  N := Length(AToks);
  SetLength(AToks, N + 1);
  AToks[N] := T;
end;

function PrevCodeTokIdx(const AToks: TTokArray; ABefore: Int): Int;
var
  K: Int;
begin
  K := ABefore;
  while K >= 0 do
  begin
    if (AToks[K].Kind <> tkComment) and (AToks[K].Kind <> tkDirective) then
      Exit(K);
    Dec(K);
  end;
  Result := -1;
end;

function NextCodeTokIdx(const AToks: TTokArray; AAfter: Int): Int;
var
  K, N: Int;
begin
  N := Length(AToks);
  K := AAfter;
  while K < N do
  begin
    if (AToks[K].Kind <> tkComment) and (AToks[K].Kind <> tkDirective) then
      Exit(K);
    Inc(K);
  end;
  Result := -1;
end;

procedure MarkGenericAngles(var AToks: TTokArray);
var
  I, J, Depth, PrevI, N: Int;
  Valid: Boolean;
begin
  N := Length(AToks);
  for I := 0 to N - 1 do
  begin
    if (AToks[I].Kind <> tkOp) or (AToks[I].Text <> '<') or AToks[I].IsGeneric then
      Continue;
    PrevI := PrevCodeTokIdx(AToks, I - 1);
    if (PrevI < 0) or (AToks[PrevI].Kind <> tkIdent) or AToks[PrevI].IsKw then
      Continue;

    Depth := 1;
    Valid := True;
    J := I + 1;
    while (J < N) and (Depth > 0) and Valid do
    begin
      if (AToks[J].Kind = tkComment) or (AToks[J].Kind = tkDirective) then
      begin
        Inc(J);
        Continue;
      end;
      if (AToks[J].Kind = tkOp) and (AToks[J].Text = '<') then
        Inc(Depth)
      else if (AToks[J].Kind = tkOp) and (AToks[J].Text = '>') then
      begin
        Dec(Depth);
        if Depth = 0 then Break;
      end
      else if AToks[J].Kind = tkIdent then
      begin
        if AToks[J].IsKw and (AToks[J].Low <> 'array') and (AToks[J].Low <> 'of') and
          (AToks[J].Low <> 'const') and (AToks[J].Low <> 'string') and (AToks[J].Low <> 'file') then
          Valid := False;
      end
      else if AToks[J].Kind = tkOp then
      begin
        if (AToks[J].Text <> '.') and (AToks[J].Text <> ',') and (AToks[J].Text <> '^') then
          Valid := False;
      end
      else
        Valid := False;
      Inc(J);
    end;

    if Valid and (Depth = 0) and (J > I + 1) and (J < N) then
    begin
      AToks[I].IsGeneric := True;
      AToks[J].IsGeneric := True;
    end;
  end;
end;

procedure MarkUnaryAndCaret(var AToks: TTokArray);
var
  I, PrevI, N: Int;
  PT: string;
  IsUnaryPrev, IsPtrPrev: Boolean;
begin
  N := Length(AToks);
  for I := 0 to N - 1 do
  begin
    if AToks[I].Kind <> tkOp then Continue;
    if (AToks[I].Text = '+') or (AToks[I].Text = '-') then
    begin
      PrevI := PrevCodeTokIdx(AToks, I - 1);
      if PrevI < 0 then
        AToks[I].IsUnary := True
      else if AToks[PrevI].Kind = tkOp then
      begin
        PT := AToks[PrevI].Text;
        IsUnaryPrev :=
          (PT = '(') or (PT = '[') or (PT = ',') or (PT = ';') or (PT = ':') or
          (PT = ':=') or (PT = '+=') or (PT = '-=') or (PT = '*=') or (PT = '/=') or
          (PT = '=') or (PT = '<>') or (PT = '<') or (PT = '>') or (PT = '<=') or
          (PT = '>=') or (PT = '+') or (PT = '-') or (PT = '*') or (PT = '/') or
          (PT = '..');
        AToks[I].IsUnary := IsUnaryPrev;
      end
      else if AToks[PrevI].Kind = tkIdent then
      begin
        AToks[I].IsUnary := IsControlOrOpKw(AToks[PrevI].Low) or
          (AToks[PrevI].Low = 'property') or (AToks[PrevI].Low = 'exit');
      end;
    end
    else if AToks[I].Text = '^' then
    begin
      PrevI := PrevCodeTokIdx(AToks, I - 1);
      if PrevI < 0 then
        AToks[I].IsPrefixCaret := True
      else if AToks[PrevI].Kind = tkOp then
      begin
        PT := AToks[PrevI].Text;
        IsPtrPrev :=
          (PT = '=') or (PT = ':') or (PT = '(') or (PT = '[') or
          (PT = ',') or (PT = ';') or (PT = '^') or (PT = ':=') or
          (AToks[PrevI].IsGeneric and (PT = '<'));
        AToks[I].IsPrefixCaret := IsPtrPrev;
      end
      else if AToks[PrevI].Kind = tkIdent then
      begin
        AToks[I].IsPrefixCaret := (AToks[PrevI].Low = 'of') or
          (AToks[PrevI].Low = 'type') or AToks[PrevI].IsKw;
      end;
    end;
  end;
end;

function ScanAsmLineEnd(const AStr: string; AStart: Int; out AFoundEnd: Boolean): Int;
var
  I, N, TokS: Int;
  B: Byte;
  Tok: string;
begin
  AFoundEnd := False;
  I := AStart;
  N := Length(AStr);
  while I < N do
  begin
    B := Byte(AStr[I]);
    if B = Ord('''') then
    begin
      Inc(I);
      while (I < N) and (Byte(AStr[I]) <> Ord('''')) do Inc(I);
      if I < N then Inc(I);
    end
    else if (B = Ord('/')) and (I + 1 < N) and (Byte(AStr[I + 1]) = Ord('/')) then
      Exit(N)
    else if B = Ord('{') then
    begin
      while (I < N) and (Byte(AStr[I]) <> Ord('}')) do Inc(I);
      if I < N then Inc(I);
    end
    else if IsIdentStart(B) then
    begin
      TokS := I;
      while (I < N) and IsIdentCont(Byte(AStr[I])) do Inc(I);
      Tok := LowerCase(Copy(AStr, TokS, I - TokS));
      if Tok = 'end' then
      begin
        AFoundEnd := True;
        Exit(I);
      end;
    end
    else
      Inc(I);
  end;
  Result := N;
end;

{ True when the tokens so far end inside an unclosed generic argument list, i.e.
  "ident < ident [, ident ..." so that ">=" must be read as ">" followed by "=". }
function GenericOpenPending(const AToks: TTokArray): Boolean;
var
  K, Depth: Int;
begin
  Depth := 0;
  K := Length(AToks) - 1;
  while K >= 0 do
  begin
    if AToks[K].Kind = tkIdent then
    begin
      if AToks[K].IsKw and (AToks[K].Low <> 'array') and (AToks[K].Low <> 'of') and
        (AToks[K].Low <> 'const') and (AToks[K].Low <> 'file') then Exit(False);
    end
    else if AToks[K].Kind = tkOp then
    begin
      if AToks[K].Text = '>' then
        Inc(Depth)
      else if AToks[K].Text = '<' then
      begin
        if Depth > 0 then
          Dec(Depth)
        else
          Exit((K > 0) and (AToks[K - 1].Kind = tkIdent) and (not AToks[K - 1].IsKw));
      end
      else if (AToks[K].Text <> '.') and (AToks[K].Text <> ',') and (AToks[K].Text <> '^') then
        Exit(False);
    end
    else
      Exit(False);
    Dec(K);
  end;
  Result := False;
end;

procedure TokenizeLine(const ARawLine: string; var ACommentMode: Int32;
  var AStats: TFileCheckStats; out AParsed: TParsedLine);
var
  S: string;
  SB: TStringBuilder;
  I, N, StartI, LeadSp: Int;
  B: Byte;
  PrevDot, FoundAsmEnd, IsDir: Boolean;
  KindC: TTokKind;
begin
  AParsed.StartsInComment := (ACommentMode = 1) or (ACommentMode = 2);
  AParsed.StartsInAsm := (ACommentMode = 3);
  SetLength(AParsed.Toks, 0);
  GTabHits := 0;

  { Convert leading tabs & count leading spaces; keep interior tabs in asm/multiline comments handled cleanly }
  SB := TStringBuilder.Create();
  try
    N := Length(ARawLine);
    I := 0;
    while (I < N) and ((Byte(ARawLine[I]) = 32) or (Byte(ARawLine[I]) = 9)) do
    begin
      if Byte(ARawLine[I]) = 9 then
      begin
        Inc(AStats.TabCount);
        SB.Append('  ');
      end
      else
        SB.AppendByte(32);
      Inc(I);
    end;
    LeadSp := SB.Length;
    while I < N do
    begin
      B := Byte(ARawLine[I]);
      SB.AppendByte(B);
      Inc(I);
    end;
    S := SB.ToString();
  finally
    SB.Free();
  end;

  AParsed.RawLine := S;
  AParsed.LeadingSpaces := Int32(LeadSp);
  N := Length(S);
  I := Int(LeadSp);

  if ACommentMode = 3 then
  begin
    ScanAsmLineEnd(S, I, FoundAsmEnd);
    PushTok(AParsed.Toks, tkAsmRaw, Trim(Copy(S, I, N - I)), False, AStats.UpperKwCount);
    if FoundAsmEnd then ACommentMode := 0;
    Exit;
  end;

  while I < N do
  begin
    if ACommentMode = 1 then
    begin
      StartI := I;
      while (I < N) and (Byte(S[I]) <> Ord('}')) do Inc(I);
      if I < N then
      begin
        Inc(I);
        ACommentMode := 0;
      end;
      PushTok(AParsed.Toks, tkComment, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
      Continue;
    end
    else if ACommentMode = 2 then
    begin
      StartI := I;
      while I < N do
      begin
        if (Byte(S[I]) = Ord('*')) and (I + 1 < N) and (Byte(S[I + 1]) = Ord(')')) then
        begin
          Inc(I, 2);
          ACommentMode := 0;
          Break;
        end;
        Inc(I);
      end;
      PushTok(AParsed.Toks, tkComment, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
      Continue;
    end;

    B := Byte(S[I]);
    if (B = 32) or (B = 9) then
    begin
      if B = 9 then Inc(AStats.TabCount);
      Inc(I);
      Continue;
    end;

    if B = Ord('''') then
    begin
      StartI := I;
      Inc(I);
      while I < N do
      begin
        if Byte(S[I]) = Ord('''') then
        begin
          Inc(I);
          if (I < N) and (Byte(S[I]) = Ord('''')) then Inc(I)
          else Break;
        end
        else
          Inc(I);
      end;
      PushTok(AParsed.Toks, tkString, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
    end
    else if B = Ord('#') then
    begin
      StartI := I;
      Inc(I);
      if (I < N) and (Byte(S[I]) = Ord('$')) then
      begin
        Inc(I);
        while (I < N) and IsHexByte(Byte(S[I])) do Inc(I);
      end
      else
        while (I < N) and IsDigitByte(Byte(S[I])) do Inc(I);
      PushTok(AParsed.Toks, tkString, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
    end
    else if (B = Ord('/')) and (I + 1 < N) and (Byte(S[I + 1]) = Ord('/')) then
    begin
      PushTok(AParsed.Toks, tkComment, Copy(S, I, N - I), False, AStats.UpperKwCount);
      I := N;
    end
    else if B = Ord('{') then
    begin
      StartI := I;
      IsDir := (I + 1 < N) and (Byte(S[I + 1]) = Ord('$'));
      Inc(I);
      while (I < N) and (Byte(S[I]) <> Ord('}')) do Inc(I);
      if I < N then Inc(I) else ACommentMode := 1;
      if IsDir then KindC := tkDirective else KindC := tkComment;
      PushTok(AParsed.Toks, KindC, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
    end
    else if (B = Ord('(')) and (I + 1 < N) and (Byte(S[I + 1]) = Ord('*')) then
    begin
      StartI := I;
      IsDir := (I + 2 < N) and (Byte(S[I + 2]) = Ord('$'));
      Inc(I, 2);
      ACommentMode := 2;
      while I < N do
      begin
        if (Byte(S[I]) = Ord('*')) and (I + 1 < N) and (Byte(S[I + 1]) = Ord(')')) then
        begin
          Inc(I, 2);
          ACommentMode := 0;
          Break;
        end;
        Inc(I);
      end;
      if IsDir then KindC := tkDirective else KindC := tkComment;
      PushTok(AParsed.Toks, KindC, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
    end
    else if IsDigitByte(B) then
    begin
      StartI := I;
      while (I < N) and IsDigitByte(Byte(S[I])) do Inc(I);
      if (I + 1 < N) and (Byte(S[I]) = Ord('.')) and IsDigitByte(Byte(S[I + 1])) then
      begin
        Inc(I);
        while (I < N) and IsDigitByte(Byte(S[I])) do Inc(I);
      end;
      if (I < N) and ((Byte(S[I]) = Ord('e')) or (Byte(S[I]) = Ord('E'))) then
      begin
        if ((I + 1 < N) and IsDigitByte(Byte(S[I + 1]))) or
          ((I + 2 < N) and ((Byte(S[I + 1]) = Ord('+')) or (Byte(S[I + 1]) = Ord('-'))) and
            IsDigitByte(Byte(S[I + 2]))) then
        begin
          Inc(I);
          if (Byte(S[I]) = Ord('+')) or (Byte(S[I]) = Ord('-')) then Inc(I);
          while (I < N) and IsDigitByte(Byte(S[I])) do Inc(I);
        end;
      end;
      PushTok(AParsed.Toks, tkNumber, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
    end
    else if (B = Ord('$')) and (I + 1 < N) and IsHexByte(Byte(S[I + 1])) then
    begin
      StartI := I;
      Inc(I);
      while (I < N) and IsHexByte(Byte(S[I])) do Inc(I);
      PushTok(AParsed.Toks, tkNumber, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
    end
    else if (B = Ord('%')) and (I + 1 < N) and ((Byte(S[I + 1]) = Ord('0')) or (Byte(S[I + 1]) = Ord('1'))) then
    begin
      StartI := I;
      Inc(I);
      while (I < N) and ((Byte(S[I]) = Ord('0')) or (Byte(S[I]) = Ord('1')) or (Byte(S[I]) = Ord('_'))) do Inc(I);
      PushTok(AParsed.Toks, tkNumber, Copy(S, StartI, I - StartI), False, AStats.UpperKwCount);
    end
    else if (B = Ord('&')) and (I + 1 < N) and IsIdentStart(Byte(S[I + 1])) then
    begin
      StartI := I;
      Inc(I);
      while (I < N) and IsIdentCont(Byte(S[I])) do Inc(I);
      PushTok(AParsed.Toks, tkIdent, Copy(S, StartI, I - StartI), True, AStats.UpperKwCount);
    end
    else if IsIdentStart(B) then
    begin
      StartI := I;
      Inc(I);
      while (I < N) and IsIdentCont(Byte(S[I])) do Inc(I);
      PrevDot := (Length(AParsed.Toks) > 0) and (AParsed.Toks[Length(AParsed.Toks) - 1].Kind = tkOp) and
        (AParsed.Toks[Length(AParsed.Toks) - 1].Text = '.');
      PushTok(AParsed.Toks, tkIdent, Copy(S, StartI, I - StartI), PrevDot, AStats.UpperKwCount);
      if (not PrevDot) and (AParsed.Toks[Length(AParsed.Toks) - 1].Low = 'asm') then
        ACommentMode := 3;
    end
    else
    begin
      if (I + 1 < N) and (
        ((B = Ord(':')) and (Byte(S[I + 1]) = Ord('='))) or
        ((B = Ord('+')) and (Byte(S[I + 1]) = Ord('='))) or
        ((B = Ord('-')) and (Byte(S[I + 1]) = Ord('='))) or
        ((B = Ord('*')) and (Byte(S[I + 1]) = Ord('='))) or
        ((B = Ord('/')) and (Byte(S[I + 1]) = Ord('='))) or
        ((B = Ord('<')) and (Byte(S[I + 1]) = Ord('>'))) or
        ((B = Ord('<')) and (Byte(S[I + 1]) = Ord('='))) or
        ((B = Ord('>')) and (Byte(S[I + 1]) = Ord('=')) and
        (not GenericOpenPending(AParsed.Toks))) or
        ((B = Ord('.')) and (Byte(S[I + 1]) = Ord('.'))) or
        ((B = Ord('(')) and (Byte(S[I + 1]) = Ord('.'))) or
        ((B = Ord('.')) and (Byte(S[I + 1]) = Ord(')')))) then
      begin
        PushTok(AParsed.Toks, tkOp, Copy(S, I, 2), False, AStats.UpperKwCount);
        Inc(I, 2);
      end
      else
      begin
        PushTok(AParsed.Toks, tkOp, Copy(S, I, 1), False, AStats.UpperKwCount);
        Inc(I);
      end;
    end;
  end;

  MarkGenericAngles(AParsed.Toks);
  MarkUnaryAndCaret(AParsed.Toks);
  Inc(AStats.TabCount, GTabHits);
  GTabHits := 0;
end;

function NeedSpaceBetween(const APrev, ACur: TLineTok): Boolean;
begin
  if (APrev.Kind = tkAsmRaw) or (ACur.Kind = tkAsmRaw) then Exit(True);
  if (ACur.Kind = tkComment) or (ACur.Kind = tkDirective) then Exit(True);
  if (APrev.Kind = tkComment) or (APrev.Kind = tkDirective) then Exit(True);
  if (APrev.Kind = tkString) and (ACur.Kind = tkString) then Exit(False);

  if (APrev.Kind = tkOp) and ((APrev.Text = '(') or (APrev.Text = '[')) then Exit(False);
  if (ACur.Kind = tkOp) and ((ACur.Text = ')') or (ACur.Text = ']')) then Exit(False);
  if (ACur.Kind = tkOp) and ((ACur.Text = ',') or (ACur.Text = ';') or (ACur.Text = ':')) then Exit(False);
  if (ACur.Kind = tkOp) and ((ACur.Text = '.') or (ACur.Text = '..')) then Exit(False);
  if (APrev.Kind = tkOp) and ((APrev.Text = '.') or (APrev.Text = '..')) then Exit(False);
  if (APrev.Kind = tkOp) and (APrev.Text = '@') then Exit(False);
  if (APrev.Kind = tkOp) and APrev.IsUnary then Exit(False);

  if (ACur.Kind = tkOp) and ACur.IsGeneric then Exit(False);
  if (APrev.Kind = tkOp) and APrev.IsGeneric and (APrev.Text = '<') then Exit(False);
  if (APrev.Kind = tkOp) and APrev.IsGeneric and (APrev.Text = '>') then
  begin
    if (ACur.Kind = tkOp) and ((ACur.Text = '(') or (ACur.Text = '[') or (ACur.Text = '^')) then
      Exit(False);
    if (ACur.Kind = tkOp) and ((ACur.Text = ':') or (ACur.Text = ',') or (ACur.Text = ';') or
      (ACur.Text = '.') or (ACur.Text = ')') or (ACur.Text = ']') or ACur.IsGeneric) then
      Exit(False);
    Exit(True);
  end;

  if (ACur.Kind = tkOp) and (ACur.Text = '^') and (not ACur.IsPrefixCaret) then Exit(False);
  if (APrev.Kind = tkOp) and (APrev.Text = '^') then
  begin
    if APrev.IsPrefixCaret then Exit(False);
    if (ACur.Kind = tkOp) and ((ACur.Text = '(') or (ACur.Text = '[') or (ACur.Text = '^') or
      (ACur.Text = '.') or (ACur.Text = ',') or (ACur.Text = ';') or (ACur.Text = ':') or
      (ACur.Text = ')') or (ACur.Text = ']')) then
      Exit(False);
    Exit(True);
  end;

  if (ACur.Kind = tkOp) and (ACur.Text = '(') then
  begin
    if (APrev.Kind = tkIdent) and ((not APrev.IsKw) or (APrev.Low = 'procedure') or
      (APrev.Low = 'function') or (APrev.Low = 'constructor') or (APrev.Low = 'destructor')) then
      Exit(False);
    if (APrev.Kind = tkOp) and ((APrev.Text = ')') or (APrev.Text = ']')) then Exit(False);
    Exit(True);
  end;

  if (ACur.Kind = tkOp) and (ACur.Text = '[') then
  begin
    if (APrev.Kind = tkIdent) and ((not APrev.IsKw) or (APrev.Low = 'array')) then
      Exit(False);
    if (APrev.Kind = tkOp) and ((APrev.Text = ')') or (APrev.Text = ']')) then Exit(False);
    Exit(True);
  end;

  if (APrev.Kind = tkOp) and ((APrev.Text = ',') or (APrev.Text = ';') or (APrev.Text = ':')) then
    Exit(True);
  if (ACur.Kind = tkOp) and IsBinaryOpStr(ACur.Text) then Exit(True);
  if (APrev.Kind = tkOp) and IsBinaryOpStr(APrev.Text) then Exit(True);

  Result := True;
end;

function RenderLineContent(const AParsed: TParsedLine): string;
var
  SB: TStringBuilder;
  I, N: Int;
begin
  N := Length(AParsed.Toks);
  if N = 0 then Exit('');
  if (N = 1) and (AParsed.Toks[0].Kind = tkAsmRaw) then
    Exit(AParsed.Toks[0].Text);

  SB := TStringBuilder.Create();
  try
    SB.Append(AParsed.Toks[0].Text);
    for I := 1 to N - 1 do
    begin
      if NeedSpaceBetween(AParsed.Toks[I - 1], AParsed.Toks[I]) then
        SB.AppendByte(32);
      SB.Append(AParsed.Toks[I].Text);
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function Utf8Width(const S: string): Int;
var
  K: Int;
begin
  Result := 0;
  for K := 0 to Length(S) - 1 do
    if (Byte(S[K]) and $C0) <> $80 then Inc(Result);
end;

{ Column (0-based, inside the rendered body) of the first depth-0 operator token AOp,
  or -1 when the line has none. }
function OpColumn(const AParsed: TParsedLine; const AOp: string): Int;
var
  I, N, Depth: Int;
  SB: TStringBuilder;
begin
  Result := -1;
  N := Length(AParsed.Toks);
  if N = 0 then Exit;
  Depth := 0;
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
    begin
      if (I > 0) and NeedSpaceBetween(AParsed.Toks[I - 1], AParsed.Toks[I]) then
        SB.AppendByte(32);
      if AParsed.Toks[I].Kind = tkOp then
      begin
        if (AParsed.Toks[I].Text = '(') or (AParsed.Toks[I].Text = '[') then
          Inc(Depth)
        else if (AParsed.Toks[I].Text = ')') or (AParsed.Toks[I].Text = ']') then
        begin
          if Depth > 0 then Dec(Depth);
        end
        else if (Depth = 0) and (AParsed.Toks[I].Text = AOp) then
          Exit(Length(SB.ToString()));
      end;
      SB.Append(AParsed.Toks[I].Text);
    end;
  finally
    SB.Free();
  end;
end;

{ Tokens after which a physical line break keeps the formatter's own continuation
  rules stable (so wrapping is idempotent). }
function IsWrapBreakTok(const T: TLineTok): Boolean;
begin
  if T.Kind = tkOp then
    Result := (T.Text = ',') or (((T.Text = '+') or (T.Text = '-')) and (not T.IsUnary))
  else if (T.Kind = tkIdent) and (not T.PrevWasDot) then
    Result := (T.Low = 'and') or (T.Low = 'or') or (T.Low = 'xor')
  else
    Result := False;
end;

{ Wrap an over-long logical line at ',' / 'and' / 'or' / 'xor' / binary '+' '-'.
  Returns the indented text; segments are joined with #10. }
function WrapTokens(const AP: TParsedLine; AIndent, AMax, AIndentW, ADepthStart,
  AParenIndent, AStmtStart: Int32): string;
var
  NT, K, Cur, CandTok, CandLen, SegIndent, Depth, CandDepth, WorkDepth: Int;
  Buf: string;
  SB: TStringBuilder;
  Broke: Boolean;
begin
  NT := Length(AP.Toks);
  SB := TStringBuilder.Create();
  try
    Cur := 0;
    Depth := ADepthStart;
    SegIndent := AIndent;
    while Cur < NT do
    begin
      Buf := '';
      CandTok := -1;
      CandLen := 0;
      CandDepth := 0;
      WorkDepth := Depth;
      Broke := False;
      K := Cur;
      while K < NT do
      begin
        if (K > Cur) and NeedSpaceBetween(AP.Toks[K - 1], AP.Toks[K]) then
          Buf := Buf + ' ';
        Buf := Buf + AP.Toks[K].Text;
        if AP.Toks[K].Kind = tkOp then
        begin
          if (AP.Toks[K].Text = '(') or (AP.Toks[K].Text = '[') then
            Inc(WorkDepth)
          else if (AP.Toks[K].Text = ')') or (AP.Toks[K].Text = ']') then
          begin
            if WorkDepth > 0 then Dec(WorkDepth);
          end;
        end;
        if (SegIndent + Utf8Width(Buf) > AMax) and (CandTok > Cur) then
        begin
          Broke := True;
          Break;
        end;
        if (K + 1 < NT) and (AP.Toks[K + 1].Kind <> tkComment) and IsWrapBreakTok(AP.Toks[K]) then
        begin
          CandTok := K + 1;
          CandLen := Length(Buf);
          CandDepth := WorkDepth;
        end;
        Inc(K);
      end;
      if SB.Length > 0 then SB.AppendByte(10);
      SB.Append(RepeatSpaces(SegIndent));
      if Broke then
      begin
        SB.Append(Copy(Buf, 0, CandLen));
        Cur := CandTok;
        Depth := CandDepth;
        if Depth > 0 then SegIndent := AParenIndent + AIndentW
        else SegIndent := AStmtStart + AIndentW;
      end
      else
      begin
        SB.Append(Buf);
        Cur := NT;
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function IsVisibilityIdent(const S: string): Boolean;
begin
  Result := (S = 'private') or (S = 'protected') or (S = 'public') or (S = 'published');
end;

function IsSectionKw(const S: string): Boolean;
begin
  Result := (S = 'uses') or (S = 'type') or (S = 'const') or (S = 'var') or
    (S = 'resourcestring') or (S = 'threadvar') or (S = 'label');
end;

function IsTopLevelSectionKw(const S: string): Boolean;
begin
  Result := (S = 'program') or (S = 'unit') or (S = 'library') or
    (S = 'interface') or (S = 'implementation') or
    (S = 'initialization') or (S = 'finalization');
end;

function IsRoutineDeclKw(const S: string): Boolean;
begin
  Result := (S = 'procedure') or (S = 'function') or
    (S = 'constructor') or (S = 'destructor');
end;

function IsEndContinuationKw(const T: TLineTok): Boolean;
begin
  if (T.Kind = tkIdent) and (not T.PrevWasDot) then
    Result := (T.Low = 'and') or (T.Low = 'or') or (T.Low = 'xor') or
      (T.Low = 'to') or (T.Low = 'downto') or
      (T.Low = 'div') or (T.Low = 'mod') or (T.Low = 'shl') or (T.Low = 'shr') or
      (T.Low = 'in') or (T.Low = 'is') or (T.Low = 'as')
  else if T.Kind = tkOp then
    Result := (T.Text = ':=') or (T.Text = '+=') or (T.Text = '-=') or
      (T.Text = '*=') or (T.Text = '/=') or (T.Text = '=') or
      (T.Text = '<>') or (T.Text = '<=') or (T.Text = '>=') or
      (T.Text = '<') or (T.Text = '>') or (T.Text = '+') or
      (T.Text = '-') or (T.Text = '*') or (T.Text = '/') or
      (T.Text = ',') or (T.Text = '(') or (T.Text = '[') or
      ((T.Text = ':') and T.IsUnary)
  else
    Result := False;
end;

procedure FormatPascalLines(var AParsed: TParsedLineArray; const AOpts: TFormatOpts;
  var AStats: TFileCheckStats; AOutLines: TStringList; var ATags: TInt32Array);
var
  Stack: array[0..MAX_BLOCK_STACK - 1] of TBlockEntry;
  Top: Int32;
  DepthAtStart, EffParenIndent, Tag, LineW: Int32;
  OutText: string;
  InInterface, PendingCont, VisUpdated: Boolean;
  PendingStmtTarget, ParenDepth, ParenIndentStart: Int32;
  LineIdx, NumLines, I, NT, FirstC, LastC: Int32;
  CurIndent, UseIndent, NextVisC, StmtStart: Int32;
  WasCont, KwLine, IsContLine, NextIsIf: Boolean;
  IfStack: array[0..MAX_BLOCK_STACK - 1] of Int32;
  IfTop: Int32;
  LineBody, OrigBody, FirstLow, LastLow: string;
  EndsWithSemi, HasEq, LineHadForwardExt: Boolean;
  HasBeginOnLine, HasEndOnLine, HasEqTypeBlock, InUsesSection: Boolean;
  NewCommentDelta, NextFirstC: Int32;

  function CurrentBaseIndent(): Int32;
  begin
    if Top < 0 then Exit(0);
    Result := Stack[Top].BodyIndent;
  end;

  procedure PushBlock(AKind: TIndentKind; ABase, ABody: Int32);
  begin
    if Top + 1 >= MAX_BLOCK_STACK then Exit;
    Inc(Top);
    Stack[Top].Kind := AKind;
    Stack[Top].BaseIndent := ABase;
    Stack[Top].BodyIndent := ABody;
    Stack[Top].Sec := 0;
  end;

  procedure PopTop;
  begin
    if Top >= 0 then Dec(Top);
  end;

  procedure PopSections;
  begin
    while (Top >= 0) and (Stack[Top].Kind = ikSection) do
      Dec(Top);
    InUsesSection := False;
  end;

  procedure PopRoutineDecls;
  begin
    while (Top >= 0) and ((Stack[Top].Kind = ikSection) or (Stack[Top].Kind = ikRoutine)) do
      Dec(Top);
    InUsesSection := False;
  end;

{ Forget open 'if' statements whose indent is at or deeper than AMinIndent
  (their statement has ended). }
  procedure PruneIfs(AMinIndent: Int32);
  begin
    while (IfTop >= 0) and (IfStack[IfTop] >= AMinIndent) do
      Dec(IfTop);
  end;

  procedure PushIf(AIndent: Int32);
  begin
    if IfTop + 1 >= MAX_BLOCK_STACK then Exit;
    Inc(IfTop);
    IfStack[IfTop] := AIndent;
  end;

{ Leaving a routine's declaration part: drop local var/const/type sections, then
  consume ONLY the innermost routine entry so enclosing routines stay open.
  The returned indent is the routine's own column (begin aligns with its header). }
  function EnterRoutineBody(): Int32;
  begin
    while (Top >= 0) and (Stack[Top].Kind = ikSection) do
      Dec(Top);
    InUsesSection := False;
    if (Top >= 0) and (Stack[Top].Kind = ikRoutine) then
    begin
      Result := Stack[Top].BaseIndent;
      Dec(Top);
    end
    else
      Result := CurrentBaseIndent();
  end;

  function IsInsideClassOrRecord(): Boolean;
  begin
    Result := (Top >= 0) and ((Stack[Top].Kind = ikClass) or (Stack[Top].Kind = ikRecord));
  end;

begin
  Top := -1;
  InInterface := False;
  InUsesSection := False;
  PendingStmtTarget := -1;
  PendingCont := False;
  ParenDepth := 0;
  ParenIndentStart := 0;
  StmtStart := 0;
  IfTop := -1;
  NewCommentDelta := 0;
  NumLines := Int32(Length(AParsed));
  SetLength(ATags, NumLines);
  for I := 0 to NumLines - 1 do
    ATags[I] := 0;

  for LineIdx := 0 to NumLines - 1 do
  begin
    OrigBody := Trim(Copy(AParsed[LineIdx].RawLine, AParsed[LineIdx].LeadingSpaces,
      Length(AParsed[LineIdx].RawLine) - AParsed[LineIdx].LeadingSpaces));
    LineBody := RenderLineContent(AParsed[LineIdx]);
    if LineBody = '' then
    begin
      if LineBody <> OrigBody then Inc(AStats.SpacingLines);
      AOutLines.Add('');
      Continue;
    end;

    if (not AOpts.DoIndent) or AParsed[LineIdx].StartsInAsm then
    begin
      if LineBody <> OrigBody then Inc(AStats.SpacingLines);
      AOutLines.Add(RepeatSpaces(AParsed[LineIdx].LeadingSpaces) + LineBody);
      Continue;
    end;

    { Multi-line block comment interior lines keep relative indentation }
    if AParsed[LineIdx].StartsInComment then
    begin
      if LineBody <> OrigBody then Inc(AStats.SpacingLines);
      UseIndent := AParsed[LineIdx].LeadingSpaces + NewCommentDelta;
      if UseIndent < 0 then UseIndent := 0;
      if UseIndent <> AParsed[LineIdx].LeadingSpaces then Inc(AStats.IndentLines);
      AOutLines.Add(RepeatSpaces(UseIndent) + LineBody);
      Continue;
    end;

    NT := Int32(Length(AParsed[LineIdx].Toks));
    FirstC := NextCodeTokIdx(AParsed[LineIdx].Toks, 0);
    LastC := PrevCodeTokIdx(AParsed[LineIdx].Toks, NT - 1);

    { Pure single-line comment or directive line }
    if FirstC < 0 then
    begin
      if LineBody <> OrigBody then Inc(AStats.SpacingLines);
      if PendingStmtTarget >= 0 then
        CurIndent := PendingStmtTarget
      else
      begin
        CurIndent := CurrentBaseIndent();
        if (ParenDepth > 0) or PendingCont then CurIndent := CurIndent + AOpts.IndentWidth;
      end;
      NewCommentDelta := CurIndent - AParsed[LineIdx].LeadingSpaces;
      if CurIndent <> AParsed[LineIdx].LeadingSpaces then Inc(AStats.IndentLines);
      AOutLines.Add(RepeatSpaces(CurIndent) + LineBody);
      Continue;
    end;

    FirstLow := '';
    if AParsed[LineIdx].Toks[FirstC].Kind = tkIdent then
      FirstLow := AParsed[LineIdx].Toks[FirstC].Low;
    LastLow := '';
    if AParsed[LineIdx].Toks[LastC].Kind = tkIdent then
      LastLow := AParsed[LineIdx].Toks[LastC].Low;

    EndsWithSemi := (AParsed[LineIdx].Toks[LastC].Kind = tkOp) and
      (AParsed[LineIdx].Toks[LastC].Text = ';');
    VisUpdated := False;
    WasCont := (ParenDepth > 0) or PendingCont;
    DepthAtStart := ParenDepth;

    { 1. Pre-indent state transitions for line openers }
    UseIndent := -1;

    if (ParenDepth = 0) and IsTopLevelSectionKw(FirstLow) then
    begin
      if FirstLow = 'interface' then InInterface := True
      else if (FirstLow = 'implementation') or (FirstLow = 'initialization') or
        (FirstLow = 'finalization') then InInterface := False;
      Top := -1;
      InUsesSection := False;
      PendingStmtTarget := -1;
      PendingCont := False;
      UseIndent := 0;
    end
    else if (ParenDepth = 0) and IsSectionKw(FirstLow) then
    begin
      PopSections();
      PendingStmtTarget := -1;
      PendingCont := False;
      UseIndent := CurrentBaseIndent();
      PushBlock(ikSection, UseIndent, UseIndent + AOpts.IndentWidth);
      if Top >= 0 then
      begin
        if FirstLow = 'const' then Stack[Top].Sec := 1
        else if (FirstLow = 'var') or (FirstLow = 'threadvar') then Stack[Top].Sec := 2
        else Stack[Top].Sec := 3;
      end;
      if FirstLow = 'uses' then InUsesSection := (not EndsWithSemi);
    end
    else if (ParenDepth = 0) and (FirstLow = 'end') then
    begin
      PendingStmtTarget := -1;
      PendingCont := False;
      NextFirstC := NextCodeTokIdx(AParsed[LineIdx].Toks, FirstC + 1);
      if (NextFirstC >= 0) and (AParsed[LineIdx].Toks[NextFirstC].Text = '.') then
      begin
        Top := -1;
        InUsesSection := False;
        UseIndent := 0;
      end
      else
      begin
        if (Top >= 0) and (Stack[Top].Kind = ikSection) then PopTop();
        if (Top >= 0) and ((Stack[Top].Kind = ikBegin) or (Stack[Top].Kind = ikTry) or
          (Stack[Top].Kind = ikCase) or (Stack[Top].Kind = ikClass) or
          (Stack[Top].Kind = ikRecord) or (Stack[Top].Kind = ikAsm)) then
        begin
          UseIndent := Stack[Top].BaseIndent;
          PruneIfs(Stack[Top].BodyIndent);
          PopTop();
        end
        else
          UseIndent := CurrentBaseIndent();
      end;
    end
    else if (ParenDepth = 0) and ((FirstLow = 'finally') or (FirstLow = 'except')) then
    begin
      PendingStmtTarget := -1;
      PendingCont := False;
      if (Top >= 0) and (Stack[Top].Kind = ikTry) then
        UseIndent := Stack[Top].BaseIndent
      else
        UseIndent := CurrentBaseIndent();
    end
    else if (ParenDepth = 0) and (FirstLow = 'until') then
    begin
      PendingStmtTarget := -1;
      PendingCont := False;
      if (Top >= 0) and (Stack[Top].Kind = ikRepeat) then
      begin
        UseIndent := Stack[Top].BaseIndent;
        PopTop();
      end
      else
        UseIndent := CurrentBaseIndent();
    end
    else if (ParenDepth = 0) and (FirstLow = 'else') then
    begin
      if (IfTop >= 0) and ((Top < 0) or (Stack[Top].Kind <> ikCase) or
        (IfStack[IfTop] >= Stack[Top].BodyIndent)) then
      begin
        UseIndent := IfStack[IfTop];
        Dec(IfTop);
      end
      else if (Top >= 0) and (Stack[Top].Kind = ikCase) then
        UseIndent := Stack[Top].BaseIndent
      else
        UseIndent := CurrentBaseIndent();
      PendingStmtTarget := -1;
      PendingCont := False;
    end
    else if (ParenDepth = 0) and IsInsideClassOrRecord() and
      (IsVisibilityIdent(FirstLow) or ((FirstLow = 'strict') and
        (NextCodeTokIdx(AParsed[LineIdx].Toks, FirstC + 1) >= 0) and
        IsVisibilityIdent(AParsed[LineIdx].Toks[NextCodeTokIdx(AParsed[LineIdx].Toks, FirstC + 1)].Low))) then
    begin
      if AParsed[LineIdx].Toks[FirstC].Text <> FirstLow then
      begin
        AParsed[LineIdx].Toks[FirstC].Text := FirstLow;
        Inc(AStats.UpperKwCount);
        VisUpdated := True;
      end;
      if FirstLow = 'strict' then
      begin
        NextVisC := NextCodeTokIdx(AParsed[LineIdx].Toks, FirstC + 1);
        if (NextVisC >= 0) and (AParsed[LineIdx].Toks[NextVisC].Text <> AParsed[LineIdx].Toks[NextVisC].Low) then
        begin
          AParsed[LineIdx].Toks[NextVisC].Text := AParsed[LineIdx].Toks[NextVisC].Low;
          Inc(AStats.UpperKwCount);
          VisUpdated := True;
        end;
      end;
      UseIndent := Stack[Top].BaseIndent;
      PendingStmtTarget := -1;
      PendingCont := False;
    end
    else if (ParenDepth = 0) and IsRoutineDeclKw(FirstLow) and (not IsInsideClassOrRecord()) then
    begin
      PopSections();
      PendingStmtTarget := -1;
      PendingCont := False;
      if (Top >= 0) and (Stack[Top].Kind = ikRoutine) then
        UseIndent := Stack[Top].BaseIndent + AOpts.IndentWidth
      else
        UseIndent := CurrentBaseIndent();
      if not InInterface then
        PushBlock(ikRoutine, UseIndent, UseIndent);
    end
    else if (ParenDepth = 0) and (FirstLow = 'begin') then
    begin
      if (PendingStmtTarget >= 0) and (Top >= 0) and (Stack[Top].Kind = ikCase) then
        UseIndent := PendingStmtTarget
      else
      begin
        if (Top >= 0) and ((Stack[Top].Kind = ikSection) or (Stack[Top].Kind = ikRoutine)) then
          UseIndent := EnterRoutineBody()
        else
          UseIndent := CurrentBaseIndent();
      end;
      PendingStmtTarget := -1;
      PendingCont := False;
    end;

    { Closing paren/bracket starting a line aligns to opening line's indent }
    KwLine := (UseIndent >= 0);
    if (UseIndent < 0) and (ParenDepth > 0) and (AParsed[LineIdx].Toks[FirstC].Kind = tkOp) and
      ((AParsed[LineIdx].Toks[FirstC].Text = ')') or (AParsed[LineIdx].Toks[FirstC].Text = ']')) then
      UseIndent := ParenIndentStart;

    if UseIndent < 0 then
    begin
      if PendingStmtTarget >= 0 then
        UseIndent := PendingStmtTarget
      else if ParenDepth > 0 then
        UseIndent := ParenIndentStart + AOpts.IndentWidth
      else if PendingCont then
        UseIndent := StmtStart + AOpts.IndentWidth
      else
        UseIndent := CurrentBaseIndent();
    end;

    IsContLine := WasCont and (not KwLine);
    if not IsContLine then
      StmtStart := UseIndent;

    if VisUpdated then
      LineBody := RenderLineContent(AParsed[LineIdx]);
    if LineBody <> OrigBody then
      Inc(AStats.SpacingLines);

    NewCommentDelta := UseIndent - AParsed[LineIdx].LeadingSpaces;
    if UseIndent <> AParsed[LineIdx].LeadingSpaces then
      Inc(AStats.IndentLines);
    Tag := 0;
    if AOpts.Align and (not WasCont) and EndsWithSemi and (Top >= 0) and
      (AParsed[LineIdx].Toks[FirstC].Kind = tkIdent) and (not AParsed[LineIdx].Toks[FirstC].IsKw) then
    begin
      if Stack[Top].Kind = ikSection then
      begin
        if Stack[Top].Sec = 1 then Tag := 1
        else if Stack[Top].Sec = 2 then Tag := 2;
      end
      else if (Stack[Top].Kind = ikClass) or (Stack[Top].Kind = ikRecord) then
        Tag := 2;
    end;

    OutText := RepeatSpaces(UseIndent) + LineBody;
    if AOpts.Wrap and (AOpts.MaxLineLen > 0) and (UseIndent + Utf8Width(LineBody) > AOpts.MaxLineLen) then
    begin
      if DepthAtStart = 0 then EffParenIndent := UseIndent
      else EffParenIndent := ParenIndentStart;
      OutText := WrapTokens(AParsed[LineIdx], UseIndent, AOpts.MaxLineLen, AOpts.IndentWidth,
        DepthAtStart, EffParenIndent, StmtStart);
      if Pos(#10, OutText) >= 0 then Tag := 0;
    end;
    ATags[LineIdx] := Tag;
    AOutLines.Add(OutText);
    HasEq := False;
    HasBeginOnLine := False;
    HasEndOnLine := False;
    HasEqTypeBlock := False;
    LineHadForwardExt := False;

    if ParenDepth = 0 then
      ParenIndentStart := UseIndent;

    I := 0;
    while I < NT do
    begin
      if AParsed[LineIdx].Toks[I].Kind = tkOp then
      begin
        if (AParsed[LineIdx].Toks[I].Text = '(') or (AParsed[LineIdx].Toks[I].Text = '[') then
          Inc(ParenDepth)
        else if (AParsed[LineIdx].Toks[I].Text = ')') or (AParsed[LineIdx].Toks[I].Text = ']') then
        begin
          if ParenDepth > 0 then Dec(ParenDepth);
        end
        else if AParsed[LineIdx].Toks[I].Text = '=' then
          HasEq := True;
      end
      else if (AParsed[LineIdx].Toks[I].Kind = tkIdent) and (not AParsed[LineIdx].Toks[I].PrevWasDot) then
      begin
        if AParsed[LineIdx].Toks[I].Low = 'begin' then
          HasBeginOnLine := True
        else if AParsed[LineIdx].Toks[I].Low = 'end' then
        begin
          if not ((I = FirstC) and (FirstLow = 'end')) then
            HasEndOnLine := True;
        end
        else if (AParsed[LineIdx].Toks[I].Low = 'forward') or
          (AParsed[LineIdx].Toks[I].Low = 'external') then
          LineHadForwardExt := True
        else if HasEq and (ParenDepth = 0) and (
          (AParsed[LineIdx].Toks[I].Low = 'class') or
          (AParsed[LineIdx].Toks[I].Low = 'record') or
          (AParsed[LineIdx].Toks[I].Low = 'object') or
          (AParsed[LineIdx].Toks[I].Low = 'interface')) then
        begin
          NextFirstC := NextCodeTokIdx(AParsed[LineIdx].Toks, I + 1);
          if (not EndsWithSemi) and
            (not ((NextFirstC >= 0) and (AParsed[LineIdx].Toks[NextFirstC].Low = 'of'))) then
          begin
            if AParsed[LineIdx].Toks[I].Low = 'record' then
              PushBlock(ikRecord, UseIndent, UseIndent + AOpts.IndentWidth)
            else
              PushBlock(ikClass, UseIndent, UseIndent + AOpts.IndentWidth);
            HasEqTypeBlock := True;
          end;
        end;
      end;
      Inc(I);
    end;

    if InUsesSection and EndsWithSemi then
      PopSections();

    NextIsIf := False;
    if FirstLow = 'else' then
    begin
      NextFirstC := NextCodeTokIdx(AParsed[LineIdx].Toks, FirstC + 1);
      NextIsIf := (NextFirstC >= 0) and (AParsed[LineIdx].Toks[NextFirstC].Low = 'if');
    end;
    if (FirstLow = 'if') or NextIsIf then
      PushIf(UseIndent);

    if LineHadForwardExt and (Top >= 0) and (Stack[Top].Kind = ikRoutine) then
      PopTop();

    if HasBeginOnLine and IsRoutineDeclKw(FirstLow) and (Top >= 0) and
      (Stack[Top].Kind = ikRoutine) then
      PopTop();

    if HasBeginOnLine and (not HasEndOnLine) then
      PushBlock(ikBegin, UseIndent, UseIndent + AOpts.IndentWidth)
    else if (not HasEndOnLine) and (ParenDepth = 0) then
    begin
      if (FirstLow = 'try') or ((FirstC >= 0) and (LastLow = 'try')) then
        PushBlock(ikTry, UseIndent, UseIndent + AOpts.IndentWidth)
      else if (FirstLow = 'repeat') or ((FirstC >= 0) and (LastLow = 'repeat')) then
        PushBlock(ikRepeat, UseIndent, UseIndent + AOpts.IndentWidth)
      else if (FirstLow = 'case') and (not IsInsideClassOrRecord()) then
        PushBlock(ikCase, UseIndent, UseIndent + AOpts.IndentWidth)
      else if (FirstLow = 'end') and (AParsed[LineIdx].Toks[LastC].Low = 'begin') then
        PushBlock(ikBegin, UseIndent, UseIndent + AOpts.IndentWidth)
      else if (LastLow = 'begin') and (not HasEndOnLine) then
        PushBlock(ikBegin, UseIndent, UseIndent + AOpts.IndentWidth);
    end;

    PendingStmtTarget := -1;
    PendingCont := False;
    if (ParenDepth = 0) and (not HasBeginOnLine) and (not HasEqTypeBlock) and (not InUsesSection) then
    begin
      if (AParsed[LineIdx].Toks[LastC].Kind = tkIdent) and
        (not AParsed[LineIdx].Toks[LastC].PrevWasDot) then
      begin
        if (LastLow = 'then') or (LastLow = 'do') or (LastLow = 'else') then
          PendingStmtTarget := StmtStart + AOpts.IndentWidth
        else if (LastLow = 'var') or (LastLow = 'const') or (LastLow = 'type') or
          (LastLow = 'uses') then
          PendingStmtTarget := -1
        else if IsEndContinuationKw(AParsed[LineIdx].Toks[LastC]) then
          PendingCont := True;
      end
      else if AParsed[LineIdx].Toks[LastC].Kind = tkOp then
      begin
        if (AParsed[LineIdx].Toks[LastC].Text = ':') and (Top >= 0) and
          (Stack[Top].Kind = ikCase) then
          PendingStmtTarget := StmtStart + AOpts.IndentWidth
        else if IsEndContinuationKw(AParsed[LineIdx].Toks[LastC]) and
          (not ((AParsed[LineIdx].Toks[LastC].Text = ':') and (Top >= 0) and
            (Stack[Top].Kind = ikCase))) then
          PendingCont := True;
      end;
    end;

    if (FirstLow = 'asm') and (not HasEndOnLine) then
      PushBlock(ikAsm, UseIndent, UseIndent + AOpts.IndentWidth);

    { A ';' at paren depth 0 ends every open if-statement at or below this block level }
    if EndsWithSemi and (ParenDepth = 0) then
      PruneIfs(CurrentBaseIndent());
  end;
end;

function IsPasfmtMarker(const ALine: string; AWantOff: Boolean): Boolean;
var
  T: string;
begin
  T := LowerCase(Trim(ALine));
  if (Copy(T, 0, 2) <> '//') and (Copy(T, 0, 1) <> '{') and (Copy(T, 0, 2) <> '(*') then
    Exit(False);
  if AWantOff then
    Result := Pos('pasfmt:off', T) >= 0
  else
    Result := Pos('pasfmt:on', T) >= 0;
end;

{ Flatten a source text into comparable token strings (kind + text) using the same
  lexer as the formatter, so layout-only differences cancel out. }
procedure LexFlat(const AText: string; AOut: TStringList);
var
  I, N, S, K, J: Int;
  Mode: Int32;
  St: TFileCheckStats;
  P: TParsedLine;
  Line: string;
  Norm: TStringBuilder;
  Body: string;
begin
  AOut.Clear();
  Norm := TStringBuilder.Create();
  try
    N := Length(AText);
    I := 0;
    if (N >= 3) and (Byte(AText[0]) = $EF) and (Byte(AText[1]) = $BB) and (Byte(AText[2]) = $BF) then
      I := 3;
    while I < N do
    begin
      if Byte(AText[I]) = 13 then
      begin
        if (I + 1 < N) and (Byte(AText[I + 1]) = 10) then Inc(I);
        Norm.AppendByte(10);
      end
      else
        Norm.AppendByte(Byte(AText[I]));
      Inc(I);
    end;
    Body := Norm.ToString();
  finally
    Norm.Free();
  end;

  N := Length(Body);
  Mode := 0;
  S := 0;
  I := 0;
  while I <= N do
  begin
    if (I = N) or (Byte(Body[I]) = 10) then
    begin
      if (I > S) or (I < N) then
      begin
        Line := Copy(Body, S, I - S);
        K := Length(Line) - 1;
        while (K >= 0) and ((Byte(Line[K]) = 32) or (Byte(Line[K]) = 9)) do
          Dec(K);
        Line := Copy(Line, 0, K + 1);
        St.TabCount := 0;
        St.UpperKwCount := 0;
        TokenizeLine(Line, Mode, St, P);
        for J := 0 to Length(P.Toks) - 1 do
        begin
          if P.Toks[J].Kind = tkIdent then
            AOut.Add('I:' + LowerCase(P.Toks[J].Text))
          else
            AOut.Add(IntToStr(Int32(P.Toks[J].Kind)) + ':' + P.Toks[J].Text);
        end;
      end;
      S := I + 1;
    end;
    Inc(I);
  end;
end;

{ Returns '' when both sources lex to the same token stream, else a short description. }
function VerifyTokenEquivalence(const AOrig, ANew: string): string;
var
  A, B: TStringList;
  I, M: Int;
begin
  Result := '';
  A := TStringList.Create();
  B := TStringList.Create();
  try
    LexFlat(AOrig, A);
    LexFlat(ANew, B);
    M := A.Count;
    if B.Count < M then M := B.Count;
    for I := 0 to M - 1 do
      if A.Strings[I] <> B.Strings[I] then
    begin
      Result := 'token #' + IntToStr(I) + ' differs: [' + A.Strings[I] + '] vs [' +
        B.Strings[I] + ']';
      Exit;
    end;
    if A.Count <> B.Count then
      Result := 'token count differs: ' + IntToStr(A.Count) + ' vs ' + IntToStr(B.Count);
  finally
    B.Free();
    A.Free();
  end;
end;

{ Parse "START:END" (1-based, inclusive) into Opts.RangeFrom/RangeTo.
  Missing start means from line 1; missing end means to EOF. Invalid -> both 0 (format all). }
procedure ParseLineRange(const ASpec: string; out AFrom, ATo: Int32);
var
  P: Int32;
  S, T: string;
  IV: Int32;
begin
  AFrom := 0;
  ATo := 0;
  P := Pos(':', ASpec);
  if P <= 0 then Exit;
  S := IniTrim(Copy(ASpec, 1, P - 1));
  T := IniTrim(Copy(ASpec, P + 1, Length(ASpec) - P));
  if S <> '' then
  begin
    if TryStrToInt(S, IV) and (IV >= 1) then AFrom := IV;
  end
  else
    AFrom := 1;
  if T <> '' then
  begin
    if TryStrToInt(T, IV) and (IV >= 1) then ATo := IV;
  end;
  if (AFrom > 0) and (ATo > 0) and (AFrom > ATo) then
  begin
    AFrom := 0;
    ATo := 0;
  end;
end;

function LineInRange(ALine0Based, AFrom, ATo: Int32): Boolean;
var
  Ln: Int32;
begin
  Ln := ALine0Based + 1;
  Result := (Ln >= AFrom) and ((ATo = 0) or (Ln <= ATo));
end;

function FormatAndCheckSource(const ARaw: string; const AOpts: TFormatOpts;
  out AFormatted: string; out AStats: TFileCheckStats): Boolean;
var
  SB, Pass2, LineSB: TStringBuilder;
  RawLines, OrigLines: TStringList;
  Parsed: TParsedLineArray;
  FormattedLines: TStringList;
  ATags: TInt32Array;
  Verb: array of Boolean;
  InOff: Boolean;
  I, N, BlankRun, ChCount, K: Int;
  B: Byte;
  CommentMode: Int32;
  Str2, LineStr, Norm: string;
  AtLineEnd: Boolean;
  UseRange: Boolean;
begin
  AStats.VerifyError := '';
  AStats.HadBom := False;
  AStats.CrlfCount := 0;
  AStats.CrOnlyCount := 0;
  AStats.TabCount := 0;
  AStats.TrailingWsLines := 0;
  AStats.MultiBlankCount := 0;
  AStats.NoFinalNewline := False;
  AStats.UpperKwCount := 0;
  AStats.SpacingLines := 0;
  AStats.IndentLines := 0;
  AStats.LongLineCount := 0;
  AStats.FirstLongLine := 0;
  AStats.Changed := False;
  UseRange := (AOpts.RangeFrom > 0) or (AOpts.RangeTo > 0);

  N := Length(ARaw);
  I := 0;
  if (N >= 3) and (Byte(ARaw[0]) = $EF) and (Byte(ARaw[1]) = $BB) and (Byte(ARaw[2]) = $BF) then
  begin
    AStats.HadBom := True;
    I := 3;
  end;

  { Pass 1: Normalize line endings to LF & split into lines }
  SB := TStringBuilder.Create();
  try
    while I < N do
    begin
      B := Byte(ARaw[I]);
      if B = 13 then
      begin
        if (I + 1 < N) and (Byte(ARaw[I + 1]) = 10) then
        begin
          Inc(AStats.CrlfCount);
          I := I + 2;
        end
        else
        begin
          Inc(AStats.CrOnlyCount);
          Inc(I);
        end;
        SB.AppendByte(10);
      end
      else
      begin
        SB.AppendByte(B);
        Inc(I);
      end;
    end;
    Norm := SB.ToString();
  finally
    SB.Free();
  end;

  N := Length(Norm);
  if (N > 0) and (Byte(Norm[N - 1]) <> 10) then
    AStats.NoFinalNewline := True;

  RawLines := TStringList.Create();
  OrigLines := TStringList.Create();
  LineSB := TStringBuilder.Create();
  FormattedLines := TStringList.Create();
  try
    I := 0;
    while I < N do
    begin
      LineSB.Clear();
      while (I < N) and (Byte(Norm[I]) <> 10) do
      begin
        LineSB.AppendByte(Byte(Norm[I]));
        Inc(I);
      end;
      AtLineEnd := (I < N) and (Byte(Norm[I]) = 10);
      if AtLineEnd then Inc(I);
      LineStr := LineSB.ToString();
      OrigLines.Add(LineStr);
      { Trim trailing spaces early so tokenizer sees clean tokens }
      K := Length(LineStr) - 1;
      while (K >= 0) and ((Byte(LineStr[K]) = 32) or (Byte(LineStr[K]) = 9)) do
        Dec(K);
      if K < Length(LineStr) - 1 then
      begin
        Inc(AStats.TrailingWsLines);
        LineStr := Copy(LineStr, 0, K + 1);
      end;
      RawLines.Add(LineStr);
    end;

    { Pass 2: Lex lines + lowercase unambiguous reserved keywords }
    SetLength(Parsed, RawLines.Count);
    SetLength(ATags, RawLines.Count);
    CommentMode := 0;
    for I := 0 to RawLines.Count - 1 do
      TokenizeLine(RawLines.Strings[I], CommentMode, AStats, Parsed[I]);

    { Pass 2b: '// pasfmt:off' .. '// pasfmt:on' regions and lines outside --lines=A:B
      are emitted verbatim. }
    SetLength(Verb, RawLines.Count);
    InOff := False;
    for I := 0 to RawLines.Count - 1 do
    begin
      if UseRange and (not LineInRange(I, AOpts.RangeFrom, AOpts.RangeTo)) then
        Verb[I] := True
      else if InOff then
      begin
        Verb[I] := True;
        if IsPasfmtMarker(OrigLines.Strings[I], False) then InOff := False;
      end
      else if IsPasfmtMarker(OrigLines.Strings[I], True) then
      begin
        Verb[I] := True;
        InOff := True;
      end
      else
        Verb[I] := False;
    end;

    { Pass 3: Apply gofmt-style intra-line spacing & structural block indentation }
    FormatPascalLines(Parsed, AOpts, AStats, FormattedLines, ATags);

    { Pass 4: Blank-line collapsing, trailing EOF LF & line-length diagnostics }
    Pass2 := TStringBuilder.Create();
    try
      BlankRun := 0;
      for I := 0 to FormattedLines.Count - 1 do
      begin
        if Verb[I] then
        begin
          BlankRun := 0;
          Pass2.Append(OrigLines.Strings[I]);
          Pass2.AppendByte(10);
          Continue;
        end;
        LineStr := FormattedLines.Strings[I];
        K := Length(LineStr) - 1;
        while (K >= 0) and ((Byte(LineStr[K]) = 32) or (Byte(LineStr[K]) = 9)) do
          Dec(K);
        if K < Length(LineStr) - 1 then
          LineStr := Copy(LineStr, 0, K + 1);

        if LineStr = '' then
        begin
          Inc(BlankRun);
          if BlankRun > 1 then
          begin
            Inc(AStats.MultiBlankCount);
            Continue;
          end;
        end
        else
          BlankRun := 0;

        if AOpts.MaxLineLen > 0 then
        begin
          ChCount := 0;
          for K := 0 to Length(LineStr) - 1 do
            if (Byte(LineStr[K]) and $C0) <> $80 then Inc(ChCount);
          if ChCount > AOpts.MaxLineLen then
          begin
            Inc(AStats.LongLineCount);
            if AStats.FirstLongLine = 0 then AStats.FirstLongLine := Int32(I) + 1;
          end;
        end;

        Pass2.Append(LineStr);
        Pass2.AppendByte(10);
      end;

      Str2 := Pass2.ToString();
      N := Length(Str2);
      while (N >= 2) and (Byte(Str2[N - 1]) = 10) and (Byte(Str2[N - 2]) = 10) do
      begin
        Dec(N);
        Inc(AStats.MultiBlankCount);
      end;
      if N < Length(Str2) then
        Str2 := Copy(Str2, 0, N);
      AFormatted := Str2;
    finally
      Pass2.Free();
    end;
  finally
    FormattedLines.Free();
    LineSB.Free();
    OrigLines.Free();
    RawLines.Free();
  end;

  AStats.Changed := (AFormatted <> ARaw);
  if AOpts.Verify and AStats.Changed then
    AStats.VerifyError := VerifyTokenEquivalence(ARaw, AFormatted);
  Result := not AStats.Changed;
end;

procedure SplitLinesList(const AText: string; AOut: TStringList);
var
  I, N, S: Int;
begin
  AOut.Clear();
  I := 0;
  N := Length(AText);
  S := 0;
  while I < N do
  begin
    if Byte(AText[I]) = 10 then
    begin
      AOut.Add(Copy(AText, S, I - S));
      S := I + 1;
    end;
    Inc(I);
  end;
  if S < N then AOut.Add(Copy(AText, S, N - S));
end;

{ Myers/LCS-based unified diff with 3 lines of context. }
type
  TDiffKind = (dkEqual, dkDelete, dkInsert);
  TEditOp = record
    Kind: TDiffKind;
    OldIdx: Int32;  // -1 when inserting
    NewIdx: Int32;  // -1 when deleting
  end;
  TDiffOpArray = array of TEditOp;

procedure LcsDiff(const OldL, NewL: TStringList; out Ops: TDiffOpArray;
  out OpsCount: Int32);
var
  N, M, I, J, K, V, X, Y: Int32;
  Dp: array of array of Int32;
  SB: TStringBuilder;
  Buf: string;
begin
  N := OldL.Count;
  M := NewL.Count;
  SetLength(Dp, N + 1);
  for I := 0 to N do
    SetLength(Dp[I], M + 1);
  for I := N downto 0 do
    for J := M downto 0 do
    begin
      if (I = N) or (J = M) then
        Dp[I, J] := 0
      else if OldL.Strings[I] = NewL.Strings[J] then
        Dp[I, J] := 1 + Dp[I + 1, J + 1]
      else
      begin
        V := Dp[I + 1, J];
        if Dp[I, J + 1] > V then V := Dp[I, J + 1];
        Dp[I, J] := V;
      end;
    end;

  { Traceback from (0,0) to (N,M), building ops forward. }
  SetLength(Ops, N + M);
  OpsCount := 0;
  I := 0;
  J := 0;
  while (I < N) or (J < M) do
  begin
    if (I < N) and (J < M) and (OldL.Strings[I] = NewL.Strings[J]) then
    begin
      Ops[OpsCount].Kind := dkEqual;
      Ops[OpsCount].OldIdx := I;
      Ops[OpsCount].NewIdx := J;
      Inc(OpsCount);
      Inc(I);
      Inc(J);
    end
    else if (I < N) and ((J = M) or (Dp[I + 1, J] >= Dp[I, J + 1])) then
    begin
      Ops[OpsCount].Kind := dkDelete;
      Ops[OpsCount].OldIdx := I;
      Ops[OpsCount].NewIdx := -1;
      Inc(OpsCount);
      Inc(I);
    end
    else
    begin
      Ops[OpsCount].Kind := dkInsert;
      Ops[OpsCount].OldIdx := -1;
      Ops[OpsCount].NewIdx := J;
      Inc(OpsCount);
      Inc(J);
    end;
  end;

  SetLength(Dp, 0);
end;

procedure PrintLineDiff(const AFilePath, AOriRaw, ANewText: string);
var
  OldL, NewL: TStringList;
  Ops: array of TEditOp;
  OpsCount, I, N, M, K: Int32;
  HunkLo, HunkHi: Int32;
  OldStart, OldCnt, NewStart, NewCnt: Int32;
  Context: Int32;
  LastNonEqual: Int32;
  NormOld: string;
  SB: TStringBuilder;
begin
  SB := TStringBuilder.Create();
  OldL := TStringList.Create();
  NewL := TStringList.Create();
  try
    I := 0;
    if (Length(AOriRaw) >= 3) and (Byte(AOriRaw[0]) = $EF) and
      (Byte(AOriRaw[1]) = $BB) and (Byte(AOriRaw[2]) = $BF) then I := 3;
    while I < Length(AOriRaw) do
    begin
      if Byte(AOriRaw[I]) <> 13 then SB.AppendByte(Byte(AOriRaw[I]));
      Inc(I);
    end;
    NormOld := SB.ToString();
    SplitLinesList(NormOld, OldL);
    SB.Clear();
    I := 0;
    while I < Length(ANewText) do
    begin
      if Byte(ANewText[I]) <> 13 then SB.AppendByte(Byte(ANewText[I]));
      Inc(I);
    end;
    SplitLinesList(SB.ToString(), NewL);
    SB.Free();

    WriteLn('--- ', AFilePath, ' (original)');
    WriteLn('+++ ', AFilePath, ' (formatted)');

    LcsDiff(OldL, NewL, Ops, OpsCount);
    N := OldL.Count;
    M := NewL.Count;
    Context := 3;

    I := 0;
    while I < OpsCount do
    begin
      { Skip leading equal ops }
      while (I < OpsCount) and (Ops[I].Kind = dkEqual) do Inc(I);
      if I >= OpsCount then Break;

      { Hunk starts at first non-equal op }
      HunkLo := I;
      OldStart := Ops[HunkLo].OldIdx + 1;   // 1-based old line number
      NewStart := Ops[HunkLo].NewIdx + 1;   // 1-based new line number

      { Backward context: pull back up to Context equal ops before HunkLo.
        ops[HunkLo-1] is non-equal (belongs to previous hunk), so scan further back
        over equal ops immediately preceding it. }
      { (Equal ops before the previous non-equal are context for this hunk.) }
      { Simplify: walk backward from HunkLo-1 over consecutive equal ops. }
      { Actually context should be the equal lines just before this change.
        We include up to Context equal ops immediately before HunkLo by scanning
        backward while ops are equal. }

      { Walk forward: include non-equal ops and up to Context trailing equal ops }
      HunkHi := HunkLo;
      LastNonEqual := HunkLo;
      while HunkHi < OpsCount do
      begin
        if Ops[HunkHi].Kind <> dkEqual then
        begin
          LastNonEqual := HunkHi;
          Inc(HunkHi);
        end
        else
        begin
          if (HunkHi - LastNonEqual - 1) < Context then
            Inc(HunkHi)
          else
            Break;
        end;
      end;

      { Count old/new lines in this hunk }
      OldCnt := 0;
      NewCnt := 0;
      for K := HunkLo to HunkHi - 1 do
      begin
        case Ops[K].Kind of
          dkEqual, dkDelete: Inc(OldCnt);
          dkEqual, dkInsert: Inc(NewCnt);
        end;
      end;

      WriteLn('@@ -', OldStart, ',', OldCnt, ' +', NewStart, ',', NewCnt, ' @@');
      for K := HunkLo to HunkHi - 1 do
      begin
        case Ops[K].Kind of
          dkEqual: WriteLn('  ', OldL.Strings[Ops[K].OldIdx]);
          dkDelete: WriteLn('- ', OldL.Strings[Ops[K].OldIdx]);
          dkInsert: WriteLn('+ ', NewL.Strings[Ops[K].NewIdx]);
        end;
      end;

      I := HunkHi;
    end;

  finally
    NewL.Free();
    OldL.Free();
  end;
end;

procedure PrintHelp;
begin
  WriteLn('pasfmt ', PASFMT_VERSION, ' — gofmt-style Object Pascal Formatter & Style Checker');
  WriteLn('Author: ', PASFMT_AUTHOR);
  WriteLn('');
  WriteLn('Usage: pasfmt [options] [path1 path2 ...]');
  WriteLn('  (defaults to current directory if no paths are given; ''-'' or --stdin reads stdin)');
  WriteLn('');
  WriteLn('Options:');
  WriteLn('  --check             Verify formatting rules without modifying files (default)');
  WriteLn('  -w, --write, --fix  Automatically format and overwrite files in place (atomic)');
  WriteLn('  -l, --list          Print only file paths whose formatting differs');
  WriteLn('  -d, --diff          Print line-by-line diff without modifying files');
  WriteLn('  --stdout            Write formatted source to stdout (no files modified)');
  WriteLn('  --stdin             Read source from stdin; formatted text goes to stdout');
  WriteLn('  --indent=N          Spaces per indentation level (default 2)');
  WriteLn('  --no-indent         Skip structural re-indentation (whitespace/casing only)');
  WriteLn('  --no-verify         Skip the token-equivalence safety check before writing');
  WriteLn('  --verify-pair A B   Compare the token streams of two files (exit 3 on mismatch)');
  WriteLn('  --strict            Treat long-line warnings as errors (exit code 1)');
  WriteLn('  --max-line=N        Set long-line warning threshold (default 120, 0=off)');
  WriteLn('  --include-upstream  Do not skip blaise-master / opdebugger-master / vendor dirs');
  WriteLn('  --lines=A:B         Format only lines A through B (1-based, inclusive)');
  WriteLn('  --wrap              Wrap lines longer than max-line at comma / and / or / xor / binary + -');
  WriteLn('  --sort-uses         Sort uses clauses by architectural layer');
  WriteLn('  --align             Align const/record declaration columns');
  WriteLn('  -v, --version       Show version');
  WriteLn('  -h, --help          Show this help');
  WriteLn('');
  WriteLn('Regions between "// pasfmt:off" and "// pasfmt:on" are copied verbatim.');
  WriteLn('Exit codes: 0 ok | 1 needs formatting / strict warnings | 2 write error | 3 verify failed');
end;

var
  I, CheckedCount, FixableFiles, FixedFiles, LongLineFiles: Int32;
  Arg, Raw, Formatted, Issues: string;
  FixMode, ListMode, DiffMode, StdoutMode, StrictMode, IncludeUpstream: Boolean;
  StdinMode, ExplicitCheck: Boolean;
  VerifyFailures, WriteFailures: Int32;
  Opts: TFormatOpts;
  Cfg: TPasfmtIni;
  V: Int32;
  Targets, Files: TStringList;
  St: TFileCheckStats;
begin
  SetConsoleOutputCP(65001);
  if (ParamCount() = 3) and (ParamStr(1) = '--verify-pair') then
  begin
    { Developer aid / test hook: token-compare two files with the formatter's lexer }
    Issues := VerifyTokenEquivalence(ReadRawBytes(ParamStr(2)), ReadRawBytes(ParamStr(3)));
    if Issues = '' then
      WriteLn('[pasfmt] token streams are equivalent')
    else
    begin
      WriteLn('[pasfmt] MISMATCH ', Issues);
      Halt(3);
    end;
    Exit;
  end;
  FixMode := False;
  ListMode := False;
  DiffMode := False;
  StdoutMode := False;
  StrictMode := False;
  IncludeUpstream := False;
  StdinMode := False;
  ExplicitCheck := False;
  VerifyFailures := 0;
  WriteFailures := 0;
  Opts.MaxLineLen := 120;
  Opts.IndentWidth := 2;
  Opts.DoIndent := True;
  Opts.Verify := True;

  { Project config: load .pasfmt.ini from current dir upward; CLI opts override it. }
  LoadPasfmtIni('', Cfg);
  ApplyPasfmtIni(Cfg, Opts);

  Targets := TStringList.Create();
  Files := TStringList.Create();
  try
    for I := 1 to ParamCount() do
    begin
      Arg := ParamStr(I);
      if (Arg = '-h') or (Arg = '--help') then
      begin
        PrintHelp();
        Exit;
      end
      else if (Arg = '-v') or (Arg = '--version') then
      begin
        WriteLn('pasfmt ', PASFMT_VERSION);
        Exit;
      end
      else if (Arg = '--fix') or (Arg = '--write') or (Arg = '-w') then
        FixMode := True
      else if Arg = '--check' then
      begin
        FixMode := False;
        ExplicitCheck := True;
      end
      else if (Arg = '--stdin') or (Arg = '-') then
        StdinMode := True
      else if Arg = '--no-verify' then
        Opts.Verify := False
      else if (Arg = '-l') or (Arg = '--list') then
        ListMode := True
      else if (Arg = '-d') or (Arg = '--diff') then
        DiffMode := True
      else if Arg = '--stdout' then
        StdoutMode := True
      else if Arg = '--no-indent' then
        Opts.DoIndent := False
      else if Arg = '--strict' then
        StrictMode := True
      else if Arg = '--include-upstream' then
        IncludeUpstream := True
      else if StartsStr('--indent=', Arg) then
      begin
        if TryStrToInt(Copy(Arg, 9, Length(Arg) - 9), V) and (V >= 1) and (V <= 8) then
          Opts.IndentWidth := V;
      end
      else if StartsStr('--max-line=', Arg) then
      begin
        if TryStrToInt(Copy(Arg, 11, Length(Arg) - 11), V) and (V >= 0) then
          Opts.MaxLineLen := V;
      end
      else if StartsStr('--lines=', Arg) then
      begin
        ParseLineRange(Copy(Arg, 8, Length(Arg) - 7), Opts.RangeFrom, Opts.RangeTo);
      end
      else if Arg = '--wrap' then
        Opts.Wrap := True
      else if Arg = '--sort-uses' then
        Opts.SortUses := True
      else if Arg = '--align' then
        Opts.Align := True
      else
        Targets.Add(Arg);
    end;

    if StdinMode then
    begin
      Files.Add('<stdin>');
      if (not ListMode) and (not DiffMode) and (not ExplicitCheck) then StdoutMode := True;
    end
    else
    begin
      if Targets.Count = 0 then
        Targets.Add('.');
      for I := 0 to Targets.Count - 1 do
        CollectPascalFiles(Targets.Strings[I], IncludeUpstream, Files);
    end;

    CheckedCount := 0;
    FixableFiles := 0;
    FixedFiles := 0;
    LongLineFiles := 0;

    for I := 0 to Files.Count - 1 do
    begin
      Arg := Files.Strings[I];
      if StdinMode then Raw := ReadStdinBytes()
      else Raw := ReadRawBytes(Arg);
      Inc(CheckedCount);
      FormatAndCheckSource(Raw, Opts, Formatted, St);

      if St.VerifyError <> '' then
      begin
        Inc(VerifyFailures);
        WriteLn(StdErr, '[pasfmt] ERROR ', Arg, ': formatter would change code (', St.VerifyError,
          ') - input left unchanged');
        if StdoutMode then Write(Raw);
        Continue;
      end;

      Issues := '';
      if St.HadBom then Issues := Issues + ' [BOM]';
      if St.CrlfCount > 0 then Issues := Issues + ' [CRLF:' + IntToStr(St.CrlfCount) + ']';
      if St.CrOnlyCount > 0 then Issues := Issues + ' [CR:' + IntToStr(St.CrOnlyCount) + ']';
      if St.TabCount > 0 then Issues := Issues + ' [TAB:' + IntToStr(St.TabCount) + ']';
      if St.TrailingWsLines > 0 then
        Issues := Issues + ' [TRAILING_WS:' + IntToStr(St.TrailingWsLines) + ']';
      if St.MultiBlankCount > 0 then
        Issues := Issues + ' [MULTI_BLANK:' + IntToStr(St.MultiBlankCount) + ']';
      if St.NoFinalNewline then Issues := Issues + ' [NO_FINAL_NL]';
      if St.UpperKwCount > 0 then
        Issues := Issues + ' [UPPER_KW:' + IntToStr(St.UpperKwCount) + ']';
      if St.SpacingLines > 0 then
        Issues := Issues + ' [SPACING:' + IntToStr(St.SpacingLines) + ']';
      if St.IndentLines > 0 then
        Issues := Issues + ' [INDENT:' + IntToStr(St.IndentLines) + ']';

      if St.LongLineCount > 0 then
        Inc(LongLineFiles);

      if StdoutMode then
      begin
        Write(Formatted);
      end
      else if ListMode then
      begin
        if St.Changed then
        begin
          Inc(FixableFiles);
          WriteLn(Arg);
        end;
      end
      else if DiffMode then
      begin
        if St.Changed then
        begin
          Inc(FixableFiles);
          PrintLineDiff(Arg, Raw, Formatted);
        end;
      end
      else if St.Changed then
      begin
        Inc(FixableFiles);
        if FixMode then
        begin
          if WriteRawBytesAtomic(Arg, Formatted) then
          begin
            Inc(FixedFiles);
            WriteLn('[pasfmt] FIXED ', Arg, Issues);
          end
          else
          begin
            Inc(WriteFailures);
            WriteLn(StdErr, '[pasfmt] ERROR cannot write ', Arg);
          end;
        end
        else
          WriteLn('[pasfmt] ISSUE ', Arg, Issues);
      end;

      if (not StdoutMode) and (not ListMode) and StrictMode and (St.LongLineCount > 0) then
        WriteLn('[pasfmt] WARN  ', Arg, ' [LONG_LINE:', St.LongLineCount,
          ' first=L', St.FirstLongLine, ' >', Opts.MaxLineLen, ']');
    end;

    if (not StdoutMode) and (not ListMode) then
      WriteLn('[pasfmt] Checked ', CheckedCount, ' file(s) | fixable=', FixableFiles,
        ' | fixed=', FixedFiles, ' | long-line-files=', LongLineFiles);

    if VerifyFailures > 0 then Halt(3);
    if WriteFailures > 0 then Halt(2);
    if (not FixMode) and (not StdoutMode) and (not ListMode) and (not DiffMode) and
      ((FixableFiles > 0) or (StrictMode and (LongLineFiles > 0))) then
        Halt(1);
    if FixMode and StrictMode and (LongLineFiles > 0) then
      Halt(1);
  finally
    Files.Free();
    Targets.Free();
  end;
end.
