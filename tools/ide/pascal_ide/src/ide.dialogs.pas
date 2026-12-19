{
  IDE Modal Dialogs (Bilingual EN/VI):
  - ShowNewProjectDialog: Project Name, Folder Browse, Type (GUI/Console), Mode
  - ShowSettingsDialog: Language (VI/EN), Editor Theme (Light/Dark/ClassicBlue/Solarized), Font, Tab, Wrap, Auto-Check
  - ShowAboutDialog: Application icon preview (ide.ico), SDK architecture & Nguyễn Đức Thịnh author attribution
  - ShowDebugGuideDialog: Clear step-by-step debugger usage & shortcuts
}
unit ide.dialogs;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.buttons,
  gui.dialogs,
  gui.forms,
  ide.proc,
  ide.i18n,
  ide.settings;

function ShowNewProjectDialog(AOwner: TWinControl; ALang: TIdeLang;
  var AProjName, AParentDir, AProjType, AMode: string): Boolean;

function ShowThemeCustomizeDialog(AOwner: TWinControl; ALang: TIdeLang;
  var ASettings: TIdeSettings): Boolean;

function ShowSettingsDialog(AOwner: TWinControl; var ASettings: TIdeSettings): Boolean;

procedure ShowAboutDialog(AOwner: TWinControl; ALang: TIdeLang; const ASdkRoot: string);

procedure ShowDebugGuideDialog(AOwner: TWinControl; ALang: TIdeLang);

implementation

type
  TNewProjHelper = class
  public
    EdtName: TEdit;
    EdtDir: TEdit;
    LblPreview: TLabel;
    Lang: TIdeLang;
    procedure UpdatePreview(Sender: TObject);
    procedure HandleBrowse(Sender: TObject);
  end;

procedure TNewProjHelper.UpdatePreview(Sender: TObject);
var
  N, D: string;
begin
  if (EdtName = nil) or (EdtDir = nil) or (LblPreview = nil) then Exit;
  N := Trim(EdtName.Text);
  if N = '' then N := 'my_app';
  D := Trim(EdtDir.Text);
  if D = '' then D := 'D:\projects';
  if Lang = langVi then
    LblPreview.Caption := 'Đường dẫn: ' + PathJoin(PathJoin(D, N), 'project.ini')
  else
    LblPreview.Caption := 'Target: ' + PathJoin(PathJoin(D, N), 'project.ini');
end;

procedure TNewProjHelper.HandleBrowse(Sender: TObject);
var
  Dir, Prompt: string;
begin
  if EdtDir = nil then Exit;
  Dir := Trim(EdtDir.Text);
  if Lang = langVi then Prompt := 'Chọn thư mục chứa dự án mới'
  else Prompt := 'Select parent directory for new project';
  if SelectDirectory(Prompt, Dir) then
  begin
    EdtDir.Text := Dir;
    UpdatePreview(Self);
  end;
end;

function ShowNewProjectDialog(AOwner: TWinControl; ALang: TIdeLang;
  var AProjName, AParentDir, AProjType, AMode: string): Boolean;
var
  Dlg: TForm;
  LblName, LblDir, LblType, LblMode: TLabel;
  BtnBrowse: TButton;
  CmbType, CmbMode: TComboBox;
  BtnOk, BtnCancel: TBitBtn;
  Helper: TNewProjHelper;
