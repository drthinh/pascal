{
  GUI Dialogs & Clipboard - Object Pascal ShowMessage, MessageDlg, TOpenDialog,
  TSaveDialog, TColorDialog, TFontDialog, SelectDirectory & TClipboard
}
unit gui.dialogs;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls;

type
  TMsgDlgType = (mtInformation, mtWarning, mtError, mtConfirmation);
  TMsgDlgBtn = (mbOk, mbCancel, mbYes, mbNo);
  TMsgDlgButtons = set of TMsgDlgBtn;

  TCommonDialog = class(TComponent)
  private
    FTitle: string;
  public
    function Execute(): Boolean; virtual; abstract;
    property Title: string read FTitle write FTitle;
  end;

  TOpenDialog = class(TCommonDialog)
  private
    FFileName: string;
    FFilter: string;
    FDefaultExt: string;
  public
    function Execute(): Boolean; override;
    property FileName: string read FFileName write FFileName;
    property Filter: string read FFilter write FFilter;
    property DefaultExt: string read FDefaultExt write FDefaultExt;
  end;

  TSaveDialog = class(TOpenDialog)
  public
    function Execute(): Boolean; override;
  end;

  TColorDialog = class(TCommonDialog)
  private
    FColor: TColor;
  public
    function Execute(): Boolean; override;
    property Color: TColor read FColor write FColor;
  end;

  TFontDialog = class(TCommonDialog)
  private
    FFont: TFont;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Execute(): Boolean; override;
    property Font: TFont read FFont;
  end;

  TClipboard = class
  private
    function GetAsText(): string;
    procedure SetAsText(const AValue: string);
  public
    property AsText: string read GetAsText write SetAsText;
  end;

  TFindOption = (frMatchCase, frWholeWord, frFindNext, frReplace, frReplaceAll);
  TFindOptions = set of TFindOption;

  TFindDialog = class(TCommonDialog)
  private
    FFindText: string;
    FMatchCase: Boolean;
    FWholeWord: Boolean;
    FOnFind: TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    function Execute(): Boolean; override;
    property FindText: string read FFindText write FFindText;
    property MatchCase: Boolean read FMatchCase write FMatchCase;
    property WholeWord: Boolean read FWholeWord write FWholeWord;
    property OnFind: TNotifyEvent read FOnFind write FOnFind;
  end;

  TReplaceDialog = class(TFindDialog)
  private
    FReplaceText: string;
    FReplaceAllClicked: Boolean;
    FOnReplace: TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    function Execute(): Boolean; override;
    property ReplaceText: string read FReplaceText write FReplaceText;
    property ReplaceAllClicked: Boolean read FReplaceAllClicked;
    property OnReplace: TNotifyEvent read FOnReplace write FOnReplace;
  end;

var
  Clipboard: TClipboard;

procedure ShowMessage(const AMsg: string);
function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType;
  AButtons: TMsgDlgButtons): Int32;
function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;

implementation

uses
  gui.stdctrls,
  gui.buttons,
  gui.forms;

var
  GCustomColors: array[0..15] of UInt32;

procedure ShowMessage(const AMsg: string);
var
  WT, WC: TWideBuf;
begin
  WT := Utf8ToWide(AMsg);
  WC := Utf8ToWide('Thông báo');
  MessageBoxW(GetMainFormHwnd(), WidePtr(WT), WidePtr(WC), MB_OK or MB_ICONINFORMATION);
end;

function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType;
  AButtons: TMsgDlgButtons): Int32;
var
  Flags: UInt32;
  WT, WC: TWideBuf;
  Cap: string;
