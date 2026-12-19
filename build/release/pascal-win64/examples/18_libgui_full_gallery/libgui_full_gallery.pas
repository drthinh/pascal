{$APPTYPE GUI}
{
  Example 18: Complete libgui.a Component Gallery (All 20 Units Showcase)
  Covers Standard, ComCtrls, Grids, Containers/Graphics, Dialogs/Printer, Direct2D,
  Actions/Menus/ToolBar/TrayIcon/ToolTip/IniFile/Registry/Clipboard/ApplicationEvents.
}
program LibGuiFullGallery;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.buttons,
  gui.extctrls,
  gui.actnlist,
  gui.grids,
  gui.comctrls,
  gui.forms,
  gui.dialogs,
  gui.printers,
  gui.inifiles,
  gui.shell,
  gui.mask,
  gui.d2d,
  gui;

type
  TGalleryFrame = class(TFrame)
  public
    LblInfo: TLabel;
    BtnInside: TButton;
    ClickedCount: Int32;
    constructor Create(AOwner: TComponent); override;
    procedure HandleBtnClick(Sender: TObject);
  end;

  TGalleryForm = class(TForm)
  public
    MainMenu1: TMainMenu;
    Popup1: TPopupMenu;
    ActList1: TActionList;
    ActAbout: TAction;
    AppEvents1: TApplicationEvents;
    Tray1: TTrayIcon;
    Tip1: TToolTip;
    ImgList1: TImageList;
    Timer1: TTimer;

    TopBar: TToolBar;
    BtnTbAbout: TToolButton;
    BtnTbNextTab: TToolButton;
    Status1: TStatusBar;
    Pages: TPageControl;

    { Tab 1: Standard Controls }
    TabStd: TTabSheet;
    LblStd: TLabel;
    StText: TStaticText;
    EdStd: TEdit;
    LedStd: TLabeledEdit;
    MaskEd: TMaskEdit;
    MemoStd: TMemo;
    BtnStd: TButton;
    BitBtnOk: TBitBtn;
    SpdBtn: TSpeedButton;
    SplitBtn: TSplitButton;
    CmdLink: TCommandLink;
    ChkStd: TCheckBox;
    RbStd: TRadioButton;
    GrpBox: TGroupBox;
    RadioGrp: TRadioGroup;
    LbStd: TListBox;
    ChkList: TCheckListBox;
    ComboStd: TComboBox;
    SbStd: TScrollBar;
    ColorBox1: TColorBox;

    { Tab 2: ComCtrls }
    TabCom: TTabSheet;
    ProgBar: TProgressBar;
    TrackBar1: TTrackBar;
    SpinBuddy: TEdit;
    UpDown1: TUpDown;
    SpinEd: TSpinEdit;
    DatePick: TDateTimePicker;
    MonthCal: TMonthCalendar;
    HotKey1: THotKey;
    LinkLbl: TLinkLabel;
    IpEdit: TIPAddressEdit;
    ComboEx: TComboBoxEx;
    HdrCtrl: THeaderControl;
    TabCtrl1: TTabControl;
    RichEd: TRichEdit;

    { Tab 3: Grids & Views }
    TabGrid: TTabSheet;
    LvVirt: TListView;
    TvNodes: TTreeView;
    StrGrid: TStringGrid;
    DrawGrid1: TDrawGrid;
    VleProps: TValueListEditor;

    { Tab 4: Containers & Graphics }
    TabCont: TTabSheet;
    LeftSplitPane: TPanel;
    Split1: TSplitter;
    RightScroll: TScrollBox;
    Bevel1: TBevel;
    Shape1: TShape;
    Stack1: TStackPanel;
    Flow1: TFlowPanel;
    GridPan: TGridPanel;
    Cards1: TCardPanel;
    Collap1: TCollapsiblePanel;
    PaintBox1: TPaintBox;
    Image1: TImage;
    Frame1: TGalleryFrame;
    Pager1: TPager;
    ReBar1: TReBar;

    { Tab 5: Dialogs, Printer & System }
    TabDlg: TTabSheet;
    OpenDlg: TOpenDialog;
    SaveDlg: TSaveDialog;
    OpenPicDlg: TOpenPictureDialog;
    SavePicDlg: TSavePictureDialog;
    ColorDlg: TColorDialog;
    FontDlg: TFontDialog;
    FindDlg: TFindDialog;
    RepDlg: TReplaceDialog;
    PrintDlg: TPrintDialog;
    PageSetupDlg: TPageSetupDialog;
    PrinterSetupDlg: TPrinterSetupDialog;
    TaskDlg: TTaskDialog;
    BtnTestTaskDlg: TButton;
    MemoSys: TMemo;

    { Tab 6: Direct2D & Drag-Drop }
    TabD2D: TTabSheet;
    D2DBox: TD2DPaintBox;
    DropBox: TListBox;

    PaintHits: Int32;
    D2DHits: Int32;
    DrawCellHits: Int32;

    procedure BuildGallery;
    procedure ClearEvents;
    procedure HandleAbout(Sender: TObject);
    procedure HandleNextTab(Sender: TObject);
    procedure HandlePaintBox(Sender: TObject);
    procedure HandleD2DPaint(Sender: TObject);
    procedure HandleDrawCell(Sender: TObject; ACol, ARow: Int32;
      ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates);
    procedure HandleLvData(Sender: TObject; ARow, ACol: Int32;
      var AText: string; var AImageIdx: Int32);
    procedure HandleDropFiles(Sender: TObject; AFiles: TStringItems);
    procedure HandleTaskDlgClick(Sender: TObject);
    procedure HandleIdle(Sender: TObject; var Done: Boolean);
  end;

