(*
  Example 09: GUI 0.6.0 Showcase
  - Canonical directives: {$APPTYPE GUI}, {$R main_form.frm}, {$R app.rc}
  - TBitmap (32-bit DIB canvas + 24-bit BMP SaveToFile / LoadFromFile round-trip)
  - Cached TCanvas pens/brushes + TCanvas.StretchDraw
  - TValueListEditor, multi-panel TStatusBar, TListView.SmallImages, TCursor, TProgressBar.Marquee
*)
program canvas_editors;
{$APPTYPE GUI}
{$R main_form.frm}
{$R app.rc}

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui,
  main_form_ui;

function DeleteFileW(AFileName: Pointer): Int32; cdecl;
  external 'kernel32' name 'DeleteFileW';
function GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
  external 'kernel32' name 'GetTempPathW';

type
  TAppCanvasForm = class(TCanvasFormBase)
  private
    FImgList: TImageList;
    FBitmap: TBitmap;
    FReplaceDlg: TReplaceDialog;
    procedure RenderBitmapPattern(AAccent: TColor);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure PbCanvasPaint(Sender: TObject); override;
    procedure CmbThemeChange(Sender: TObject); override;
    procedure BtnActionClick(Sender: TObject); override;
    function RunSelfTest(): Boolean;
  end;

constructor TAppCanvasForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Position := poScreenCenter;
  Cursor := crArrow;
  PbCanvas.Cursor := crCross;
  BtnAction.Cursor := crHandPoint;

  CmbTheme.Style := csDropDownList;
  CmbTheme.Items.Add('Teal Accent');
  CmbTheme.Items.Add('Indigo Accent');
  CmbTheme.ItemIndex := 0;

  EdtLimit.MaxLength := 24;
  EdtLimit.Text := 'TBitmap + Editors';

  PrgWork.Marquee := True;

  VleConfig.KeyTitle := 'Component';
  VleConfig.ValueTitle := 'Capability';
  VleConfig.InsertRow('Library', GuiVersion());
  VleConfig.InsertRow('Graphics', 'TBitmap + Cached GDI');
  VleConfig.InsertRow('Lookup', 'O(1) HWND HashMap');

  FImgList := TImageList.Create(Self);
  FImgList.AddIcon(LoadIconW(nil, UInt64(IDI_APPLICATION)));

  LvItems.SmallImages := FImgList;
  LvItems.AddColumn(0, 'Feature', 210);
  LvItems.AddColumn(1, 'Details', 410);
  LvItems.AddRowImage('TBitmap', 0);
  LvItems.SetSubItem(0, 1, 'DIBSection canvas + BMP SaveToFile / LoadFromFile');
  LvItems.AddRowImage('TValueListEditor', 0);
  LvItems.SetSubItem(1, 1, 'Key/Value pairs with InsertRow / FindRow / DeleteRow');

  SbMain.SetPanels([200, 420, -1]);
  SbMain.SetPanelText(0, 'GUI 0.6.0');
  SbMain.SetPanelText(1, 'O(1) HWND Dispatch');
  SbMain.SetPanelText(2, 'Ready');

  FBitmap := TBitmap.Create();
  FBitmap.SetSize(160, 110);
  RenderBitmapPattern(RGB(15, 118, 110));

  FReplaceDlg := TReplaceDialog.Create(Self);
  FReplaceDlg.FindText := 'OldName';
  FReplaceDlg.ReplaceText := 'NewName';
end;

destructor TAppCanvasForm.Destroy;
begin
  FBitmap.Free();
  inherited Destroy();
end;