begin
  Flags := 0;
  Cap := 'Thông báo';
  case ADlgType of
    mtWarning: begin Flags := Flags or MB_ICONWARNING; Cap := 'Cảnh báo'; end;
    mtError: begin Flags := Flags or MB_ICONERROR; Cap := 'Lỗi'; end;
    mtConfirmation: begin Flags := Flags or MB_ICONQUESTION; Cap := 'Xác nhận'; end;
  else
    Flags := Flags or MB_ICONINFORMATION;
  end;
  if (mbYes in AButtons) and (mbNo in AButtons) and (mbCancel in AButtons) then
    Flags := Flags or MB_YESNOCANCEL
  else if (mbYes in AButtons) and (mbNo in AButtons) then
    Flags := Flags or MB_YESNO
  else if (mbOk in AButtons) and (mbCancel in AButtons) then
    Flags := Flags or MB_OKCANCEL
  else
    Flags := Flags or MB_OK;

  WT := Utf8ToWide(AMsg);
  WC := Utf8ToWide(Cap);
  Result := MessageBoxW(GetMainFormHwnd(), WidePtr(WT), WidePtr(WC), Flags);
end;

function BuildFilterWide(const AFilter: string): TWideBuf;
var
  W: TWideBuf;
  I, N: Int;
begin
  if AFilter = '' then
  begin
    SetLength(Result, 2);
    Result[0] := 0;
    Result[1] := 0;
    Exit;
  end;
  W := Utf8ToWide(AFilter);
  N := Length(W);
  SetLength(Result, N + 1);
  for I := 0 to N - 1 do
  begin
    if W[I] = UInt16(124) then
      Result[I] := 0
    else
      Result[I] := W[I];
  end;
  Result[N] := 0;
end;

function RunFileDlg(ASave: Boolean; AOwner: TComponent;
  const ATitle, AFilter, ADefExt: string; var AFileName: string): Boolean;
var
  Ofn: TOpenFileNameW;
  WFilter, WTitle, WDefExt, WInitFile, FileBuf: TWideBuf;
  I, N: Int;
  OwnerHwnd: Pointer;
begin
  OwnerHwnd := GetMainFormHwnd();
  if (AOwner <> nil) and (AOwner is TWinControl) then
    OwnerHwnd := TWinControl(AOwner).HandleNeeded();

  WFilter := BuildFilterWide(AFilter);
  WTitle := Utf8ToWide(ATitle);
  WDefExt := Utf8ToWide(ADefExt);
  SetLength(FileBuf, 1024);
  for I := 0 to 1023 do FileBuf[I] := 0;
  if AFileName <> '' then
  begin
    WInitFile := Utf8ToWide(AFileName);
    N := Length(WInitFile);
    if N > 1023 then N := 1023;
    for I := 0 to N - 1 do FileBuf[I] := WInitFile[I];
  end;

  Ofn.LStructSize := SizeOf(TOpenFileNameW);
  Ofn.Pad0 := 0;
  Ofn.HwndOwner := OwnerHwnd;
  Ofn.HInstance := nil;
  Ofn.LpstrFilter := WidePtr(WFilter);
  Ofn.LpstrCustomFilter := nil;
  Ofn.NMaxCustFilter := 0;
  Ofn.NFilterIndex := 1;
  Ofn.LpstrFile := @FileBuf[0];
  Ofn.NMaxFile := 1024;
  Ofn.Pad1 := 0;
  Ofn.LpstrFileTitle := nil;
  Ofn.NMaxFileTitle := 0;
  Ofn.Pad2 := 0;
  Ofn.LpstrInitialDir := nil;
  if ATitle <> '' then Ofn.LpstrTitle := WidePtr(WTitle)
  else Ofn.LpstrTitle := nil;
  if ASave then
    Ofn.Flags := OFN_OVERWRITEPROMPT or OFN_PATHMUSTEXIST or OFN_NOCHANGEDIR
  else
    Ofn.Flags := OFN_FILEMUSTEXIST or OFN_PATHMUSTEXIST or OFN_NOCHANGEDIR;
  Ofn.NFileOffset := 0;
  Ofn.NFileExtension := 0;
  if ADefExt <> '' then Ofn.LpstrDefExt := WidePtr(WDefExt)
  else Ofn.LpstrDefExt := nil;
  Ofn.LCustData := 0;
  Ofn.LpfnHook := nil;
  Ofn.LpTemplateName := nil;
  Ofn.PvReserved := nil;
  Ofn.DwReserved := 0;
  Ofn.FlagsEx := 0;

  if ASave then
    Result := GetSaveFileNameW(@Ofn) <> 0
  else
    Result := GetOpenFileNameW(@Ofn) <> 0;

  if Result then
    AFileName := WideToUtf8(@FileBuf[0], -1);
