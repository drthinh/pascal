{
  Blaise Windows x64 SDK - Unit Tests for Đợt B & C Libraries
  Covers: FmtBcd, Data.FmtBcd, Report.Pdf, db.odbc, Net.Rest.
}
program test_wave_bc_libs;

uses
  SysUtils, StrUtils, Streams, Generics.Collections,
  FmtBcd, Data.FmtBcd, Report.Pdf, db.odbc, Net.Rest, Json.Types;

var
  GPassed: Int32 = 0;
  GFailed: Int32 = 0;

procedure Check(ACond: Boolean; const AName: string);
begin
  if ACond then
  begin
    Inc(GPassed);
    WriteLn('  [PASS] ' + AName);
  end
  else
  begin
    Inc(GFailed);
    WriteLn('  [FAIL] ' + AName);
  end;
end;

function GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetTempPathW';
function DeleteFileW(AFileName: Pointer): Int32; cdecl;
external 'kernel32' name 'DeleteFileW';

function TempDirUtf8(): string;
var
  Buf: array[0..511] of UInt16;
  N: UInt32;
  I: UInt32;
begin
  Result := '.';
  N := GetTempPathW(512, @Buf[0]);
  if (N > 0) and (N < 512) then
  begin
    Result := '';
    for I := 0 to N - 1 do
      if (Buf[I] >= 32) and (Buf[I] <= 126) then
        Result := Result + Chr(UInt8(Buf[I]));
    if (Length(Result) > 0) and (Result[Length(Result) - 1] <> '\') then
      Result := Result + '\';
  end;
end;

procedure RemoveTempFile(const APath: string);
var
  W: array of UInt16;
  I: Int;
begin
  SetLength(W, Length(APath) + 1);
  for I := 0 to Length(APath) - 1 do
    W[I] := UInt16(UInt8(APath[I]));
  W[Length(APath)] := 0;
  DeleteFileW(@W[0]);
end;

function ReadWholeFile(const APath: string): string;
var
  FS: TFileInputStream;
  Sz: Int64;
  Buf: array of UInt8;
  Got: Int;
  I: Int;
begin
  Result := '';
  FS := TFileInputStream.Create(APath);
  try
    Sz := FS.Size();
    if Sz <= 0 then
      Exit;
    SetLength(Buf, Int(Sz));
    Got := FS.Read(@Buf[0], Int(Sz));
    for I := 0 to Got - 1 do
      Result := Result + Chr(Buf[I]);
  finally
    FS.Close();
    FS.Free();
  end;
end;

procedure TestFmtBcd;
var
  A: FmtBcd.TBcd;
  B: FmtBcd.TBcd;
  C: FmtBcd.TBcd;
  Expected: Data.FmtBcd.TBcd;
  Invalid: FmtBcd.TBcd;
  Ok: Boolean;
  IntVal: Int64;
  DblVal: Float64;
begin
  WriteLn('--- Testing FmtBcd / Data.FmtBcd ---');
  A := FmtBcd.StrToBcd('0.1');
  B := FmtBcd.StrToBcd('0.2');
  FmtBcd.BcdAdd(A, B, C);
  Expected := Data.FmtBcd.StrToBcd('0.3');
  Check(FmtBcd.BcdCompare(C, Expected) = 0, 'Exact 0.1 + 0.2 = 0.3');
  Check(Data.FmtBcd.BcdToStr(C) = '0.3', 'BcdToStr("0.3") exact');

  FmtBcd.BcdSubtract(FmtBcd.StrToBcd('10.50'), FmtBcd.StrToBcd('3.25'), C);
  Check(FmtBcd.BcdToStr(C) = '7.25', 'BcdSubtract 10.50 - 3.25 = 7.25');

  FmtBcd.BcdMultiply(FmtBcd.StrToBcd('1.5'), FmtBcd.StrToBcd('4.0'), C);
  Check(FmtBcd.BcdCompare(C, FmtBcd.IntegerToBcd(6)) = 0,
    'BcdMultiply 1.5 * 4.0 = 6');

  FmtBcd.BcdDivide(FmtBcd.StrToBcd('10'), FmtBcd.StrToBcd('3'), C, 4);
  Check(FmtBcd.BcdToStr(C) = '3.3333', 'BcdDivide 10 / 3 scale 4 = 3.3333');

  C := Data.FmtBcd.BcdRoundTo(Data.FmtBcd.StrToBcd('3.14159'), 2);
  Check(Data.FmtBcd.BcdToStr(C) = '3.14', 'BcdRoundTo(3.14159, 2) = 3.14');

  IntVal := FmtBcd.BcdToInteger(FmtBcd.IntegerToBcd(123456789));
  Check(IntVal = 123456789, 'IntegerToBcd / BcdToInteger round-trip');

  DblVal := FmtBcd.BcdToDouble(FmtBcd.DoubleToBcd(2.5));
  Check((DblVal > 2.49) and (DblVal < 2.51), 'DoubleToBcd / BcdToDouble');

  Check(FmtBcd.IsBcdZero(FmtBcd.NullBcd()), 'IsBcdZero(NullBcd)');
  Check(FmtBcd.IsBcdNegative(FmtBcd.StrToBcd('-42.5')), 'IsBcdNegative(-42.5)');

  Ok := FmtBcd.TryStrToBcd('not-a-number', Invalid);
  Check(not Ok, 'TryStrToBcd rejects invalid input');
end;

procedure TestReportPdf;
var
  Doc: TPdfDocument;
  P1: TPdfPage;
  P2: TPdfPage;
  Path: string;
  Content: string;
  Widths: array[0..2] of Float64;
  Headers: array[0..2] of string;
  Row1: array[0..2] of string;
begin
  WriteLn('--- Testing Report.Pdf ---');
  Path := TempDirUtf8() + 'blaise_test_wave_bc.pdf';
  RemoveTempFile(Path);

  Doc := TPdfDocument.Create();
  try
    Doc.Title := 'Blaise PDF Test';
    Doc.Author := 'SDK QA';

    P1 := Doc.AddPage();
    P1.SetFont('Helvetica-Bold', 16.0);
    P1.SetFillColor(PdfRgb(20, 60, 120));
    P1.DrawText(40.0, 50.0, 'Invoice Report (Draft)');
    P1.SetStrokeColor(PdfRgb(100, 100, 100));
    P1.SetLineWidth(1.0);
    P1.DrawLine(40.0, 60.0, 550.0, 60.0);

    Widths[0] := 180.0;
    Widths[1] := 100.0;
    Widths[2] := 120.0;
    Headers[0] := 'Item';
    Headers[1] := 'Qty';
    Headers[2] := 'Amount';
    Row1[0] := 'Blaise SDK';
    Row1[1] := '2';
    Row1[2] := '0.00';

    P1.SetFont('Helvetica', 10.0);
    P1.DrawTableRow(40.0, 80.0, Widths, 22.0, Headers, True);
    P1.DrawTableRow(40.0, 102.0, Widths, 22.0, Row1, False);

    P2 := Doc.AddPage();
    P2.SetFont('Courier', 11.0);
    P2.SetFillColor(PdfRgb(240, 240, 245));
    P2.FillRect(40.0, 40.0, 200.0, 30.0);
    P2.SetFillColor(PdfRgb(0, 0, 0));
    P2.DrawText(50.0, 60.0, 'Page 2 summary');

    Check(Doc.PageCount = 2, 'PDF PageCount = 2');
    Check(Doc.SaveToFile(Path), 'PDF SaveToFile succeeded');
  finally
    Doc.Free();
  end;

  Content := ReadWholeFile(Path);
  RemoveTempFile(Path);
  Check(Length(Content) > 600, 'PDF size > 600 bytes');
  Check(Pos('%PDF-1.4', Content) = 0, 'PDF starts with %PDF-1.4');
  Check(Pos('/Count 2', Content) >= 0, 'PDF contains /Count 2');
  Check(Pos('xref', Content) >= 0, 'PDF contains xref table');
  Check(Pos('trailer', Content) >= 0, 'PDF contains trailer');
  Check(Pos('%%EOF', Content) >= 0, 'PDF contains %%EOF');
  Check(Pos('Invoice Report \(Draft\)', Content) >= 0,
    'PDF escapes parentheses in text');
end;

procedure TestDbOdbc;
var
  Conn: TOdbcConnection;
  Drivers: TList<string>;
  DS: TOdbcDataset;
  Ok: Boolean;
begin
  WriteLn('--- Testing db.odbc ---');
  Conn := TOdbcConnection.Create();
  try
    Drivers := Conn.ListDrivers();
    try
      Check(Drivers <> nil, 'ODBC ListDrivers returns non-nil list');
      WriteLn('    Installed ODBC drivers: ' + IntToStr(Drivers.Count));
    finally
      Drivers.Free();
    end;

    Ok := Conn.Connect('Driver={NonExistentBlaiseDriver};');
    Check(not Ok, 'ODBC Connect invalid driver returns False');
    Check(Conn.LastError <> '', 'ODBC LastError populated on failure');

    DS := TOdbcDataset.Create(nil);
    try
      DS.Connection := Conn;
      DS.SqlQuery := 'SELECT 1';
      Check(DS.Connection = Conn, 'TOdbcDataset stores Connection');
    finally
      DS.Free();
    end;
  finally
    Conn.Free();
  end;
end;

procedure TestNetRest;
var
  Client: TRestClient;
  Resp: TRestResponse;
  JsonObj: TJSONObject;
  BadResp: TRestResponse;
begin
  WriteLn('--- Testing Net.Rest ---');
  Client := TRestClient.Create();
  try
    Client.BaseUrl := 'https://api.example.com/';
    Check(Client.BuildUrl('/v1/items') = 'https://api.example.com/v1/items',
      'BuildUrl trims duplicate slashes');
    Check(Client.BuildUrl('v1/users') = 'https://api.example.com/v1/users',
      'BuildUrl inserts missing slash');
    Check(Client.BuildUrl('http://localhost:8080/ping') =
      'http://localhost:8080/ping', 'BuildUrl preserves absolute URL');

    Client.BearerToken := 'tok_123';
    Client.SetHeader('X-Custom', 'val1');
    Check(Client.GetHeader('X-Custom') = 'val1', 'SetHeader / GetHeader');
    Client.ClearHeaders();
    Check(Client.GetHeader('X-Custom') = '', 'ClearHeaders empties map');
  finally
    Client.Free();
  end;

  Resp := TRestResponse.Create();
  try
    Resp.StatusCode := 200;
    Resp.Body := '{"name":"blaise","ok":true}';
    Resp.SetHeader('Content-Type', 'application/json');
    Check(Resp.Success, 'StatusCode 200 is Success');
    Check(Resp.Header('content-type') = 'application/json',
      'Case-insensitive Header lookup');
    Check(Resp.Json <> nil, 'Valid JSON parsed non-nil');
    JsonObj := TJSONObject(Resp.Json);
    Check(JsonObj.Strings['name'] = 'blaise', 'JSON field name = blaise');
  finally
    Resp.Free();
  end;

  BadResp := TRestResponse.Create();
  try
    BadResp.StatusCode := 500;
    BadResp.Body := '{broken json';
    Check(not BadResp.Success, 'StatusCode 500 is not Success');
    Check(BadResp.Json = nil, 'Invalid JSON returns nil safely');
  finally
    BadResp.Free();
  end;
end;

begin
  WriteLn('=== Blaise Đợt B & C Library Tests ===');
  TestFmtBcd();
  TestReportPdf();
  TestDbOdbc();
  TestNetRest();
  WriteLn('=== Summary: ' + IntToStr(GPassed) + ' passed, ' +
    IntToStr(GFailed) + ' failed ===');
  if GFailed > 0 then
    Halt(1);
end.
