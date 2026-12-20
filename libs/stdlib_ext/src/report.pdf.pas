{
  Blaise Windows x64 SDK - Report.Pdf
  Clean-room pure-Pascal PDF 1.4 document writer with Base-14 Type1 fonts,
  top-down coordinate system, lines, rectangles, colors, and table helper.
  Zero external DLL dependencies.
}
unit Report.Pdf;

interface

uses
  SysUtils, StrUtils, Streams, Generics.Collections;

const
  PDF_A4_WIDTH = 595.28;
  PDF_A4_HEIGHT = 841.89;

type
  TPdfColor = record
    R: Float64;
    G: Float64;
    B: Float64;
  end;

  TPdfPage = class
  private
    FWidth: Float64;
    FHeight: Float64;
    FContent: string;
    FFontRes: string;
    FFontSize: Float64;
    procedure AppendOp(const AStr: string);
    function ToPdfY(AY: Float64): Float64;
  public
    constructor Create(AWidth: Float64 = PDF_A4_WIDTH;
      AHeight: Float64 = PDF_A4_HEIGHT);
    destructor Destroy; override;

    procedure SetFont(const AFontName: string; ASize: Float64);
    procedure SetFillColor(const AColor: TPdfColor);
    procedure SetStrokeColor(const AColor: TPdfColor);
    procedure SetLineWidth(AWidth: Float64);
    procedure DrawText(AX, AY: Float64; const AText: string);
    procedure DrawLine(AX1, AY1, AX2, AY2: Float64);
    procedure DrawRect(AX, AY, AWidth, AHeight: Float64);
    procedure FillRect(AX, AY, AWidth, AHeight: Float64);
    procedure DrawTableRow(AX, AY: Float64; const AColWidths: array of Float64;
      ARowHeight: Float64; const ACells: array of string;
      AIsHeader: Boolean = False);

    property Width: Float64 read FWidth;
    property Height: Float64 read FHeight;
    property ContentStream: string read FContent;
  end;

  TPdfDocument = class
  private
    FPages: TList<TPdfPage>;
    FTitle: string;
    FAuthor: string;
    FCreator: string;
    function GetPageCount(): Int32;
  public
    constructor Create;
    destructor Destroy; override;

    function AddPage(AWidth: Float64 = PDF_A4_WIDTH;
      AHeight: Float64 = PDF_A4_HEIGHT): TPdfPage;
    function Page(AIndex: Int32): TPdfPage;
    function ToPdfString(): string;
    function SaveToFile(const AFileName: string): Boolean;

    property Title: string read FTitle write FTitle;
    property Author: string read FAuthor write FAuthor;
    property Creator: string read FCreator write FCreator;
    property PageCount: Int32 read GetPageCount;
  end;

function PdfRgb(AR, AG, AB: UInt8): TPdfColor;

implementation

const
  LF = #10;

function PdfRgb(AR, AG, AB: UInt8): TPdfColor;
begin
  Result.R := Float64(AR) / 255.0;
  Result.G := Float64(AG) / 255.0;
  Result.B := Float64(AB) / 255.0;
end;

function PdfNum(AValue: Float64): string;
var
  Scaled: Int64;
  Neg: Boolean;
  Whole: Int64;
  Frac: Int64;
  FracStr: string;
begin
  Scaled := Round(AValue * 100.0);
  Neg := Scaled < 0;
  if Neg then
    Scaled := -Scaled;
  Whole := Scaled div 100;
  Frac := Scaled mod 100;
  if Neg then
    Result := '-' + IntToStr(Whole)
  else
    Result := IntToStr(Whole);
  if Frac <> 0 then
  begin
    FracStr := IntToStr(Frac);
    if Frac < 10 then
      FracStr := '0' + FracStr;
    if (Length(FracStr) = 2) and (FracStr[1] = '0') then
      FracStr := Copy(FracStr, 0, 1);
    Result := Result + '.' + FracStr;
  end;
end;

function PdfColorNum(AValue: Float64): string;
var
  Scaled: Int64;
  Whole: Int64;
  Frac: Int64;
  FracStr: string;