begin
  Result := False;
  if AProjName = '' then AProjName := 'my_pascal_app';
  if AParentDir = '' then AParentDir := GetTempDirPath();

  Dlg := TForm.Create(nil);
  Helper := TNewProjHelper.Create();
  Helper.Lang := ALang;
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 490;
    Dlg.Height := 290;
    if ALang = langVi then Dlg.Caption := 'Tạo Dự Án Pascal Mới (Wizard)'
    else Dlg.Caption := 'New Pascal Project Wizard';

    LblName := TLabel.Create(Dlg);
    LblName.Parent := Dlg;
    LblName.SetBounds(16, 16, 130, 22);
    if ALang = langVi then LblName.Caption := 'Tên dự án:' else LblName.Caption := 'Project name:';

    Helper.EdtName := TEdit.Create(Dlg);
    Helper.EdtName.Parent := Dlg;
    Helper.EdtName.SetBounds(150, 14, 314, 24);
    Helper.EdtName.Text := AProjName;

    LblDir := TLabel.Create(Dlg);
    LblDir.Parent := Dlg;
    LblDir.SetBounds(16, 52, 130, 22);
    if ALang = langVi then LblDir.Caption := 'Thư mục cha:' else LblDir.Caption := 'Parent folder:';

    Helper.EdtDir := TEdit.Create(Dlg);
    Helper.EdtDir.Parent := Dlg;
    Helper.EdtDir.SetBounds(150, 50, 232, 24);
    Helper.EdtDir.Text := AParentDir;

    BtnBrowse := TButton.Create(Dlg);
    BtnBrowse.Parent := Dlg;
    BtnBrowse.SetBounds(388, 50, 76, 24);
    if ALang = langVi then BtnBrowse.Caption := 'Chọn...' else BtnBrowse.Caption := 'Browse...';

    LblType := TLabel.Create(Dlg);
    LblType.Parent := Dlg;
    LblType.SetBounds(16, 88, 130, 22);
    if ALang = langVi then LblType.Caption := 'Loại ứng dụng:' else LblType.Caption := 'Application type:';

    CmbType := TComboBox.Create(Dlg);
    CmbType.Parent := Dlg;
    CmbType.Style := csDropDownList;
    CmbType.SetBounds(150, 86, 314, 24);
    if ALang = langVi then
    begin
      CmbType.Items.Add('GUI Desktop (libgui + .frm)');
      CmbType.Items.Add('Console CLI');
    end
    else
    begin
      CmbType.Items.Add('GUI Desktop App (libgui + .frm)');
      CmbType.Items.Add('Console CLI Application');
    end;
    if LowerAsciiStr(AProjType) = 'console' then CmbType.ItemIndex := 1 else CmbType.ItemIndex := 0;

    LblMode := TLabel.Create(Dlg);
    LblMode.Parent := Dlg;
    LblMode.SetBounds(16, 124, 130, 22);
    if ALang = langVi then LblMode.Caption := 'Chế độ mặc định:' else LblMode.Caption := 'Default build mode:';

    CmbMode := TComboBox.Create(Dlg);
    CmbMode.Parent := Dlg;
    CmbMode.Style := csDropDownList;
    CmbMode.SetBounds(150, 122, 160, 24);
    CmbMode.Items.Add('minimal');
    CmbMode.Items.Add('debug');
    CmbMode.Items.Add('fast');
    if LowerAsciiStr(AMode) = 'debug' then CmbMode.ItemIndex := 1
    else if LowerAsciiStr(AMode) = 'fast' then CmbMode.ItemIndex := 2
    else CmbMode.ItemIndex := 0;

    Helper.LblPreview := TLabel.Create(Dlg);
    Helper.LblPreview.Parent := Dlg;
    Helper.LblPreview.SetBounds(16, 162, 448, 34);
    Helper.LblPreview.Font.Color := RGB(37, 99, 235);

    Helper.EdtName.OnChange := @Helper.UpdatePreview;
    Helper.EdtDir.OnChange := @Helper.UpdatePreview;
    BtnBrowse.OnClick := @Helper.HandleBrowse;
    Helper.UpdatePreview(nil);

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    if ALang = langVi then BtnOk.Caption := 'Tạo dự án' else BtnOk.Caption := 'Create Project';
    BtnOk.SetBounds(268, 206, 98, 30);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    if ALang = langVi then BtnCancel.Caption := 'Hủy' else BtnCancel.Caption := 'Cancel';
    BtnCancel.SetBounds(374, 206, 90, 30);

    if Dlg.ShowModal() = mrOk then
    begin
      AProjName := Trim(Helper.EdtName.Text);
      if AProjName = '' then AProjName := 'my_pascal_app';
      AParentDir := Trim(Helper.EdtDir.Text);
      if CmbType.ItemIndex = 1 then AProjType := 'console' else AProjType := 'gui';
      if CmbMode.ItemIndex = 1 then AMode := 'debug'
      else if CmbMode.ItemIndex = 2 then AMode := 'fast'
      else AMode := 'minimal';
      Result := True;
    end;
  finally
    Helper.EdtName.OnChange := nil;
    Helper.EdtDir.OnChange := nil;
    BtnBrowse.OnClick := nil;
    Helper.Free();
    Dlg.Free();
  end;
end;

function ShowThemeCustomizeDialog(AOwner: TWinControl; ALang: TIdeLang;
  var ASettings: TIdeSettings): Boolean;
