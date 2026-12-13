{
  rcc — Clean-room Win32 Resource Compiler (.rc -> .res)
  Supports: ICON, MANIFEST, RCDATA, BITMAP, STRINGTABLE, VERSIONINFO, #define
  Written cleanly in Object Pascal (0-based Blaise strings).
}
program rcc;

uses
  SysUtils, Classes, streams;

function SetConsoleOutputCP(wCodePageID: UInt32): Int32;
  external 'kernel32' name 'SetConsoleOutputCP';

type
  TByteBuf = class
  private
    FData: string;
  public
    procedure PushU8(V: Int);
    procedure PushU16(V: Int);
    procedure PushU32(V: Int64);
    procedure PatchU16(AOff: Int; V: Int);
    procedure AppendBytes(const S: string);
    procedure AppendWideZ(const Utf8: string);
    procedure Pad4;
    function Len(): Int;
    function AsString(): string;
  end;

  TStrKV = record
    Key: string;
    Val: string;
  end;

  TStrEntry = record
    Id: Int;
    Text: string;
  end;

procedure TByteBuf.PushU8(V: Int);
begin
  FData := FData + Chr(V and $FF);
end;

procedure TByteBuf.PushU16(V: Int);
begin
  PushU8(V);
  PushU8(V shr 8);
end;

procedure TByteBuf.PushU32(V: Int64);
begin
  PushU8(Int(V));
  PushU8(Int(V shr 8));
  PushU8(Int(V shr 16));
  PushU8(Int(V shr 24));
end;

procedure TByteBuf.PatchU16(AOff: Int; V: Int);
var
  Head, Tail: string;
begin
  Head := Copy(FData, 0, AOff);
  Tail := Copy(FData, AOff + 2, Length(FData) - (AOff + 2));
  FData := Head + Chr(V and $FF) + Chr((V shr 8) and $FF) + Tail;
end;

procedure TByteBuf.AppendBytes(const S: string);
begin
  if S <> '' then
    FData := FData + S;
end;

procedure TByteBuf.AppendWideZ(const Utf8: string);
var
  I, N, L: Int;
  B, CP, W1, W2: UInt32;
begin
  N := Length(Utf8);
  I := 0;
  while I < N do
  begin
    B := UInt32(Ord(Utf8[I]));
    if B < $80 then begin CP := B; L := 1; end
    else if (B and $E0) = $C0 then begin CP := B and $1F; L := 2; end
    else if (B and $F0) = $E0 then begin CP := B and $0F; L := 3; end
    else begin CP := B and $07; L := 4; end;
    if I + L <= N then
    begin
      if L >= 2 then CP := (CP shl 6) or (UInt32(Ord(Utf8[I + 1])) and $3F);
      if L >= 3 then CP := (CP shl 6) or (UInt32(Ord(Utf8[I + 2])) and $3F);
      if L = 4 then CP := (CP shl 6) or (UInt32(Ord(Utf8[I + 3])) and $3F);
    end;
    if CP <= $FFFF then
      PushU16(Int(CP))
    else
    begin
      CP := CP - $10000;
      W1 := $D800 + (CP shr 10);
      W2 := $DC00 + (CP and $3FF);
      PushU16(Int(W1));
      PushU16(Int(W2));
    end;
    Inc(I, L);
  end;
  PushU16(0);
end;

procedure TByteBuf.Pad4;
begin
  while (Length(FData) mod 4) <> 0 do
    PushU8(0);
end;

function TByteBuf.Len(): Int;
begin
  Result := Length(FData);
end;

function TByteBuf.AsString(): string;
begin
  Result := FData;
end;

function ReadFileBytes(const APath: string): string;
var
  FS: TFileInputStream;
  Sz: Int64;
begin
  FS := TFileInputStream.Create(APath);
  try
    Sz := FS.Size();
    if Sz <= 0 then Exit('');
    SetLength(Result, Int(Sz));
    FS.Read(PChar(Result), Int(Sz));
  finally
    FS.Close();
    FS.Free();
  end;
end;

procedure WriteFileBytes(const APath, ABytes: string);
var
  FS: TFileOutputStream;
begin
  FS := TFileOutputStream.Create(APath);
  try
    if Length(ABytes) > 0 then
      FS.Write(PChar(ABytes), Length(ABytes));
  finally
    FS.Close();
    FS.Free();
  end;
