{
  Blaise Windows x64 SDK - Data.Xlsx
  Clean-room OOXML (.xlsx) workbook writer & reader built on upstream
  Compression.Zip and Xml.Types / Xml.Reader (zero external DLLs).
}
unit Data.Xlsx;

interface

uses
  SysUtils, StrUtils, Classes, Generics.Collections;

type
  TXlsxCellKind = (xckEmpty, xckString, xckNumber);

  TXlsxCell = record
    Row: Int32;
    Col: Int32;
    Kind: TXlsxCellKind;
    TextVal: string;
    NumVal: Float64;
  end;

  TXlsxSheet = class
  private
    FName: string;
    FCells: array of TXlsxCell;
    FCount: Int32;
    FMaxRow: Int32;
    FMaxCol: Int32;
    function FindCellIndex(ARow, ACol: Int32): Int32;
    procedure EnsureSlot(ARow, ACol: Int32; out AIdx: Int32);
    function GetRowCount(): Int32;
    function GetColCount(): Int32;
  public
    constructor Create(const AName: string);
    destructor Destroy; override;
    procedure Clear;
    procedure SetCell(ARow, ACol: Int32; const AValue: string);
    procedure SetNumber(ARow, ACol: Int32; AValue: Float64);
    function GetCell(ARow, ACol: Int32): string;
    function GetNumber(ARow, ACol: Int32; ADefault: Float64 = 0.0): Float64;
    function CellCount(): Int32;
    function CellAt(AIndex: Int32): TXlsxCell;
    property Name: string read FName write FName;
    property RowCount: Int32 read GetRowCount;
    property ColCount: Int32 read GetColCount;
  end;

  TXlsxWorkbook = class
  private
    FSheets: TList<TXlsxSheet>;
    FLastError: string;
    function GetSheetCount(): Int32;
    function BuildContentTypesXml(): string;
    function BuildRootRelsXml(): string;
    function BuildWorkbookXml(): string;
    function BuildWorkbookRelsXml(): string;
    function BuildSheetXml(ASheet: TXlsxSheet): string;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Clear;
    function AddSheet(const AName: string): TXlsxSheet;
    function GetSheet(AIndex: Int32): TXlsxSheet;
    function FindSheet(const AName: string): TXlsxSheet;
    function SaveToFile(const AFileName: string): Boolean;
    function LoadFromFile(const AFileName: string): Boolean;
    property SheetCount: Int32 read GetSheetCount;
    property LastError: string read FLastError;
  end;

function XlsxColToLetters(ACol: Int32): string;
function XlsxLettersToCol(const ALetters: string): Int32;
function XlsxCellRef(ARow, ACol: Int32): string;

implementation

uses
  Compression.Zip, Xml.Types, Xml.Reader;

function XmlEsc(const AStr: string): string;
var
  SB: TStringBuilder;
  I, N: Int;
  B: UInt8;
begin
  N := Length(AStr);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
    begin
      B := UInt8(AStr[I]);
      case B of
        38: SB.Append('&amp;');
        60: SB.Append('&lt;');
        62: SB.Append('&gt;');
        34: SB.Append('&quot;');
        39: SB.Append('&apos;');
      else
        SB.AppendByte(B);
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function XlsxColToLetters(ACol: Int32): string;
var
  N, Rem: Int32;
  S: string;
begin
  if ACol < 0 then Exit('A');
  N := ACol + 1;
  S := '';
  while N > 0 do
  begin
    Rem := (N - 1) mod 26;
    S := Chr(65 + Rem) + S;
    N := (N - 1) div 26;
  end;
  Result := S;
end;

function XlsxLettersToCol(const ALetters: string): Int32;
var
  I: Int;
  B: UInt8;
  Val: Int32;
