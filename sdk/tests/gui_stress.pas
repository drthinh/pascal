{
  GUI v0.6.0 Stress Test:
  - O(1) HWND Hash Table: 300 child HWNDs created -> 10,000 lookups -> delete odds -> re-add 150
  - Cached TCanvas GDI Pen/Brush: 5,000 rectangles/lines on TBitmap + BMP 24-bit round-trip
  - TValueListEditor: 400 key/value row churn
  - Verifies 0 ARC leaks under --debug
}
program gui_stress;
{$APPTYPE GUI}

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.extctrls,
  gui.grids,
  gui.forms;

function DeleteFileW(AFileName: Pointer): Int32; cdecl;
  external 'kernel32' name 'DeleteFileW';
function GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
  external 'kernel32' name 'GetTempPathW';

procedure FailIf(ACond: Boolean);
begin
  if ACond then Halt(1);
end;

var
  Frm: TForm;
  Panels: array of TPanel;
  I, Hit: Int32;
  H: Pointer;
  Found: TWinControl;
  Bmp, Bmp2: TBitmap;
  Vle: TValueListEditor;
  WBuf, WF: TWideBuf;
  N: UInt32;
  TmpBmp: string;
begin
  Application.Initialize();
  Frm := TForm.Create(nil);
  Frm.Width := 480;
  Frm.Height := 320;
  Frm.Cursor := crArrow;
  Application.MainForm := Frm;
  { Ensure parent window HWND exists }
  FailIf(Frm.Handle = nil);

  { 1. Stress O(1) HWND hash table with 300 Win32 controls }
  SetLength(Panels, 300);
  for I := 0 to 299 do
  begin
    Panels[I] := TPanel.Create(Frm);
    Panels[I].Parent := Frm;
    Panels[I].SetBounds((I mod 10) * 20, (I div 10) * 10, 18, 8);
    FailIf(Panels[I].HandleNeeded() = nil);
  end;

  Hit := 0;
  for I := 0 to 9999 do
  begin
    H := Panels[I mod 300].Handle;
    Found := FindWinControl(H);
    if Found = Panels[I mod 300] then Inc(Hit);
  end;
  FailIf(Hit <> 10000);

  { Delete odd handles to create 150 tombstones, then re-register 150 new ones }
  for I := 0 to 299 do
  begin
    if (I and 1) = 1 then
    begin
      Panels[I].Free();
      Panels[I] := nil;
    end;
  end;
  for I := 0 to 299 do
  begin
    if (I and 1) = 0 then
      FailIf(FindWinControl(Panels[I].Handle) <> Panels[I])
    else
    begin
      Panels[I] := TPanel.Create(Frm);
      Panels[I].Parent := Frm;
      FailIf(Panels[I].HandleNeeded() = nil);
      FailIf(FindWinControl(Panels[I].Handle) <> Panels[I]);
    end;
  end;
  SetLength(Panels, 0);

  { 2. Stress cached TCanvas GDI Pen/Brush + TBitmap BMP I/O }
  Bmp := TBitmap.Create();
  Bmp.SetSize(256, 256);
  for I := 0 to 4999 do
  begin
    Bmp.Canvas.Brush.Color := RGB(UInt8(I and $FF), UInt8((I * 3) and $FF), 180);
    Bmp.Canvas.Pen.Color := RGB(20, 40, 80);
    Bmp.Canvas.Rectangle((I * 7) and 220, (I * 5) and 220, ((I * 7) and 220) + 24, ((I * 5) and 220) + 24);
  end;
  Bmp.SetPixel(10, 20, RGB(12, 180, 95));

  SetLength(WBuf, 512);
  N := GetTempPathW(512, @WBuf[0]);
  FailIf(N = 0);
  TmpBmp := WideToUtf8(@WBuf[0], Int(N)) + 'pascal_gui_stress.bmp';
  FailIf(not Bmp.SaveToFile(TmpBmp));

  Bmp2 := TBitmap.Create();
  try
    FailIf(not Bmp2.LoadFromFile(TmpBmp));
    FailIf((Bmp2.Width <> 256) or (Bmp2.Height <> 256));
    FailIf(Bmp2.GetPixel(10, 20) <> RGB(12, 180, 95));
  finally
    Bmp2 := nil;
    WF := Utf8ToWide(TmpBmp);
    DeleteFileW(WidePtr(WF));
  end;
  Bmp := nil;

  { 3. Stress TValueListEditor (400 keys) }
  Vle := TValueListEditor.Create(Frm);
  for I := 1 to 400 do
    Vle.InsertRow('K_' + IntToStrTiny(I), 'Val_' + IntToStrTiny(I * 2));
  FailIf(Vle.KeyCount() <> 400);
  FailIf(Vle.GetValue('K_250') <> 'Val_500');
  for I := 1 to 100 do
    Vle.DeleteRow(1);
  FailIf(Vle.KeyCount() <> 300);
  Vle := nil;

  { Clean ARC teardown }
  Found := nil;
  Application.MainForm := nil;
  Frm := nil;
  Application := nil;
  Screen := nil;
end.