end;

function ReadU16(const S: string; AOff: Int): Int;
begin
  Result := Ord(S[AOff]) or (Ord(S[AOff + 1]) shl 8);
end;

function ReadU32(const S: string; AOff: Int): Int64;
begin
  Result := Int64(Ord(S[AOff])) or
            (Int64(Ord(S[AOff + 1])) shl 8) or
            (Int64(Ord(S[AOff + 2])) shl 16) or
            (Int64(Ord(S[AOff + 3])) shl 24);
end;

procedure WriteResRecord(ABuf: TByteBuf; ATypeId, ANameId, ALangId: Int;
  const AData: string);
begin
  ABuf.PushU32(Length(AData));
  ABuf.PushU32(32);
  ABuf.PushU16($FFFF); ABuf.PushU16(ATypeId);
  ABuf.PushU16($FFFF); ABuf.PushU16(ANameId);
  ABuf.PushU32(0);
  ABuf.PushU16($0030);
  ABuf.PushU16(ALangId);
  ABuf.PushU32(0);
  ABuf.PushU32(0);
  ABuf.AppendBytes(AData);
  ABuf.Pad4();
end;

function BuildVersionStringBlock(const AKey, AVal: string): string;
var
  B: TByteBuf;
  ValStart, ValWChars: Int;
begin
  B := TByteBuf.Create();
  try
    B.PushU16(0); { wLength (patched) }
    B.PushU16(0); { wValueLength in WCHARs (patched) }
    B.PushU16(1); { wType = text }
    B.AppendWideZ(AKey);
    B.Pad4();
    ValStart := B.Len();
    B.AppendWideZ(AVal);
    ValWChars := (B.Len() - ValStart) div 2;
    B.PatchU16(0, B.Len());
    B.PatchU16(2, ValWChars);
    Result := B.AsString();
  finally
    B.Free();
  end;
end;

function BuildStringTableBlock(const ALangCP: string;
  const AKVs: array of TStrKV; AKVCount: Int): string;
var
  B: TByteBuf;
  I: Int;
  Child: string;
begin
  B := TByteBuf.Create();
  try
    B.PushU16(0);
    B.PushU16(0);
    B.PushU16(1);
    B.AppendWideZ(ALangCP);
    B.Pad4();
    for I := 0 to AKVCount - 1 do
    begin
      Child := BuildVersionStringBlock(AKVs[I].Key, AKVs[I].Val);
      B.AppendBytes(Child);
      if I < AKVCount - 1 then B.Pad4();
    end;
    B.PatchU16(0, B.Len());
    Result := B.AsString();
  finally
    B.Free();
  end;
end;

function BuildStringFileInfoBlock(const ALangCP: string;
  const AKVs: array of TStrKV; AKVCount: Int): string;
var
  B: TByteBuf;
  Child: string;
begin
  B := TByteBuf.Create();
  try
    B.PushU16(0);
    B.PushU16(0);
    B.PushU16(1);
    B.AppendWideZ('StringFileInfo');
    B.Pad4();
    Child := BuildStringTableBlock(ALangCP, AKVs, AKVCount);
    B.AppendBytes(Child);
    B.PatchU16(0, B.Len());
    Result := B.AsString();
  finally
    B.Free();
  end;
end;

function BuildVarFileInfoBlock(ALangId, ACodePage: Int): string;
var
  VB, PB: TByteBuf;
begin
  VB := TByteBuf.Create();
  PB := TByteBuf.Create();
  try
    VB.PushU16(0);
    VB.PushU16(4); { 4 bytes for DWORD Translation }
    VB.PushU16(0);
    VB.AppendWideZ('Translation');
    VB.Pad4();
    VB.PushU16(ALangId);
    VB.PushU16(ACodePage);
    VB.PatchU16(0, VB.Len());

    PB.PushU16(0);
    PB.PushU16(0);
    PB.PushU16(1);
    PB.AppendWideZ('VarFileInfo');
    PB.Pad4();
    PB.AppendBytes(VB.AsString());
    PB.PatchU16(0, PB.Len());
    Result := PB.AsString();
  finally
    PB.Free();
    VB.Free();
  end;
end;

function BuildVersionInfoPayload(FV1, FV2, FV3, FV4, PV1, PV2, PV3, PV4: Int;
  const ALangCP: string; const AKVs: array of TStrKV; AKVCount: Int;
  ATransLang, ATransCP: Int): string;