var
  Dlg: TForm;
  LblBg, LblFg, LblSel, LblFont, LblSize: TLabel;
  CmbBg, CmbFg, CmbSel: TColorBox;
  EdtFont, EdtSize: TEdit;
  BtnOk, BtnCancel: TBitBtn;
  Vi: Boolean;
  CurBg, CurFg, CurSel: UInt32;
  CurFont: string;
  CurSize: Int32;
  ParsedSize: Int64;
begin
  Result := False;
  Vi := (ALang = langVi);
  CurBg := ASettings.EditorBgColor;
  CurFg := ASettings.EditorFgColor;
  CurSel := ASettings.EditorSelColor;
  CurFont := ASettings.EditorFontName;
  CurSize := ASettings.EditorFontSize;

  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 470;
    Dlg.Height := 330;
    if Vi then Dlg.Caption := Tr(ALang, 'dlg_theme_title')
    else Dlg.Caption := Tr(ALang, 'dlg_theme_title');

    LblBg := TLabel.Create(Dlg);
    LblBg.Parent := Dlg;
    LblBg.SetBounds(16, 18, 120, 22);
    if Vi then LblBg.Caption := Tr(ALang, 'lbl_theme_bg')
    else LblBg.Caption := Tr(ALang, 'lbl_theme_bg');

    CmbBg := TColorBox.Create(Dlg);
    CmbBg.Parent := Dlg;
    CmbBg.SetBounds(172, 16, 270, 24);
    CmbBg.Selected := TColor(CurBg);

    LblFg := TLabel.Create(Dlg);
    LblFg.Parent := Dlg;
    LblFg.SetBounds(16, 54, 120, 22);
    if Vi then LblFg.Caption := Tr(ALang, 'lbl_theme_fg')
    else LblFg.Caption := Tr(ALang, 'lbl_theme_fg');

    CmbFg := TColorBox.Create(Dlg);
    CmbFg.Parent := Dlg;
    CmbFg.SetBounds(172, 52, 270, 24);
    CmbFg.Selected := TColor(CurFg);

    LblSel := TLabel.Create(Dlg);
    LblSel.Parent := Dlg;
    LblSel.SetBounds(16, 90, 120, 22);
    if Vi then LblSel.Caption := Tr(ALang, 'lbl_theme_sel')
    else LblSel.Caption := Tr(ALang, 'lbl_theme_sel');

    CmbSel := TColorBox.Create(Dlg);
    CmbSel.Parent := Dlg;
    CmbSel.SetBounds(172, 88, 270, 24);
    CmbSel.Selected := TColor(CurSel);

    LblFont := TLabel.Create(Dlg);
    LblFont.Parent := Dlg;
    LblFont.SetBounds(16, 126, 120, 22);
    if Vi then LblFont.Caption := Tr(ALang, 'lbl_theme_font')
    else LblFont.Caption := Tr(ALang, 'lbl_theme_font');

    EdtFont := TEdit.Create(Dlg);
    EdtFont.Parent := Dlg;
    EdtFont.SetBounds(172, 124, 200, 24);
    EdtFont.Text := CurFont;

    LblSize := TLabel.Create(Dlg);
    LblSize.Parent := Dlg;
    LblSize.SetBounds(16, 162, 120, 22);
    if Vi then LblSize.Caption := 'Cỡ chữ (8-72):' else LblSize.Caption := 'Font Size (8-72):';

    EdtSize := TEdit.Create(Dlg);
    EdtSize.Parent := Dlg;
    EdtSize.SetBounds(172, 160, 80, 24);
    if CurSize > 0 then EdtSize.Text := IntToStrTiny(CurSize)
    else EdtSize.Text := IntToStrTiny(ASettings.FontSize);

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    if Vi then BtnOk.Caption := Tr(ALang, 'btn_theme_apply')
    else BtnOk.Caption := Tr(ALang, 'btn_theme_apply');
    BtnOk.SetBounds(244, 210, 92, 30);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    if Vi then BtnCancel.Caption := 'Hủy' else BtnCancel.Caption := 'Cancel';
    BtnCancel.SetBounds(344, 210, 88, 30);

    Dlg.Height := 260;

    if Dlg.ShowModal() = mrOk then
    begin
      ASettings.EditorBgColor := UInt32(CmbBg.Selected);
      ASettings.EditorFgColor := UInt32(CmbFg.Selected);
      ASettings.EditorSelColor := UInt32(CmbSel.Selected);
      ASettings.EditorFontName := Trim(EdtFont.Text);
      ParsedSize := StrToIntTiny(Trim(EdtSize.Text), 0);
      if ParsedSize < 8 then ParsedSize := 8;
      if ParsedSize > 72 then ParsedSize := 72;
      ASettings.EditorFontSize := Int32(ParsedSize);
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

