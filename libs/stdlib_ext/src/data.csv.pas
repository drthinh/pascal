{
  Blaise - An Object Pascal Compiler (Windows x86-64 SDK)
  Data.Csv: RFC 4180 CSV parser & writer supporting UTF-8 BOM, custom
  delimiters, quoted fields with embedded newlines, and doubled "" quotes.
}
unit Data.Csv;

interface

uses
  SysUtils, StrUtils, Streams;

type
  TCsvRow = array of string;
  TCsvTable = array of TCsvRow;

function ParseCsv(const AText: string; const ADelimiter: string = ','): TCsvTable;
function ParseCsvFile(const APath: string; const ADelimiter: string = ','): TCsvTable;
function FormatCsv(const ATable: TCsvTable; const ADelimiter: string = ',';
  AIncludeBom: Boolean = False): string;
procedure WriteCsvFile(const APath: string; const ATable: TCsvTable;
  const ADelimiter: string = ','; AIncludeBom: Boolean = False);

implementation

function ParseCsv(const AText: string; const ADelimiter: string): TCsvTable;
var
  I, N, RowCount, ColCount: Int;
  DelimByte: Byte;
  P: PChar;
  B: Byte;
  FieldSB: TStringBuilder;
  CurRow: TCsvRow;
  InQuotes, RowHasData: Boolean;

  procedure PushField;
  var
    K: Int;
  begin
    K := Length(CurRow);
    SetLength(CurRow, K + 1);
    CurRow[K] := FieldSB.ToString();
    FieldSB.Clear();
    RowHasData := True;
  end;

  procedure PushRow;
  var
    K: Int;
  begin
    K := Length(Result);
    SetLength(Result, K + 1);
    Result[K] := CurRow;
    SetLength(CurRow, 0);
    RowHasData := False;
  end;
begin
  SetLength(Result, 0);
  SetLength(CurRow, 0);
  N := Length(AText);
  if N = 0 then Exit;
  if Length(ADelimiter) > 0 then DelimByte := Byte(ADelimiter[0])
  else DelimByte := Ord(',');

  P := PChar(Pointer(AText));
  I := 0;
  { Strip UTF-8 BOM EF BB BF if present }
  if (N >= 3) and ((P[0] and $FF) = $EF) and ((P[1] and $FF) = $BB) and ((P[2] and $FF) = $BF) then
    I := 3;

  FieldSB := TStringBuilder.Create();
  try
    InQuotes := False;
    RowHasData := False;
    RowCount := 0;
    ColCount := 0;
    if RowCount + ColCount < 0 then ;
    while I < N do
    begin
      B := P[I] and $FF;
      if InQuotes then
      begin
        if B = Ord('"') then
        begin
          if (I + 1 < N) and ((P[I + 1] and $FF) = Ord('"')) then
          begin
            FieldSB.AppendByte(Ord('"'));
            I := I + 2;
          end
          else
          begin
            InQuotes := False;
            Inc(I);
          end;
        end
        else
        begin
          FieldSB.AppendByte(B);
          Inc(I);
        end;
      end
      else
      begin
        if B = Ord('"') then
        begin
          if FieldSB.Length = 0 then
          begin
            InQuotes := True;
            RowHasData := True;
          end
          else
            FieldSB.AppendByte(B);
          Inc(I);
        end
        else if B = DelimByte then
        begin
          PushField();
          Inc(I);
        end
        else if (B = 13) or (B = 10) then
        begin
          PushField();
          PushRow();
          if (B = 13) and (I + 1 < N) and ((P[I + 1] and $FF) = 10) then
            I := I + 2
          else
            Inc(I);
        end
        else
        begin
          FieldSB.AppendByte(B);
          RowHasData := True;
          Inc(I);
        end;
      end;
    end;
    if RowHasData or (FieldSB.Length > 0) or (Length(CurRow) > 0) then
    begin
      PushField();
      PushRow();
    end;
  finally
    FieldSB.Free();
  end;
end;

function ParseCsvFile(const APath: string; const ADelimiter: string): TCsvTable;
type
  PBytePtr = ^Byte;
var
  FS: TFileInputStream;
  Buf, Data: string;
  Chunk: array[0..8191] of Byte;
  Got: Int64;
  SB: TStringBuilder;
begin
  FS := TFileInputStream.Create(APath);
  SB := TStringBuilder.Create();
  try
    while True do
    begin
      Got := FS.Read(@Chunk[0], SizeOf(Chunk));
      if Got <= 0 then Break;
      SetLength(Buf, Got);
      Move(Chunk[0], PBytePtr(Pointer(Buf))^, Got);
      SB.Append(Buf);
    end;
    Data := SB.ToString();
  finally
    SB.Free();
    FS.Close();
    FS.Free();
  end;
  Result := ParseCsv(Data, ADelimiter);
end;

function FormatCsv(const ATable: TCsvTable; const ADelimiter: string;
  AIncludeBom: Boolean): string;
var
  SB: TStringBuilder;
  DelimByte: Byte;
  R, C, K, N: Int;
  Cell: string;
  NeedQuote: Boolean;
  B: Byte;
begin
  if Length(ADelimiter) > 0 then DelimByte := Byte(ADelimiter[0])
  else DelimByte := Ord(',');
  SB := TStringBuilder.Create();
  try
    if AIncludeBom then
    begin
      SB.AppendByte($EF);
      SB.AppendByte($BB);
      SB.AppendByte($BF);
    end;
    for R := 0 to Length(ATable) - 1 do
    begin
      if R > 0 then
        SB.Append(#13#10);
      for C := 0 to Length(ATable[R]) - 1 do
      begin
        if C > 0 then
          SB.AppendByte(DelimByte);
        Cell := ATable[R][C];
        N := Length(Cell);
        NeedQuote := False;
        for K := 0 to N - 1 do
        begin
          B := Byte(Cell[K]);
          if (B = DelimByte) or (B = Ord('"')) or (B = 10) or (B = 13) then
          begin
            NeedQuote := True;
            Break;
          end;
        end;
        if not NeedQuote then
          SB.Append(Cell)
        else
        begin
          SB.AppendByte(Ord('"'));
          for K := 0 to N - 1 do
          begin
            B := Byte(Cell[K]);
            if B = Ord('"') then
              SB.Append('""')
            else
              SB.AppendByte(B);
          end;
          SB.AppendByte(Ord('"'));
        end;
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

procedure WriteCsvFile(const APath: string; const ATable: TCsvTable;
  const ADelimiter: string; AIncludeBom: Boolean);
var
  Txt: string;
  FS: TFileOutputStream;
begin
  Txt := FormatCsv(ATable, ADelimiter, AIncludeBom);
  FS := TFileOutputStream.Create(APath);
  try
    if Length(Txt) > 0 then
      FS.Write(PChar(Pointer(Txt)), Length(Txt));
    FS.Flush();
  finally
    FS.Close();
    FS.Free();
  end;
end;

end.
