{
  TKeyBindingsDialog - keybinding editor for pascal_ide.
  Lists every registered command with its current shortcut, lets the user
  record a new shortcut (conflict-checked), clear, or reset to defaults.
  Changes are saved to TIdeSettings.Keybindings on OK.
}
unit ide.keybindings;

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
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  ide.proc,
  ide.i18n,
  ide.settings,
  ide.commands;

type
  TKeyBindingsDialog = class
  private
    FSettings: TIdeSettings;
    FLang: TIdeLang;

    FDlg: TForm;
    FList: TListView;
    FCmdMap: TStringArray; // index -> command id, parallel to list rows

    FCapturing: Boolean;
    FCapturingCmdId: string;

    FBtnRecord, FBtnClear, FBtnReset, FBtnOk, FBtnCancel: TBitBtn;

    procedure OnListSelect(Sender: TObject);
    procedure OnRecord(Sender: TObject);
    procedure OnClear(Sender: TObject);
    procedure OnReset(Sender: TObject);
    procedure OnOk(Sender: TObject);
    procedure OnCancel(Sender: TObject);
    procedure OnFormKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
    procedure ApplyCapture(Key: UInt16; Shift: TShiftState);
    function ShortcutToStr(Key: UInt16; Shift: TShiftState): string;
    function FindCommandIndexById(const AId: string): Int32;
    function ShortcutUsedBy(const AShortcut, AExceptId: string): string;
    procedure LoadList();
    procedure SaveBindings();
    function RunModal(): Boolean;
    procedure RowUpdateCmdId(const ACmdId, AShortcut: string);
  public
    static function Show(AOwner: TWinControl; ALang: TIdeLang;
      var ASettings: TIdeSettings): Boolean;
  end;

implementation

const
  VK_BACK_KEY = 8;
  VK_TAB_KEY = 9;
  VK_RETURN_KEY = 13;
  VK_ESCAPE_KEY = 27;
  VK_SPACE_KEY = 32;
  VK_F1_KEY = $70;

  static function TKeyBindingsDialog.Show(AOwner: TWinControl; ALang: TIdeLang;
    var ASettings: TIdeSettings): Boolean;
var
  Dlg: TKeyBindingsDialog;
begin
  Result := False;
  Dlg := TKeyBindingsDialog.Create();
  try
    Dlg.FSettings := ASettings;
    Dlg.FLang := ALang;
    Result := Dlg.RunModal();
    if Result then ASettings := Dlg.FSettings;
  finally
    Dlg.Free();
  end;
end;

function TKeyBindingsDialog.RunModal(): Boolean;
var
  Lbl, LblHint: TLabel;
  BtnRow: TPanel;
