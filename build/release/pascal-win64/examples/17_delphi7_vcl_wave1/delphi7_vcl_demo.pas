{$APPTYPE GUI}
{$R card_frame.frm}
{
  Example 17: Delphi 7 VCL Wave 1 in libgui.a
  Demonstrates:
   1. TFrame + frm2pas v1.4.0 (reusable two-instance card_frame.frm)
   2. TDrawGrid (custom OnDrawCell color bars + CellRect / MouseToCell / MoveSel)
   3. TColorBox (owner-drawn 16 standard + custom color swatches)
   4. TApplicationEvents (OnIdle, OnHint, OnException)
   5. TPrinter (gui.printers) + TPrinterSetupDialog
   6. TWinControl.AcceptDropFiles & OnDropFiles (on native TListBox child)
   7. TListView Virtual Mode (OwnerData + VirtualCount = 10000 + OnData)
   8. Multi-format PNG loading via WIC in TBitmap & TImage + TOpenPictureDialog
}
program Delphi7VclDemo;

uses
  SysUtils,
  Classes,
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
  gui.printers,
  ui.theme,
  ui.layout,
  card_frame_ui;

const
  TEST_PNG_BYTES: array[0..76] of UInt8 = (
    $89, $50, $4E, $47, $0D, $0A, $1A, $0A, $00, $00, $00, $0D, $49, $48, $44, $52,
    $00, $00, $00, $02, $00, $00, $00, $02, $08, $02, $00, $00, $00, $FD, $D4, $9A,
    $73, $00, $00, $00, $14, $49, $44, $41, $54, $78, $9C, $63, $F8, $CF, $C0, $C0,
    $00, $C2, $0C, $FF, $FF, $FF, $67, $00, $00, $1E, $EF, $04, $FC, $A3, $C8, $B4,
    $F7, $00, $00, $00, $00, $49, $45, $4E, $44, $AE, $42, $60, $82
  );

type
  TMetricFrame = class(TCardFrameBase)
  public
    PingCount: Int32;
    procedure OnFrameAction(Sender: TObject); override;
  end;

  TWave1Form = class(TForm)
  public
    RootDock: TUiDockLayout;
    TopBar: TUiFlexLayout;
    ColorPick: TColorBox;
    BtnSetupPrint: TButton;
    BtnTriggerErr: TButton;
    LblHintStatus: TLabel;
    FramesGrid: TUiGridLayout;
    FrameA: TMetricFrame;
    FrameB: TMetricFrame;
    WorkGrid: TUiGridLayout;
    DrawGrid: TDrawGrid;
    VirtualList: TListView;
    RightPanel: TPanel;
    ImgPreview: TImage;
    DropList: TListBox;
    AppEv: TApplicationEvents;
    PrinterSetupDlg: TPrinterSetupDialog;
    OpenPicDlg: TOpenPictureDialog;
    DrawCellHits: Int32;
    IdleTicks: Int32;
    CapturedErr: string;
    CapturedHint: string;
    procedure BuildUi;
    procedure ClearEvents;
    procedure HandleColorChange(Sender: TObject);
    procedure HandleDrawCell(Sender: TObject; ACol, ARow: Int32;
      ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates);
    procedure HandleLvData(Sender: TObject; ARow, ACol: Int32;
      var AText: string; var AImageIdx: Int32);
    procedure HandleDropFiles(Sender: TObject; AFiles: TStringItems);
    procedure HandlePrinterSetupClick(Sender: TObject);
    procedure HandleTriggerErrClick(Sender: TObject);
    procedure HandleIdle(Sender: TObject; var Done: Boolean);
    procedure HandleException(Sender: TObject; const AMessage: string);
    procedure HandleHint(Sender: TObject; const AHint: string);
  end;

procedure TMetricFrame.OnFrameAction(Sender: TObject);
begin
  Inc(PingCount);
  LblDesc.Caption := 'Frame ping count: ' + IntToStr(PingCount);
end;

