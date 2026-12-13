{
  GUI Form & Resource Demo - Built with --frm gui_frm_demo.frm --rc gui_frm_demo.rc
}
program gui_frm_demo;

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.buttons,
  gui.extctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms,
  gui_frm_demo_ui;

type
  TMainForm = class(TDemoFormBase)
  private
    FClicks: Int32;
  public
    procedure BtnRunClick(Sender: TObject); override;
    procedure RgModeClick(Sender: TObject); override;
  end;

procedure TMainForm.BtnRunClick(Sender: TObject);
begin
  Inc(FClicks);
  LblResult.Caption := 'Trạng thái: Đã bấm ' + IntToStrTiny(FClicks) +
    ' lần | Note=' + EdNote.Text + ' | Spin=' + IntToStrTiny(SpnCount.Value);
  MainStatus.SimpleText := LblResult.Caption;
end;

procedure TMainForm.RgModeClick(Sender: TObject);
begin
  MainStatus.SimpleText := 'Chế độ: ' + RgMode.GetItem(RgMode.ItemIndex);
end;

var
  MainForm: TMainForm;

begin
  Application.Initialize();
  MainForm := TMainForm.Create(nil);
  Application.MainForm := MainForm;

  if CmdLineHasArg('--test') then
  begin
    MainForm.Show();
    Application.ProcessMessages();

    if Application.ComCtlMajorVersion() < 6 then Halt(10);
    if MainForm.CurrentDpi < 96 then Halt(11);
    if MainForm.EdNote.Text <> 'Xin chào từ gui_frm_demo.frm' then Halt(12);
    if MainForm.RgMode.ItemCount() <> 4 then Halt(13);
    if MainForm.SpnCount.Value <> 10 then Halt(14);

    MainForm.BtnRun.Click();
    Application.ProcessMessages();
    if Pos('Đã bấm', MainForm.LblResult.Caption) < 0 then Halt(15);

    MainForm.Close();
    Application.ProcessMessages();
    Halt(0);
  end;

  Application.Run();
end.