begin
  Val := 0;
  for I := 0 to Length(ALetters) - 1 do
  begin
    B := UInt8(ALetters[I]);
    if (B >= 97) and (B <= 122) then B := B - 32;
    if (B >= 65) and (B <= 90) then
      Val := Val * 26 + (Int32(B) - 64)
    else
      Break;
  end;
  if Val <= 0 then Result := 0
  else Result := Val - 1;
end;

function XlsxCellRef(ARow, ACol: Int32): string;
begin
  Result := XlsxColToLetters(ACol) + IntToStr(Int64(ARow + 1));
end;

procedure ParseCellRef(const ARef: string; out ARow, ACol: Int32);
var
  I, N, Split: Int;
  B: UInt8;
  RowStr: string;
begin
  N := Length(ARef);
  Split := 0;
  for I := 0 to N - 1 do
  begin
    B := UInt8(ARef[I]);
    if ((B >= 65) and (B <= 90)) or ((B >= 97) and (B <= 122)) then
      Inc(Split)
    else
      Break;
  end;
  ACol := XlsxLettersToCol(Copy(ARef, 0, Split));
  RowStr := Copy(ARef, Split, N - Split);
  ARow := Int32(StrToIntDef(RowStr, 1)) - 1;
  if ARow < 0 then ARow := 0;
end;

{ TXlsxSheet }

constructor TXlsxSheet.Create(const AName: string);
begin
  inherited Create();
  FName := AName;
  FCount := 0;
  FMaxRow := -1;
  FMaxCol := -1;
  SetLength(FCells, 0);
end;

destructor TXlsxSheet.Destroy;
begin
  SetLength(FCells, 0);
  inherited Destroy();
end;

procedure TXlsxSheet.Clear;
begin
  SetLength(FCells, 0);
  FCount := 0;
  FMaxRow := -1;
  FMaxCol := -1;
end;

function TXlsxSheet.GetRowCount(): Int32;
begin
  Result := FMaxRow + 1;
end;

function TXlsxSheet.GetColCount(): Int32;
begin
  Result := FMaxCol + 1;
end;

function TXlsxSheet.FindCellIndex(ARow, ACol: Int32): Int32;
var
  I: Int32;
begin
  for I := 0 to FCount - 1 do
    if (FCells[I].Row = ARow) and (FCells[I].Col = ACol) then
      Exit(I);
  Result := -1;
end;

procedure TXlsxSheet.EnsureSlot(ARow, ACol: Int32; out AIdx: Int32);
var
  NewCap: Int32;
begin
  AIdx := FindCellIndex(ARow, ACol);
  if AIdx >= 0 then Exit;
  if FCount >= Int32(Length(FCells)) then
  begin
    if Length(FCells) = 0 then NewCap := 16
    else NewCap := Int32(Length(FCells)) * 2;
    SetLength(FCells, NewCap);
  end;
  AIdx := FCount;
  Inc(FCount);
  FCells[AIdx].Row := ARow;
  FCells[AIdx].Col := ACol;
  FCells[AIdx].Kind := xckEmpty;
  FCells[AIdx].TextVal := '';
  FCells[AIdx].NumVal := 0.0;
  if ARow > FMaxRow then FMaxRow := ARow;
  if ACol > FMaxCol then FMaxCol := ACol;
end;

procedure TXlsxSheet.SetCell(ARow, ACol: Int32; const AValue: string);
var
  Idx: Int32;
begin
  if (ARow < 0) or (ACol < 0) then Exit;
  EnsureSlot(ARow, ACol, Idx);
  FCells[Idx].Kind := xckString;
  FCells[Idx].TextVal := AValue;
  FCells[Idx].NumVal := 0.0;
end;

procedure TXlsxSheet.SetNumber(ARow, ACol: Int32; AValue: Float64);
var
  Idx: Int32;
begin
  if (ARow < 0) or (ACol < 0) then Exit;
  EnsureSlot(ARow, ACol, Idx);
  FCells[Idx].Kind := xckNumber;
  FCells[Idx].NumVal := AValue;
  FCells[Idx].TextVal := FloatToStr(AValue);
