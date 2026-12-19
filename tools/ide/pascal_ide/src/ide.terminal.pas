{
  TEmbeddedTerminal - integrated shell panel for pascal_ide.
  Hosts a shell process (cmd / powershell / bash) via TDuplexPipeProcess
  with stdin/stdout pipes. Output renders into a read-only TMemo; user
  input is typed into a TEdit line and sent to the process stdin.
  Works in the project BaseDir / folder workspace cwd. Process is
  terminated when the terminal is freed or the tab closes.
}
unit ide.terminal;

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
  flat.controls,
  ide.proc,
  ide.i18n,
  ide.settings;

type
  TEmbeddedTerminal = class (TPanel)
  private
    FProc: TDuplexPipeProcess;
    FTmr: TTimer;
    FMemo: TMemo;
    FEdtInput: TEdit;
    FBtnClear: TFlatButton;
    FShell: string;
    FWorkDir: string;
    FPendingInput: string;

    procedure OnTimer(Sender: TObject);
    procedure OnInputKeyDown(Sender: TObject; var Key: UInt16; Shift: TShiftState);
    procedure OnClear(Sender: TObject);
    procedure AppendOut(const AText: string);
  public
    constructor Create(AOwner: TComponent; const AShell, AWorkDir: string;
      ALang: TIdeLang); reintroduce;
    destructor Destroy(); override;

    procedure SetWorkDir(const AWorkDir: string);
    procedure SendText(const AText: string);
    procedure Clear();
  end;

implementation

constructor TEmbeddedTerminal.Create(AOwner: TComponent; const AShell,
  AWorkDir: string; ALang: TIdeLang);
begin
  inherited Create(AOwner);
  FShell := AShell;
  FWorkDir := AWorkDir;
  Color := RGB(30, 30, 30);
  Align := alClient;

  FProc := TDuplexPipeProcess.Create();

  FMemo := TMemo.Create(Self);
  FMemo.Parent := Self;
  FMemo.Align := alClient;
  FMemo.ReadOnly := True;
  FMemo.WordWrap := False;
  FMemo.Font.Name := 'Consolas';
  FMemo.Font.Size := 10;
  FMemo.Color := RGB(30, 30, 30);
  FMemo.Font.Color := RGB(220, 220, 220);

  { Input row }
  FEdtInput := TEdit.Create(Self);
  FEdtInput.Parent := Self;
  FEdtInput.Align := alBottom;
  FEdtInput.Height := 24;
  FEdtInput.Font.Name := 'Consolas';
  FEdtInput.Font.Size := 10;
  FEdtInput.OnKeyDown := @Self.OnInputKeyDown;

  FBtnClear := TFlatButton.Create(Self);
  FBtnClear.Parent := Self;
  FBtnClear.Align := alBottom;
  FBtnClear.Height := 24;
  FBtnClear.Width := 80;
  FBtnClear.Variant := fvOutline;
  FBtnClear.Radius := 4;
  FBtnClear.Caption := Tr(ALang, 'btn_terminal_clear');
  FBtnClear.OnClick := @Self.OnClear;

  FTmr := TTimer.Create(Self);
  FTmr.Interval := 100;
  FTmr.Enabled := False;
  FTmr.OnTimer := @Self.OnTimer;

  { Start the shell }
  if FProc.Start(FShell, '', FWorkDir) then
  begin
    FTmr.Enabled := True;
    AppendOut('Terminal started: ' + FShell + #13#10);
    AppendOut('cwd: ' + FWorkDir + #13#10 + '> ');
  end
  else
  begin
    AppendOut('Failed to start shell: ' + FShell + #13#10);
  end;
end;

destructor TEmbeddedTerminal.Destroy();
begin
  FTmr.Enabled := False;
  if FProc <> nil then
  begin
    FProc.Stop();
    FProc.Free();
    FProc := nil;
  end;
  inherited Destroy();
end;

procedure TEmbeddedTerminal.SetWorkDir(const AWorkDir: string);
begin
  FWorkDir := AWorkDir;
end;

procedure TEmbeddedTerminal.SendText(const AText: string);
begin
  FPendingInput := FPendingInput + AText;
end;

procedure TEmbeddedTerminal.Clear();
begin
  if FMemo <> nil then
    FMemo.Clear();
end;

procedure TEmbeddedTerminal.OnTimer(Sender: TObject);
var
  Avail: UInt32;
  Chunk: string;
begin
  if FProc = nil then Exit;
  if not FProc.IsRunning() then
  begin
    FTmr.Enabled := False;
    AppendOut('[process exited]' + #13#10 + '> ');
    Exit;
  end;
  if FProc.PollAvailable(Avail) and (Avail > 0) then
  begin
    Chunk := FProc.ReadChunk(Avail);
    if Chunk <> '' then AppendOut(Chunk);
  end;
  { flush pending input to the shell (retry next tick if write failed) }
  if FPendingInput <> '' then
  begin
    if FProc.WriteBytes(FPendingInput) then
      FPendingInput := '';
  end;
end;

procedure TEmbeddedTerminal.OnInputKeyDown(Sender: TObject; var Key: UInt16;
  Shift: TShiftState);
begin
  if Key = 13 then { Enter }
  begin
    Key := 0;
    SendText(FEdtInput.Text + #13#10);
    AppendOut(FEdtInput.Text + #13#10);
    FEdtInput.Text := '';
  end;
end;

procedure TEmbeddedTerminal.OnClear(Sender: TObject);
begin
  Clear();
end;

procedure TEmbeddedTerminal.AppendOut(const AText: string);
begin
  if FMemo <> nil then
    FMemo.Append(AText);
end;

end.