function ShowSettingsDialog(AOwner: TWinControl; var ASettings: TIdeSettings): Boolean;
var
  Dlg: TForm;
  LblLang, LblTheme, LblFont, LblSize, LblTab: TLabel;
  CmbLang, CmbTheme: TComboBox;
  EdtFont, EdtSize, EdtTab: TEdit;
  ChkWrap, ChkAuto, ChkAutoFmt: TCheckBox;
  BtnOk, BtnCancel: TBitBtn;
  Vi: Boolean;
  ParsedSize, ParsedTab: Int64;
begin
  Result := False;
  Vi := (ASettings.Lang = langVi);
  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 460;
    Dlg.Height := 340;
    if Vi then Dlg.Caption := 'Cài đặt IDE & Trình soạn thảo'
    else Dlg.Caption := 'IDE Preferences & Editor Settings';

    LblLang := TLabel.Create(Dlg);
    LblLang.Parent := Dlg;
    LblLang.SetBounds(16, 18, 150, 22);
    if Vi then LblLang.Caption := 'Ngôn ngữ giao diện:' else LblLang.Caption := 'UI Language:';

    CmbLang := TComboBox.Create(Dlg);
    CmbLang.Parent := Dlg;
    CmbLang.Style := csDropDownList;
    CmbLang.SetBounds(172, 16, 260, 24);
    CmbLang.Items.Add('Tiếng Việt');
    CmbLang.Items.Add('English');
    if ASettings.Lang = langEn then CmbLang.ItemIndex := 1 else CmbLang.ItemIndex := 0;

    LblTheme := TLabel.Create(Dlg);
    LblTheme.Parent := Dlg;
    LblTheme.SetBounds(16, 54, 150, 22);
    if Vi then LblTheme.Caption := 'Bảng màu Code Editor:' else LblTheme.Caption := 'Editor Color Theme:';

    CmbTheme := TComboBox.Create(Dlg);
    CmbTheme.Parent := Dlg;
    CmbTheme.Style := csDropDownList;
    CmbTheme.SetBounds(172, 52, 260, 24);
    if Vi then
    begin
      CmbTheme.Items.Add('Sáng - Trắng (Mặc định)');
      CmbTheme.Items.Add('Tối - Slate Dark');
      CmbTheme.Items.Add('Cổ điển - Pascal Xanh');
      CmbTheme.Items.Add('Solarized Light');
    end
    else
    begin
      CmbTheme.Items.Add('Light White (Default)');
      CmbTheme.Items.Add('Slate Dark');
      CmbTheme.Items.Add('Classic Pascal Blue');
      CmbTheme.Items.Add('Solarized Light');
    end;
    case ASettings.Theme of
      etDark: CmbTheme.ItemIndex := 1;
      etClassicBlue: CmbTheme.ItemIndex := 2;
      etSolarized: CmbTheme.ItemIndex := 3;
    else
      CmbTheme.ItemIndex := 0;
    end;

    LblFont := TLabel.Create(Dlg);
    LblFont.Parent := Dlg;
    LblFont.SetBounds(16, 92, 150, 22);
    if Vi then LblFont.Caption := 'Phông chữ (Font):' else LblFont.Caption := 'Editor Font:';

    EdtFont := TEdit.Create(Dlg);
    EdtFont.Parent := Dlg;
    EdtFont.SetBounds(172, 90, 260, 24);
    EdtFont.Text := ASettings.FontName;

    LblSize := TLabel.Create(Dlg);
    LblSize.Parent := Dlg;
    LblSize.SetBounds(16, 128, 150, 22);
    if Vi then LblSize.Caption := 'Cỡ chữ (8-24):' else LblSize.Caption := 'Font Size (8-24):';

    EdtSize := TEdit.Create(Dlg);
    EdtSize.Parent := Dlg;
    EdtSize.SetBounds(172, 126, 80, 24);
    EdtSize.Text := IntToStrTiny(ASettings.FontSize);

    LblTab := TLabel.Create(Dlg);
    LblTab.Parent := Dlg;
    LblTab.SetBounds(268, 128, 90, 22);
    if Vi then LblTab.Caption := 'Độ rộng Tab:' else LblTab.Caption := 'Tab Width:';

    EdtTab := TEdit.Create(Dlg);
    EdtTab.Parent := Dlg;
    EdtTab.SetBounds(362, 126, 70, 24);
    EdtTab.Text := IntToStrTiny(ASettings.TabWidth);

    ChkWrap := TCheckBox.Create(Dlg);
    ChkWrap.Parent := Dlg;
    ChkWrap.SetBounds(172, 166, 260, 24);
    if Vi then ChkWrap.Caption := 'Tự động xuống dòng (Word Wrap)' else ChkWrap.Caption := 'Word Wrap long lines';
    ChkWrap.Checked := ASettings.WordWrap;

    ChkAuto := TCheckBox.Create(Dlg);
    ChkAuto.Parent := Dlg;
    ChkAuto.SetBounds(172, 198, 260, 24);
    if Vi then ChkAuto.Caption := 'Kiểm tra cú pháp tự động khi gõ' else ChkAuto.Caption := 'Live syntax check while typing';
    ChkAuto.Checked := ASettings.AutoCheck;

    ChkAutoFmt := TCheckBox.Create(Dlg);
    ChkAutoFmt.Parent := Dlg;
    ChkAutoFmt.SetBounds(172, 228, 260, 24);
    if Vi then ChkAutoFmt.Caption := 'Tự động format khi lưu' else ChkAutoFmt.Caption := 'Format source on Save';
    ChkAutoFmt.Checked := ASettings.AutoFormatOnSave;

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    if Vi then BtnOk.Caption := 'Áp dụng' else BtnOk.Caption := 'Apply';
    BtnOk.SetBounds(244, 278, 92, 30);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    if Vi then BtnCancel.Caption := 'Hủy' else BtnCancel.Caption := 'Cancel';
    BtnCancel.SetBounds(344, 278, 88, 30);

    Dlg.Height := 370;

    if Dlg.ShowModal() = mrOk then
    begin
      if CmbLang.ItemIndex = 1 then ASettings.Lang := langEn else ASettings.Lang := langVi;
      case CmbTheme.ItemIndex of
        1: ASettings.Theme := etDark;
        2: ASettings.Theme := etClassicBlue;
        3: ASettings.Theme := etSolarized;
      else
        ASettings.Theme := etLight;
      end;
      if Trim(EdtFont.Text) <> '' then ASettings.FontName := Trim(EdtFont.Text);
      ParsedSize := StrToIntTiny(Trim(EdtSize.Text), 10);
      if ParsedSize < 8 then ParsedSize := 8;
      if ParsedSize > 24 then ParsedSize := 24;
      ASettings.FontSize := Int32(ParsedSize);

      ParsedTab := StrToIntTiny(Trim(EdtTab.Text), 2);
      if ParsedTab < 1 then ParsedTab := 1;
      if ParsedTab > 8 then ParsedTab := 8;
      ASettings.TabWidth := Int32(ParsedTab);

      ASettings.WordWrap := ChkWrap.Checked;
      ASettings.AutoCheck := ChkAuto.Checked;
      ASettings.AutoFormatOnSave := ChkAutoFmt.Checked;
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