begin
  Result := False;
  FDlg := TForm.Create(nil);
  try
    FDlg.BorderStyle := bsDialog;
    FDlg.Position := poMainFormCenter;
    FDlg.Width := 640;
    FDlg.Height := 420;
    if FLang = langVi then FDlg.Caption := Tr(FLang, 'kb_title')
    else FDlg.Caption := Tr(FLang, 'kb_title');
    FDlg.KeyPreview := False;

    Lbl := TLabel.Create(FDlg);
    Lbl.Parent := FDlg;
    Lbl.SetBounds(16, 12, 200, 22);
    Lbl.Caption := Tr(FLang, 'kb_col_command');

    FList := TListView.Create(FDlg);
    FList.Parent := FDlg;
    FList.SetBounds(16, 40, 600, 280);
    FList.RowSelect := True;
    FList.GridLines := True;
    FList.AddColumn(0, Tr(FLang, 'kb_col_command'), 120);
    FList.AddColumn(1, Tr(FLang, 'kb_col_name'), 200);
    FList.AddColumn(2, Tr(FLang, 'kb_col_category'), 100);
    FList.AddColumn(3, Tr(FLang, 'kb_col_shortcut'), 120);
    FList.OnSelectItem := @Self.OnListSelect;
    LoadList();

    LblHint := TLabel.Create(FDlg);
    LblHint.Parent := FDlg;
    LblHint.SetBounds(16, 326, 600, 20);
    LblHint.Font.Size := 8;
    if FLang = langVi then
      LblHint.Caption := 'Chọn lệnh, nhấn Ghi phím tắt rồi bấm phím mới. Phím tắt bị xung đột sẽ bị cảnh báo.'
    else
      LblHint.Caption := 'Select a command, click Record Shortcut, then press the new key. Conflicts are warned.';

    BtnRow := TPanel.Create(FDlg);
    BtnRow.Parent := FDlg;
    BtnRow.SetBounds(16, 352, 600, 40);

    FBtnRecord := TBitBtn.Create(FDlg);
    FBtnRecord.Parent := BtnRow;
    FBtnRecord.SetBounds(8, 8, 110, 26);
    FBtnRecord.Kind := bkCustom;
    if FLang = langVi then FBtnRecord.Caption := Tr(FLang, 'kb_btn_record')
    else FBtnRecord.Caption := Tr(FLang, 'kb_btn_record');
    FBtnRecord.OnClick := @Self.OnRecord;

    FBtnClear := TBitBtn.Create(FDlg);
    FBtnClear.Parent := BtnRow;
    FBtnClear.SetBounds(122, 8, 100, 26);
    FBtnClear.Kind := bkCustom;
    if FLang = langVi then FBtnClear.Caption := Tr(FLang, 'kb_btn_clear')
    else FBtnClear.Caption := Tr(FLang, 'kb_btn_clear');
    FBtnClear.OnClick := @Self.OnClear;

    FBtnReset := TBitBtn.Create(FDlg);
    FBtnReset.Parent := BtnRow;
    FBtnReset.SetBounds(226, 8, 110, 26);
    FBtnReset.Kind := bkCustom;
    if FLang = langVi then FBtnReset.Caption := Tr(FLang, 'kb_btn_reset')
    else FBtnReset.Caption := Tr(FLang, 'kb_btn_reset');
    FBtnReset.OnClick := @Self.OnReset;

    FBtnOk := TBitBtn.Create(FDlg);
    FBtnOk.Parent := FDlg;
    FBtnOk.SetBounds(460, 352, 80, 28);
    FBtnOk.Kind := bkOK;
    FBtnOk.Caption := Tr(FLang, 'kb_btn_ok');
    FBtnOk.OnClick := @Self.OnOk;

    FBtnCancel := TBitBtn.Create(FDlg);
    FBtnCancel.Parent := FDlg;
    FBtnCancel.SetBounds(548, 352, 80, 28);
    FBtnCancel.Kind := bkCancel;
    FBtnCancel.Caption := Tr(FLang, 'kb_btn_cancel');
    FBtnCancel.OnClick := @Self.OnCancel;

    FDlg.OnKeyDown := @Self.OnFormKeyDown;

    if FDlg.ShowModal() = mrOk then
    begin
      Result := True;
      SaveBindings();
    end;
  finally
    FDlg := nil;
    FList := nil;
  end;
end;

procedure TKeyBindingsDialog.LoadList();
var
  I, K: Int32;
  Cmd: TCommand;
  Row: Int32;
begin
  FList.Clear();
  SetLength(FCmdMap, 0);
  for I := 0 to CommandRegistry.Count() - 1 do
  begin
    Cmd := CommandRegistry.Items(I);
    Row := FList.AddRow(Cmd.Id);
    FList.SetSubItem(Row, 1, Cmd.Name);
    FList.SetSubItem(Row, 2, Cmd.Category);
    FList.SetSubItem(Row, 3, Cmd.Shortcut);
    K := Length(FCmdMap);
    SetLength(FCmdMap, K + 1);
    FCmdMap[K] := Cmd.Id;
  end;
  if FList.ItemCount > 0 then FList.SelectedIndex := 0;
end;

function TKeyBindingsDialog.ShortcutToStr(Key: UInt16; Shift: TShiftState): string;
var
  Parts: TStringArray;
  N: Int32;
begin
  SetLength(Parts, 0);
  N := 0;
  if ssShift in Shift then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Shift'; Inc(N);
  end;
  if ssCtrl in Shift then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Ctrl'; Inc(N);
  end;
  if ssAlt in Shift then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Alt'; Inc(N);
  end;
  if Key = VK_BACK_KEY then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Back'; Inc(N);
  end
  else if Key = VK_TAB_KEY then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Tab'; Inc(N);
  end
  else if Key = VK_RETURN_KEY then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Enter'; Inc(N);
  end
  else if Key = VK_ESCAPE_KEY then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Esc'; Inc(N);
  end
  else if Key = VK_SPACE_KEY then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'Space'; Inc(N);
  end
  else if (Key >= $70) and (Key <= $7B) then
  begin
    SetLength(Parts, N + 1); Parts[N] := 'F' + IntToStr(Key - $70 + 1); Inc(N);
  end
  else if (Key >= Ord('0')) and (Key <= Ord('9')) then
  begin
    SetLength(Parts, N + 1); Parts[N] := Chr(Key); Inc(N);
  end
  else if (Key >= Ord('A')) and (Key <= Ord('Z')) then
  begin
    SetLength(Parts, N + 1); Parts[N] := Chr(Key); Inc(N);
  end
  else
  begin
    SetLength(Parts, N + 1); Parts[N] := IntToStr(Key); Inc(N);
  end;
  Result := Parts[0];
  for N := 1 to Length(Parts) - 1 do
    Result := Parts[N] + '+' + Result;
end;

function TKeyBindingsDialog.ShortcutUsedBy(const AShortcut, AExceptId: string): string;
var
  I: Int32;
  Cmd: TCommand;
