{
  Unit test suite for Wave A clean-room libraries (CHG-2026-010):
  - Data.Uuid.V7 (RFC 9562 time-ordered UUID v7 extending upstream Uuid)
  - Data.Xlsx (OOXML .xlsx writer & reader on Compression.Zip + Xml.*)
  - gui.imaging (GDI+ PNG/JPEG/BMP/GIF/TIFF save/load/resize/crop/grayscale)
  - gui.tray (Win32 TTrayIcon lifecycle)
  - System.Threading (TTask, TParallel.ForRange, TParallel.Invoke)
  Plus quick showcase verification of already-present upstream units:
  - Uuid (v4), Xml.Reader/Xml.Types, IO.Process (TSubprocess)
}
program test_wave_a_libs;
{$APPTYPE CONSOLE}

uses
  SysUtils,
  Uuid,
  Data.Uuid.V7,
  Data.Xlsx,
  Xml.Types,
  Xml.Reader,
  IO.Process,
  IOUtils,
  SyncObjs,
  System.Threading,
  gui.graphics,
  gui.imaging,
  gui.tray;

var
  GPassed: Int32 = 0;
  GFailed: Int32 = 0;
  GSumLock: TCriticalSection;
  GSumVal: Int64 = 0;
  GInvokeA: Int32 = 0;
  GInvokeB: Int32 = 0;
  GTaskFlag: Int32 = 0;

procedure AssertTrue(ACond: Boolean; const AName: string);
begin
  if ACond then
  begin
    Inc(GPassed);
    WriteLn('  [OK] ', AName);
  end
  else
  begin
    Inc(GFailed);
    WriteLn('  [FAIL] ', AName);
  end;
end;

procedure TaskWorker;
begin
  GTaskFlag := 77;
end;

procedure InvokeA;
begin
  GInvokeA := 11;
end;

procedure InvokeB;
begin
  GInvokeB := 22;
end;

procedure SumBody(AIndex: Int32);
begin
  GSumLock.Enter();
  try
    GSumVal := GSumVal + Int64(AIndex);
  finally
    GSumLock.Leave();
  end;
end;

procedure TestUuidV7;
var
  U1, U2, Parsed, V4: TUuid;
  S1: string;
  Ts1, Ts2: Int64;
begin
  WriteLn('=== 1. Data.Uuid.V7 & upstream Uuid ===');
  V4 := TUuid.RandomUuid();
  AssertTrue(V4.Version() = 4, 'upstream Uuid v4 version = 4');

  U1 := UuidV7();
  U2 := UuidV7();
  S1 := U1.ToString();
  Ts1 := UuidV7TimestampMs(U1);
  Ts2 := UuidV7TimestampMs(U2);
  AssertTrue(U1.Version() = 7, 'Data.Uuid.V7 version = 7');
  AssertTrue(Length(S1) = 36, 'UUID v7 canonical length = 36');
  AssertTrue(TUuid.TryParse(S1, Parsed) and Parsed.Equals(U1), 'UUID v7 string roundtrip');
  AssertTrue((Ts1 > 1700000000000) and (Ts2 >= Ts1), 'UUID v7 valid monotonic epoch ms');
end;

procedure TestXlsx;
var
  Wb, Wb2: TXlsxWorkbook;
  S1, S2: TXlsxSheet;
  TmpPath: string;
begin
  WriteLn('=== 2. Data.Xlsx (on Compression.Zip + Xml.*) ===');
  TmpPath := TPath.Combine(TPath.GetTempPath(), 'blaise_wave_a_test.xlsx');
  Wb := TXlsxWorkbook.Create();
  try
    S1 := Wb.AddSheet('BaoCao');
    S1.SetCell(0, 0, 'San pham & Ghi chu <OK>');
    S1.SetCell(0, 1, 'So luong');
    S1.SetCell(1, 0, 'Máy tính xách tay');
    S1.SetNumber(1, 1, 42.5);
    S2 := Wb.AddSheet('Summary');
    S2.SetCell(0, 0, 'Total');
    S2.SetNumber(0, 1, 100.0);
    AssertTrue(Wb.SaveToFile(TmpPath), 'TXlsxWorkbook.SaveToFile');
  finally
    Wb.Free();
  end;

  Wb2 := TXlsxWorkbook.Create();
  try
    AssertTrue(Wb2.LoadFromFile(TmpPath), 'TXlsxWorkbook.LoadFromFile');
    AssertTrue(Wb2.SheetCount = 2, 'Reloaded sheet count = 2');
    S1 := Wb2.FindSheet('BaoCao');
    S2 := Wb2.FindSheet('Summary');
    AssertTrue((S1 <> nil) and (S1.GetCell(0, 0) = 'San pham & Ghi chu <OK>'),
      'XLSX inline string + XML escaping roundtrip');
    AssertTrue((S1 <> nil) and (S1.GetCell(1, 0) = 'Máy tính xách tay'),
      'XLSX UTF-8 Vietnamese roundtrip');
    AssertTrue((S1 <> nil) and (S1.GetNumber(1, 1) > 42.4) and (S1.GetNumber(1, 1) < 42.6),
      'XLSX numeric cell roundtrip');
    AssertTrue((S2 <> nil) and (S2.GetCell(0, 0) = 'Total') and (S2.GetNumber(0, 1) = 100.0),
      'XLSX second sheet roundtrip');
  finally
    Wb2.Free();
  end;
  TFile.Delete(TmpPath);
