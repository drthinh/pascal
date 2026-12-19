{$APPTYPE GUI}
{
  Example 21: Paint & WIC Image Studio (libgui.a + libcoreui.a)
  Uses: TBitmap, TCanvas, TPaintBox, TColorBox, TColorDialog, TTrackBar, TSpinEdit,
        TRadioGroup, TScrollBox, TImage (WIC), TOpenPictureDialog, TSavePictureDialog,
        TClipboard.SetBitmap, TUiDockLayout, TUiSplitLayout.
}
program PaintImageStudioApp;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  ui.theme,
  ui.layout;

type
  TPaintStudioForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    TopBar: TUiFlexLayout;
    ColorPick: TColorBox;
    SpinSize: TSpinEdit;
    TrackAlpha: TTrackBar;
    BtnDrawShapes: TButton;
    BtnClear: TButton;
    BtnSaveLoad: TButton;

    SplitView: TUiSplitLayout;
    LeftStack: TUiStackLayout;
    ToolGroup: TRadioGroup;
    ImgPreview: TImage;

    CanvasScroll: TScrollBox;
    PaintArea: TPaintBox;

    SurfaceBmp: TBitmap;
    Drawing: Boolean;
    LastX, LastY: Int32;
    OpenPicDlg: TOpenPictureDialog;
    SavePicDlg: TSavePictureDialog;
    ColorDlg: TColorDialog;
    PaintCount: Int32;

    procedure BuildUi;
    procedure ClearEvents;
    procedure DrawDemoShapes;
    procedure HandlePaintArea(Sender: TObject);
    procedure HandleMouseDown(Sender: TObject; AButton: TMouseButton; AShift: TShiftState; AX, AY: Int32);
    procedure HandleMouseMove(Sender: TObject; AShift: TShiftState; AX, AY: Int32);
    procedure HandleMouseUp(Sender: TObject; AButton: TMouseButton; AShift: TShiftState; AX, AY: Int32);
    procedure HandleDrawDemoClick(Sender: TObject);
    procedure HandleClearClick(Sender: TObject);
    procedure HandleSaveLoadClick(Sender: TObject);
  end;

procedure TPaintStudioForm.BuildUi;
begin
  Width := 980;
  Height := 640;
  Position := poScreenCenter;
  Caption := 'Paint & Image Studio — TBitmap + TPaintBox + TImage WIC';

  SurfaceBmp := TBitmap.Create();
  SurfaceBmp.SetSize(560, 420);
  SurfaceBmp.Clear(clWhite);

  OpenPicDlg := TOpenPictureDialog.Create(Self);
  SavePicDlg := TSavePictureDialog.Create(Self);
  ColorDlg := TColorDialog.Create(Self);

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(10);
  RootDock.Gap := 10;

  TopBar := TUiFlexLayout.Create(Self);
  TopBar.Parent := RootDock;
  TopBar.Height := 36;
  TopBar.Gap := 8;

  ColorPick := TColorBox.Create(Self); ColorPick.Parent := TopBar; ColorPick.Selected := RGB(0, 120, 212);
  TopBar.AddFixed(ColorPick, 160);

  SpinSize := TSpinEdit.Create(Self); SpinSize.Parent := TopBar; SpinSize.MinValue := 1; SpinSize.MaxValue := 24; SpinSize.Value := 3;
  TopBar.AddFixed(SpinSize, 75);

  TrackAlpha := TTrackBar.Create(Self); TrackAlpha.Parent := TopBar; TrackAlpha.Min := 1; TrackAlpha.Max := 100; TrackAlpha.Position := 80;
  TopBar.AddFixed(TrackAlpha, 140);

  BtnDrawShapes := TButton.Create(Self); BtnDrawShapes.Parent := TopBar; BtnDrawShapes.Caption := 'Demo Shapes';
  BtnDrawShapes.OnClick := @Self.HandleDrawDemoClick;
  TopBar.AddFixed(BtnDrawShapes, 110);

  BtnClear := TButton.Create(Self); BtnClear.Parent := TopBar; BtnClear.Caption := 'Clear';
  BtnClear.OnClick := @Self.HandleClearClick;
  TopBar.AddFixed(BtnClear, 80);

  BtnSaveLoad := TButton.Create(Self); BtnSaveLoad.Parent := TopBar; BtnSaveLoad.Caption := 'Sync Preview';
  BtnSaveLoad.OnClick := @Self.HandleSaveLoadClick;
  TopBar.AddFixed(BtnSaveLoad, 110);

  TopBar.AddSpacer(1.0);
  RootDock.DockTop(TopBar);

  SplitView := TUiSplitLayout.Create(Self);
  SplitView.Parent := RootDock;
  SplitView.Orientation := uoHorizontal;
  SplitView.Ratio := 0.28;
  SplitView.MinPane1 := 200;

  LeftStack := TUiStackLayout.Create(Self);
  LeftStack.Parent := SplitView.Pane1;
  LeftStack.Align := alClient;
  LeftStack.Orientation := uoVertical;
  LeftStack.SetPadding(8);
  LeftStack.Gap := 10;

  ToolGroup := TRadioGroup.Create(Self);
  ToolGroup.Parent := LeftStack;
  ToolGroup.Height := 150;
  ToolGroup.Caption := 'Drawing Tool';
  ToolGroup.AddItem('Freehand Pen');
  ToolGroup.AddItem('Rectangle');
  ToolGroup.AddItem('RoundRect');
  ToolGroup.AddItem('Ellipse');
  ToolGroup.ItemIndex := 0;

  ImgPreview := TImage.Create(Self);
  ImgPreview.Parent := LeftStack;
  ImgPreview.Height := 190;
  ImgPreview.Stretch := True;
  ImgPreview.Proportional := True;
  ImgPreview.Center := True;

  CanvasScroll := TScrollBox.Create(Self);
  CanvasScroll.Parent := SplitView.Pane2;
  CanvasScroll.Align := alClient;
  CanvasScroll.HorzRange := 600;
  CanvasScroll.VertRange := 460;

  PaintArea := TPaintBox.Create(Self);
  PaintArea.Parent := CanvasScroll;
  PaintArea.SetBounds(12, 12, 560, 420);
  PaintArea.OnPaint := @Self.HandlePaintArea;
  PaintArea.OnMouseDown := @Self.HandleMouseDown;
  PaintArea.OnMouseMove := @Self.HandleMouseMove;
  PaintArea.OnMouseUp := @Self.HandleMouseUp;

  DrawDemoShapes();
  RootDock.DockCenter(SplitView);
  Realign();