procedure TWave1Form.BuildUi;
begin
  Width := 980;
  Height := 660;
  Position := poScreenCenter;
  Caption := 'Delphi 7 VCL Wave 1 Demo (TFrame, TDrawGrid, TColorBox, TPrinter, WIC PNG)';
  Color := clBtnFace;

  AppEv := TApplicationEvents.Create(Self);
  AppEv.OnIdle := @Self.HandleIdle;
  AppEv.OnException := @Self.HandleException;
  AppEv.OnHint := @Self.HandleHint;

  PrinterSetupDlg := TPrinterSetupDialog.Create(Self);
  OpenPicDlg := TOpenPictureDialog.Create(Self);

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(12);
  RootDock.Gap := 10;

  TopBar := TUiFlexLayout.Create(Self);
  TopBar.Parent := RootDock;
  TopBar.Height := 34;
  TopBar.Gap := 10;

  ColorPick := TColorBox.Create(Self);
  ColorPick.Parent := TopBar;
  ColorPick.AddColor('Brand Blue', RGB(0, 120, 212));
  ColorPick.Selected := RGB(0, 120, 212);
  ColorPick.OnChange := @Self.HandleColorChange;
  TopBar.AddFixed(ColorPick, 180);

  BtnSetupPrint := TButton.Create(Self);
  BtnSetupPrint.Parent := TopBar;
  BtnSetupPrint.Caption := 'Printer Setup...';
  BtnSetupPrint.OnClick := @Self.HandlePrinterSetupClick;
  TopBar.AddFixed(BtnSetupPrint, 125);

  BtnTriggerErr := TButton.Create(Self);
  BtnTriggerErr.Parent := TopBar;
  BtnTriggerErr.Caption := 'Test Exception Event';
  BtnTriggerErr.OnClick := @Self.HandleTriggerErrClick;
  TopBar.AddFixed(BtnTriggerErr, 150);

  LblHintStatus := TLabel.Create(Self);
  LblHintStatus.Parent := TopBar;
  LblHintStatus.Caption := 'Printers detected: ' + IntToStr(Printer().Printers.Count());
  TopBar.AddFlex(LblHintStatus, 1.0);

  RootDock.DockTop(TopBar);

  FramesGrid := TUiGridLayout.Create(Self);
  FramesGrid.Parent := RootDock;
  FramesGrid.Height := 100;
  FramesGrid.Columns := 2;
  FramesGrid.SetColumnSpecs([1.0, 1.0]);
  FramesGrid.GapX := 12;

  FrameA := TMetricFrame.Create(Self);
  FrameA.Parent := FramesGrid;
  FrameA.LblTitle.Caption := 'Reusable TFrame #1 (CardFrameBase)';
  FramesGrid.PlaceCell(FrameA, 0, 0);

  FrameB := TMetricFrame.Create(Self);
  FrameB.Parent := FramesGrid;
  FrameB.LblTitle.Caption := 'Reusable TFrame #2 (Independent State)';
  FramesGrid.PlaceCell(FrameB, 1, 0);

  RootDock.DockTop(FramesGrid);

  WorkGrid := TUiGridLayout.Create(Self);
  WorkGrid.Parent := RootDock;
  WorkGrid.Columns := 3;
  WorkGrid.SetColumnSpecs([1.15, 1.05, 0.9]);
  WorkGrid.GapX := 12;

  DrawGrid := TDrawGrid.Create(Self);
  DrawGrid.Parent := WorkGrid;
  DrawGrid.ColCount := 4;
  DrawGrid.RowCount := 6;
  DrawGrid.DefaultColWidth := 72;
  DrawGrid.DefaultRowHeight := 30;
  DrawGrid.OnDrawCell := @Self.HandleDrawCell;
  WorkGrid.PlaceCell(DrawGrid, 0, 0);

  VirtualList := TListView.Create(Self);
  VirtualList.Parent := WorkGrid;
  VirtualList.OwnerData := True;
  VirtualList.GridLines := True;
  VirtualList.RowSelect := True;
  VirtualList.AddColumn(0, 'Virtual Row', 120);
  VirtualList.AddColumn(1, 'Computed Value', 140);
  VirtualList.VirtualCount := 10000;
  VirtualList.OnData := @Self.HandleLvData;
  WorkGrid.PlaceCell(VirtualList, 1, 0);

  RightPanel := TPanel.Create(Self);
  RightPanel.Parent := WorkGrid;

  ImgPreview := TImage.Create(Self);
  ImgPreview.Parent := RightPanel;
  ImgPreview.Align := alTop;
  ImgPreview.Height := 160;
  ImgPreview.Stretch := True;
  ImgPreview.Proportional := True;
  ImgPreview.Center := True;

  DropList := TListBox.Create(Self);
  DropList.Parent := RightPanel;
  DropList.Align := alClient;
  DropList.AcceptDropFiles := True;
  DropList.OnDropFiles := @Self.HandleDropFiles;
  DropList.Items.Add('Drag and drop files here...');

  WorkGrid.PlaceCell(RightPanel, 2, 0);
  RootDock.DockCenter(WorkGrid);

  Realign();
