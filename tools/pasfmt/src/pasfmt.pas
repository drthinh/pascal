{
  pasfmt 1.0.0 — Clean-room Object Pascal Style Checker & Safe Auto-Formatter
  Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)
  Checks & auto-fixes UTF-8 BOM, CRLF->LF, Tab->2 spaces, trailing whitespace,
  multiple consecutive blank lines, final LF newline, lowercase reserved Pascal
  keywords (lexer-aware: skips strings, comments, directives, asm..end, and fields),
  and reports long-line warnings.
}
program pasfmt;

uses
  SysUtils, StrUtils, Classes, Streams;

const
  PASFMT_VERSION = '1.0.0';
  PASFMT_AUTHOR  = 'Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)';
  FILE_ATTRIBUTE_DIRECTORY = $10;
  INVALID_HANDLE_VALUE_U64 = UInt64($FFFFFFFFFFFFFFFF);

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

  TFileCheckStats = record
    HadBom: Boolean;
    CrlfCount: Int32;
    CrOnlyCount: Int32;
    TabCount: Int32;
    TrailingWsLines: Int32;
    MultiBlankCount: Int32;
    NoFinalNewline: Boolean;
    UpperKwCount: Int32;
    LongLineCount: Int32;
    FirstLongLine: Int32;
    Changed: Boolean;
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
  Result := (Ext = '.pas') or (Ext = '.pp') or (Ext = '.inc');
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
    if (Low = 'blaise-master') or (Low = 'opdebugger-master') or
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
  IsDir: Boolean;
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
    while True do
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
      if FindNextFileW(H, @FD) = 0 then Break;
    end;
  finally
    FindClose(H);
  end;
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

function IsIdentStart(B: Byte): Boolean;
begin
  Result := ((B >= Ord('A')) and (B <= Ord('Z'))) or
            ((B >= Ord('a')) and (B <= Ord('z'))) or
            (B = Ord('_'));
end;

function IsIdentCont(B: Byte): Boolean;
begin
  Result := IsIdentStart(B) or ((B >= Ord('0')) and (B <= Ord('9')));
end;

function IsFormatReservedKw(const ALowTok: string): Boolean;
begin
  Result :=
    (ALowTok = 'unit') or (ALowTok = 'program') or (ALowTok = 'library') or
    (ALowTok = 'interface') or (ALowTok = 'implementation') or (ALowTok = 'uses') or
    (ALowTok = 'type') or (ALowTok = 'var') or (ALowTok = 'const') or
    (ALowTok = 'resourcestring') or (ALowTok = 'threadvar') or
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

function PrevNonSpaceByte(const S: string; AStart: Int): Byte;
var
  K: Int;
  B: Byte;
begin
  K := AStart;
  while K >= 0 do
  begin
    B := Byte(S[K]);
    if (B <> 32) and (B <> 9) then Exit(B);
    Dec(K);
  end;
  Result := 0;
end;

function FormatAndCheckSource(const ARaw: string; AMaxLineLen: Int32;
  out AFormatted: string; out AStats: TFileCheckStats): Boolean;
type
  TLexState = (lsCode, lsString, lsLineComment, lsBraceComment, lsParenComment);
var
  Norm: string;
  SB, Pass2: TStringBuilder;
  I, N, TokStart, LineLen, LineNo, BlankRun: Int;
  B, PrevB: Byte;
  State: TLexState;
  InAsm, AtLineEnd: Boolean;
  Tok, LowTok, Str2: string;
  LineSB: TStringBuilder;
  LineStr: string;
  ChCount, K: Int;