begin
  if AValue < 0.0 then
    AValue := 0.0
  else if AValue > 1.0 then
    AValue := 1.0;
  Scaled := Round(AValue * 1000.0);
  Whole := Scaled div 1000;
  Frac := Scaled mod 1000;
  if Frac = 0 then
  begin
    Result := IntToStr(Whole);
    Exit;
  end;
  FracStr := IntToStr(Frac);
  while Length(FracStr) < 3 do
    FracStr := '0' + FracStr;
  Result := IntToStr(Whole) + '.' + FracStr;
end;

function PdfEscapeString(const AText: string): string;
var
  I: Int;
  Ch: UInt8;
begin
  Result := '';
  for I := 0 to Length(AText) - 1 do
  begin
    Ch := UInt8(AText[I]);
    if Ch = 92 then
      Result := Result + '\\'
    else if Ch = 40 then
      Result := Result + '\('
    else if Ch = 41 then
      Result := Result + '\)'
    else if (Ch >= 32) and (Ch <= 126) then
      Result := Result + Copy(AText, I, 1)
    else
      Result := Result + ' ';
  end;
end;

function Pad10(AValue: Int64): string;
begin
  Result := IntToStr(AValue);
  while Length(Result) < 10 do
    Result := '0' + Result;
end;

function MapFontResource(const AFontName: string): string;
var
  Lower: string;
begin
  Lower := LowerCase(Trim(AFontName));
  if (Lower = 'helvetica-bold') or (Lower = 'arial-bold') or
    (Lower = 'bold') then
    Result := '/F2'
  else if (Lower = 'courier') or (Lower = 'monospace') then
    Result := '/F3'
  else if (Lower = 'times-roman') or (Lower = 'times') or
    (Lower = 'serif') then
    Result := '/F4'
  else
    Result := '/F1';
end;

{ ---- TPdfPage ---- }

constructor TPdfPage.Create(AWidth: Float64; AHeight: Float64);
begin
  inherited Create();
  FWidth := AWidth;
  FHeight := AHeight;
  FContent := '';
  FFontRes := '/F1';
  FFontSize := 11.0;
end;

destructor TPdfPage.Destroy;
begin
  inherited Destroy();
end;

procedure TPdfPage.AppendOp(const AStr: string);
begin
  FContent := FContent + AStr + LF;
end;

function TPdfPage.ToPdfY(AY: Float64): Float64;
begin
  Result := FHeight - AY;
end;

procedure TPdfPage.SetFont(const AFontName: string; ASize: Float64);
begin
  FFontRes := MapFontResource(AFontName);
  if ASize <= 0.0 then
    FFontSize := 10.0
  else
    FFontSize := ASize;
end;

procedure TPdfPage.SetFillColor(const AColor: TPdfColor);
begin
  AppendOp(PdfColorNum(AColor.R) + ' ' + PdfColorNum(AColor.G) + ' ' +
    PdfColorNum(AColor.B) + ' rg');
end;

procedure TPdfPage.SetStrokeColor(const AColor: TPdfColor);
begin
  AppendOp(PdfColorNum(AColor.R) + ' ' + PdfColorNum(AColor.G) + ' ' +
    PdfColorNum(AColor.B) + ' RG');
end;

procedure TPdfPage.SetLineWidth(AWidth: Float64);
begin
  if AWidth < 0.1 then
    AWidth := 0.1;
  AppendOp(PdfNum(AWidth) + ' w');
end;

procedure TPdfPage.DrawText(AX, AY: Float64; const AText: string);
var
  PdfY: Float64;
begin
  PdfY := ToPdfY(AY);
  AppendOp('BT ' + FFontRes + ' ' + PdfNum(FFontSize) + ' Tf ' +
    PdfNum(AX) + ' ' + PdfNum(PdfY) + ' Td (' + PdfEscapeString(AText) +
    ') Tj ET');
end;