type
  TAboutPainter = class
  public
    Lang: TIdeLang;
    procedure PaintBanner(Sender: TObject);
  end;

procedure TAboutPainter.PaintBanner(Sender: TObject);
var
  Pb: TPaintBox;
  C: TCanvas;
  HIcon: Pointer;
begin
  if not (Sender is TPaintBox) then Exit;
  Pb := TPaintBox(Sender);
  C := Pb.Canvas;
  if C = nil then Exit;

  C.Brush.Color := RGB(23, 37, 84);
  C.FillRect(0, 0, Pb.ClientWidth, Pb.ClientHeight);
  C.Brush.Color := RGB(37, 99, 235);
  C.FillRect(0, Pb.ClientHeight - 4, Pb.ClientWidth, Pb.ClientHeight);

  HIcon := LoadAppExeIcon(False);
  if HIcon <> nil then
    DrawIconEx(C.Handle, 18, 16, HIcon, 48, 48, 0, nil, DI_NORMAL);

  C.Font.Name := 'Segoe UI';
  C.Font.Size := 14;
  C.Font.Bold := True;
  C.Font.Color := RGB(255, 255, 255);
  C.TextOut(82, 16, 'Blaise Pascal IDE (Windows x64)');

  C.Font.Size := 9;
  C.Font.Bold := False;
  C.Font.Color := RGB(191, 219, 254);
  if Lang = langVi then
    C.TextOut(82, 46, 'Phiên bản 1.1 — Gọn nhẹ Native Win32 (libgui.a) + Scintilla / Lexilla x64')
  else
    C.TextOut(82, 46, 'Version 1.1 — Lightweight Native Win32 (libgui.a) + Scintilla / Lexilla x64');