end;

procedure TPaintStudioForm.ClearEvents;
begin
  PaintArea.OnPaint := nil;
  PaintArea.OnMouseDown := nil;
  PaintArea.OnMouseMove := nil;
  PaintArea.OnMouseUp := nil;
  BtnDrawShapes.OnClick := nil;
  BtnClear.OnClick := nil;
  BtnSaveLoad.OnClick := nil;
end;

procedure TPaintStudioForm.DrawDemoShapes;
var
  C: TCanvas;
begin
  C := SurfaceBmp.Canvas;
  C.Pen.Color := ColorPick.Selected;
  C.Pen.Width := SpinSize.Value;
  C.Brush.Color := RGB(230, 242, 255);
  C.RoundRect(24, 24, 220, 140, 14, 14);
  C.Brush.Color := RGB(220, 252, 231);
  C.Pen.Color := RGB(16, 185, 129);
  C.Ellipse(250, 24, 420, 140);
  C.Font.Color := RGB(30, 41, 59);
  C.Font.Bold := True;
  C.TextOut(40, 72, 'TBitmap Double-Buffered');
  PaintArea.Invalidate();
end;

procedure TPaintStudioForm.HandlePaintArea(Sender: TObject);
begin
  Inc(PaintCount);
  PaintArea.Canvas.Draw(0, 0, SurfaceBmp);
end;

procedure TPaintStudioForm.HandleMouseDown(Sender: TObject; AButton: TMouseButton; AShift: TShiftState; AX, AY: Int32);
var
  C: TCanvas;
begin
  if AButton <> mbLeft then Exit;
  Drawing := True;
  LastX := AX;
  LastY := AY;
  C := SurfaceBmp.Canvas;
  C.Pen.Color := ColorPick.Selected;
  C.Pen.Width := SpinSize.Value;
  if ToolGroup.ItemIndex = 1 then C.Rectangle(AX - 24, AY - 18, AX + 24, AY + 18)
  else if ToolGroup.ItemIndex = 2 then C.RoundRect(AX - 24, AY - 18, AX + 24, AY + 18, 8, 8)
  else if ToolGroup.ItemIndex = 3 then C.Ellipse(AX - 20, AY - 20, AX + 20, AY + 20);
  PaintArea.Invalidate();
end;

procedure TPaintStudioForm.HandleMouseMove(Sender: TObject; AShift: TShiftState; AX, AY: Int32);
begin
  if Drawing and (ToolGroup.ItemIndex = 0) then
  begin
    SurfaceBmp.Canvas.Pen.Color := ColorPick.Selected;
    SurfaceBmp.Canvas.Pen.Width := SpinSize.Value;
    SurfaceBmp.Canvas.MoveTo(LastX, LastY);
    SurfaceBmp.Canvas.LineTo(AX, AY);
    LastX := AX;
    LastY := AY;
    PaintArea.Invalidate();
  end;
end;

procedure TPaintStudioForm.HandleMouseUp(Sender: TObject; AButton: TMouseButton; AShift: TShiftState; AX, AY: Int32);
begin
  Drawing := False;
end;

procedure TPaintStudioForm.HandleDrawDemoClick(Sender: TObject);
begin
  DrawDemoShapes();
end;

procedure TPaintStudioForm.HandleClearClick(Sender: TObject);
begin
  SurfaceBmp.Clear(clWhite);
  PaintArea.Invalidate();
end;

procedure TPaintStudioForm.HandleSaveLoadClick(Sender: TObject);
var
  TmpBmp: string;
begin
  TmpBmp := ExtractFilePath(Application.ExeName()) + 'studio_preview_tmp.bmp';
  if SurfaceBmp.SaveToFile(TmpBmp) then
  begin
    ImgPreview.LoadFromFile(TmpBmp);
    DeleteFile(TmpBmp);
  end;
end;

procedure RunApp;
var
  F: TPaintStudioForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  F := TPaintStudioForm.Create(nil);
  try
    F.BuildUi();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.PaintArea.Refresh();
      F.HandleSaveLoadClick(nil);
      if (F.PaintCount <= 0) or (F.ImgPreview.PictureWidth <> 560) or
        (F.ImgPreview.PictureHeight <> 420) then
      begin
        WriteLn('FAIL: paint_image_studio self-test');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('PAINT_STUDIO_OK paints=', F.PaintCount,
        ' bmp=', F.ImgPreview.PictureWidth, 'x', F.ImgPreview.PictureHeight);
    end
    else
    begin
      Application.MainForm := F;
      Application.Run();
      F.ClearEvents();
    end;
  finally
    if F.SurfaceBmp <> nil then F.SurfaceBmp.Free();
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Paint & Image Studio';
  RunApp();
end.