constructor TGalleryFrame.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 220;
  Height := 72;
  Color := RGB(236, 244, 255);
  LblInfo := TLabel.Create(Self);
  LblInfo.Parent := Self;
  LblInfo.SetBounds(8, 8, 200, 20);
  LblInfo.Caption := 'TFrame Reusable Card';
  BtnInside := TButton.Create(Self);
  BtnInside.Parent := Self;
  BtnInside.SetBounds(8, 34, 120, 28);
  BtnInside.Caption := 'Ping TFrame';
  BtnInside.OnClick := @Self.HandleBtnClick;
end;

procedure TGalleryFrame.HandleBtnClick(Sender: TObject);
begin
  Inc(ClickedCount);
  LblInfo.Caption := 'TFrame clicks: ' + IntToStr(ClickedCount);
end;

procedure TGalleryForm.BuildGallery;
var
  MFile, MHelp, PItem: TMenuItem;
  RootN: Pointer;
  C1, C2: TPanel;
  B1, B2, B3: TButton;
  Ini: TMemIniFile;
  RbHostEdit: TEdit;
  PagerChild: TPanel;
  PB1, PB2: TButton;
begin
  Width := 1080;
  Height := 740;
  Position := poScreenCenter;
  Caption := 'libgui.a Full Component Gallery (All 20 Units)';

  AppEvents1 := TApplicationEvents.Create(Self);
  AppEvents1.OnIdle := @Self.HandleIdle;

  ActList1 := TActionList.Create(Self);
  ActAbout := ActList1.AddAction('About Gallery');
  ActAbout.OnExecute := @Self.HandleAbout;

  MainMenu1 := TMainMenu.Create(Self);
  MFile := MainMenu1.AddMenu('&File');
  MFile.AddItem('Next Tab', @Self.HandleNextTab);
  MFile.AddSeparator();
  MHelp := MainMenu1.AddMenu('&Help');
  MHelp.AddItem('About...', @Self.HandleAbout);
  Menu := MainMenu1;

  Popup1 := TPopupMenu.Create(Self);
  PItem := Popup1.AddItem('Gallery Action', @Self.HandleAbout);
  PopupMenu := Popup1;

  Tray1 := TTrayIcon.Create(Self);
  Tray1.Hint := 'libgui.a Full Gallery';
  Tray1.IconHandle := LoadAppExeIcon(True);

  ImgList1 := TImageList.Create(Self);
  ImgList1.AddIcon(LoadAppExeIcon(True));

  Timer1 := TTimer.Create(Self);
  Timer1.Interval := 1000;
  Timer1.Enabled := False;

  TopBar := TToolBar.Create(Self);
  TopBar.Parent := Self;
  TopBar.Align := alTop;
  BtnTbAbout := TopBar.AddButton('About', @Self.HandleAbout);
  TopBar.AddSeparator();
  BtnTbNextTab := TopBar.AddButton('Next Tab', @Self.HandleNextTab);

  Status1 := TStatusBar.Create(Self);
  Status1.Parent := Self;
  Status1.Align := alBottom;
  Status1.SetPanels([220, 260, -1]);
  Status1.SetPanelText(0, 'libgui.a (20 units)');
  Status1.SetPanelText(1, 'ComCtl6 + PerMonitorV2');
  Status1.SetPanelText(2, 'Ready');

  Pages := TPageControl.Create(Self);
  Pages.Parent := Self;
  Pages.Align := alClient;

  { Tab 1: Standard }
  TabStd := Pages.AddPage('1. Standard');
  LblStd := TLabel.Create(Self); LblStd.Parent := TabStd; LblStd.SetBounds(14, 14, 160, 20); LblStd.Caption := 'TLabel + TStaticText:';
  StText := TStaticText.Create(Self); StText.Parent := TabStd; StText.SetBounds(180, 14, 160, 20); StText.Caption := 'StaticText Sample';
  EdStd := TEdit.Create(Self); EdStd.Parent := TabStd; EdStd.SetBounds(14, 42, 180, 24); EdStd.TextHint := 'TEdit with TextHint...';
  LedStd := TLabeledEdit.Create(Self); LedStd.Parent := TabStd; LedStd.SetBounds(210, 42, 180, 44); LedStd.Caption := 'TLabeledEdit';
  MaskEd := TMaskEdit.Create(Self); MaskEd.Parent := TabStd; MaskEd.SetBounds(410, 42, 150, 24); MaskEd.EditMask := '0000-AA'; MaskEd.Text := '2026-OK';
  BtnStd := TButton.Create(Self); BtnStd.Parent := TabStd; BtnStd.SetBounds(14, 96, 130, 30); BtnStd.Caption := 'TButton'; BtnStd.ElevationRequired := True;
  BitBtnOk := TBitBtn.Create(Self); BitBtnOk.Parent := TabStd; BitBtnOk.SetBounds(154, 96, 100, 30); BitBtnOk.Kind := bkOK;
  SpdBtn := TSpeedButton.Create(Self); SpdBtn.Parent := TabStd; SpdBtn.SetBounds(264, 96, 110, 30); SpdBtn.Caption := 'TSpeedButton'; SpdBtn.Flat := True;
  SplitBtn := TSplitButton.Create(Self); SplitBtn.Parent := TabStd; SplitBtn.SetBounds(384, 96, 130, 30); SplitBtn.Caption := 'TSplitButton';
  CmdLink := TCommandLink.Create(Self); CmdLink.Parent := TabStd; CmdLink.SetBounds(524, 90, 220, 44); CmdLink.Caption := 'TCommandLink'; CmdLink.Note := 'Vista+ link';
  ChkStd := TCheckBox.Create(Self); ChkStd.Parent := TabStd; ChkStd.SetBounds(14, 142, 130, 22); ChkStd.Caption := 'TCheckBox'; ChkStd.Checked := True;
  RbStd := TRadioButton.Create(Self); RbStd.Parent := TabStd; RbStd.SetBounds(154, 142, 130, 22); RbStd.Caption := 'TRadioButton'; RbStd.Checked := True;
  GrpBox := TGroupBox.Create(Self); GrpBox.Parent := TabStd; GrpBox.SetBounds(14, 174, 180, 120); GrpBox.Caption := 'TGroupBox';
  RadioGrp := TRadioGroup.Create(Self); RadioGrp.Parent := TabStd; RadioGrp.SetBounds(206, 174, 180, 120); RadioGrp.Caption := 'TRadioGroup';
  RadioGrp.AddItem('Option A'); RadioGrp.AddItem('Option B'); RadioGrp.ItemIndex := 0;
  LbStd := TListBox.Create(Self); LbStd.Parent := TabStd; LbStd.SetBounds(398, 174, 160, 120); LbStd.Items.Add('TListBox Row 1'); LbStd.Items.Add('TListBox Row 2');
  ChkList := TCheckListBox.Create(Self); ChkList.Parent := TabStd; ChkList.SetBounds(570, 174, 170, 120); ChkList.AddItem('Checked Item', True); ChkList.AddItem('Unchecked', False);
  ComboStd := TComboBox.Create(Self); ComboStd.Parent := TabStd; ComboStd.SetBounds(14, 308, 180, 24); ComboStd.Items.Add('Combo Item 1'); ComboStd.Items.Add('Combo Item 2'); ComboStd.ItemIndex := 0;
  ColorBox1 := TColorBox.Create(Self); ColorBox1.Parent := TabStd; ColorBox1.SetBounds(206, 308, 180, 24); ColorBox1.Selected := clBlue;
  SbStd := TScrollBar.Create(Self); SbStd.Parent := TabStd; SbStd.SetBounds(398, 310, 180, 18); SbStd.Max := 100; SbStd.Position := 40;
  MemoStd := TMemo.Create(Self); MemoStd.Parent := TabStd; MemoStd.SetBounds(14, 348, 564, 140); MemoStd.Text := 'TMemo multi-line editor sample';

  Tip1 := TToolTip.Create(Self);
  Tip1.Balloon := True;
  Tip1.SetTitle('Tooltip', 1);
  Tip1.Attach(BtnStd, 'TButton with ElevationRequired icon');

  { Tab 2: ComCtrls }
  TabCom := Pages.AddPage('2. ComCtrls');
  ProgBar := TProgressBar.Create(Self); ProgBar.Parent := TabCom; ProgBar.SetBounds(14, 16, 240, 22); ProgBar.Position := 65;
  TrackBar1 := TTrackBar.Create(Self); TrackBar1.Parent := TabCom; TrackBar1.SetBounds(270, 14, 220, 32); TrackBar1.Position := 50;
  SpinBuddy := TEdit.Create(Self); SpinBuddy.Parent := TabCom; SpinBuddy.SetBounds(14, 56, 70, 24);
  UpDown1 := TUpDown.Create(Self); UpDown1.Parent := TabCom; UpDown1.SetBounds(84, 56, 20, 24); UpDown1.Associate := SpinBuddy; UpDown1.Position := 25;
  SpinEd := TSpinEdit.Create(Self); SpinEd.Parent := TabCom; SpinEd.SetBounds(120, 56, 90, 24); SpinEd.Value := 42;
  DatePick := TDateTimePicker.Create(Self); DatePick.Parent := TabCom; DatePick.SetBounds(226, 56, 150, 24); DatePick.SetDate(2026, 12, 14);
  HotKey1 := THotKey.Create(Self); HotKey1.Parent := TabCom; HotKey1.SetBounds(392, 56, 140, 24);
  IpEdit := TIPAddressEdit.Create(Self); IpEdit.Parent := TabCom; IpEdit.SetBounds(14, 96, 160, 24); IpEdit.SetAddressBytes(127, 0, 0, 1);
  ComboEx := TComboBoxEx.Create(Self); ComboEx.Parent := TabCom; ComboEx.SetBounds(190, 96, 170, 24); ComboEx.AddItem('ImageCombo Item 0', 0);
  LinkLbl := TLinkLabel.Create(Self); LinkLbl.Parent := TabCom; LinkLbl.SetBounds(380, 100, 200, 22); LinkLbl.Caption := '<a href="https://pascal">TLinkLabel Link</a>';
  MonthCal := TMonthCalendar.Create(Self); MonthCal.Parent := TabCom; MonthCal.SetBounds(14, 134, 240, 170);
  HdrCtrl := THeaderControl.Create(Self); HdrCtrl.Parent := TabCom; HdrCtrl.SetBounds(270, 134, 340, 26); HdrCtrl.AddSection('Section A', 140); HdrCtrl.AddSection('Section B', 180);
  TabCtrl1 := TTabControl.Create(Self); TabCtrl1.Parent := TabCom; TabCtrl1.SetBounds(270, 170, 340, 44); TabCtrl1.AddTab('Filter All'); TabCtrl1.AddTab('Active');
  RichEd := TRichEdit.Create(Self); RichEd.Parent := TabCom; RichEd.SetBounds(270, 224, 460, 200);
  RichEd.Append('TRichEdit formatted paragraph');
  RichEd.SetSelection(0, 9);
  RichEd.SetSelFormat(True, False, RGB(0, 102, 204), 'Segoe UI', 11);

  { Tab 3: Grids & Views }
  TabGrid := Pages.AddPage('3. Grids & Views');
  LvVirt := TListView.Create(Self); LvVirt.Parent := TabGrid; LvVirt.SetBounds(14, 14, 320, 230);
  LvVirt.OwnerData := True; LvVirt.SmallImages := ImgList1; LvVirt.GridLines := True;
  LvVirt.AddColumn(0, 'Virtual Name', 150); LvVirt.AddColumn(1, 'Value', 140);
  LvVirt.VirtualCount := 5000; LvVirt.OnData := @Self.HandleLvData;

  TvNodes := TTreeView.Create(Self); TvNodes.Parent := TabGrid; TvNodes.SetBounds(350, 14, 240, 230);
  RootN := TvNodes.AddChild(nil, 'SDK Root');
  TvNodes.AddChild(RootN, 'libgui.a');
  TvNodes.AddChild(RootN, 'libcoreui.a');

  StrGrid := TStringGrid.Create(Self); StrGrid.Parent := TabGrid; StrGrid.SetBounds(14, 260, 320, 190);
  StrGrid.SetCell(1, 1, 'TStringGrid');

  DrawGrid1 := TDrawGrid.Create(Self); DrawGrid1.Parent := TabGrid; DrawGrid1.SetBounds(350, 260, 320, 190);
  DrawGrid1.OnDrawCell := @Self.HandleDrawCell;

  VleProps := TValueListEditor.Create(Self); VleProps.Parent := TabGrid; VleProps.SetBounds(686, 14, 260, 436);
  VleProps.InsertRow('Compiler', 'Pascal Win64');
  VleProps.InsertRow('Units', '20');

  { Tab 4: Containers & Graphics }
  TabCont := Pages.AddPage('4. Containers & Graphics');
  LeftSplitPane := TPanel.Create(Self); LeftSplitPane.Parent := TabCont; LeftSplitPane.Align := alLeft; LeftSplitPane.Width := 320;
  Split1 := TSplitter.Create(Self); Split1.Parent := TabCont; Split1.Align := alLeft;
  RightScroll := TScrollBox.Create(Self); RightScroll.Parent := TabCont; RightScroll.Align := alClient;

  ReBar1 := TReBar.Create(Self); ReBar1.Parent := LeftSplitPane; ReBar1.Align := alTop; ReBar1.Height := 34;
  RbHostEdit := TEdit.Create(Self); RbHostEdit.Parent := ReBar1; RbHostEdit.Text := 'ReBar Band';
  ReBar1.AddBand(RbHostEdit, 'Search:', 160);

  Pager1 := TPager.Create(Self); Pager1.Parent := LeftSplitPane; Pager1.Align := alTop; Pager1.Height := 32;
  PagerChild := TPanel.Create(Self); PagerChild.Parent := Pager1; PagerChild.Width := 360; PagerChild.Height := 30;
  PB1 := TButton.Create(Self); PB1.Parent := PagerChild; PB1.SetBounds(4, 2, 100, 24); PB1.Caption := 'Pager Btn 1';
  PB2 := TButton.Create(Self); PB2.Parent := PagerChild; PB2.SetBounds(112, 2, 100, 24); PB2.Caption := 'Pager Btn 2';
  Pager1.ChildControl := PagerChild;

  Collap1 := TCollapsiblePanel.Create(Self); Collap1.Parent := LeftSplitPane; Collap1.Align := alTop; Collap1.Caption := 'TCollapsiblePanel';
  Collap1.ExpandedHeight := 110;
  Frame1 := TGalleryFrame.Create(Self); Frame1.Parent := Collap1.Body; Frame1.Align := alClient;

  Cards1 := TCardPanel.Create(Self); Cards1.Parent := LeftSplitPane; Cards1.Align := alClient;
  C1 := Cards1.AddCard('Card A');
  C2 := Cards1.AddCard('Card B');
  if (C1 <> nil) and (C2 <> nil) then Cards1.ActiveCardIndex := 0;

  Bevel1 := TBevel.Create(Self); Bevel1.Parent := RightScroll; Bevel1.SetBounds(14, 14, 120, 50); Bevel1.Shape := bsFrame;
  Shape1 := TShape.Create(Self); Shape1.Parent := RightScroll; Shape1.SetBounds(148, 14, 70, 50); Shape1.Shape := stRoundRect;
  PaintBox1 := TPaintBox.Create(Self); PaintBox1.Parent := RightScroll; PaintBox1.SetBounds(234, 14, 160, 70);
  PaintBox1.OnPaint := @Self.HandlePaintBox;
  Image1 := TImage.Create(Self); Image1.Parent := RightScroll; Image1.SetBounds(408, 14, 120, 70);

  Stack1 := TStackPanel.Create(Self); Stack1.Parent := RightScroll; Stack1.SetBounds(14, 96, 180, 110);
  B1 := TButton.Create(Self); B1.Parent := Stack1; B1.Height := 28; B1.Caption := 'Stack Btn 1';
  B2 := TButton.Create(Self); B2.Parent := Stack1; B2.Height := 28; B2.Caption := 'Stack Btn 2';

  Flow1 := TFlowPanel.Create(Self); Flow1.Parent := RightScroll; Flow1.SetBounds(208, 96, 180, 110);
  B3 := TButton.Create(Self); B3.Parent := Flow1; B3.SetBounds(0, 0, 80, 28); B3.Caption := 'Flow 1';

  GridPan := TGridPanel.Create(Self); GridPan.Parent := RightScroll; GridPan.SetBounds(402, 96, 180, 110);
  GridPan.Columns := 2; GridPan.Rows := 2;

  { Tab 5: Dialogs, Printer & System }
  TabDlg := Pages.AddPage('5. Dialogs & System');
  OpenDlg := TOpenDialog.Create(Self);
  SaveDlg := TSaveDialog.Create(Self);
  OpenPicDlg := TOpenPictureDialog.Create(Self);
  SavePicDlg := TSavePictureDialog.Create(Self);
  ColorDlg := TColorDialog.Create(Self);
  FontDlg := TFontDialog.Create(Self);
  FindDlg := TFindDialog.Create(Self);
  RepDlg := TReplaceDialog.Create(Self);
  PrintDlg := TPrintDialog.Create(Self);
  PageSetupDlg := TPageSetupDialog.Create(Self);
  PrinterSetupDlg := TPrinterSetupDialog.Create(Self);
  TaskDlg := TTaskDialog.Create(Self);
  TaskDlg.Title := 'Gallery TaskDialog';
  TaskDlg.MainInstruction := 'All 20 libgui.a units loaded';

  BtnTestTaskDlg := TButton.Create(Self); BtnTestTaskDlg.Parent := TabDlg; BtnTestTaskDlg.SetBounds(14, 14, 180, 32);
  BtnTestTaskDlg.Caption := 'Show TTaskDialog'; BtnTestTaskDlg.OnClick := @Self.HandleTaskDlgClick;
  MemoSys := TMemo.Create(Self); MemoSys.Parent := TabDlg; MemoSys.SetBounds(14, 60, 620, 240);

  Ini := TMemIniFile.Create('');
  try
    Ini.WriteString('Gallery', 'Version', GuiVersion());
    Ini.WriteInteger('Gallery', 'Printers', Printer().Printers.Count());
    MemoSys.Text := 'GuiVersion=' + Ini.ReadString('Gallery', 'Version', '') +
      ' | Printers=' + IntToStr(Printer().Printers.Count()) +
      ' | Screen=' + IntToStr(Screen.Width) + 'x' + IntToStr(Screen.Height);
  finally
    Ini.Free();
  end;

  { Tab 6: Direct2D & Drag-Drop }
  TabD2D := Pages.AddPage('6. Direct2D & Drop');
  D2DBox := TD2DPaintBox.Create(Self); D2DBox.Parent := TabD2D; D2DBox.SetBounds(14, 14, 420, 260);
  D2DBox.OnPaint := @Self.HandleD2DPaint;
  DropBox := TListBox.Create(Self); DropBox.Parent := TabD2D; DropBox.SetBounds(450, 14, 340, 260);
  DropBox.AcceptDropFiles := True;
  DropBox.OnDropFiles := @Self.HandleDropFiles;
  DropBox.Items.Add('Drop Explorer files here...');