procedure TPdfPage.DrawLine(AX1, AY1, AX2, AY2: Float64);
begin
  AppendOp(PdfNum(AX1) + ' ' + PdfNum(ToPdfY(AY1)) + ' m ' +
    PdfNum(AX2) + ' ' + PdfNum(ToPdfY(AY2)) + ' l S');
end;

procedure TPdfPage.DrawRect(AX, AY, AWidth, AHeight: Float64);
begin
  AppendOp(PdfNum(AX) + ' ' + PdfNum(ToPdfY(AY + AHeight)) + ' ' +
    PdfNum(AWidth) + ' ' + PdfNum(AHeight) + ' re S');
end;

procedure TPdfPage.FillRect(AX, AY, AWidth, AHeight: Float64);
begin
  AppendOp(PdfNum(AX) + ' ' + PdfNum(ToPdfY(AY + AHeight)) + ' ' +
    PdfNum(AWidth) + ' ' + PdfNum(AHeight) + ' re f');
end;

procedure TPdfPage.DrawTableRow(AX, AY: Float64;
  const AColWidths: array of Float64; ARowHeight: Float64;
  const ACells: array of string; AIsHeader: Boolean);
var
  ColCount: Int;
  I: Int;
  CurX: Float64;
  ColW: Float64;
  TextY: Float64;
  PrevFont: string;
  PrevSize: Float64;
  CellText: string;
begin
  ColCount := Length(AColWidths);
  if ColCount <= 0 then
    Exit;

  PrevFont := FFontRes;
  PrevSize := FFontSize;
  CurX := AX;
  TextY := AY + (ARowHeight * 0.65);

  for I := 0 to ColCount - 1 do
  begin
    ColW := AColWidths[I];
    if AIsHeader then
    begin
      SetFillColor(PdfRgb(230, 236, 245));
      FillRect(CurX, AY, ColW, ARowHeight);
      SetStrokeColor(PdfRgb(120, 130, 145));
      SetLineWidth(0.6);
      DrawRect(CurX, AY, ColW, ARowHeight);
      SetFillColor(PdfRgb(20, 30, 45));
      FFontRes := '/F2';
    end
    else
    begin
      SetStrokeColor(PdfRgb(180, 188, 198));
      SetLineWidth(0.4);
      DrawRect(CurX, AY, ColW, ARowHeight);
      SetFillColor(PdfRgb(30, 30, 30));
      FFontRes := PrevFont;
    end;

    if I < Length(ACells) then
      CellText := ACells[I]
    else
      CellText := '';
    if CellText <> '' then
      DrawText(CurX + 5.0, TextY, CellText);

    CurX := CurX + ColW;
  end;

  FFontRes := PrevFont;
  FFontSize := PrevSize;
end;

{ ---- TPdfDocument ---- }

constructor TPdfDocument.Create;
begin
  inherited Create();
  FPages := TList<TPdfPage>.Create();
  FTitle := '';
  FAuthor := '';
  FCreator := 'Blaise Pascal Report.Pdf';
end;

destructor TPdfDocument.Destroy;
var
  I: Int;
  P: TPdfPage;
begin
  for I := 0 to Int(FPages.Count) - 1 do
  begin
    P := FPages[I];
    P.Free();
  end;
  FPages.Free();
  inherited Destroy();
end;

function TPdfDocument.GetPageCount(): Int32;
begin
  Result := Int32(FPages.Count);
end;

function TPdfDocument.AddPage(AWidth: Float64; AHeight: Float64): TPdfPage;
begin
  Result := TPdfPage.Create(AWidth, AHeight);
  FPages.Add(Result);
end;

function TPdfDocument.Page(AIndex: Int32): TPdfPage;
begin
  if (AIndex < 0) or (AIndex >= Int32(FPages.Count)) then
    Exit(nil);
  Result := FPages[AIndex];
end;

