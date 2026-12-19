{$APPTYPE GUI}
program TestGuiWave1Ext;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  gui.forms,
  gui.validation,
  ui.theme,
  ui.layout,
  ui.animate,
  flat.controls,
  flat.inputs,
  flat.lists;

type
  TWave1Harness = class (TObject)
  public
    Form: TForm;
    BtnA, BtnB, BtnC: TButton;
    FlatBtn: TFlatButton;
    FlatGrid: TFlatDataGrid;
    Vle: TValueListEditor;
    ColorPick: TColorBox;
    EdtEmail, EdtAge, EdtCustom: TEdit;
    ErrLbl: TLabel;
    FlatTxt: TFlatTextBox;
    Validator: TValidator;

    EnterCount: Int32;
    ExitCount: Int32;
    GridSetCount: Int32;
    LastGridVal: string;
    VleChangeCount: Int32;

    procedure OnCtrlEnter(Sender: TObject);
    procedure OnCtrlExit(Sender: TObject);
    procedure OnGridSetEdit(Sender: TObject; ACol, ARow: Int32; const AValue: string);
    procedure OnVleValidate(Sender: TObject; ACol, ARow: Int32;
      const AKeyName, AKeyValue: string; var AAccept: Boolean);
    procedure OnVleStringsChange(Sender: TObject);
    function OnCustomScoreCheck(ASender: TObject; AControl: TControl;
      const AValue: string; out AErrorMsg: string): Boolean;
    procedure ClearEvents;
  end;

procedure TWave1Harness.OnCtrlEnter(Sender: TObject);
begin
  Inc(EnterCount);
end;

procedure TWave1Harness.OnCtrlExit(Sender: TObject);
begin
  Inc(ExitCount);
end;

procedure TWave1Harness.OnGridSetEdit(Sender: TObject; ACol, ARow: Int32; const AValue: string);
begin
  Inc(GridSetCount);
  LastGridVal := AValue;
end;

procedure TWave1Harness.OnVleValidate(Sender: TObject; ACol, ARow: Int32;
  const AKeyName, AKeyValue: string; var AAccept: Boolean);
begin
  if AKeyValue = 'BAD' then AAccept := False;
end;

procedure TWave1Harness.OnVleStringsChange(Sender: TObject);
begin
  Inc(VleChangeCount);
end;

function TWave1Harness.OnCustomScoreCheck(ASender: TObject; AControl: TControl;
  const AValue: string; out AErrorMsg: string): Boolean;
begin
  Result := (AValue <> 'FORBIDDEN');
  if not Result then AErrorMsg := 'Value is forbidden';
end;

procedure TWave1Harness.ClearEvents;
begin
  if BtnA <> nil then begin BtnA.OnEnter := nil; BtnA.OnExit := nil; end;
  if BtnB <> nil then begin BtnB.OnEnter := nil; BtnB.OnExit := nil; end;
  if Vle <> nil then
  begin
    Vle.OnSetEditText := nil;
    Vle.OnValidate := nil;
    Vle.OnStringsChange := nil;
  end;
  if Validator <> nil then
  begin
    Validator.OnValidationChanged := nil;
    Validator.ClearRules();
  end;
end;

procedure RunTests;
var
  H: TWave1Harness;
  EditChild: TControl;
  EdHwnd: Pointer;
  LR, TB: Int32;
  L, T, R, B: Int32;
  PB: TFlatProgressBar;
  St: TUiStackLayout;
  ThBlend: TUiTheme;
