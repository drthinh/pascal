{$APPTYPE GUI}
{$R layout_form.frm}
{
  Example 16: Zero-Coordinate Declarative Layout Form (.frm + frm2pas v1.3.0)
  The entire nested layout tree (TUiDockLayout, TUiFlexLayout, TUiSplitLayout,
  TUiScrollLayout, TUiGridLayout with ColumnSpecs, and TUiFormLayout with FormLabel)
  is defined declaratively inside layout_form.frm and compiled by frm2pas v1.3.0.
}
program FrmDeclarativeLayoutDemo;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.forms,
  ui.theme,
  ui.layout,
  layout_form_ui;

type
  TDeclarativeAppForm = class(TFormBase)
  public
    procedure InitRuntimeData;
    procedure ClearEvents;
    procedure OnNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string); override;
    procedure OnSliderChange(Sender: TObject); override;
    procedure OnThemeSwitch(Sender: TObject); override;
    procedure OnApplyClick(Sender: TObject); override;
    procedure HandleThemeChanged(Sender: TObject);
  end;

procedure TDeclarativeAppForm.InitRuntimeData;
begin
  Color := UiCurrentTheme().Background;
  IpAddr.SetAddressBytes(10, 0, 2, 15);
  ChartNet.SetLabels(['09:00', '10:00', '11:00', '12:00', '13:00', '14:00']);
  ChartNet.AddSeries('Ingress', RGB(0, 120, 212), [32.0, 48.0, 61.0, 74.0, 82.0, 95.0], True);
  ChartNet.AddSeries('Cache', RGB(16, 185, 129), [24.0, 35.0, 44.0, 56.0, 68.0, 77.0], False);
  UiThemeManager().Subscribe(@Self.HandleThemeChanged);
end;

procedure TDeclarativeAppForm.ClearEvents;
begin
  UiThemeManager().Unsubscribe(@Self.HandleThemeChanged);
  NavBar.OnSelect := nil;
  SliderVal.OnChange := nil;
  SwitchDark.OnChange := nil;
  BtnApply.OnClick := nil;
end;

procedure TDeclarativeAppForm.HandleThemeChanged(Sender: TObject);
begin
  Color := UiCurrentTheme().Background;
  Invalidate();
end;

procedure TDeclarativeAppForm.OnNavSelect(Sender: TObject; AIndex: Int32; const ATitle: string);
begin
  Crumb.SetPathItems(['SDK', 'Forms', ATitle]);
  HeaderSec.Title := ATitle + ' — Declarative Layout';
end;

procedure TDeclarativeAppForm.OnSliderChange(Sender: TObject);
begin
  KpiScale.ValueText := IntToStr(SliderVal.Position) + '%';
end;

procedure TDeclarativeAppForm.OnThemeSwitch(Sender: TObject);
begin
  if SwitchDark.Checked then
  begin
    UiThemeManager().ApplyPreset(utOfficeDarkGray);
    StatusStrip.RightText := 'Office Dark Gray';
  end
  else
  begin
    UiThemeManager().ApplyPreset(utOfficeColorful);
    StatusStrip.RightText := 'Office Colorful';
  end;
end;

procedure TDeclarativeAppForm.OnApplyClick(Sender: TObject);
begin
  StatusStrip.LeftText := 'Applied IP ' + IpAddr.GetAddressStr() + ' (Quota ' + IntToStr(SliderVal.Position) + '%)';
end;

procedure RunApp;
var
  Form: TDeclarativeAppForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  UiThemeManager().ApplyPreset(utOfficeColorful);

  Form := TDeclarativeAppForm.Create(nil);
  try
    Form.InitRuntimeData();
    if IsTest then
    begin
      Form.Show();
      Application.ProcessMessages();
      if (Form.IpAddr.GetAddressStr() <> '10.0.2.15') or
         (Form.ChartNet.Width <= 40) or
         (Form.CfgForm.Height < 120) then
      begin
        WriteLn('[FAIL] Example 16 layout bounds/state mismatch');
        Halt(2);
      end;
      Form.SwitchDark.Checked := True;
      Application.ProcessMessages();
      Form.SwitchDark.Checked := False;
      Application.ProcessMessages();
      Form.Close();
    end
    else
    begin
      Form.Show();
      Application.Run();
    end;
  finally
    Form.ClearEvents();
    Form.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  RunApp();
end.