end;

procedure TWave1Form.ClearEvents;
begin
  ColorPick.OnChange := nil;
  BtnSetupPrint.OnClick := nil;
  BtnTriggerErr.OnClick := nil;
  DrawGrid.OnDrawCell := nil;
  VirtualList.OnData := nil;
  DropList.OnDropFiles := nil;
  AppEv.OnIdle := nil;
  AppEv.OnException := nil;
  AppEv.OnHint := nil;
end;

procedure TWave1Form.HandleColorChange(Sender: TObject);
begin
  DrawGrid.Invalidate();
  LblHintStatus.Caption := 'Selected Color RGB=' + IntToStr(ColorPick.Selected);
end;

procedure TWave1Form.HandleDrawCell(Sender: TObject; ACol, ARow: Int32;
  ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates);
var
  BarW: Int32;
begin
  Inc(DrawCellHits);
  if gdFixed in AState then
  begin
    DrawGrid.Canvas.Font.Color := RGB(45, 52, 64);
    DrawGrid.Canvas.TextRect(ALeft + 4, ATop + 2, ARight - 4, ABottom - 2,
      'C' + IntToStr(ACol) + ',R' + IntToStr(ARow), DT_CENTER or DT_VCENTER or DT_SINGLELINE);
  end
  else
  begin
    BarW := ((ACol * 3 + ARow * 7) mod 50) + 12;
    if BarW > (ARight - ALeft - 10) then BarW := ARight - ALeft - 10;
    if BarW > 4 then
    begin
      DrawGrid.Canvas.Brush.Color := ColorPick.Selected;
      DrawGrid.Canvas.FillRect(ALeft + 5, ATop + 7, ALeft + 5 + BarW, ABottom - 7);
    end;
  end;
end;

procedure TWave1Form.HandleLvData(Sender: TObject; ARow, ACol: Int32;
  var AText: string; var AImageIdx: Int32);
begin
  if ACol = 0 then AText := 'Item #' + IntToStr(ARow)
  else AText := 'VCL_' + IntToStr(ARow * 17);
end;

procedure TWave1Form.HandleDropFiles(Sender: TObject; AFiles: TStringItems);
var
  I: Int32;
begin
  if AFiles = nil then Exit;
  DropList.Items.Clear();
  for I := 0 to AFiles.Count() - 1 do
    DropList.Items.Add(AFiles.GetString(I));
end;

procedure TWave1Form.HandlePrinterSetupClick(Sender: TObject);
begin
  PrinterSetupDlg.Execute();
end;

procedure TWave1Form.HandleTriggerErrClick(Sender: TObject);
begin
  Application.HandleException(Self, 'Simulated handled exception via TApplicationEvents');
end;

procedure TWave1Form.HandleIdle(Sender: TObject; var Done: Boolean);
begin
  Inc(IdleTicks);
  Done := True;
end;

procedure TWave1Form.HandleException(Sender: TObject; const AMessage: string);
begin
  CapturedErr := AMessage;
  LblHintStatus.Caption := 'Captured: ' + AMessage;
end;

procedure TWave1Form.HandleHint(Sender: TObject; const AHint: string);
begin
  CapturedHint := AHint;
  LblHintStatus.Caption := 'Hint: ' + AHint;
end;

procedure WriteTempPng(const APath: string);
var
  FH: Pointer;
  Written: UInt32;
  WPath: TWideBuf;
begin
  WPath := Utf8ToWide(APath);
  FH := CreateFileW(WidePtr(WPath), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) <> -1 then
  begin
    try
      Written := 0;
      WriteFile(FH, @TEST_PNG_BYTES[0], Length(TEST_PNG_BYTES), @Written, nil);
    finally
      CloseHandle(FH);
    end;
  end;
end;

procedure DeleteTempFile(const APath: string);
begin
  DeleteFile(APath);
end;

procedure RunApp;
var
  Form: TWave1Form;
  IsTest: Boolean;
  Bmp: TBitmap;
  TempPng: string;
  CL, CT, CR, CB, HitC, HitR: Int32;