end;

function TXlsxSheet.GetCell(ARow, ACol: Int32): string;
var
  Idx: Int32;
begin
  Idx := FindCellIndex(ARow, ACol);
  if Idx < 0 then Exit('');
  if FCells[Idx].Kind = xckNumber then
    Result := FloatToStr(FCells[Idx].NumVal)
  else
    Result := FCells[Idx].TextVal;
end;

function TXlsxSheet.GetNumber(ARow, ACol: Int32; ADefault: Float64 = 0.0): Float64;
var
  Idx: Int32;
  V: Float64;
begin
  Idx := FindCellIndex(ARow, ACol);
  if Idx < 0 then Exit(ADefault);
  if FCells[Idx].Kind = xckNumber then
    Exit(FCells[Idx].NumVal);
  if TryStrToFloat(FCells[Idx].TextVal, V) then
    Result := V
  else
    Result := ADefault;
end;

function TXlsxSheet.CellCount(): Int32;
begin
  Result := FCount;
end;

function TXlsxSheet.CellAt(AIndex: Int32): TXlsxCell;
begin
  Result := FCells[AIndex];
end;

{ TXlsxWorkbook }

constructor TXlsxWorkbook.Create;
begin
  inherited Create();
  FSheets := TList<TXlsxSheet>.Create();
  FLastError := '';
end;

destructor TXlsxWorkbook.Destroy;
begin
  Clear();
  FSheets.Free();
  inherited Destroy();
end;

procedure TXlsxWorkbook.Clear;
var
  I: Int;
begin
  for I := 0 to FSheets.Count - 1 do
    FSheets[I].Free();
  FSheets.Clear();
end;

function TXlsxWorkbook.GetSheetCount(): Int32;
begin
  Result := Int32(FSheets.Count);
end;

function TXlsxWorkbook.AddSheet(const AName: string): TXlsxSheet;
var
  SName: string;
begin
  SName := AName;
  if SName = '' then
    SName := 'Sheet' + IntToStr(Int64(FSheets.Count + 1));
  Result := TXlsxSheet.Create(SName);
  FSheets.Add(Result);
end;

function TXlsxWorkbook.GetSheet(AIndex: Int32): TXlsxSheet;
begin
  if (AIndex < 0) or (AIndex >= Int32(FSheets.Count)) then Exit(nil);
  Result := FSheets[AIndex];
end;

function TXlsxWorkbook.FindSheet(const AName: string): TXlsxSheet;
var
  I: Int;
begin
  for I := 0 to FSheets.Count - 1 do
    if FSheets[I].Name = AName then
      Exit(FSheets[I]);
  Result := nil;
end;

function TXlsxWorkbook.BuildContentTypesXml(): string;
var
  SB: TStringBuilder;
  I: Int;