end;

procedure TGalleryForm.ClearEvents;
begin
  AppEvents1.OnIdle := nil;
  ActAbout.OnExecute := nil;
  PaintBox1.OnPaint := nil;
  D2DBox.OnPaint := nil;
  DrawGrid1.OnDrawCell := nil;
  LvVirt.OnData := nil;
  DropBox.OnDropFiles := nil;
  BtnTestTaskDlg.OnClick := nil;
  Frame1.BtnInside.OnClick := nil;
end;

procedure TGalleryForm.HandleAbout(Sender: TObject);
begin
  Status1.SetPanelText(2, GuiVersion());
end;

procedure TGalleryForm.HandleNextTab(Sender: TObject);
begin
  if Pages.PageCount() > 0 then
    Pages.ActivePageIndex := (Pages.ActivePageIndex + 1) mod Pages.PageCount();
end;

procedure TGalleryForm.HandlePaintBox(Sender: TObject);
begin
  Inc(PaintHits);
  PaintBox1.Canvas.Brush.Color := RGB(240, 247, 255);
  PaintBox1.Canvas.FillRect(0, 0, PaintBox1.ClientWidth, PaintBox1.ClientHeight);
  PaintBox1.Canvas.Pen.Color := ColorBox1.Selected;
  PaintBox1.Canvas.RoundRect(6, 6, PaintBox1.ClientWidth - 6, PaintBox1.ClientHeight - 6, 8, 8);
  PaintBox1.Canvas.TextOut(14, 24, 'TPaintBox GDI');
