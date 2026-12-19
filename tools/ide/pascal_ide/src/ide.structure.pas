{
  Delphi-Style Structure Pane Parser for Pascal (.pas/.pp/.dpr) & Forms (.frm)
  Zero regex dependencies: single-pass lexical scanner safe under ARC.
}
unit ide.structure;

interface

uses
  SysUtils,
  ide.proc;

type
  TStructEntry = record
    Category: string;
    Title: string;
    Line1: Int32;
    Depth: Int32;
  end;
  TStructList = array of TStructEntry;

procedure ParsePasStructure(const ASrc: string; out AEntries: TStructList);
procedure ParseFrmStructure(const ASrc: string; out AEntries: TStructList);

implementation

procedure AddStructEntry(var AEntries: TStructList;
  const ACat, ATitle: string; ALine1, ADepth: Int32);
var
  N: Int32;
begin
  N := Int32(Length(AEntries));
  SetLength(AEntries, N + 1);
  AEntries[N].Category := ACat;
  AEntries[N].Title := ATitle;
  AEntries[N].Line1 := ALine1;
  AEntries[N].Depth := ADepth;
end;

function StartsKw(const ALowLine, AKw: string): Boolean;
var
  KLen, LLen: Int;
  NextCh: UInt8;
begin
  KLen := Length(AKw);
  LLen := Length(ALowLine);
  if LLen < KLen then Exit(False);
  if Copy(ALowLine, 0, KLen) <> AKw then Exit(False);
  if LLen = KLen then Exit(True);
  NextCh := UInt8(ALowLine[KLen]);
  Result := (NextCh <= 32) or (NextCh = Ord('(')) or (NextCh = Ord(';')) or (NextCh = Ord('<'));
end;

function StripPascalLineComments(const ALine: string;
  var AInBrace, AInParenStar: Boolean): string;
var
  I, N: Int;
  InStr: Boolean;
  Ch, NextCh: UInt8;