begin
  UiThemeManager().ApplyPreset(utOfficeColorful);
  H := TWave1Harness.Create();
  try
    H.Form := TForm.Create(nil);
    H.Form.Width := 920;
    H.Form.Height := 640;
    H.Form.Position := poScreenCenter;
    H.Form.Caption := 'GUI Wave 1 Extension Test';

    { 1. TabOrder, TabStop, Focus & MSAA Accessibility }
    H.BtnA := TButton.Create(H.Form);
    H.BtnA.Parent := H.Form;
    H.BtnA.SetBounds(20, 20, 100, 28);
    H.BtnA.Caption := 'Button A';
    H.BtnA.AccessibleName := 'Primary Action';
    H.BtnA.AccessibleRole := arButton;
    H.BtnA.OnEnter := @H.OnCtrlEnter;
    H.BtnA.OnExit := @H.OnCtrlExit;

    H.BtnB := TButton.Create(H.Form);
    H.BtnB.Parent := H.Form;
    H.BtnB.SetBounds(130, 20, 100, 28);
    H.BtnB.Caption := 'Button B';
    H.BtnB.OnEnter := @H.OnCtrlEnter;
    H.BtnB.OnExit := @H.OnCtrlExit;

    H.BtnC := TButton.Create(H.Form);
    H.BtnC.Parent := H.Form;
    H.BtnC.SetBounds(240, 20, 100, 28);
    H.BtnC.Caption := 'Button C';

    H.FlatBtn := TFlatButton.Create(H.Form);
    H.FlatBtn.Parent := H.Form;
    H.FlatBtn.SetBounds(350, 20, 120, 32);
    H.FlatBtn.Caption := 'Flat Action';
    H.FlatBtn.AccessibleName := 'Flat Action Button';

    H.FlatGrid := TFlatDataGrid.Create(H.Form);
    H.FlatGrid.Parent := H.Form;
    H.FlatGrid.SetBounds(20, 380, 420, 160);

    { Reorder: C -> A -> B }
    H.BtnC.TabOrder := 0;
    H.BtnA.TabOrder := 1;
    H.BtnB.TabOrder := 2;

    if GetWindow(H.BtnC.Handle, GW_HWNDNEXT) <> H.BtnA.Handle then Halt(10);
    if GetWindow(H.BtnA.Handle, GW_HWNDNEXT) <> H.BtnB.Handle then Halt(11);

    H.BtnB.TabStop := False;
    if (GetWindowLongPtrW(H.BtnB.Handle, GWL_STYLE) and WS_TABSTOP) <> 0 then Halt(12);
    H.BtnB.TabStop := True;
    if (GetWindowLongPtrW(H.BtnB.Handle, GWL_STYLE) and WS_TABSTOP) = 0 then Halt(13);

    if (not H.FlatBtn.TabStop) or (H.FlatBtn.AccessibleRole <> arButton) then Halt(14);
    if (not H.FlatGrid.TabStop) or (H.FlatGrid.AccessibleRole <> arGrid) then Halt(15);
    if H.BtnA.AccessibleName <> 'Primary Action' then Halt(16);

    { 2. TStringGrid & TValueListEditor In-Place Editing }
    H.Vle := TValueListEditor.Create(H.Form);
    H.Vle.Parent := H.Form;
    H.Vle.SetBounds(20, 70, 360, 180);
    H.Vle.OnSetEditText := @H.OnGridSetEdit;
    H.Vle.OnValidate := @H.OnVleValidate;
    H.Vle.OnStringsChange := @H.OnVleStringsChange;

    H.Vle.InsertRow('Host', 'localhost');
    H.Vle.InsertRow('Port', '8080');
    H.Vle.InsertRow('Mode', 'Fast');
    if H.Vle.KeyCount() <> 3 then Halt(20);
    if not H.Vle.CanHandleMouseWheel() then Halt(21);
    if not (goEditing in H.Vle.Options) then Halt(22);

    { 3. TColorBox AllowCustomColor }
    H.ColorPick := TColorBox.Create(H.Form);
    H.ColorPick.Parent := H.Form;
    H.ColorPick.SetBounds(400, 70, 200, 26);
    if H.ColorPick.ColorCount <> 16 then Halt(30);
    H.ColorPick.AllowCustomColor := True;
    if H.ColorPick.ColorCount <> 17 then Halt(31);
    H.ColorPick.Selected := RGB(12, 34, 56);
    if H.ColorPick.Selected <> RGB(12, 34, 56) then Halt(32);

    { 4. TValidator + TValidationRule }
    H.EdtEmail := TEdit.Create(H.Form);
    H.EdtEmail.Parent := H.Form;
    H.EdtEmail.SetBounds(400, 120, 220, 24);

    H.ErrLbl := TLabel.Create(H.Form);
    H.ErrLbl.Parent := H.Form;
    H.ErrLbl.SetBounds(400, 148, 220, 18);
    H.ErrLbl.Visible := False;

    H.EdtAge := TEdit.Create(H.Form);
    H.EdtAge.Parent := H.Form;
    H.EdtAge.SetBounds(400, 175, 220, 24);

    H.FlatTxt := TFlatTextBox.Create(H.Form);
    H.FlatTxt.Parent := H.Form;
    H.FlatTxt.SetBounds(400, 210, 220, 34);
    H.FlatTxt.AccessibleName := 'Project Code';

    H.EdtCustom := TEdit.Create(H.Form);
    H.EdtCustom.Parent := H.Form;
    H.EdtCustom.SetBounds(400, 270, 220, 24);

    H.Validator := TValidator.Create(H.Form);
    H.Validator.AddRequired(H.EdtEmail, 'Email required', H.ErrLbl);
    H.Validator.AddRegex(H.EdtEmail, '^[^@]+@[^@]+\.[^@]+$', 'Bad email', True, H.ErrLbl);
    H.Validator.AddIntRange(H.EdtAge, 18, 99, 'Age 18..99');
    H.Validator.AddMinLength(H.FlatTxt, 4, 'Min 4 chars');
    H.Validator.AddMaxLength(H.FlatTxt, 12, 'Max 12 chars');
    H.Validator.AddFloatRange(H.EdtCustom, 0.5, 9.5, 'Score 0.5..9.5');
    H.Validator.AddCustom(H.EdtCustom, @H.OnCustomScoreCheck, 'Forbidden value');
    if H.Validator.RuleCount() <> 7 then Halt(40);

    H.Form.Show();
    Application.ProcessMessages();

    { Focus events check }
    H.BtnA.SetFocus();
    Application.ProcessMessages();
    H.BtnB.SetFocus();
    Application.ProcessMessages();
    if (H.EnterCount < 1) or (H.ExitCount < 1) then Halt(17);

    { Test double-click edit + commit (VK_RETURN = 13) }
    if not H.Vle.CellRect(1, 1, L, T, R, B) then Halt(23);
    LR := H.Vle.ScaleValue((L + R) div 2);
    TB := H.Vle.ScaleValue((T + B) div 2);
    SendMessageW(H.Vle.Handle, WM_LBUTTONDBLCLK, 1,
      Int64((UInt32(LR) and $FFFF) or (UInt32(TB) shl 16)));
    if not H.Vle.EditorMode then Halt(24);
    EditChild := H.Vle.GetControl(0);
    if EditChild = nil then Halt(25);
    EditChild.Text := '127.0.0.1';
    EdHwnd := TWinControl(EditChild).Handle;
    SendMessageW(EdHwnd, WM_KEYDOWN, 13, 0);
    if H.Vle.EditorMode then Halt(26);
    if H.Vle.GetValue('Host') <> '127.0.0.1' then Halt(27);
    if (H.GridSetCount < 1) or (H.LastGridVal <> '127.0.0.1') then Halt(28);

    { Test Escape cancel (VK_ESCAPE = 27) on row 2 }
    H.Vle.MoveSel(1, 2);
    H.Vle.ShowEditor();
    EditChild.Text := '9999';
    SendMessageW(EdHwnd, WM_KEYDOWN, 27, 0);
    if H.Vle.EditorMode or (H.Vle.GetValue('Port') <> '8080') then Halt(29);

    { Test OnValidate reject BAD / accept GOOD }
    H.Vle.MoveSel(1, 3);
    H.Vle.ShowEditor();
    EditChild.Text := 'BAD';
    H.Vle.HideEditor(True);
    if H.Vle.GetValue('Mode') <> 'Fast' then Halt(33);

    H.Vle.ShowEditor();
    EditChild.Text := 'GOOD';
    H.Vle.HideEditor(True);
    if H.Vle.GetValue('Mode') <> 'GOOD' then Halt(34);

    H.Vle.Clear();
    if H.Vle.KeyCount() <> 0 then Halt(35);

    { Validation failure checks }
    H.EdtEmail.Text := '';
    H.EdtAge.Text := '15';
    H.FlatTxt.Text := 'ab';
    H.EdtCustom.Text := '12.5';
    if H.Validator.ValidateAll(True) then Halt(41);
    if (H.ErrLbl.Caption <> 'Email required') or (not H.ErrLbl.Visible) then Halt(42);
    if H.FlatTxt.ErrorText <> 'Min 4 chars' then Halt(43);

    { Regex failure check }
    H.EdtEmail.Text := 'not-an-email';
    H.EdtAge.Text := '25';
    H.FlatTxt.Text := 'PROJ-01';
    H.EdtCustom.Text := '5.0';
    if H.Validator.ValidateAll(False) then Halt(44);
    if H.ErrLbl.Caption <> 'Bad email' then Halt(45);
    if H.FlatTxt.ErrorText <> '' then Halt(46);

    { All valid }
    H.EdtEmail.Text := 'User@Example.COM';
    if not H.Validator.ValidateAll(False) then Halt(47);
    if H.ErrLbl.Visible then Halt(48);

    H.Validator.ClearErrors();

    { Refactor verification checks: ProgressBar Radius clamp, LayoutContainer, ThemeTransition }
    PB := TFlatProgressBar.Create(H.Form);
    PB.Parent := H.Form;
    PB.Radius := -5;
    if PB.Radius <> 0 then Halt(49);
    PB.Radius := 8;
    if PB.Radius <> 8 then Halt(50);

    St := TUiStackLayout.Create(H.Form);
    St.Parent := H.Form;
    if not (St is TLayoutContainer) then Halt(51);
    St.BeginUpdate();
    if not St.IsUpdating() then Halt(52);
    St.Gap := 12;
    St.EndUpdate();
    if St.IsUpdating() then Halt(53);

    ThBlend := UiLerpTheme(CreateLightTheme(), CreateDarkTheme(), 0.5);
    if ThBlend.Kind <> utDark then Halt(54);
    UiAnimateThemePreset(utDark, 60);
    UiAnimateThemePreset(utOfficeColorful, 60);
    ReleaseUiThemeAnimator();

    H.Form.Hide();
    H.ClearEvents();
    WriteLn('GUI_WAVE1_EXT_OK rules=', H.Validator.RuleCount());
  finally
    PB := nil;
    St := nil;
    H.ClearEvents();
    H.Form.Free();
    H.Free();
    ReleaseUiThemeAnimator();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'GUI Wave 1 Extension Test';
  RunTests();
end.