end;

function TOpenDialog.Execute(): Boolean;
begin
  Result := RunFileDlg(False, Owner, FTitle, FFilter, FDefaultExt, FFileName);
end;

function TSaveDialog.Execute(): Boolean;
begin
  Result := RunFileDlg(True, Owner, FTitle, FFilter, FDefaultExt, FFileName);
end;

function TColorDialog.Execute(): Boolean;
var
  Cc: TChooseColorW;
  OwnerHwnd: Pointer;
begin
  OwnerHwnd := GetMainFormHwnd();
  if (Owner <> nil) and (Owner is TWinControl) then
    OwnerHwnd := TWinControl(Owner).HandleNeeded();
  Cc.LStructSize := SizeOf(TChooseColorW);
  Cc.Pad0 := 0;
  Cc.HwndOwner := OwnerHwnd;
  Cc.HInstance := nil;
  Cc.RgbResult := FColor;
  Cc.Pad1 := 0;
  Cc.LpCustColors := @GCustomColors[0];
  Cc.Flags := CC_RGBINIT or CC_FULLOPEN;
  Cc.Pad2 := 0;
  Cc.LCustData := 0;
  Cc.LpfnHook := nil;
  Cc.LpTemplateName := nil;
  Result := ChooseColorW(@Cc) <> 0;
  if Result then FColor := Cc.RgbResult;
end;

constructor TFontDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFont := TFont.Create();
end;

destructor TFontDialog.Destroy;
begin
  FFont.Free();
  inherited Destroy();
end;

function TFontDialog.Execute(): Boolean;
var
  Lf: TLogFontW;
  Cf: TChooseFontW;
  WName: TWideBuf;
  I, N, DpiVal: Int32;
  OwnerHwnd: Pointer;
  NewStyles: TFontStyles;
begin
  OwnerHwnd := GetMainFormHwnd();
  if (Owner <> nil) and (Owner is TWinControl) then
    OwnerHwnd := TWinControl(Owner).HandleNeeded();
  DpiVal := Int32(GetDpiForSystem());
  if DpiVal < 96 then DpiVal := 96;

  Lf.LfHeight := -MulDiv(FFont.Size, DpiVal, 72);
  Lf.LfWidth := 0;
  Lf.LfEscapement := 0;
  Lf.LfOrientation := 0;
  if fsBold in FFont.Style then Lf.LfWeight := 700 else Lf.LfWeight := 400;
  if fsItalic in FFont.Style then Lf.LfItalic := 1 else Lf.LfItalic := 0;
  if fsUnderline in FFont.Style then Lf.LfUnderline := 1 else Lf.LfUnderline := 0;
  if fsStrikeOut in FFont.Style then Lf.LfStrikeOut := 1 else Lf.LfStrikeOut := 0;
  Lf.LfCharSet := 1;
  Lf.LfOutPrecision := 0;
  Lf.LfClipPrecision := 0;
  Lf.LfQuality := 5;
  Lf.LfPitchAndFamily := 0;
  for I := 0 to 31 do Lf.LfFaceName[I] := 0;
  WName := Utf8ToWide(FFont.Name);
  N := Int32(Length(WName));
  if N > 31 then N := 31;
  for I := 0 to N - 1 do
    Lf.LfFaceName[I] := WName[I];

  Cf.LStructSize := SizeOf(TChooseFontW);
  Cf.Pad0 := 0;
  Cf.HwndOwner := OwnerHwnd;
  Cf.Hdc := nil;
  Cf.LpLogFont := @Lf;
  Cf.IPointSize := FFont.Size * 10;
  Cf.Flags := CF_SCREENFONTS or CF_INITTOLOGFONTSTRUCT or CF_EFFECTS;
  Cf.RgbColors := FFont.Color;
  Cf.Pad1 := 0;
  Cf.LCustData := 0;
  Cf.LpfnHook := nil;
  Cf.LpTemplateName := nil;
  Cf.HInstance := nil;
  Cf.LpszStyle := nil;
  Cf.NFontType := 0;
  Cf.MissingAlign := 0;

  Result := ChooseFontW(@Cf) <> 0;
  if Result then
  begin
    FFont.Name := WideToUtf8(@Lf.LfFaceName[0], -1);
    if Cf.IPointSize > 0 then FFont.Size := Cf.IPointSize div 10;
    FFont.Color := Cf.RgbColors;
    NewStyles := [];
    if Lf.LfWeight >= 700 then NewStyles := NewStyles + [fsBold];
    if Lf.LfItalic <> 0 then NewStyles := NewStyles + [fsItalic];
    if Lf.LfUnderline <> 0 then NewStyles := NewStyles + [fsUnderline];
    if Lf.LfStrikeOut <> 0 then NewStyles := NewStyles + [fsStrikeOut];
    FFont.Style := NewStyles;
  end;