begin
  Result := '';
  I := 0;
  N := Length(ALine);
  InStr := False;
  while I < N do
  begin
    Ch := UInt8(ALine[I]);
    if I + 1 < N then NextCh := UInt8(ALine[I + 1]) else NextCh := 0;

    if AInBrace then
    begin
      if Ch = Ord('}') then AInBrace := False;
      Inc(I);
      Continue;
    end;
    if AInParenStar then
    begin
      if (Ch = Ord('*')) and (NextCh = Ord(')')) then
      begin
        AInParenStar := False;
        Inc(I, 2);
      end
      else
        Inc(I);
      Continue;
    end;
    if InStr then
    begin
      Result := Result + Copy(ALine, I, 1);
      if Ch = Ord('''') then InStr := False;
      Inc(I);
      Continue;
    end;

    if Ch = Ord('''') then
    begin
      InStr := True;
      Result := Result + Copy(ALine, I, 1);
      Inc(I);
    end
    else if (Ch = Ord('/')) and (NextCh = Ord('/')) then
      Break
    else if Ch = Ord('{') then
    begin
      AInBrace := True;
      Inc(I);
    end
    else if (Ch = Ord('(')) and (NextCh = Ord('*')) then
    begin
      AInParenStar := True;
      Inc(I, 2);
    end
    else
    begin
      Result := Result + Copy(ALine, I, 1);
      Inc(I);
    end;
  end;
end;

procedure ParsePasStructure(const ASrc: string; out AEntries: TStructList);
var
  Lines: TStringArray;
  I, LineNum, ColPos, EqPos: Int;
  Clean, Trimmed, LowLine, Section, TypeName: string;
  InBrace, InParenStar, InUses, InTypeBlock: Boolean;
begin
  SetLength(AEntries, 0);
  if ASrc = '' then Exit;
  SplitLines(ASrc, Lines);
  InBrace := False;
  InParenStar := False;
  InUses := False;
  InTypeBlock := False;
  Section := '';

  for I := 0 to Length(Lines) - 1 do
  begin
    LineNum := I + 1;
    Clean := StripPascalLineComments(Lines[I], InBrace, InParenStar);
    Trimmed := Trim(Clean);
    if Trimmed = '' then Continue;
    LowLine := LowerAsciiStr(Trimmed);

    if StartsKw(LowLine, 'uses') then
    begin
      InTypeBlock := False;
      AddStructEntry(AEntries, 'Uses', 'uses', Int32(LineNum), 0);
      InUses := Pos(';', Trimmed) < 0;
      Continue;
    end;
    if InUses then
    begin
      if Pos(';', Trimmed) >= 0 then InUses := False;
      Continue;
    end;

    if (LowLine = 'interface') or (LowLine = 'implementation') or
       (LowLine = 'initialization') or (LowLine = 'finalization') then
    begin
      Section := LowLine;
      InTypeBlock := False;
      AddStructEntry(AEntries, 'Section', Trimmed, Int32(LineNum), 0);
      Continue;
    end;

    if StartsKw(LowLine, 'type') then
    begin
      InTypeBlock := True;
      AddStructEntry(AEntries, 'Types', 'type', Int32(LineNum), 0);
      Continue;
    end;
    if StartsKw(LowLine, 'const') or StartsKw(LowLine, 'var') or (LowLine = 'begin') then
    begin
      InTypeBlock := False;
      if LowLine <> 'begin' then
        AddStructEntry(AEntries, 'Decl', Trimmed, Int32(LineNum), 0);
      Continue;
    end;

    if StartsKw(LowLine, 'procedure') or StartsKw(LowLine, 'function') or
       StartsKw(LowLine, 'constructor') or StartsKw(LowLine, 'destructor') or
       StartsKw(LowLine, 'class procedure') or StartsKw(LowLine, 'class function') then
    begin
      if (not InTypeBlock) or (Section = 'implementation') or (Pos('.', Trimmed) >= 0) then
      begin
        ColPos := Pos(';', Trimmed);
        if ColPos >= 0 then
          AddStructEntry(AEntries, 'Routines', Trim(Copy(Trimmed, 0, ColPos)), Int32(LineNum), 1)
        else
          AddStructEntry(AEntries, 'Routines', Trimmed, Int32(LineNum), 1);
      end;
      Continue;
    end;

    if InTypeBlock then
    begin
      EqPos := Pos('=', Trimmed);
      if (EqPos > 0) and
         ((Pos('class', LowLine) >= 0) or (Pos('record', LowLine) >= 0) or
          (Pos('interface', LowLine) >= 0) or (Pos('(', LowLine) >= 0)) then
      begin
        TypeName := Trim(Copy(Trimmed, 0, EqPos));
        if (TypeName <> '') and (Pos(' ', TypeName) < 0) then
          AddStructEntry(AEntries, 'Types', TypeName, Int32(LineNum), 1);
      end;
    end;
  end;
end;

procedure ParseFrmStructure(const ASrc: string; out AEntries: TStructList);
var
  Lines: TStringArray;
  I, CurDepth, LineNum, ColPos: Int;
  Trimmed, LowLine, Header: string;
begin
  SetLength(AEntries, 0);
  if ASrc = '' then Exit;
  SplitLines(ASrc, Lines);
  CurDepth := 0;
  for I := 0 to Length(Lines) - 1 do
  begin
    LineNum := I + 1;
    Trimmed := Trim(Lines[I]);
    if Trimmed = '' then Continue;
    LowLine := LowerAsciiStr(Trimmed);
    if StartsKw(LowLine, 'object') or StartsKw(LowLine, 'inherited') then
    begin
      Header := Trim(Copy(Trimmed, 6, Length(Trimmed) - 6));
      if StartsKw(LowLine, 'inherited') then
        Header := Trim(Copy(Trimmed, 9, Length(Trimmed) - 9));
      ColPos := Pos(':', Header);
      if ColPos > 0 then
        AddStructEntry(AEntries, 'Components', Header, Int32(LineNum), Int32(CurDepth))
      else
        AddStructEntry(AEntries, 'Components', Header, Int32(LineNum), Int32(CurDepth));
      Inc(CurDepth);
    end
    else if (LowLine = 'end') or (LowLine = 'end;') then
    begin
      if CurDepth > 0 then Dec(CurDepth);
    end;
  end;
end;

end.