var
  B: TByteBuf;
  Sfi, Vfi: string;
begin
  B := TByteBuf.Create();
  try
    B.PushU16(0);  { wLength }
    B.PushU16(52); { wValueLength = SizeOf(VS_FIXEDFILEINFO) }
    B.PushU16(0);  { wType = binary }
    B.AppendWideZ('VS_VERSION_INFO');
    B.Pad4();
    { VS_FIXEDFILEINFO (52 bytes) }
    B.PushU32(Int64($FEEF04BD));
    B.PushU32($00010000);
    B.PushU32((Int64(FV1) shl 16) or Int64(FV2));
    B.PushU32((Int64(FV3) shl 16) or Int64(FV4));
    B.PushU32((Int64(PV1) shl 16) or Int64(PV2));
    B.PushU32((Int64(PV3) shl 16) or Int64(PV4));
    B.PushU32($3F);    { dwFileFlagsMask }
    B.PushU32(0);      { dwFileFlags }
    B.PushU32($40004); { dwFileOS = VOS_NT_WINDOWS32 }
    B.PushU32(1);      { dwFileType = VFT_APP }
    B.PushU32(0);      { dwFileSubtype }
    B.PushU32(0);
    B.PushU32(0);
    B.Pad4();

    if AKVCount > 0 then
    begin
      Sfi := BuildStringFileInfoBlock(ALangCP, AKVs, AKVCount);
      B.AppendBytes(Sfi);
      B.Pad4();
    end;
    Vfi := BuildVarFileInfoBlock(ATransLang, ATransCP);
    B.AppendBytes(Vfi);
    B.PatchU16(0, B.Len());
    Result := B.AsString();
  finally
    B.Free();
  end;
end;

{ Tokenizer }
type
  TTokList = array of string;
  TDefEntry = record
    Name: string;
    Val: string;
  end;

var
  GDefines: array of TDefEntry;

procedure SetDefine(const AName, AVal: string);
var
  I, N: Int;
begin
  for I := 0 to Length(GDefines) - 1 do
    if GDefines[I].Name = AName then begin GDefines[I].Val := AVal; Exit; end;
  N := Length(GDefines);
  SetLength(GDefines, N + 1);
  GDefines[N].Name := AName;
  GDefines[N].Val := AVal;
end;

function LookupDefine(const AName: string): string;
var
  I: Int;
begin
  for I := 0 to Length(GDefines) - 1 do
    if GDefines[I].Name = AName then Exit(GDefines[I].Val);
  Result := AName;
end;

function ParseIntTok(const ATok: string; ADefault: Int = 0): Int;
var
  S, Res: string;
  I, N: Int;
begin
  S := LookupDefine(Trim(ATok));
  if S = '' then Exit(ADefault);
  { Remove trailing L/l }
  N := Length(S);
  if (N > 1) and ((S[N - 1] = Ord('L')) or (S[N - 1] = Ord('l'))) then
    S := Copy(S, 0, N - 1);
  if (Length(S) > 2) and (S[0] = Ord('0')) and ((S[1] = Ord('x')) or (S[1] = Ord('X'))) then
  begin
    Res := '$' + Copy(S, 2, Length(S) - 2);
    S := Res;
  end;
  I := StrToIntDef(S, ADefault);
  Result := I;
end;

function TokenizeRc(const ASrc: string): TTokList;
var
  Tokens: TTokList;
  I, N: Int;
  Ch, NextCh: Byte;
  Tok, DName, DVal, Line: string;
  Lines: TStringList;
  LIdx, SP, CPos: Int;
  CleanSrc: string;

  procedure PushTok(const S: string);
  var
    K: Int;
  begin
    if S = '' then Exit;
    K := Length(Tokens);
    SetLength(Tokens, K + 1);
    Tokens[K] := S;
  end;