begin
  AStats.HadBom := False;
  AStats.CrlfCount := 0;
  AStats.CrOnlyCount := 0;
  AStats.TabCount := 0;
  AStats.TrailingWsLines := 0;
  AStats.MultiBlankCount := 0;
  AStats.NoFinalNewline := False;
  AStats.UpperKwCount := 0;
  AStats.LongLineCount := 0;
  AStats.FirstLongLine := 0;
  AStats.Changed := False;

  N := Length(ARaw);
  I := 0;
  if (N >= 3) and (Byte(ARaw[0]) = $EF) and (Byte(ARaw[1]) = $BB) and (Byte(ARaw[2]) = $BF) then
  begin
    AStats.HadBom := True;
    I := 3;
  end;

  { Pass 1: Normalize line endings to LF }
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

  { Pass 2: Lexer-aware Tab->2spaces and lowercase unambiguous reserved keywords }
  N := Length(Norm);
  SB := TStringBuilder.Create();
  try
    State := lsCode;
    InAsm := False;
    I := 0;
    while I < N do
    begin
      B := Byte(Norm[I]);
      case State of
        lsString:
          begin
            SB.AppendByte(B);
            if B = Ord('''') then
            begin
              if (I + 1 < N) and (Byte(Norm[I + 1]) = Ord('''')) then
              begin
                SB.AppendByte(Ord(''''));
                I := I + 2;
                Continue;
              end;
              State := lsCode;
            end
            else if B = 10 then
              State := lsCode;
            Inc(I);
          end;
        lsLineComment:
          begin
            SB.AppendByte(B);
            if B = 10 then State := lsCode;
            Inc(I);
          end;
        lsBraceComment:
          begin
            SB.AppendByte(B);
            if B = Ord('}') then State := lsCode;
            Inc(I);
          end;
        lsParenComment:
          begin
            if (B = Ord('*')) and (I + 1 < N) and (Byte(Norm[I + 1]) = Ord(')')) then
            begin
              SB.Append('*)');
              I := I + 2;
              State := lsCode;
            end
            else
            begin
              SB.AppendByte(B);
              Inc(I);
            end;
          end;
        lsCode:
          begin
            if B = Ord('''') then
            begin
              SB.AppendByte(B);
              State := lsString;
              Inc(I);
            end
            else if B = Ord('{') then
            begin
              SB.AppendByte(B);
              State := lsBraceComment;
              Inc(I);
            end
            else if (B = Ord('/')) and (I + 1 < N) and (Byte(Norm[I + 1]) = Ord('/')) then
            begin
              SB.Append('//');
              I := I + 2;
              State := lsLineComment;
            end
            else if (B = Ord('(')) and (I + 1 < N) and (Byte(Norm[I + 1]) = Ord('*')) then
            begin
              SB.Append('(*');
              I := I + 2;
              State := lsParenComment;
            end
            else if B = 9 then
            begin
              Inc(AStats.TabCount);
              SB.Append('  ');
              Inc(I);
            end
            else if IsIdentStart(B) then
            begin
              TokStart := I;
              Inc(I);
              while (I < N) and IsIdentCont(Byte(Norm[I])) do Inc(I);
              Tok := Copy(Norm, TokStart, I - TokStart);
              LowTok := LowerCase(Tok);
              PrevB := PrevNonSpaceByte(Norm, TokStart - 1);
              if (PrevB <> Ord('.')) and (PrevB <> Ord('&')) and IsFormatReservedKw(LowTok) then
              begin
                if LowTok = 'asm' then InAsm := True
                else if (LowTok = 'end') and InAsm then InAsm := False;
                if (not InAsm) and (Tok <> LowTok) then
                begin
                  Inc(AStats.UpperKwCount);
                  SB.Append(LowTok);
                end
                else
                  SB.Append(Tok);
              end
              else
                SB.Append(Tok);
            end
            else
            begin
              SB.AppendByte(B);
              Inc(I);
            end;
          end;
      end;
    end;
    Norm := SB.ToString();
  finally
    SB.Free();
  end;

  { Pass 3: Strip trailing whitespace, collapse consecutive blank lines > 1, ensure single LF at EOF, check line lengths }
  Pass2 := TStringBuilder.Create();
  LineSB := TStringBuilder.Create();
  try
    N := Length(Norm);
    if (N > 0) and (Byte(Norm[N - 1]) <> 10) then
      AStats.NoFinalNewline := True;

    I := 0;
    LineNo := 0;
    BlankRun := 0;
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
      Inc(LineNo);

      LineStr := LineSB.ToString();
      LineLen := Length(LineStr);
      K := LineLen - 1;
      while (K >= 0) and ((Byte(LineStr[K]) = 32) or (Byte(LineStr[K]) = 9)) do
        Dec(K);
      if K < LineLen - 1 then
      begin
        Inc(AStats.TrailingWsLines);
        LineStr := Copy(LineStr, 0, K + 1);
      end;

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

      if AMaxLineLen > 0 then
      begin
        ChCount := 0;
        for K := 0 to Length(LineStr) - 1 do
          if (Byte(LineStr[K]) and $C0) <> $80 then Inc(ChCount);
        if ChCount > AMaxLineLen then
        begin
          Inc(AStats.LongLineCount);
          if AStats.FirstLongLine = 0 then AStats.FirstLongLine := Int32(LineNo);
        end;
      end;

      Pass2.Append(LineStr);
      Pass2.AppendByte(10);
    end;

    Str2 := Pass2.ToString();
    { Trim excess trailing blank lines at EOF down to a single newline }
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
    LineSB.Free();
    Pass2.Free();
  end;

  AStats.Changed := (AFormatted <> ARaw);
  Result := not AStats.Changed;
end;

procedure PrintHelp;
begin
  WriteLn('pasfmt ', PASFMT_VERSION, ' — Object Pascal Style Checker & Auto-Formatter');
  WriteLn('Author: ', PASFMT_AUTHOR);
  WriteLn('');
  WriteLn('Usage: pasfmt [options] [path1 path2 ...]');
  WriteLn('  (defaults to current directory if no paths are given)');
  WriteLn('');
  WriteLn('Options:');
  WriteLn('  --check             Verify style rules without modifying files (default)');
  WriteLn('  --fix, --write      Automatically fix formatting issues in place');
  WriteLn('  --strict            Treat long-line warnings as errors (exit code 1)');
  WriteLn('  --max-line=N        Set long-line warning threshold (default 120, 0=off)');
  WriteLn('  --include-upstream  Do not skip blaise-master / opdebugger-master / vendor dirs');
  WriteLn('  --version           Show version');
  WriteLn('  --help              Show this help');
end;

var
  I, CheckedCount, FixableFiles, FixedFiles, LongLineFiles: Int32;
  Arg, Raw, Formatted, Issues: string;
  FixMode, StrictMode, IncludeUpstream: Boolean;
  MaxLineLen, V: Int32;
  Targets, Files: TStringList;
  St: TFileCheckStats;
begin
  SetConsoleOutputCP(65001);
  FixMode := False;
  StrictMode := False;
  IncludeUpstream := False;
  MaxLineLen := 120;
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
      else if (Arg = '--fix') or (Arg = '--write') then
        FixMode := True
      else if Arg = '--check' then
        FixMode := False
      else if Arg = '--strict' then
        StrictMode := True
      else if Arg = '--include-upstream' then
        IncludeUpstream := True
      else if StartsStr('--max-line=', Arg) then
      begin
        if TryStrToInt(Copy(Arg, 11, Length(Arg) - 11), V) and (V >= 0) then
          MaxLineLen := V;
      end
      else
        Targets.Add(Arg);
    end;

    if Targets.Count = 0 then
      Targets.Add('.');

    for I := 0 to Targets.Count - 1 do
      CollectPascalFiles(Targets.Strings[I], IncludeUpstream, Files);

    CheckedCount := 0;
    FixableFiles := 0;
    FixedFiles := 0;
    LongLineFiles := 0;

    for I := 0 to Files.Count - 1 do
    begin
      Arg := Files.Strings[I];
      Raw := ReadRawBytes(Arg);
      Inc(CheckedCount);
      FormatAndCheckSource(Raw, MaxLineLen, Formatted, St);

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

      if St.LongLineCount > 0 then
        Inc(LongLineFiles);

      if St.Changed then
      begin
        Inc(FixableFiles);
        if FixMode then
        begin
          WriteRawBytes(Arg, Formatted);
          Inc(FixedFiles);
          WriteLn('[pasfmt] FIXED ', Arg, Issues);
        end
        else
          WriteLn('[pasfmt] ISSUE ', Arg, Issues);
      end;

      if StrictMode and (St.LongLineCount > 0) then
        WriteLn('[pasfmt] WARN  ', Arg, ' [LONG_LINE:', St.LongLineCount,
          ' first=L', St.FirstLongLine, ' >', MaxLineLen, ']');
    end;

    WriteLn('[pasfmt] Checked ', CheckedCount, ' file(s) | fixable=', FixableFiles,
      ' | fixed=', FixedFiles, ' | long-line-files=', LongLineFiles);

    if (not FixMode) and ((FixableFiles > 0) or (StrictMode and (LongLineFiles > 0))) then
      Halt(1);
    if FixMode and StrictMode and (LongLineFiles > 0) then
      Halt(1);
  finally
    Files.Free();
    Targets.Free();
  end;
end.