end;

procedure TestImagingAndTray;
var
  Bmp, Loaded, Resized, Cropped: TBitmap;
  PngPath, JpgPath: string;
  W, H: Int32;
  Tray: TTrayIcon;
begin
  WriteLn('=== 3. gui.imaging (GDI+) & gui.tray ===');
  PngPath := TPath.Combine(TPath.GetTempPath(), 'blaise_wave_a_img.png');
  JpgPath := TPath.Combine(TPath.GetTempPath(), 'blaise_wave_a_img.jpg');

  Bmp := TBitmap.Create();
  Loaded := TBitmap.Create();
  Resized := TBitmap.Create();
  Cropped := TBitmap.Create();
  try
    Bmp.SetSize(32, 24);
    Bmp.Clear(RGB(20, 120, 220));
    AssertTrue(SaveBitmapToImage(Bmp, PngPath, ifPng), 'SaveBitmapToImage PNG');
    AssertTrue(SaveBitmapToImage(Bmp, JpgPath, ifJpeg), 'SaveBitmapToImage JPEG');
    AssertTrue(GetImageDimensions(PngPath, W, H) and (W = 32) and (H = 24),
      'GetImageDimensions PNG 32x24');
    AssertTrue(LoadImageToBitmap(PngPath, Loaded) and (Loaded.Width = 32) and (Loaded.Height = 24),
      'LoadImageToBitmap PNG');
    AssertTrue(ResizeBitmap(Bmp, Resized, 16, 12) and (Resized.Width = 16) and (Resized.Height = 12),
      'ResizeBitmap bicubic 16x12');
    AssertTrue(CropBitmap(Bmp, Cropped, 4, 4, 8, 8) and (Cropped.Width = 8) and (Cropped.Height = 8),
      'CropBitmap 8x8');
    AssertTrue(GrayscaleBitmap(Cropped), 'GrayscaleBitmap');
  finally
    Cropped.Free();
    Resized.Free();
    Loaded.Free();
    Bmp.Free();
  end;
  TFile.Delete(PngPath);
  TFile.Delete(JpgPath);

  Tray := TTrayIcon.Create(nil);
  try
    Tray.Tip := 'Blaise SDK Test';
    Tray.BalloonTitle := 'Hello';
    Tray.BalloonText := 'System Tray OK';
    AssertTrue((Tray.Tip = 'Blaise SDK Test') and (not Tray.Visible), 'TTrayIcon lifecycle');
  finally
    Tray.Free();
  end;
end;

procedure TestThreading;
var
  T: TTask;
begin
  WriteLn('=== 4. System.Threading (TTask & TParallel) ===');
  GTaskFlag := 0;
  T := TTask.Run(@TaskWorker);
  try
    AssertTrue(T.Wait(5000) and T.IsCompleted and (GTaskFlag = 77), 'TTask.Run + Wait');
  finally
    T.Free();
  end;

  GSumLock := TCriticalSection.Create();
  try
    GSumVal := 0;
    TParallel.ForRange(1, 100, @SumBody);
    AssertTrue(GSumVal = 5050, 'TParallel.ForRange sum 1..100 = 5050');
  finally
    GSumLock.Free();
    GSumLock := nil;
  end;

  GInvokeA := 0;
  GInvokeB := 0;
  TParallel.Invoke([@InvokeA, @InvokeB]);
  AssertTrue((GInvokeA = 11) and (GInvokeB = 22), 'TParallel.Invoke');
end;

procedure TestUpstreamShowcase;
var
  Doc: TXMLDocument;
  Proc: TSubprocess;
  OutBuf, ErrBuf, FullOut: string;
  Code: Int32;
begin
  WriteLn('=== 5. Upstream stdlib showcase (Xml.* & IO.Process) ===');
  Doc := GetXML('<cfg><name>Blaise</name></cfg>');
  try
    AssertTrue((Doc.Root <> nil) and (Doc.Root.ChildText('name') = 'Blaise'), 'upstream Xml.Reader.GetXML');
  finally
    Doc.Free();
  end;

  Proc := TSubprocess.Create('cmd.exe');
  try
    Proc.Args.Add('/c');
    Proc.Args.Add('echo BLAIS_PROC_OK');
    Proc.Start();
    FullOut := '';
    while Proc.Read(500, OutBuf, ErrBuf) do
      FullOut := FullOut + OutBuf;
    Code := Proc.WaitForExit();
    AssertTrue((Code = 0) and (Pos('BLAIS_PROC_OK', FullOut) >= 0), 'upstream IO.Process.TSubprocess');
  finally
    Proc.Free();
  end;
end;

begin
  TestUuidV7();
  TestXlsx();
  TestImagingAndTray();
  TestThreading();
  TestUpstreamShowcase();

  WriteLn('========================================');
  WriteLn('Passed: ', GPassed, '  Failed: ', GFailed);
  if GFailed > 0 then Halt(1);
end.