end;

function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;
var
  Bi: TBrowseInfoW;
  WT, DispBuf, PathBuf: TWideBuf;
  Pidl: Pointer;
  I: Int;
begin
  Result := False;
  WT := Utf8ToWide(ACaption);
  SetLength(DispBuf, 512);
  SetLength(PathBuf, 1024);
  for I := 0 to 511 do DispBuf[I] := 0;
  for I := 0 to 1023 do PathBuf[I] := 0;
  Bi.HwndOwner := GetMainFormHwnd();
  Bi.PidlRoot := nil;
  Bi.PszDisplayName := @DispBuf[0];
  Bi.LpszTitle := WidePtr(WT);
  Bi.UlFlags := BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE;
  Bi.Pad0 := 0;
  Bi.Lpfn := nil;
  Bi.LParam := 0;
  Bi.IImage := 0;
  Bi.Pad1 := 0;
  Pidl := SHBrowseForFolderW(@Bi);
  if Pidl <> nil then
  begin
    if SHGetPathFromIDListW(Pidl, @PathBuf[0]) <> 0 then
    begin
      ADirectory := WideToUtf8(@PathBuf[0], -1);
      Result := True;
    end;
    CoTaskMemFree(Pidl);
  end;
end;

function TClipboard.GetAsText(): string;
var
  H, P: Pointer;
begin
  Result := '';
  if IsClipboardFormatAvailable(CF_UNICODETEXT) = 0 then Exit;
  if OpenClipboard(nil) = 0 then Exit;
  H := GetClipboardData(CF_UNICODETEXT);
  if H <> nil then
  begin
    P := GlobalLock(H);
    if P <> nil then
    begin
      Result := WideToUtf8(P, -1);
      GlobalUnlock(H);
    end;
  end;
  CloseClipboard();
end;

procedure TClipboard.SetAsText(const AValue: string);
var
  W: TWideBuf;
  H, P: Pointer;
  I: Int;
  Dst: PUInt16;
begin
  W := Utf8ToWide(AValue);
  if OpenClipboard(nil) = 0 then Exit;
  EmptyClipboard();
  H := GlobalAlloc(GMEM_MOVEABLE, UInt64(Length(W) * 2));
  if H <> nil then
  begin
    P := GlobalLock(H);
    if P <> nil then
    begin
      for I := 0 to Length(W) - 1 do
      begin
        Dst := P + I * 2;
        Dst^ := W[I];
      end;
      GlobalUnlock(H);
      SetClipboardData(CF_UNICODETEXT, H);
    end;
  end;
  CloseClipboard();
end;

{ TFindDialog }

constructor TFindDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Title := 'Find';
  FFindText := '';
  FMatchCase := False;
  FWholeWord := False;
end;

function TFindDialog.Execute(): Boolean;
var
  Dlg: TForm;
  Lbl: TLabel;
  Edt: TEdit;
  ChkCase, ChkWord: TCheckBox;
  BtnOk, BtnCancel: TBitBtn;
  Ev: TNotifyEvent;