begin
  SB := TStringBuilder.Create();
  try
    SB.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>');
    SB.Append('<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">');
    SB.Append('<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>');
    SB.Append('<Default Extension="xml" ContentType="application/xml"/>');
    SB.Append('<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>');
    for I := 0 to FSheets.Count - 1 do
      SB.Append('<Override PartName="/xl/worksheets/sheet' + IntToStr(Int64(I + 1)) +
        '.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>');
    SB.Append('</Types>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function TXlsxWorkbook.BuildRootRelsXml(): string;
begin
  Result := '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>' +
    '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">' +
    '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>' +
    '</Relationships>';
end;

function TXlsxWorkbook.BuildWorkbookXml(): string;
var
  SB: TStringBuilder;
  I: Int;
begin
  SB := TStringBuilder.Create();
  try
    SB.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>');
    SB.Append('<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" ');
    SB.Append('xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">');
    SB.Append('<sheets>');
    for I := 0 to FSheets.Count - 1 do
      SB.Append('<sheet name="' + XmlEsc(FSheets[I].Name) + '" sheetId="' +
        IntToStr(Int64(I + 1)) + '" r:id="rId' + IntToStr(Int64(I + 1)) + '"/>');
    SB.Append('</sheets></workbook>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function TXlsxWorkbook.BuildWorkbookRelsXml(): string;
var
  SB: TStringBuilder;
  I: Int;
begin
  SB := TStringBuilder.Create();
  try
    SB.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>');
    SB.Append('<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">');
    for I := 0 to FSheets.Count - 1 do
      SB.Append('<Relationship Id="rId' + IntToStr(Int64(I + 1)) +
        '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet' +
        IntToStr(Int64(I + 1)) + '.xml"/>');
    SB.Append('</Relationships>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function TXlsxWorkbook.BuildSheetXml(ASheet: TXlsxSheet): string;
var
  SB: TStringBuilder;
  R, I: Int32;
  RowOpen: Boolean;
  Cell: TXlsxCell;
begin
  SB := TStringBuilder.Create();
  try
    SB.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>');
    SB.Append('<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">');
    SB.Append('<sheetData>');
    for R := 0 to ASheet.RowCount - 1 do
    begin
      RowOpen := False;
      for I := 0 to ASheet.CellCount() - 1 do
      begin
        Cell := ASheet.CellAt(I);
        if (Cell.Row <> R) or (Cell.Kind = xckEmpty) then Continue;
        if not RowOpen then
        begin
          SB.Append('<row r="' + IntToStr(Int64(R + 1)) + '">');
          RowOpen := True;
        end;
        if Cell.Kind = xckNumber then
          SB.Append('<c r="' + XlsxCellRef(Cell.Row, Cell.Col) + '"><v>' +
            FloatToStr(Cell.NumVal) + '</v></c>')
        else
          SB.Append('<c r="' + XlsxCellRef(Cell.Row, Cell.Col) +
            '" t="inlineStr"><is><t>' + XmlEsc(Cell.TextVal) + '</t></is></c>');
      end;
      if RowOpen then
        SB.Append('</row>');
    end;
    SB.Append('</sheetData></worksheet>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function TXlsxWorkbook.SaveToFile(const AFileName: string): Boolean;
var
  Zip: TZipWriter;
  I: Int;
begin
  Result := False;
  FLastError := '';
  if FSheets.Count = 0 then
    AddSheet('Sheet1');
  try
    Zip := TZipWriter.Create(AFileName);
    try
      Zip.AddEntry('[Content_Types].xml', BuildContentTypesXml());
      Zip.AddEntry('_rels/.rels', BuildRootRelsXml());
      Zip.AddEntry('xl/workbook.xml', BuildWorkbookXml());
      Zip.AddEntry('xl/_rels/workbook.xml.rels', BuildWorkbookRelsXml());
      for I := 0 to FSheets.Count - 1 do
        Zip.AddEntry('xl/worksheets/sheet' + IntToStr(Int64(I + 1)) + '.xml',
          BuildSheetXml(FSheets[I]));
      Zip.Close();
    finally
      Zip.Free();
    end;
    Result := True;
  except
    on E: Exception do
      FLastError := E.Message;
  end;
end;

function TXlsxWorkbook.LoadFromFile(const AFileName: string): Boolean;
var
  Zip: TZipReader;
  Shared: TStringList;
  WbXml, SsXml, ShXml, ShPath, CellType, CellRef, ValStr: string;
  Doc, SsDoc, ShDoc: TXMLDocument;
  SheetsNode, SheetData, RowEl, CellEl, IsEl, TEl, VEl: TXMLElement;
  SheetEls, SiEls, RowEls, CellEls: TList<TXMLElement>;
  I, J, K, R, C, SsIdx: Int32;
  SheetObj: TXlsxSheet;
  Entry: TZipEntry;
  NumV: Float64;
  IsNum: Boolean;
begin
  Result := False;
  FLastError := '';
  Clear();
  Shared := TStringList.Create();
  try
    try
      Zip := TZipReader.Create(AFileName);
      try
        { Optional sharedStrings.xml }
        Entry := Zip.Find('xl/sharedStrings.xml');
        if Entry <> nil then
        begin
          SsXml := Zip.ReadBytes(Entry);
          SsDoc := GetXML(SsXml);
          try
            if SsDoc.Root <> nil then
            begin
              SiEls := SsDoc.Root.Elements('si');
              try
                for I := 0 to SiEls.Count - 1 do
                  Shared.Add(SiEls[I].Text);
              finally
                SiEls.Free();
              end;
            end;
          finally
            SsDoc.Free();
          end;
        end;

        WbXml := Zip.ReadBytes('xl/workbook.xml');
        Doc := GetXML(WbXml);
        try
          if Doc.Root = nil then Exit(False);
          SheetsNode := Doc.Root.Find('sheets');
          if SheetsNode = nil then Exit(False);
          SheetEls := SheetsNode.Elements('sheet');
          try
            for I := 0 to SheetEls.Count - 1 do
            begin
              SheetObj := AddSheet(SheetEls[I].Attributes['name']);
              ShPath := 'xl/worksheets/sheet' + IntToStr(Int64(I + 1)) + '.xml';
              Entry := Zip.Find(ShPath);
              if Entry = nil then Continue;
              ShXml := Zip.ReadBytes(Entry);
              ShDoc := GetXML(ShXml);
              try
                if ShDoc.Root = nil then Continue;
                SheetData := ShDoc.Root.Find('sheetData');
                if SheetData = nil then Continue;
                RowEls := SheetData.Elements('row');
                try
                  for J := 0 to RowEls.Count - 1 do
                  begin
                    RowEl := RowEls[J];
                    CellEls := RowEl.Elements('c');
                    try
                      for K := 0 to CellEls.Count - 1 do
                      begin
                        CellEl := CellEls[K];
                        CellRef := CellEl.Attributes['r'];
                        CellType := CellEl.Attributes['t'];
                        ParseCellRef(CellRef, R, C);
                        if CellType = 'inlineStr' then
                        begin
                          IsEl := CellEl.Find('is');
                          if IsEl <> nil then
                          begin
                            TEl := IsEl.Find('t');
                            if TEl <> nil then SheetObj.SetCell(R, C, TEl.Text)
                            else SheetObj.SetCell(R, C, IsEl.Text);
                          end;
                        end
                        else if CellType = 's' then
                        begin
                          VEl := CellEl.Find('v');
                          if VEl <> nil then
                          begin
                            SsIdx := Int32(StrToIntDef(VEl.Text, -1));
                            if (SsIdx >= 0) and (SsIdx < Int32(Shared.Count)) then
                              SheetObj.SetCell(R, C, Shared[SsIdx]);
                          end;
                        end
                        else if CellType = 'str' then
                        begin
                          VEl := CellEl.Find('v');
                          if VEl <> nil then SheetObj.SetCell(R, C, VEl.Text);
                        end
                        else
                        begin
                          VEl := CellEl.Find('v');
                          if VEl <> nil then
                          begin
                            ValStr := VEl.Text;
                            IsNum := TryStrToFloat(ValStr, NumV);
                            if IsNum then SheetObj.SetNumber(R, C, NumV)
                            else SheetObj.SetCell(R, C, ValStr);
                          end;
                        end;
                      end;
                    finally
                      CellEls.Free();
                    end;
                  end;
                finally
                  RowEls.Free();
                end;
              finally
                ShDoc.Free();
              end;
            end;
          finally
            SheetEls.Free();
          end;
        finally
          Doc.Free();
        end;
      finally
        Zip.Free();
      end;
      Result := True;
    except
      on E: Exception do
        FLastError := E.Message;
    end;
  finally
    Shared.Free();
  end;
end;

end.