procedure TAppCanvasForm.RenderBitmapPattern(AAccent: TColor);
begin
  FBitmap.Clear(RGB(248, 250, 252));
  FBitmap.Canvas.Brush.Color := AAccent;
  FBitmap.Canvas.Pen.Color := RGB(15, 23, 42);
  FBitmap.Canvas.Pen.Width := 2;
  FBitmap.Canvas.RoundRect(12, 12, 148, 98, 10, 10);

  FBitmap.Canvas.Brush.Color := RGB(255, 255, 255);
  FBitmap.Canvas.Ellipse(26, 26, 76, 76);

  FBitmap.Canvas.Font.Color := clWhite;
  FBitmap.Canvas.Font.Bold := True;
  FBitmap.Canvas.TextOut(84, 42, 'BMP OK');

  { Exact pixel marker verified after BMP 24-bit save/load round-trip }
  FBitmap.SetPixel(4, 4, RGB(15, 118, 110));
end;

procedure TAppCanvasForm.PbCanvasPaint(Sender: TObject);
begin
  PbCanvas.Canvas.Brush.Color := RGB(241, 245, 249);
  PbCanvas.Canvas.FillRect(0, 0, PbCanvas.ClientWidth, PbCanvas.ClientHeight);
  PbCanvas.Canvas.StretchDraw(8, 8, PbCanvas.ClientWidth - 8, PbCanvas.ClientHeight - 8, FBitmap);
end;

procedure TAppCanvasForm.CmbThemeChange(Sender: TObject);
begin
  if CmbTheme.ItemIndex = 1 then
    RenderBitmapPattern(RGB(67, 56, 202))
  else
    RenderBitmapPattern(RGB(15, 118, 110));
  PbCanvas.Refresh();
  SbMain.SetPanelText(2, 'Theme #' + IntToStrTiny(CmbTheme.ItemIndex));
end;

procedure TAppCanvasForm.BtnActionClick(Sender: TObject);
begin
  RenderBitmapPattern(RGB(180, 83, 9));
  PbCanvas.Refresh();
  SbMain.SetPanelText(2, 'Bitmap Redrawn');
end;

function TAppCanvasForm.RunSelfTest(): Boolean;
var
  WBuf, WF: TWideBuf;
  N: UInt32;
  TmpBmp: string;
  Reloaded: TBitmap;
begin
  Result := False;
  if FBitmap.GetPixel(4, 4) <> RGB(15, 118, 110) then Exit(False);

  SetLength(WBuf, 512);
  N := GetTempPathW(512, @WBuf[0]);
  if N = 0 then Exit(False);
  TmpBmp := WideToUtf8(@WBuf[0], Int(N)) + 'pascal_sdk_bmp_test.bmp';

  if not FBitmap.SaveToFile(TmpBmp) then Exit(False);
  Reloaded := TBitmap.Create();
  try
    if not Reloaded.LoadFromFile(TmpBmp) then Exit(False);
    if (Reloaded.Width <> 160) or (Reloaded.Height <> 110) then Exit(False);
    if Reloaded.GetPixel(4, 4) <> RGB(15, 118, 110) then Exit(False);
  finally
    Reloaded.Free();
    WF := Utf8ToWide(TmpBmp);
    DeleteFileW(WidePtr(WF));
  end;

  if VleConfig.KeyCount() <> 3 then Exit(False);
  if VleConfig.FindRow('Graphics') <> 2 then Exit(False);
  if VleConfig.GetValue('Lookup') <> 'O(1) HWND HashMap' then Exit(False);
  VleConfig.SetValue('Extra', 'RuntimeOpt');
  if VleConfig.KeyCount() <> 4 then Exit(False);
  VleConfig.DeleteRow(4);
  if VleConfig.KeyCount() <> 3 then Exit(False);

  if LvItems.ItemCount <> 2 then Exit(False);
  if CmbTheme.ItemIndex <> 0 then Exit(False);
  if EdtLimit.MaxLength <> 24 then Exit(False);
  if BtnAction.Cursor <> crHandPoint then Exit(False);

  Result := True;
end;

var
  MainForm: TAppCanvasForm;
begin
  Application.Initialize();
  Application.Title := 'Canvas & Editors';
  MainForm := TAppCanvasForm.Create(nil);
  Application.MainForm := MainForm;

  if CmdLineHasArg('--test') then
  begin
    if not MainForm.RunSelfTest() then Halt(1);
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
  end
  else
  begin
    MainForm.Show();
    Application.Run();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
  end;
end.