end;

procedure ShowAboutDialog(AOwner: TWinControl; ALang: TIdeLang; const ASdkRoot: string);
var
  Dlg: TForm;
  Pb: TPaintBox;
  MemoInfo: TMemo;
  BtnClose: TBitBtn;
  Painter: TAboutPainter;
  Vi: Boolean;
begin
  Vi := (ALang = langVi);
  Dlg := TForm.Create(nil);
  Painter := TAboutPainter.Create();
  Painter.Lang := ALang;
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 540;
    Dlg.Height := 410;
    if Vi then Dlg.Caption := 'Giới thiệu Blaise Pascal IDE'
    else Dlg.Caption := 'About Blaise Pascal IDE';

    Pb := TPaintBox.Create(Dlg);
    Pb.Parent := Dlg;
    Pb.Align := alTop;
    Pb.Height := 84;
    Pb.OnPaint := @Painter.PaintBanner;

    MemoInfo := TMemo.Create(Dlg);
    MemoInfo.Parent := Dlg;
    MemoInfo.SetBounds(16, 98, 492, 224);
    MemoInfo.ReadOnly := True;
    MemoInfo.WordWrap := True;
    MemoInfo.Font.Name := 'Segoe UI';
    MemoInfo.Font.Size := 9;

    if Vi then
    begin
      MemoInfo.Append('TÁC GIẢ & PHÁT TRIỂN CHÍNH (Windows x64 SDK & IDE):');
      MemoInfo.Append('  • Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
      MemoInfo.Append('  • Thiết kế & tích hợp Pascal Win64 SDK, libgui.a (ComCtl6 + HiDPI), pbuild, frm2pas, rcc và Blaise Pascal IDE.');
      MemoInfo.Append('');
      MemoInfo.Append('KIẾN TRÚC & CÔNG CỤ TÍCH HỢP:');
      MemoInfo.Append('  • Giao diện: Native Win32 HWND + GDI trực tiếp (tiêu thụ ~1.5 MB RAM).');
      MemoInfo.Append('  • Trình soạn thảo: Scintilla.dll + Lexilla.dll x64 (gõ tiếng Việt IME chuẩn, gập code, tô màu 10+ định dạng tệp, 4 bảng màu Sáng/Tối).');
      MemoInfo.Append('  • Trình biên dịch & Intelligence: pascal.exe (--check JSON, --emit-xref, --emit-tokens), libinfo.exe, pbuild.exe, pdr-dap.exe (DAP).');
      MemoInfo.Append('  • Đường dẫn SDK: ' + ASdkRoot);
      MemoInfo.Append('');
      MemoInfo.Append('GHI NHẬN MÃ NGUỒN MỞ:');
      MemoInfo.Append('  • Blaise Compiler & OPDF/PDR Debugger: Graeme Geldenhuys (Apache-2.0 / BSD-3-Clause).');
      MemoInfo.Append('  • Scintilla & Lexilla Editing Component: Neil Hodgson (Historical/MIT).');
    end
    else
    begin
      MemoInfo.Append('AUTHOR & LEAD DEVELOPER (Windows x64 SDK & IDE):');
      MemoInfo.Append('  • Nguyen Duc Thinh (dr.nguyenducthinh@gmail.com)');
      MemoInfo.Append('  • Creator of Pascal Win64 SDK extensions, libgui.a (ComCtl6 + HiDPI), pbuild, frm2pas, rcc, and Blaise Pascal IDE.');
      MemoInfo.Append('');
      MemoInfo.Append('ARCHITECTURE & INTEGRATED TOOLCHAIN:');
      MemoInfo.Append('  • Shell UI: Native Win32 HWND + direct GDI (~1.5 MB private RAM).');
      MemoInfo.Append('  • Editor: Scintilla.dll + Lexilla.dll x64 (DirectWrite, folding, 10+ file lexers, 4 customizable color themes).');
      MemoInfo.Append('  • Compiler & Intelligence: pascal.exe (--check JSON, --emit-xref, --emit-tokens), libinfo.exe, pbuild.exe, pdr-dap.exe (DAP).');
      MemoInfo.Append('  • Active SDK Root: ' + ASdkRoot);
      MemoInfo.Append('');
      MemoInfo.Append('OPEN-SOURCE CREDITS:');
      MemoInfo.Append('  • Blaise Compiler & OPDF/PDR Debugger: Graeme Geldenhuys (Apache-2.0 / BSD-3-Clause).');
      MemoInfo.Append('  • Scintilla & Lexilla: Neil Hodgson.');
    end;

    BtnClose := TBitBtn.Create(Dlg);
    BtnClose.Parent := Dlg;
    BtnClose.Kind := bkOK;
    if Vi then BtnClose.Caption := 'Đóng' else BtnClose.Caption := 'Close';
    BtnClose.SetBounds(414, 332, 94, 30);

    Dlg.ShowModal();
  finally
    Pb.OnPaint := nil;
    Painter.Free();
    Dlg.Free();
  end;
end;

procedure ShowDebugGuideDialog(AOwner: TWinControl; ALang: TIdeLang);
var
  Msg: string;
begin
  if ALang = langVi then
    Msg :=
      'HƯỚNG DẪN SỬ DỤNG GỠ LỖI (DAP / pdr-dap.exe)' + #10 + #10 +
      'Bước 1 - Đặt Breakpoint:' + #10 +
      '  • Nhấn chuột vào lề trái cạnh số dòng hoặc nhấn phím F8 để bật/tắt chấm đỏ Breakpoint.' + #10 + #10 +
      'Bước 2 - Bắt đầu gỡ lỗi (F5):' + #10 +
      '  • Nhấn F5 (hoặc nút Gỡ lỗi). IDE tự biên dịch dự án ở chế độ "debug" (--debug-opdf) và gắn pdr-dap.exe.' + #10 +
      '  • Chương trình sẽ dừng tại điểm vào (entry) hoặc breakpoint đầu tiên và hiển thị mũi tên vàng.' + #10 + #10 +
      'Bước 3 - Điều khiển từng bước:' + #10 +
      '  • F5  : Tiếp tục chạy tới Breakpoint kế tiếp.' + #10 +
      '  • F6  : Tạm dừng chương trình đang chạy.' + #10 +
      '  • F10 : Bước qua (Step Over - không chui vào thân hàm).' + #10 +
      '  • F11 : Bước vào (Step Into - đi vào bên trong hàm).' + #10 +
      '  • Shift+F11 : Bước ra khỏi hàm hiện tại.' + #10 +
      '  • Shift+F5  : Dừng hẳn phiên gỡ lỗi.' + #10 + #10 +
      'Bước 4 - Xem biến & Call Stack:' + #10 +
      '  • Bảng bên phải hiển thị Call Stack, biến Cục bộ/Toàn cục và ô Eval để tính giá trị biểu thức tức thời.'
  else
    Msg :=
      'HOW TO USE THE VISUAL DEBUGGER (DAP / pdr-dap.exe)' + #10 + #10 +
      'Step 1 - Set Breakpoints:' + #10 +
      '  • Click the left margin next to line numbers or press F8 to toggle a Breakpoint.' + #10 + #10 +
      'Step 2 - Start Debugging (F5):' + #10 +
      '  • Press F5 (or click Debug). The IDE automatically builds in "debug" mode (--debug-opdf) and launches pdr-dap.exe.' + #10 + #10 +
      'Step 3 - Execution Controls:' + #10 +
      '  • F5  : Continue until next Breakpoint.' + #10 +
      '  • F6  : Pause running target.' + #10 +
      '  • F10 : Step Over.' + #10 +
      '  • F11 : Step Into function.' + #10 +
      '  • Shift+F11 : Step Out of function.' + #10 +
      '  • Shift+F5  : Stop / disconnect debugger.' + #10 + #10 +
      'Step 4 - Inspect Stack & Variables:' + #10 +
      '  • Use the right Debugger pane for Call Stack, Locals/Globals, and Evaluate expressions.';
  ShowMessage(Msg);
end;

end.