function TPdfDocument.ToPdfString(): string;
var
  OutBuf: string;
  Offsets: array of Int64;
  NumPages: Int32;
  TotalObjs: Int32;
  I: Int32;
  PageObjId: Int32;
  ContentObjId: Int32;
  KidsRef: string;
  P: TPdfPage;
  StreamData: string;
  XrefPos: Int64;

  procedure AddObj(AId: Int32; const ABody: string);
  begin
    Offsets[AId] := Int64(Length(OutBuf));
    OutBuf := OutBuf + IntToStr(AId) + ' 0 obj' + LF + ABody + LF +
      'endobj' + LF;
  end;

begin
  NumPages := Int32(FPages.Count);
  { Objects: 1=Catalog, 2=Pages, 3..6=Fonts, 7=Info, then 2 objs per page }
  TotalObjs := 7 + (NumPages * 2);
  SetLength(Offsets, TotalObjs + 1);
  for I := 0 to TotalObjs do
    Offsets[I] := 0;

  OutBuf := '%PDF-1.4' + LF + '%BlaisePDF' + LF;

  AddObj(1, '<< /Type /Catalog /Pages 2 0 R >>');

  KidsRef := '';
  for I := 0 to NumPages - 1 do
  begin
    PageObjId := 8 + (I * 2);
    if I > 0 then
      KidsRef := KidsRef + ' ';
    KidsRef := KidsRef + IntToStr(PageObjId) + ' 0 R';
  end;
  AddObj(2, '<< /Type /Pages /Kids [ ' + KidsRef + ' ] /Count ' +
    IntToStr(NumPages) + ' >>');

  AddObj(3, '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>');
  AddObj(4, '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold >>');
  AddObj(5, '<< /Type /Font /Subtype /Type1 /BaseFont /Courier >>');
  AddObj(6, '<< /Type /Font /Subtype /Type1 /BaseFont /Times-Roman >>');

  AddObj(7, '<< /Title (' + PdfEscapeString(FTitle) + ') /Author (' +
    PdfEscapeString(FAuthor) + ') /Creator (' + PdfEscapeString(FCreator) +
    ') >>');

  for I := 0 to NumPages - 1 do
  begin
    P := FPages[I];
    PageObjId := 8 + (I * 2);
    ContentObjId := PageObjId + 1;
    StreamData := P.ContentStream;

    AddObj(PageObjId, '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 ' +
      PdfNum(P.Width) + ' ' + PdfNum(P.Height) +
      '] /Resources << /Font << /F1 3 0 R /F2 4 0 R /F3 5 0 R /F4 6 0 R >> >> ' +
      '/Contents ' + IntToStr(ContentObjId) + ' 0 R >>');

    AddObj(ContentObjId, '<< /Length ' + IntToStr(Length(StreamData)) +
      ' >>' + LF + 'stream' + LF + StreamData + 'endstream');
  end;

  XrefPos := Int64(Length(OutBuf));
  OutBuf := OutBuf + 'xref' + LF + '0 ' + IntToStr(TotalObjs + 1) + LF;
  OutBuf := OutBuf + '0000000000 65535 f ' + LF;
  for I := 1 to TotalObjs do
    OutBuf := OutBuf + Pad10(Offsets[I]) + ' 00000 n ' + LF;

  OutBuf := OutBuf + 'trailer' + LF + '<< /Size ' + IntToStr(TotalObjs + 1) +
    ' /Root 1 0 R /Info 7 0 R >>' + LF + 'startxref' + LF +
    IntToStr(XrefPos) + LF + '%%EOF' + LF;

  Result := OutBuf;
end;

function TPdfDocument.SaveToFile(const AFileName: string): Boolean;
var
  PdfData: string;
  FS: TFileOutputStream;
  Written: Int;
begin
  Result := False;
  if Trim(AFileName) = '' then
    Exit;
  PdfData := ToPdfString();
  try
    FS := TFileOutputStream.Create(AFileName, fmCreate);
    try
      if Length(PdfData) > 0 then
      begin
        Written := FS.Write(@PdfData[0], Length(PdfData));
        Result := Written = Length(PdfData);
      end
      else
        Result := True;
    finally
      FS.Close();
      FS.Free();
    end;
  except
    Result := False;
  end;
end;

end.