begin
  Result := False;
  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 380;
    Dlg.Height := 168;
    if Title <> '' then Dlg.Caption := Title
    else Dlg.Caption := 'Find';

    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.SetBounds(14, 14, 72, 20);
    Lbl.Caption := 'Find what:';

    Edt := TEdit.Create(Dlg);
    Edt.Parent := Dlg;
    Edt.SetBounds(90, 12, 266, 24);
    Edt.Text := FFindText;

    ChkCase := TCheckBox.Create(Dlg);
    ChkCase.Parent := Dlg;
    ChkCase.SetBounds(14, 48, 130, 22);
    ChkCase.Caption := 'Match case';
    ChkCase.Checked := FMatchCase;

    ChkWord := TCheckBox.Create(Dlg);
    ChkWord.Parent := Dlg;
    ChkWord.SetBounds(154, 48, 140, 22);
    ChkWord.Caption := 'Whole word';
    ChkWord.Checked := FWholeWord;

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    BtnOk.Caption := 'Find Next';
    BtnOk.SetBounds(184, 86, 84, 28);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    BtnCancel.SetBounds(274, 86, 82, 28);

    if Dlg.ShowModal() = mrOk then
    begin
      FFindText := Edt.Text;
      FMatchCase := ChkCase.Checked;
      FWholeWord := ChkWord.Checked;
      Ev := FOnFind;
      if Assigned(Ev) then Ev(Self);
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

{ TReplaceDialog }

constructor TReplaceDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Title := 'Replace';
  FReplaceText := '';
  FReplaceAllClicked := False;
end;

function TReplaceDialog.Execute(): Boolean;
var
  Dlg: TForm;
  LblFind, LblRep: TLabel;
  EdtFind, EdtRep: TEdit;
  ChkCase, ChkAll: TCheckBox;
  BtnOk, BtnCancel: TBitBtn;
  Ev: TNotifyEvent;
begin
  Result := False;
  FReplaceAllClicked := False;
  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 396;
    Dlg.Height := 196;
    if Title <> '' then Dlg.Caption := Title
    else Dlg.Caption := 'Replace';

    LblFind := TLabel.Create(Dlg);
    LblFind.Parent := Dlg;
    LblFind.SetBounds(14, 14, 84, 20);
    LblFind.Caption := 'Find what:';

    EdtFind := TEdit.Create(Dlg);
    EdtFind.Parent := Dlg;
    EdtFind.SetBounds(104, 12, 268, 24);
    EdtFind.Text := FindText;

    LblRep := TLabel.Create(Dlg);
    LblRep.Parent := Dlg;
    LblRep.SetBounds(14, 46, 84, 20);
    LblRep.Caption := 'Replace with:';

    EdtRep := TEdit.Create(Dlg);
    EdtRep.Parent := Dlg;
    EdtRep.SetBounds(104, 44, 268, 24);
    EdtRep.Text := FReplaceText;

    ChkCase := TCheckBox.Create(Dlg);
    ChkCase.Parent := Dlg;
    ChkCase.SetBounds(14, 78, 120, 22);
    ChkCase.Caption := 'Match case';
    ChkCase.Checked := MatchCase;

    ChkAll := TCheckBox.Create(Dlg);
    ChkAll.Parent := Dlg;
    ChkAll.SetBounds(154, 78, 140, 22);
    ChkAll.Caption := 'Replace all';

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    BtnOk.Caption := 'Replace';
    BtnOk.SetBounds(198, 114, 84, 28);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    BtnCancel.SetBounds(288, 114, 84, 28);

    if Dlg.ShowModal() = mrOk then
    begin
      FindText := EdtFind.Text;
      FReplaceText := EdtRep.Text;
      MatchCase := ChkCase.Checked;
      FReplaceAllClicked := ChkAll.Checked;
      Ev := FOnReplace;
      if Assigned(Ev) then Ev(Self);
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

initialization
  Clipboard := TClipboard.Create();

end.