end;

procedure TGalleryForm.HandleD2DPaint(Sender: TObject);
var
  D: TD2DCanvas;
begin
  Inc(D2DHits);
  D := D2DBox.D2D;
  D.Clear(D2DRGB(245, 248, 255));
  D.FillRoundRect(16, 16, 400, 240, 12, 12, D2DRGB(0, 120, 212));
  D.DrawText('TD2DPaintBox Hardware/WARP Canvas', 32, 100, 384, 160, D2DRGB(255, 255, 255));
end;

procedure TGalleryForm.HandleDrawCell(Sender: TObject; ACol, ARow: Int32;
  ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates);
begin
  Inc(DrawCellHits);
  if not (gdFixed in AState) then
  begin
    DrawGrid1.Canvas.Brush.Color := RGB(59, 130, 246);
    DrawGrid1.Canvas.FillRect(ALeft + 4, ATop + 4, ARight - 4, ABottom - 4);
  end;
end;

procedure TGalleryForm.HandleLvData(Sender: TObject; ARow, ACol: Int32;
  var AText: string; var AImageIdx: Int32);
begin
  if ACol = 0 then AText := 'VirtRow ' + IntToStr(ARow)
  else AText := 'ID_' + IntToStr(ARow);
  AImageIdx := 0;
end;