begin
  Result := '';
  for I := 0 to CommandRegistry.Count() - 1 do
  begin
    Cmd := CommandRegistry.Items(I);
    if Cmd.Id = AExceptId then Continue;
    if LowerAsciiStr(Cmd.Shortcut) = LowerAsciiStr(AShortcut) then
    begin
      Result := Cmd.Id;
      Exit;
    end;
  end;
end;

function TKeyBindingsDialog.FindCommandIndexById(const AId: string): Int32;
var
  I: Int32;
begin
  Result := -1;
  for I := 0 to Length(FCmdMap) - 1 do
    if FCmdMap[I] = AId then Exit(I);
end;

procedure TKeyBindingsDialog.ApplyCapture(Key: UInt16; Shift: TShiftState);
var
  Sc: string;
  Row: Int32;
  UsedBy: string;
begin
  Sc := ShortcutToStr(Key, Shift);
  if Sc = '' then Exit;
  if FCapturingCmdId = '' then Exit;
  UsedBy := ShortcutUsedBy(Sc, FCapturingCmdId);
  if UsedBy <> '' then
  begin
    if MessageDlg(Format(Tr(FLang, 'kb_conflict'), [Sc, UsedBy]), mtWarning, [mbYes, mbNo]) = mrNo then
      Exit;
  end;
  Row := FindCommandIndexById(FCapturingCmdId);
  if Row >= 0 then
  begin
    FList.SetSubItem(Row, 3, Sc);
    CommandRegistry.SetShortcut(FCapturingCmdId, Sc);
  end;
  FCapturing := False;
  FCapturingCmdId := '';
  FDlg.KeyPreview := False;
end;

procedure TKeyBindingsDialog.OnListSelect(Sender: TObject);
begin
  { selection only }
end;

procedure TKeyBindingsDialog.OnRecord(Sender: TObject);
var
  Row: Int32;
begin
  Row := FList.SelectedIndex;
  if Row < 0 then Exit;
  FCapturingCmdId := FCmdMap[Row];
  FCapturing := True;
  FDlg.KeyPreview := True;
end;

procedure TKeyBindingsDialog.OnClear(Sender: TObject);
var
  Row: Int32;
  Cmd: TCommand;
begin
  Row := FList.SelectedIndex;
  if Row < 0 then Exit;
  Cmd := CommandRegistry.Get(FCmdMap[Row]);
  if Cmd.Id <> '' then
  begin
    CommandRegistry.SetShortcut(FCmdMap[Row], '');
    FList.SetSubItem(Row, 3, '');
  end;
end;

procedure TKeyBindingsDialog.OnReset(Sender: TObject);
var
  I: Int32;
  Cmd: TCommand;
begin
  { Reset every command to its built-in default (clear ini overrides).
    CommandRegistry already holds defaults from RegisterCommands; clearing
    FSettings.Keybindings removes the ini overrides so defaults take effect. }
  for I := 0 to CommandRegistry.Count() - 1 do
  begin
    Cmd := CommandRegistry.Items(I);
    CommandRegistry.SetShortcut(Cmd.Id, '');
    RowUpdateCmdId(Cmd.Id, '');
  end;
  SetLength(FSettings.Keybindings, 0);
  FSettings.KeybindingsVersion := 1;
  LoadList();
end;

procedure TKeyBindingsDialog.RowUpdateCmdId(const ACmdId, AShortcut: string);
var
  I: Int32;
begin
  for I := 0 to Length(FCmdMap) - 1 do
    if FCmdMap[I] = ACmdId then
  begin
    FList.SetSubItem(I, 3, AShortcut);
    Exit;
  end;
end;

procedure TKeyBindingsDialog.OnOk(Sender: TObject);
begin
  SaveBindings();
  FDlg.ModalResult := mrOk;
end;

procedure TKeyBindingsDialog.OnCancel(Sender: TObject);
begin
  FDlg.ModalResult := mrCancel;
end;

procedure TKeyBindingsDialog.OnFormKeyDown(Sender: TObject; var Key: UInt16;
  Shift: TShiftState);
begin
  if not FCapturing then Exit;
  Key := 0;
  ApplyCapture(Key, Shift);
end;

procedure TKeyBindingsDialog.SaveBindings();
var
  I: Int32;
  Cmd: TCommand;
  Entry: string;
  K: Int32;
begin
  SetLength(FSettings.Keybindings, 0);
  for I := 0 to CommandRegistry.Count() - 1 do
  begin
    Cmd := CommandRegistry.Items(I);
    Entry := Cmd.Id + '=' + Cmd.Shortcut;
    K := Length(FSettings.Keybindings);
    SetLength(FSettings.Keybindings, K + 1);
    FSettings.Keybindings[K] := Entry;
  end;
  FSettings.KeybindingsVersion := 1;
end;

end.