begin
  IsTest := CmdLineHasArg('--test');
  Printer().RefreshPrinters();

  Form := TWave1Form.Create(nil);
  try
    Form.BuildUi();
    if IsTest then
    begin
      Form.Show();
      Application.ProcessMessages();

      { 1. Verify two TFrame instances compiled via frm2pas v1.4.0 }
      Form.FrameA.BtnAction.Click();
      Form.FrameA.BtnAction.Click();
      Form.FrameB.BtnAction.Click();
      if (Form.FrameA.PingCount <> 2) or (Form.FrameB.PingCount <> 1) then
      begin
        WriteLn('FAIL: TFrame state mismatch');
        Halt(1);
      end;

      { 2. Verify TColorBox }
      if (Form.ColorPick.ColorCount <> 17) or (Form.ColorPick.Selected <> RGB(0, 120, 212)) then
      begin
        WriteLn('FAIL: TColorBox mismatch count=', Form.ColorPick.ColorCount);
        Halt(1);
      end;

      { 3. Verify TDrawGrid paint + CellRect + MouseToCell + MoveSel }
      Form.DrawGrid.Refresh();
      Application.ProcessMessages();
      if not Form.DrawGrid.CellRect(2, 3, CL, CT, CR, CB) then
      begin
        WriteLn('FAIL: TDrawGrid.CellRect');
        Halt(1);
      end;
      Form.DrawGrid.MouseToCell((CL + CR) div 2, (CT + CB) div 2, HitC, HitR);
      Form.DrawGrid.MoveSel(HitC, HitR);
      if (Form.DrawGrid.Col <> 2) or (Form.DrawGrid.Row <> 3) or (Form.DrawCellHits <= 0) then
      begin
        WriteLn('FAIL: TDrawGrid sel/draw');
        Halt(1);
      end;

      { 4. Verify TApplicationEvents }
      Application.TriggerIdle();
      Application.NotifyHint('Wave1 Hint Ready');
      Application.HandleException(Form, 'SafeTestError');
      if (Form.IdleTicks < 1) or (Form.CapturedHint <> 'Wave1 Hint Ready') or
         (Form.CapturedErr <> 'SafeTestError') then
      begin
        WriteLn('FAIL: TApplicationEvents');
        Halt(1);
      end;

      { 5. Verify Virtual TListView }
      if Form.VirtualList.GetItemCount() <> 10000 then
      begin
        WriteLn('FAIL: TListView VirtualCount');
        Halt(1);
      end;

      { 6. Verify WIC multi-format PNG decoding in TBitmap & TImage }
      TempPng := ExtractFilePath(Application.ExeName()) + 'wave1_test_tmp.png';
      WriteTempPng(TempPng);
      Bmp := TBitmap.Create();
      try
        if (not Bmp.LoadFromFile(TempPng)) or (Bmp.Width <> 2) or (Bmp.Height <> 2) then
        begin
          WriteLn('FAIL: WIC TBitmap PNG load');
          Halt(1);
        end;
        if (Bmp.GetPixel(0, 0) <> clRed) or (Bmp.GetPixel(1, 0) <> clLime) or
           (Bmp.GetPixel(0, 1) <> clBlue) or (Bmp.GetPixel(1, 1) <> clYellow) then
        begin
          WriteLn('FAIL: WIC PNG pixel colors mismatch');
          Halt(1);
        end;
        if (not Form.ImgPreview.LoadFromFile(TempPng)) or
           (Form.ImgPreview.PictureWidth <> 2) or (Form.ImgPreview.PictureHeight <> 2) then
        begin
          WriteLn('FAIL: TImage WIC PNG load');
          Halt(1);
        end;
        Form.ImgPreview.Refresh();
      finally
        Bmp.Free();
        DeleteTempFile(TempPng);
      end;

      Form.Hide();
      Form.ClearEvents();
      WriteLn('DELPHI7_WAVE1_OK frames=2 colors=', Form.ColorPick.ColorCount,
        ' draw_hits=', Form.DrawCellHits, ' printers=', Printer().Printers.Count(),
        ' vrows=', Form.VirtualList.GetItemCount());
    end
    else
    begin
      Application.MainForm := Form;
      Application.Run();
      Form.ClearEvents();
    end;
  finally
    Form.Free();
    ReleasePrinter();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Delphi 7 VCL Wave 1';
  RunApp();
end.