begin
  SetLength(Tokens, 0);
  SetLength(GDefines, 0);

  { Line pass for #define / #include ignore / // comments }
  Lines := TStringList.Create();
  try
    if (Length(ASrc) >= 3) and (ASrc[0] = $EF) and (ASrc[1] = $BB) and (ASrc[2] = $BF) then
      Lines.Text := Copy(ASrc, 3, Length(ASrc) - 3)
    else
      Lines.Text := ASrc;
    CleanSrc := '';
    for LIdx := 0 to Lines.Count - 1 do
    begin
      Line := Trim(Lines.Strings[LIdx]);
      if Line = '' then Continue;
      if Pos('#define ', Line) = 0 then
      begin
        Line := Trim(Copy(Line, 8, Length(Line) - 8));
        SP := Pos(' ', Line);
        if SP > 0 then
        begin
          DName := Trim(Copy(Line, 0, SP));
          DVal := Trim(Copy(Line, SP + 1, Length(Line) - (SP + 1)));
          CPos := Pos('//', DVal);
          if CPos >= 0 then DVal := Trim(Copy(DVal, 0, CPos));
          SetDefine(DName, DVal);
        end;
        Continue;
      end
      else if (Length(Line) > 0) and (Line[0] = Ord('#')) then
        Continue;
      CleanSrc := CleanSrc + Lines.Strings[LIdx] + #10;
    end;
  finally
    Lines.Free();
  end;

  I := 0;
  N := Length(CleanSrc);
  while I < N do
  begin
    Ch := CleanSrc[I];
    if I + 1 < N then NextCh := CleanSrc[I + 1] else NextCh := 0;
    if (Ch = Ord('/')) and (NextCh = Ord('/')) then
    begin
      while (I < N) and (CleanSrc[I] <> 10) do Inc(I);
    end
    else if (Ch = Ord('/')) and (NextCh = Ord('*')) then
    begin
      Inc(I, 2);
      while (I + 1 < N) and not ((CleanSrc[I] = Ord('*')) and (CleanSrc[I + 1] = Ord('/'))) do Inc(I);
      Inc(I, 2);
    end
    else if (Ch = 32) or (Ch = 9) or (Ch = 13) or (Ch = 10) then
      Inc(I)
    else if Ch = Ord('"') then
    begin
      Inc(I);
      Tok := '"';
      while I < N do
      begin
        if (CleanSrc[I] = Ord('\')) and (I + 1 < N) then
        begin
          if CleanSrc[I + 1] = Ord('n') then Tok := Tok + #10
          else if CleanSrc[I + 1] = Ord('r') then Tok := Tok + #13
          else if CleanSrc[I + 1] = Ord('t') then Tok := Tok + #9
          else Tok := Tok + Chr(CleanSrc[I + 1]);
          Inc(I, 2);
        end
        else if CleanSrc[I] = Ord('"') then
        begin
          Inc(I);
          Break;
        end
        else
        begin
          Tok := Tok + Chr(CleanSrc[I]);
          Inc(I);
        end;
      end;
      Tok := Tok + '"';
      PushTok(Tok);
    end
    else if (Ch = Ord(',')) or (Ch = Ord('{')) or (Ch = Ord('}')) or (Ch = Ord('|')) then
    begin
      PushTok(Chr(Ch));
      Inc(I);
    end
    else
    begin
      Tok := '';
      while (I < N) and not ((CleanSrc[I] = 32) or (CleanSrc[I] = 9) or
            (CleanSrc[I] = 13) or (CleanSrc[I] = 10) or (CleanSrc[I] = Ord(',')) or
            (CleanSrc[I] = Ord('{')) or (CleanSrc[I] = Ord('}')) or (CleanSrc[I] = Ord('|')) or
            (CleanSrc[I] = Ord('"'))) do
      begin
        Tok := Tok + Chr(CleanSrc[I]);
        Inc(I);
      end;
      PushTok(Tok);
    end;
  end;
  Result := Tokens;
end;

function IsQuoted(const T: string): Boolean;
begin
  Result := (Length(T) >= 2) and (T[0] = Ord('"')) and (T[Length(T) - 1] = Ord('"'));
end;

function Unquote(const T: string): string;
begin
  if IsQuoted(T) then Result := Copy(T, 1, Length(T) - 2)
  else Result := T;
end;

function ResolveAsset(const ABaseDir, ARelPath: string): string;
begin
  if (Length(ARelPath) >= 2) and (ARelPath[1] = Ord(':')) then Exit(ARelPath);
  if (Length(ARelPath) >= 1) and ((ARelPath[0] = Ord('\')) or (ARelPath[0] = Ord('/'))) then Exit(ARelPath);
  if ABaseDir <> '' then
    Result := ExpandFileName(IncludeTrailingPathDelimiter(ABaseDir) + ARelPath)
  else
    Result := ARelPath;
end;

procedure CompileRc(const AInPath, AOutPath: string; AIconBase: Int = 1);
var
  Src, BaseDir, Kind, FileArg, IcoData, BmpData, ManData, RawData: string;
  Tokens: TTokList;
  Idx, TokN, ResId, NextIconId, I, IconCnt, Depth: Int;
  OutBuf, GrpBuf: TByteBuf;
  EntryOff: Int;
  ImgOff, ImgSz: Int64;
  { VERSIONINFO state }
  FV1, FV2, FV3, FV4, PV1, PV2, PV3, PV4: Int;
  KVs: array of TStrKV;
  KVCount, TransLang, TransCP: Int;
  LangCP, BlkName, VKey, VVal: string;
  { STRINGTABLE state }
  StrItems: array of TStrEntry;
  StrCount, SId, MinB, MaxB, BIdx, SSlot: Int;
  SBlkBuf: TByteBuf;
  SFound: string;
  K, CntOff, WStart: Int;

  function TokAt(AOfs: Int): string;
  begin
    if AOfs < TokN then Result := Tokens[AOfs] else Result := '';
  end;

  procedure Parse4Nums(var A1, A2, A3, A4: Int);
  begin
    A1 := ParseIntTok(TokAt(Idx), 0); Inc(Idx);
    if TokAt(Idx) = ',' then Inc(Idx);
    A2 := ParseIntTok(TokAt(Idx), 0); Inc(Idx);
    if TokAt(Idx) = ',' then Inc(Idx);
    A3 := ParseIntTok(TokAt(Idx), 0); Inc(Idx);
    if TokAt(Idx) = ',' then Inc(Idx);
    A4 := ParseIntTok(TokAt(Idx), 0); Inc(Idx);
  end;

begin
  Src := ReadFileBytes(AInPath);
  BaseDir := ExtractFilePath(ExpandFileName(AInPath));
  Tokens := TokenizeRc(Src);
  TokN := Length(Tokens);

  OutBuf := TByteBuf.Create();
  try
    { 32-byte Win32 .res header }
    OutBuf.PushU32(0); OutBuf.PushU32(32);
    OutBuf.PushU16($FFFF); OutBuf.PushU16(0);
    OutBuf.PushU16($FFFF); OutBuf.PushU16(0);
    OutBuf.PushU32(0); OutBuf.PushU16(0); OutBuf.PushU16(0);
    OutBuf.PushU32(0); OutBuf.PushU32(0);

    if AIconBase < 1 then NextIconId := 1 else NextIconId := AIconBase;
    SetLength(StrItems, 0);
    StrCount := 0;

    Idx := 0;
    while Idx < TokN do
    begin
      if UpperCase(TokAt(Idx)) = 'STRINGTABLE' then
      begin
        Inc(Idx);
        while (Idx < TokN) and (UpperCase(TokAt(Idx)) <> 'BEGIN') and (TokAt(Idx) <> '{') do
          Inc(Idx);
        Inc(Idx);
        while (Idx < TokN) and (UpperCase(TokAt(Idx)) <> 'END') and (TokAt(Idx) <> '}') do
        begin
          SId := ParseIntTok(TokAt(Idx), -1); Inc(Idx);
          if TokAt(Idx) = ',' then Inc(Idx);
          VVal := Unquote(TokAt(Idx)); Inc(Idx);
          if SId >= 0 then
          begin
            SetLength(StrItems, StrCount + 1);
            StrItems[StrCount].Id := SId;
            StrItems[StrCount].Text := VVal;
            Inc(StrCount);
          end;
        end;
        if Idx < TokN then Inc(Idx);
        Continue;
      end;

      ResId := ParseIntTok(TokAt(Idx), 1);
      Inc(Idx);
      if Idx >= TokN then Break;
      Kind := UpperCase(TokAt(Idx));
      Inc(Idx);

      if Kind = 'ICON' then
      begin
        FileArg := ResolveAsset(BaseDir, Unquote(TokAt(Idx))); Inc(Idx);
        IcoData := ReadFileBytes(FileArg);
        if (Length(IcoData) < 22) or (ReadU16(IcoData, 0) <> 0) or (ReadU16(IcoData, 2) <> 1) then
        begin
          WriteLn(StdErr, 'rcc error: invalid .ico file ', FileArg);
          Halt(1);
        end;
        IconCnt := ReadU16(IcoData, 4);
        GrpBuf := TByteBuf.Create();
        try
          GrpBuf.PushU16(0); GrpBuf.PushU16(1); GrpBuf.PushU16(IconCnt);
          for I := 0 to IconCnt - 1 do
          begin
            EntryOff := 6 + I * 16;
            ImgSz := ReadU32(IcoData, EntryOff + 8);
            ImgOff := ReadU32(IcoData, EntryOff + 12);
            WriteResRecord(OutBuf, 3, NextIconId, $0409, Copy(IcoData, Int(ImgOff), Int(ImgSz)));
            GrpBuf.AppendBytes(Copy(IcoData, EntryOff, 12));
            GrpBuf.PushU16(NextIconId);
            Inc(NextIconId);
          end;
          WriteResRecord(OutBuf, 14, ResId, $0409, GrpBuf.AsString());
        finally
          GrpBuf.Free();
        end;
      end
      else if (Kind = 'MANIFEST') or (Kind = '24') then
      begin
        FileArg := ResolveAsset(BaseDir, Unquote(TokAt(Idx))); Inc(Idx);
        ManData := ReadFileBytes(FileArg);
        WriteResRecord(OutBuf, 24, ResId, $0409, ManData);
      end
      else if (Kind = 'RCDATA') or (Kind = '10') then
      begin
        FileArg := ResolveAsset(BaseDir, Unquote(TokAt(Idx))); Inc(Idx);
        RawData := ReadFileBytes(FileArg);
        WriteResRecord(OutBuf, 10, ResId, $0409, RawData);
      end
      else if (Kind = 'BITMAP') or (Kind = '2') then
      begin
        FileArg := ResolveAsset(BaseDir, Unquote(TokAt(Idx))); Inc(Idx);
        BmpData := ReadFileBytes(FileArg);
        if (Length(BmpData) > 14) and (BmpData[0] = Ord('B')) and (BmpData[1] = Ord('M')) then
          BmpData := Copy(BmpData, 14, Length(BmpData) - 14);
        WriteResRecord(OutBuf, 2, ResId, $0409, BmpData);
      end
      else if Kind = 'VERSIONINFO' then
      begin
        FV1 := 1; FV2 := 0; FV3 := 0; FV4 := 0;
        PV1 := 1; PV2 := 0; PV3 := 0; PV4 := 0;
        SetLength(KVs, 0); KVCount := 0;
        LangCP := '040904B0'; TransLang := $0409; TransCP := 1200;

        while (Idx < TokN) and (UpperCase(TokAt(Idx)) <> 'BEGIN') and (TokAt(Idx) <> '{') do
        begin
          if UpperCase(TokAt(Idx)) = 'FILEVERSION' then
          begin
            Inc(Idx);
            Parse4Nums(FV1, FV2, FV3, FV4);
          end
          else if UpperCase(TokAt(Idx)) = 'PRODUCTVERSION' then
          begin
            Inc(Idx);
            Parse4Nums(PV1, PV2, PV3, PV4);
          end
          else
            Inc(Idx);
        end;
        Inc(Idx); { skip outer BEGIN/{ }
        Depth := 1;
        while (Idx < TokN) and (Depth > 0) do
        begin
          if (UpperCase(TokAt(Idx)) = 'BEGIN') or (TokAt(Idx) = '{') then
          begin
            Inc(Depth);
            Inc(Idx);
          end
          else if (UpperCase(TokAt(Idx)) = 'END') or (TokAt(Idx) = '}') then
          begin
            Dec(Depth);
            Inc(Idx);
          end
          else if UpperCase(TokAt(Idx)) = 'BLOCK' then
          begin
            Inc(Idx);
            BlkName := Unquote(TokAt(Idx)); Inc(Idx);
            if (UpperCase(BlkName) <> 'STRINGFILEINFO') and
               (UpperCase(BlkName) <> 'VARFILEINFO') and
               (Length(BlkName) = 8) then
              LangCP := BlkName;
          end
          else if UpperCase(TokAt(Idx)) = 'VALUE' then
          begin
            Inc(Idx);
            VKey := Unquote(TokAt(Idx)); Inc(Idx);
            if TokAt(Idx) = ',' then Inc(Idx);
            if UpperCase(VKey) = 'TRANSLATION' then
            begin
              TransLang := ParseIntTok(TokAt(Idx), $0409); Inc(Idx);
              if TokAt(Idx) = ',' then Inc(Idx);
              TransCP := ParseIntTok(TokAt(Idx), 1200); Inc(Idx);
            end
            else
            begin
              VVal := Unquote(TokAt(Idx)); Inc(Idx);
              SetLength(KVs, KVCount + 1);
              KVs[KVCount].Key := VKey;
              KVs[KVCount].Val := VVal;
              Inc(KVCount);
            end;
          end
          else
            Inc(Idx);
        end;
        WriteResRecord(OutBuf, 16, ResId, $0409,
          BuildVersionInfoPayload(FV1, FV2, FV3, FV4, PV1, PV2, PV3, PV4,
            LangCP, KVs, KVCount, TransLang, TransCP));
      end;
    end;

    { Emit RT_STRING (6) blocks if any STRINGTABLE entries present }
    if StrCount > 0 then
    begin
      MinB := (StrItems[0].Id div 16) + 1;
      MaxB := MinB;
      for I := 1 to StrCount - 1 do
      begin
        BIdx := (StrItems[I].Id div 16) + 1;
        if BIdx < MinB then MinB := BIdx;
        if BIdx > MaxB then MaxB := BIdx;
      end;
      for BIdx := MinB to MaxB do
      begin
        SBlkBuf := TByteBuf.Create();
        try
          K := 0;
          for SSlot := 0 to 15 do
          begin
            SFound := '';
            for I := 0 to StrCount - 1 do
              if (StrItems[I].Id = (BIdx - 1) * 16 + SSlot) then
                SFound := StrItems[I].Text;
            if SFound <> '' then
            begin
              Inc(K);
              CntOff := SBlkBuf.Len();
              SBlkBuf.PushU16(0);
              WStart := SBlkBuf.Len();
              SBlkBuf.AppendWideZ(SFound);
              SBlkBuf.FData := Copy(SBlkBuf.FData, 0, Length(SBlkBuf.FData) - 2);
              SBlkBuf.PatchU16(CntOff, (SBlkBuf.Len() - WStart) div 2);
            end
            else
              SBlkBuf.PushU16(0);
          end;
          if K > 0 then
            WriteResRecord(OutBuf, 6, BIdx, $0409, SBlkBuf.AsString());
        finally
          SBlkBuf.Free();
        end;
      end;
    end;

    WriteFileBytes(AOutPath, OutBuf.AsString());
  finally
    OutBuf.Free();
  end;
end;

var
  InFile, OutFile: string;
  I, IconBase: Int;
begin
  SetConsoleOutputCP(65001);
  InFile := '';
  OutFile := '';
  IconBase := 1;
  I := 1;
  while I <= ParamCount() do
  begin
    if (ParamStr(I) = '--version') or (ParamStr(I) = '-v') then
    begin
      WriteLn('rcc 1.2.0 - Win32 Resource Compiler (Clean-Room Object Pascal)');
      WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
      Halt(0);
    end
    else if (ParamStr(I) = '--help') or (ParamStr(I) = '-h') then
    begin
      WriteLn('rcc 1.2.0 - Win32 Resource Compiler');
      WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
      WriteLn('Usage: rcc [--icon-base N] <input.rc> [output.res]');
      Halt(0);
    end
    else if (ParamStr(I) = '--icon-base') and (I < ParamCount()) then
    begin
      Inc(I);
      IconBase := StrToIntDef(ParamStr(I), 1);
    end
    else if (ParamStr(I) = '-o') and (I < ParamCount()) then
    begin
      Inc(I);
      OutFile := ParamStr(I);
    end
    else if InFile = '' then
      InFile := ParamStr(I)
    else if OutFile = '' then
      OutFile := ParamStr(I);
    Inc(I);
  end;

  if InFile = '' then
  begin
    WriteLn(StdErr, 'rcc error: input .rc file required');
    Halt(1);
  end;
  if not FileExists(InFile) then
  begin
    WriteLn(StdErr, 'rcc error: file not found: ', InFile);
    Halt(1);
  end;
  if OutFile = '' then
    OutFile := ChangeFileExt(InFile, '.res');

  CompileRc(InFile, OutFile, IconBase);
end.