procedure TGalleryForm.HandleDropFiles(Sender: TObject; AFiles: TStringItems);
var
  I: Int32;
begin
  if AFiles = nil then Exit;
  DropBox.Items.Clear();
  for I := 0 to AFiles.Count() - 1 do
    DropBox.Items.Add(AFiles.GetString(I));
end;

procedure TGalleryForm.HandleTaskDlgClick(Sender: TObject);
begin
  TaskDlg.Execute();
end;

procedure TGalleryForm.HandleIdle(Sender: TObject; var Done: Boolean);
begin
  Done := True;
end;

procedure RunApp;
var
  F: TGalleryForm;
  IsTest: Boolean;
  I: Int32;
begin
  IsTest := CmdLineHasArg('--test');
  Printer().RefreshPrinters();
  F := TGalleryForm.Create(nil);
  try
    F.BuildGallery();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      for I := 0 to F.Pages.PageCount() - 1 do
      begin
        F.Pages.ActivePageIndex := I;
        Application.ProcessMessages();
      end;
      F.PaintBox1.Refresh();
      F.D2DBox.Refresh();
      F.DrawGrid1.Refresh();
      F.Frame1.BtnInside.Click();
      F.ActAbout.Execute();
      if (F.Pages.PageCount() <> 6) or (F.PaintHits <= 0) or
         (F.DrawCellHits <= 0) or (F.Frame1.ClickedCount <> 1) or
         (F.VleProps.KeyCount() <> 2) then
      begin
        WriteLn('FAIL: libgui_full_gallery self-test');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('LIBGUI_GALLERY_OK tabs=', F.Pages.PageCount(),
        ' gdi=', F.PaintHits, ' d2d=', F.D2DHits, ' draw_hits=', F.DrawCellHits);
    end
    else
    begin
      Application.MainForm := F;
      Application.Run();
      F.ClearEvents();
    end;
  finally
    F.Free();
    ReleasePrinter();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'libgui.a Full Gallery';
  RunApp();
end.
