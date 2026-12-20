{
  Example 42: CSV — RFC 4180 parse & write
  Demonstrates:
  - Data.Csv (ParseCsv, FormatCsv, ParseCsvFile, WriteCsvFile)
  - Quoted fields with embedded commas/newlines, doubled "" quotes
  - Custom delimiter
  - Round-trip: parse -> format -> re-parse
  - --test self-test mode
}
program DataCsvDemo;

uses
  SysUtils,
  Classes,
  Data.Csv,
  Win32.Paths;

type
  TCsvRow = array of string;
  TCsvTable = array of TCsvRow;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

function RowCount(const ATable: TCsvTable): Int;
begin
  Result := Length(ATable);
end;

function ColCount(const ARow: TCsvRow): Int;
begin
  Result := Length(ARow);
end;

procedure RunSelfTest;
var
  Src: string;
  Table: TCsvTable;
  OutCsv: string;
  Reparsed: TCsvTable;
  TmpPath: string;
begin
  // ---- 1. Parse CSV with quoted fields ----------------------------------
  Src := 'name,role,note'#13#10 +
         'Alice,Developer,"Works on Pascal compiler"'#13#10 +
         'Bob,"Designer, UI","Likes ""quotes"" in text"'#13#10 +
         'Charlie,Ops,"Line1'#13#10'Line2"';

  Table := ParseCsv(Src);
  try
    AssertTrue(RowCount(Table) = 4, 'header + 3 rows');
    AssertTrue(ColCount(Table[0]) = 3, '3 columns in header');
    AssertTrue(Table[0][0] = 'name', 'col 0 header');
    AssertTrue(Table[0][1] = 'role', 'col 1 header');
    AssertTrue(Table[0][2] = 'note', 'col 2 header');

    AssertTrue(Table[1][0] = 'Alice', 'row1 name');
    AssertTrue(Table[1][1] = 'Developer', 'row1 role');
    AssertTrue(Table[1][2] = 'Works on Pascal compiler', 'row1 note');

    AssertTrue(Table[2][0] = 'Bob', 'row2 name');
    AssertTrue(Table[2][1] = 'Designer, UI', 'row2 role has comma');
    AssertTrue(Table[2][2] = 'Likes "quotes" in text', 'row2 note doubled quotes');

    AssertTrue(Table[3][0] = 'Charlie', 'row3 name');
    AssertTrue(Table[3][1] = 'Ops', 'row3 role');
    AssertTrue(Table[3][2] = 'Line1'#13#10'Line2', 'row3 note embedded newline');
  finally
    SetLength(Table, 0);
  end;

  // ---- 2. Format CSV back ------------------------------------------------
  SetLength(Table, 3);
  SetLength(Table[0], 3);
  Table[0][0] := 'name'; Table[0][1] := 'role'; Table[0][2] := 'note';
  SetLength(Table[1], 3);
  Table[1][0] := 'Alice'; Table[1][1] := 'Developer'; Table[1][2] := 'Works on Pascal';
  SetLength(Table[2], 3);
  Table[2][0] := 'Bob'; Table[2][1] := 'Designer, UI'; Table[2][2] := 'Likes "quotes"';

  OutCsv := FormatCsv(Table);
  AssertTrue(Pos('name,role,note', OutCsv) >= 0, 'header formatted');
  AssertTrue(Pos('"Designer, UI"', OutCsv) >= 0, 'comma field quoted');
  AssertTrue(Pos('"Likes ""quotes"""', OutCsv) >= 0, 'doubled quotes formatted');

  // ---- 3. Round-trip: format then re-parse ------------------------------
  Reparsed := ParseCsv(OutCsv);
  try
    AssertTrue(RowCount(Reparsed) = 3, 'round-trip row count');
    AssertTrue(Reparsed[1][1] = 'Developer', 'round-trip value');
    AssertTrue(Reparsed[2][2] = 'Likes "quotes"', 'round-trip quotes');
  finally
    SetLength(Reparsed, 0);
  end;

  // ---- 4. Custom delimiter (semicolon) ----------------------------------
  SetLength(Table, 0);
  SetLength(Table, 2);
  SetLength(Table[0], 2);
  Table[0][0] := 'key'; Table[0][1] := 'value';
  SetLength(Table[1], 2);
  Table[1][0] := 'a'; Table[1][1] := '1';
  OutCsv := FormatCsv(Table, ';');
  AssertTrue(Pos('key;value', OutCsv) >= 0, 'semicolon delimiter');
  AssertTrue(Pos('a;1', OutCsv) >= 0, 'semicolon row');

  // ---- 5. File round-trip -----------------------------------------------
  TmpPath := CreateTempFilePath('ex42_', '.csv');
  WriteCsvFile(TmpPath, Table);
  Reparsed := ParseCsvFile(TmpPath);
  try
    AssertTrue(RowCount(Reparsed) = 2, 'file round-trip rows');
    AssertTrue(Reparsed[1][0] = 'a', 'file round-trip value');
  finally
    SetLength(Reparsed, 0);
    if FileExists(TmpPath) then
      DeleteFile(TmpPath);
  end;

  SetLength(Table, 0);
  WriteLn('[PASS] 42_data_csv OK');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: data_csv.exe --test');
end.
