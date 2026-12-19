{
  GUI 0.6.0 Showcase - 5-Tab Object Pascal Win32 GUI Explorer
}
program gui_showcase;
{$APPTYPE GUI}
{$R gui_showcase.rc}

uses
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
  gui.dialogs,
  gui.forms,
  gui;

type
  TShowcaseForm = class (TForm)
  private
    FStatus: TStatusBar;
    FToolBar: TToolBar;
    FActions: TActionList;
    FActClip, FActModal, FActAbout: TAction;
    FPageControl: TPageControl;
    FTab1, FTab2, FTab3, FTab4, FTab5: TTabSheet;

    { Tab 1 }
    FRadioGroup: TRadioGroup;
    FCheckList: TCheckListBox;
    FLabeledEdit: TLabeledEdit;
    FSpin: TSpinEdit;
    FScroll: TScrollBar;
    FStaticInfo: TStaticText;
    FBevel: TBevel;
    FShape: TShape;
    FBtnOk: TBitBtn;
    FSpdA, FSpdB: TSpeedButton;

    { Tab 2 }
    FTree: TTreeView;
    FSplitter: TSplitter;
    FListView: TListView;
    FGrid: TStringGrid;
    FDtp: TDateTimePicker;
    FHotKey: THotKey;
    FLink: TLinkLabel;
    FLblDataInfo: TLabel;

    { Tab 3 }
    FRichEdit: TRichEdit;
    FMemo: TMemo;

    { Tab 4 }
    FScrollBox: TScrollBox;
    FPaintBox: TPaintBox;

    { Tab 5 }
    FLblModalRes: TLabel;

    procedure PageChange(Sender: TObject);
    procedure ActClipExec(Sender: TObject);
    procedure ActModalExec(Sender: TObject);
    procedure ActAboutExec(Sender: TObject);
    procedure RadioGroupClick(Sender: TObject);
    procedure CheckListClick(Sender: TObject);
    procedure SpinChange(Sender: TObject);
    procedure ScrollChange(Sender: TObject);
    procedure SpeedClick(Sender: TObject);
    procedure TreeChange(Sender: TObject);
    procedure ListSelect(Sender: TObject);
    procedure GridSelectCell(Sender: TObject; ACol, ARow: Int32; var CanSelect: Boolean);
    procedure LinkClick(Sender: TObject);
    procedure OpenClick(Sender: TObject);
    procedure FontClick(Sender: TObject);
    procedure FolderClick(Sender: TObject);
    procedure InputBoxClick(Sender: TObject);
    procedure PaintChart(Sender: TObject);
    procedure QuitClick(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
  end;

constructor TShowcaseForm.Create(AOwner: TComponent);
var
  MainMenu: TMainMenu;
  Pop: TPopupMenu;
  MFile, MView, MHelp: TMenuItem;
  Widths: array[0..1] of Int32;
  RightPanel, DataBottom, EdBar, BoxCard: TPanel;
  RootN, N1, N2: Pointer;
  BtnOpen, BtnFont, BtnDir, BtnInput, BtnModalDlg: TButton;
  LblBox1, LblBox2: TLabel;
begin
  inherited Create(AOwner);
  Caption := 'GUI 0.4.0 — Object Pascal Win32 GUI Explorer (ComCtl6 + PerMonitorV2)';
  SetBounds(0, 0, 820, 560);
  Constraints.MinWidth := 640;
  Constraints.MinHeight := 460;
  Position := poScreenCenter;

  MainMenu := TMainMenu.Create(Self);
  MFile := MainMenu.AddMenu('&Tệp');
  MFile.AddItem('&Mở tệp...', @Self.OpenClick);
  MFile.AddItem('Chọn &Phông chữ...', @Self.FontClick);
  MFile.AddItem('Chọn Thư &mục...', @Self.FolderClick);
  MFile.AddSeparator();
  MFile.AddItem('&Thoát', @Self.QuitClick);
  MView := MainMenu.AddMenu('&Thao tác');
  MView.AddItem('Chạy TAction &Clipboard', @Self.ActClipExec);
  MView.AddItem('Mở Hộp thoại &Modal', @Self.ActModalExec);
  MHelp := MainMenu.AddMenu('Trợ &giúp');
  MHelp.AddItem('Giới thiệu &GUI 0.4...', @Self.ActAboutExec);
  Menu := MainMenu;

  Pop := TPopupMenu.Create(Self);
  Pop.AddItem('Clipboard Action', @Self.ActClipExec);
  Pop.AddItem('InputBox Demo...', @Self.InputBoxClick);
  Pop.AddSeparator();
  Pop.AddItem('Giới thiệu...', @Self.ActAboutExec);
  PopupMenu := Pop;

  FActions := TActionList.Create(Self);
  FActClip := FActions.AddAction('Clipboard');
  FActClip.Hint := 'Ghi & đọc dữ liệu mẫu từ Windows Clipboard';
  FActClip.OnExecute := @Self.ActClipExec;

  FActModal := FActions.AddAction('ShowModal');
  FActModal.Hint := 'Mở hộp thoại modal TForm.ShowModal()';
  FActModal.OnExecute := @Self.ActModalExec;

  FActAbout := FActions.AddAction('Giới thiệu');
  FActAbout.Hint := 'Xem thông tin phiên bản ComCtl6 và DPI';
  FActAbout.OnExecute := @Self.ActAboutExec;

  FToolBar := TToolBar.Create(Self);
  FToolBar.Parent := Self;
  FToolBar.AddButton('Clipboard', nil, FActClip);
  FToolBar.AddButton('ShowModal', nil, FActModal);
  FToolBar.AddSeparator();
  FToolBar.AddButton('Chọn Font...', @Self.FontClick, nil);
  FToolBar.AddButton('Thư mục...', @Self.FolderClick, nil);
  FToolBar.AddSeparator();
  FToolBar.AddButton('Giới thiệu', nil, FActAbout);

  FStatus := TStatusBar.Create(Self);
  FStatus.Parent := Self;
  Widths[0] := 540;
  Widths[1] := -1;
  FStatus.SetPanels(Widths);
  FStatus.SetPanelText(0, GuiVersion());
  FStatus.SetPanelText(1, 'ComCtl v' + IntToStrTiny(Application.ComCtlMajorVersion()) +
    ' | DPI ' + IntToStrTiny(CurrentDpi) + ' | ' + IntToStrTiny(Screen.Width) + 'x' +
    IntToStrTiny(Screen.Height));

  FPageControl := TPageControl.Create(Self);
  FPageControl.Parent := Self;
  FPageControl.Align := alClient;
  FPageControl.OnChange := @Self.PageChange;

  { Tab 1: StdCtrls, ExtCtrls, Buttons }
  FTab1 := FPageControl.AddPage('1. Chuẩn & ExtCtrls');

  FRadioGroup := TRadioGroup.Create(Self);
  FRadioGroup.Parent := FTab1;
  FRadioGroup.SetBounds(12, 12, 360, 96);
  FRadioGroup.Caption := 'TRadioGroup (2 cột)';
  FRadioGroup.Columns := 2;
  FRadioGroup.Hint := 'Nhóm nút chọn 2 cột kế thừa TWinControl';
  FRadioGroup.AddItem('Object Pascal Win32 GUI');
  FRadioGroup.AddItem('ComCtl32 v6');
  FRadioGroup.AddItem('PerMonitorV2 HiDPI');
  FRadioGroup.AddItem('Binary -Os');
  FRadioGroup.ItemIndex := 0;
  FRadioGroup.OnClick := @Self.RadioGroupClick;

  FCheckList := TCheckListBox.Create(Self);
  FCheckList.Parent := FTab1;
  FCheckList.SetBounds(12, 120, 360, 120);
  FCheckList.Hint := 'TCheckListBox sử dụng ComCtl6 LVS_EX_CHECKBOXES';
  FCheckList.AddItem('TAlign & TAnchors tự co giãn', True);
  FCheckList.AddItem('Per-Monitor V2 DPI Awareness', True);
  FCheckList.AddItem('Tối ưu mã máy x86-64 (-Os)', False);
  FCheckList.OnClickCheck := @Self.CheckListClick;

  FLabeledEdit := TLabeledEdit.Create(Self);
  FLabeledEdit.Parent := FTab1;
  FLabeledEdit.SetBounds(390, 12, 380, 44);
  FLabeledEdit.Anchors := [akLeft, akTop, akRight];
  FLabeledEdit.EditLabel.Caption := 'TLabeledEdit (Ghi chú nhanh):';
  FLabeledEdit.Text := 'Object Pascal OOP chạy trực tiếp trên Win64';

  FSpin := TSpinEdit.Create(Self);
  FSpin.Parent := FTab1;
  FSpin.SetBounds(390, 68, 120, 26);
  FSpin.MinValue := 0;
  FSpin.MaxValue := 200;
  FSpin.Value := 25;
  FSpin.Hint := 'TSpinEdit (TEdit + msctls_updown32)';
  FSpin.OnChange := @Self.SpinChange;

  FScroll := TScrollBar.Create(Self);
  FScroll.Parent := FTab1;
  FScroll.SetBounds(524, 72, 246, 18);
  FScroll.Anchors := [akLeft, akTop, akRight];
  FScroll.Min := 0;
  FScroll.Max := 100;
  FScroll.Position := 25;
  FScroll.OnChange := @Self.ScrollChange;

  FStaticInfo := TStaticText.Create(Self);
  FStaticInfo.Parent := FTab1;
  FStaticInfo.SetBounds(390, 108, 380, 24);
  FStaticInfo.Anchors := [akLeft, akTop, akRight];
  FStaticInfo.BorderStyle := sbsSunken;
  FStaticInfo.Caption := 'Giá trị SpinEdit: 25 | ScrollBar: 25';

  FBevel := TBevel.Create(Self);
  FBevel.Parent := FTab1;
  FBevel.SetBounds(390, 144, 380, 96);
  FBevel.Anchors := [akLeft, akTop, akRight];
  FBevel.Shape := bsFrame;

  FShape := TShape.Create(Self);
  FShape.Parent := FTab1;
  FShape.SetBounds(404, 158, 68, 68);
  FShape.Shape := stRoundSquare;
  FShape.Brush.Color := RGB(220, 238, 255);
  FShape.Pen.Color := RGB(0, 120, 215);
  FShape.Pen.Width := 2;

  FSpdA := TSpeedButton.Create(Self);
  FSpdA.Parent := FTab1;
  FSpdA.SetBounds(488, 162, 128, 28);
  FSpdA.Caption := 'Chế độ Đọc';
  FSpdA.GroupIndex := 1;
  FSpdA.Down := True;
  FSpdA.OnClick := @Self.SpeedClick;

  FSpdB := TSpeedButton.Create(Self);
  FSpdB.Parent := FTab1;
  FSpdB.SetBounds(624, 162, 128, 28);
  FSpdB.Caption := 'Chế độ Thiết kế';
  FSpdB.GroupIndex := 1;
  FSpdB.OnClick := @Self.SpeedClick;

  FBtnOk := TBitBtn.Create(Self);
  FBtnOk.Parent := FTab1;
  FBtnOk.Kind := bkOK;
  FBtnOk.SetBounds(488, 200, 128, 28);
  FBtnOk.Caption := 'TBitBtn (OK)';
  FBtnOk.Hint := 'Nút TBitBtn gán sẵn ModalResult := mrOk';

  { Tab 2: TreeView, ListView, StringGrid, DateTimePicker, HotKey, LinkLabel }
  FTab2 := FPageControl.AddPage('2. Dữ liệu & Grid');

  DataBottom := TPanel.Create(Self);
  DataBottom.Parent := FTab2;
  DataBottom.Height := 36;
  DataBottom.Align := alBottom;

  FDtp := TDateTimePicker.Create(Self);
  FDtp.Parent := DataBottom;
  FDtp.SetBounds(8, 6, 130, 24);

  FHotKey := THotKey.Create(Self);
  FHotKey.Parent := DataBottom;
  FHotKey.SetBounds(146, 6, 130, 24);

  FLink := TLinkLabel.Create(Self);
  FLink.Parent := DataBottom;
  FLink.SetBounds(286, 8, 180, 20);
  FLink.Caption := '<a href="#">TLinkLabel (SysLink)</a>';
  FLink.OnClick := @Self.LinkClick;

  FLblDataInfo := TLabel.Create(Self);
  FLblDataInfo.Parent := DataBottom;
  FLblDataInfo.SetBounds(472, 8, 300, 20);
  FLblDataInfo.Anchors := [akLeft, akTop, akRight];
  FLblDataInfo.Caption := 'Chọn mục trong Tree / List / Grid';

  FTree := TTreeView.Create(Self);
  FTree.Parent := FTab2;
  FTree.Width := 210;
  FTree.Align := alLeft;
  FTree.OnChange := @Self.TreeChange;
  RootN := FTree.AddChild(nil, 'GUI GUI 0.4.0');
  N1 := FTree.AddChild(RootN, 'gui.controls');
  N2 := FTree.AddChild(RootN, 'gui.comctrls (ComCtl6)');
  FTree.AddChild(RootN, 'gui.grids (TStringGrid)');
  FTree.Expand(RootN);
  FTree.Selected := N2;

  FSplitter := TSplitter.Create(Self);
  FSplitter.Parent := FTab2;
  FSplitter.Align := alLeft;

  RightPanel := TPanel.Create(Self);
  RightPanel.Parent := FTab2;
  RightPanel.Align := alClient;

  FListView := TListView.Create(Self);
  FListView.Parent := RightPanel;
  FListView.Height := 160;
  FListView.Align := alTop;
  FListView.Checkboxes := True;
  FListView.OnSelectItem := @Self.ListSelect;
  FListView.AddColumn(0, 'Thành phần', 180);
  FListView.AddColumn(1, 'Trạng thái ComCtl6', 260);
  FListView.AddRow('gui.stdctrls');
  FListView.SetSubItem(0, 1, 'Button, ScrollBar, StaticText');
  FListView.AddRow('gui.extctrls');
  FListView.SetSubItem(1, 1, 'RadioGroup, CheckListBox, Shape, Image');
  FListView.AddRow('gui.comctrls');
  FListView.SetSubItem(2, 1, 'ToolBar, SpinEdit, RichEdit, DTP');

  FGrid := TStringGrid.Create(Self);
  FGrid.Parent := RightPanel;
  FGrid.Align := alClient;
  FGrid.ColCount := 4;
  FGrid.RowCount := 5;
  FGrid.SetColWidth(0, 64);
  FGrid.SetColWidth(1, 130);
  FGrid.SetColWidth(2, 120);
  FGrid.SetColWidth(3, 120);
  FGrid.SetCell(0, 0, '#');
  FGrid.SetCell(1, 0, 'Thư viện');
  FGrid.SetCell(2, 0, 'Tối ưu');
  FGrid.SetCell(3, 0, 'HiDPI');
  FGrid.SetCell(0, 1, '1');
  FGrid.SetCell(1, 1, 'GUI');
  FGrid.SetCell(2, 1, '-Os Native');
  FGrid.SetCell(3, 1, 'PerMonitorV2');
  FGrid.SetCell(0, 2, '2');
  FGrid.SetCell(1, 2, 'TStringGrid');
  FGrid.SetCell(2, 2, 'DoubleBuffer');
  FGrid.SetCell(3, 2, 'GDI Vector');
  FGrid.OnSelectCell := @Self.GridSelectCell;

  { Tab 3: RichEdit & Memo }
  FTab3 := FPageControl.AddPage('3. RichEdit & Memo');

  EdBar := TPanel.Create(Self);
  EdBar.Parent := FTab3;
  EdBar.Height := 38;
  EdBar.Align := alBottom;

  BtnOpen := TButton.Create(Self);
  BtnOpen.Parent := EdBar;
  BtnOpen.SetBounds(8, 5, 110, 28);
  BtnOpen.Caption := 'Mở tệp...';
  BtnOpen.OnClick := @Self.OpenClick;

  BtnFont := TButton.Create(Self);
  BtnFont.Parent := EdBar;
  BtnFont.SetBounds(126, 5, 120, 28);
  BtnFont.Caption := 'Chọn Font...';
  BtnFont.OnClick := @Self.FontClick;

  BtnDir := TButton.Create(Self);
  BtnDir.Parent := EdBar;
  BtnDir.SetBounds(254, 5, 120, 28);
  BtnDir.Caption := 'Thư mục...';
  BtnDir.OnClick := @Self.FolderClick;

  FRichEdit := TRichEdit.Create(Self);
  FRichEdit.Parent := FTab3;
  FRichEdit.Height := 160;
  FRichEdit.Align := alTop;
  FRichEdit.Text := 'TRichEdit (RICHEDIT50W) — Văn bản có định dạng Object Pascal';
  FRichEdit.SetSelection(0, 22);
  FRichEdit.SetSelFormat(True, False, RGB(0, 92, 185), 'Segoe UI', 11);
  FRichEdit.SetSelection(0, 0);

  FMemo := TMemo.Create(Self);
  FMemo.Parent := FTab3;
  FMemo.Align := alClient;
  FMemo.Font.Name := 'Consolas';
  FMemo.Font.Size := 10;
  FMemo.Text := 'TMemo hỗ trợ SelectAll / Append / ReadOnly.'#13#10'Kéo thả thanh cuộn và thay đổi kích thước.';

  { Tab 4: ScrollBox & PaintBox }
  FTab4 := FPageControl.AddPage('4. ScrollBox & Đồ họa');

  FScrollBox := TScrollBox.Create(Self);
  FScrollBox.Parent := FTab4;
  FScrollBox.Width := 250;
  FScrollBox.Align := alLeft;
  FScrollBox.VertRange := 360;

  BoxCard := TPanel.Create(Self);
  BoxCard.Parent := FScrollBox;
  BoxCard.SetBounds(12, 12, 200, 280);
  BoxCard.Color := RGB(248, 250, 253);

  LblBox1 := TLabel.Create(Self);
  LblBox1.Parent := BoxCard;
  LblBox1.SetBounds(12, 12, 176, 20);
  LblBox1.Caption := 'Nội dung trong TScrollBox';

  LblBox2 := TLabel.Create(Self);
  LblBox2.Parent := BoxCard;
  LblBox2.SetBounds(12, 230, 176, 20);
  LblBox2.Caption := 'Cuộn xuống để thấy nhãn này';

  FPaintBox := TPaintBox.Create(Self);
  FPaintBox.Parent := FTab4;
  FPaintBox.Align := alClient;
  FPaintBox.OnPaint := @Self.PaintChart;

  { Tab 5: ShowModal & InputBox }
  FTab5 := FPageControl.AddPage('5. Modal & Hộp thoại');

  BtnModalDlg := TButton.Create(Self);
  BtnModalDlg.Parent := FTab5;
  BtnModalDlg.SetBounds(20, 20, 180, 32);
  BtnModalDlg.Caption := 'Mở Form ShowModal()...';
  BtnModalDlg.OnClick := @Self.ActModalExec;

  BtnInput := TButton.Create(Self);
  BtnInput.Parent := FTab5;
  BtnInput.SetBounds(212, 20, 160, 32);
  BtnInput.Caption := 'Thử InputBox()...';
  BtnInput.OnClick := @Self.InputBoxClick;

  FLblModalRes := TLabel.Create(Self);
  FLblModalRes.Parent := FTab5;
  FLblModalRes.SetBounds(20, 68, 520, 24);
  FLblModalRes.Caption := 'Nhấn nút trên để thử TForm.ShowModal / InputBox.';

  FPageControl.Realign();
end;

procedure TShowcaseForm.PageChange(Sender: TObject);
begin
  FStatus.SetPanelText(0, 'Đang mở Tab #' + IntToStrTiny(FPageControl.ActivePageIndex + 1));
end;

procedure TShowcaseForm.ActClipExec(Sender: TObject);
var
  Got: string;
begin
  Clipboard.AsText := 'GUI 0.4.0 Clipboard';
  Got := Clipboard.AsText;
  FStatus.SetPanelText(0, 'Clipboard: ' + Got);
end;

procedure TShowcaseForm.ActModalExec(Sender: TObject);
var
  Dlg: TForm;
  Lbl: TLabel;
  BtnOk, BtnCancel: TBitBtn;
  Res: Int32;
begin
  Dlg := TForm.Create(Self);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poScreenCenter;
    Dlg.Width := 340;
    Dlg.Height := 160;
    Dlg.Caption := 'TForm.ShowModal() — Object Pascal';
    Dlg.AlphaBlend := True;
    Dlg.AlphaBlendValue := 245;

    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.SetBounds(16, 18, 300, 24);
    Lbl.Caption := 'Hộp thoại Modal với TBitBtn (bkOK / bkCancel).';

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    BtnOk.SetBounds(140, 74, 86, 28);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    BtnCancel.SetBounds(234, 74, 86, 28);

    Res := Dlg.ShowModal();
    if Res = mrOk then
      FLblModalRes.Caption := 'ShowModal trả về: mrOk (1)'
    else
      FLblModalRes.Caption := 'ShowModal trả về: mrCancel (' + IntToStrTiny(Res) + ')';
    FStatus.SetPanelText(0, FLblModalRes.Caption);
  finally
    Dlg.Free();
  end;
end;

procedure TShowcaseForm.ActAboutExec(Sender: TObject);
begin
  ShowMessage(GuiVersion() + #13#10'ComCtl v' +
    IntToStrTiny(Application.ComCtlMajorVersion()) + ' | DPI ' + IntToStrTiny(CurrentDpi));
end;

procedure TShowcaseForm.RadioGroupClick(Sender: TObject);
begin
  FStatus.SetPanelText(0, 'RadioGroup: ' + FRadioGroup.GetItem(FRadioGroup.ItemIndex));
end;

procedure TShowcaseForm.CheckListClick(Sender: TObject);
begin
  FStatus.SetPanelText(0, 'TCheckListBox đã thay đổi lựa chọn');
end;

procedure TShowcaseForm.SpinChange(Sender: TObject);
begin
  FStaticInfo.Caption := 'Giá trị SpinEdit: ' + IntToStrTiny(FSpin.Value) +
    ' | ScrollBar: ' + IntToStrTiny(FScroll.Position);
end;

procedure TShowcaseForm.ScrollChange(Sender: TObject);
begin
  FStaticInfo.Caption := 'Giá trị SpinEdit: ' + IntToStrTiny(FSpin.Value) +
    ' | ScrollBar: ' + IntToStrTiny(FScroll.Position);
end;

procedure TShowcaseForm.SpeedClick(Sender: TObject);
begin
  if FSpdB.Down then FShape.Brush.Color := RGB(255, 232, 204)
  else FShape.Brush.Color := RGB(220, 238, 255);
  FShape.Invalidate();
end;

procedure TShowcaseForm.TreeChange(Sender: TObject);
var
  N: Pointer;
begin
  N := FTree.Selected;
  if N <> nil then FLblDataInfo.Caption := 'Tree: ' + FTree.GetNodeText(N);
end;

procedure TShowcaseForm.ListSelect(Sender: TObject);
var
  R: Int32;
begin
  R := FListView.SelectedIndex;
  if R >= 0 then
    FLblDataInfo.Caption := 'ListView: ' + FListView.GetSubItem(R, 0);
end;

procedure TShowcaseForm.GridSelectCell(Sender: TObject; ACol, ARow: Int32; var CanSelect: Boolean);
begin
  FLblDataInfo.Caption := 'Grid [' + IntToStrTiny(ACol) + ',' + IntToStrTiny(ARow) +
    ']: ' + FGrid.GetCell(ACol, ARow);
end;

procedure TShowcaseForm.LinkClick(Sender: TObject);
begin
  ShowMessage('Bạn vừa nhấn TLinkLabel (SysLink ComCtl6)!');
end;

procedure TShowcaseForm.OpenClick(Sender: TObject);
var
  Dlg: TOpenDialog;
begin
  Dlg := TOpenDialog.Create(Self);
  try
    Dlg.Title := 'Chọn tệp Pascal';
    Dlg.Filter := 'Pascal Files (*.pas)|*.pas|All Files (*.*)|*.*';
    if Dlg.Execute() then
      FMemo.Append('Mở: ' + Dlg.FileName);
  finally
    Dlg.Free();
  end;
end;

procedure TShowcaseForm.FontClick(Sender: TObject);
var
  Dlg: TFontDialog;
begin
  Dlg := TFontDialog.Create(Self);
  try
    Dlg.Font.Assign(FMemo.Font);
    if Dlg.Execute() then
    begin
      FMemo.Font.Assign(Dlg.Font);
      FStatus.SetPanelText(0, 'Font: ' + Dlg.Font.Name + ' ' + IntToStrTiny(Dlg.Font.Size) + 'pt');
    end;
  finally
    Dlg.Free();
  end;
end;

procedure TShowcaseForm.FolderClick(Sender: TObject);
var
  DirPath: string;
begin
  if SelectDirectory('Chọn thư mục dự án Blaise', DirPath) then
  begin
    FMemo.Append('Thư mục: ' + DirPath);
    FStatus.SetPanelText(0, 'Thư mục: ' + DirPath);
  end;
end;

procedure TShowcaseForm.InputBoxClick(Sender: TObject);
var
  S: string;
begin
  S := InputBox('InputBox Object Pascal', 'Nhập tên dự án của bạn:', 'GUI');
  FLblModalRes.Caption := 'InputBox: ' + S;
end;

procedure TShowcaseForm.PaintChart(Sender: TObject);
var
  CW, CH, I, BarW, BarH, X0: Int32;
begin
  CW := FPaintBox.ClientWidth;
  CH := FPaintBox.ClientHeight;
  FPaintBox.Canvas.Brush.Color := clWindow;
  FPaintBox.Canvas.FillRect(0, 0, CW, CH);
  FPaintBox.Canvas.Font.Assign(Font);
  FPaintBox.Canvas.TextOut(16, 12, 'So sánh kích thước nhị phân (KB) — TPaintBox DoubleBuffered');
  BarW := 52;
  for I := 0 to 4 do
  begin
    BarH := 40 + I * 36;
    X0 := 32 + I * 86;
    FPaintBox.Canvas.Brush.Color := RGB(40 + I * 35, 130, 220);
    FPaintBox.Canvas.Pen.Color := RGB(25, 85, 155);
    FPaintBox.Canvas.RoundRect(X0, CH - 30 - BarH, X0 + BarW, CH - 30, 6, 6);
  end;
end;

procedure TShowcaseForm.QuitClick(Sender: TObject);
begin
  Close();
end;

var
  MainForm: TShowcaseForm;
  TestDlg: TForm;
  TestBtn: TBitBtn;

begin
  Application.Initialize();
  MainForm := TShowcaseForm.Create(nil);
  Application.MainForm := MainForm;

  if CmdLineHasArg('--test') then
  begin
    MainForm.Show();
    Application.ProcessMessages();

    if Application.ComCtlMajorVersion() < 6 then Halt(10);
    if MainForm.CurrentDpi < 96 then Halt(11);
    if (Screen.PixelsPerInch < 96) or (Screen.Width <= 0) then Halt(12);
    if MainForm.FPageControl.PageCount() <> 5 then Halt(13);

    MainForm.FRadioGroup.ItemIndex := 1;
    if (MainForm.FRadioGroup.ItemCount() <> 4) or (MainForm.FRadioGroup.ItemIndex <> 1) then Halt(14);

    MainForm.FCheckList.SetChecked(2, True);
    if (MainForm.FCheckList.ItemCount <> 3) or (not MainForm.FCheckList.GetChecked(2)) then Halt(15);

    MainForm.FSpin.Value := 42;
    if MainForm.FSpin.Value <> 42 then Halt(16);

    MainForm.FScroll.Position := 35;
    if MainForm.FScroll.Position <> 35 then Halt(17);

    if Length(MainForm.FDtp.GetDateText()) < 8 then Halt(18);

    MainForm.FGrid.MoveSel(2, 2);
    if (MainForm.FGrid.GetCell(1, 1) <> 'GUI') or (MainForm.FGrid.Col <> 2) or (MainForm.FGrid.Row <> 2) then Halt(19);

    MainForm.FListView.SetItemChecked(0, True);
    if not MainForm.FListView.GetItemChecked(0) then Halt(20);

    if MainForm.FTree.GetNodeText(MainForm.FTree.Selected) <> 'gui.comctrls (ComCtl6)' then Halt(21);

    MainForm.FRichEdit.Append('Dòng kiểm tra RichEdit OK');
    if Length(MainForm.FRichEdit.Text) = 0 then Halt(22);

    MainForm.FActions.ExecuteAction(0);
    if Clipboard.AsText <> 'GUI 0.4.0 Clipboard' then Halt(23);

    { Test ModalResult wiring without blocking headless UI }
    TestDlg := TForm.Create(nil);
    try
      TestBtn := TBitBtn.Create(TestDlg);
      TestBtn.Parent := TestDlg;
      TestBtn.Kind := bkOK;
      TestBtn.Click();
      if TestDlg.ModalResult <> mrOk then Halt(24);
    finally
      TestDlg.Free();
    end;

    MainForm.Close();
    Application.ProcessMessages();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
  end
  else
    Application.Run();
end.
