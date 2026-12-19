program gui_layouts_libinfo;
{$APPTYPE GUI}

uses
  SysUtils,
  Process,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms;

type
  TLayoutsDemoForm = class (TForm)
  private
    FCards: TCardPanel;
    FCollapsible1: TCollapsiblePanel;
    FCollapsible2: TCollapsiblePanel;
    FToolTip: TToolTip;
    FBtnCard0: TButton;
    FBtnCard1: TButton;
    FBtnExportMd: TButton;
    FBtnColor: TButton;
    FBtnFont: TButton;
    FLblDemo: TLabel;
    FMemoApi: TMemo;
    procedure HandleShowCard0(Sender: TObject);
    procedure HandleShowCard1(Sender: TObject);
    procedure HandlePickColor(Sender: TObject);
    procedure HandlePickFont(Sender: TObject);
    procedure HandleExportLibInfo(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function RunSelfTest(): Boolean;
  end;

function RunLibInfoMarkdown(const AUnitName: string): string;
var
  ExeDir, LibInfoPath, LibPath, Chunk: string;
  Proc: TProcess;
begin
  Result := '';
  ExeDir := ExtractFilePath(ParamStr(0));
  LibInfoPath := ExpandFileName(ExeDir + '..\..\..\bin\libinfo.exe');
  if not FileExists(LibInfoPath) then
    LibInfoPath := ExpandFileName(ExeDir + '..\..\bin\libinfo.exe');
  LibPath := ExpandFileName(ExeDir + '..\..\..\lib\libflatui.a');
  if not FileExists(LibPath) then
    LibPath := ExpandFileName(ExeDir + '..\..\lib\libflatui.a');
  if (not FileExists(LibInfoPath)) or (not FileExists(LibPath)) then
    Exit('libinfo.exe or libflatui.a not found relative to ' + ExeDir);

  Proc := TProcess.Create(nil);
  try
    Proc.Executable := LibInfoPath;
    Proc.Parameters.Add('--export-md');
    Proc.Parameters.Add('-');
    Proc.Parameters.Add(LibPath);
    if AUnitName <> '' then
    begin
      Proc.Parameters.Add('--unit');
      Proc.Parameters.Add(AUnitName);
    end;
    Proc.Execute();
    repeat
      Chunk := Proc.ReadOutput();
      Result := Result + Chunk;
    until (Chunk = '') and (not Proc.Running);
    Proc.WaitOnExit();
  finally
    Proc.Free();
  end;
end;

constructor TLayoutsDemoForm.Create(AOwner: TComponent);
var
  TopBar, LeftAcc, Card0, Card1: TPanel;
  FlowP: TFlowPanel;
  GridP: TGridPanel;
  I: Int32;
  BtnItem: TButton;
  LblB: TLabel;
begin
  inherited Create(AOwner);
  Caption := 'libgui.a New Controls (TCardPanel, TCollapsiblePanel, TToolTip) & libinfo';
  Width := 880;
  Height := 580;
  Position := poScreenCenter;

  FToolTip := TToolTip.Create(Self);
  FToolTip.Balloon := True;
  FToolTip.SetTitle('SDK Hint', 1);

  TopBar := TPanel.Create(Self);
  TopBar.Parent := Self;
  TopBar.Align := alTop;
  TopBar.Height := 44;

  FBtnCard0 := TButton.Create(Self);
  FBtnCard0.Parent := TopBar;
  FBtnCard0.SetBounds(10, 8, 126, 28);
  FBtnCard0.Caption := 'Card 1: Layouts';
  FBtnCard0.OnClick := @Self.HandleShowCard0;
  FToolTip.Attach(FBtnCard0, 'Switch TCardPanel to TFlowPanel & TGridPanel page');

  FBtnCard1 := TButton.Create(Self);
  FBtnCard1.Parent := TopBar;
  FBtnCard1.SetBounds(144, 8, 138, 28);
  FBtnCard1.Caption := 'Card 2: libinfo MD';
  FBtnCard1.OnClick := @Self.HandleShowCard1;
  FToolTip.Attach(FBtnCard1, 'View live libinfo --export-md output');

  FBtnColor := TButton.Create(Self);
  FBtnColor.Parent := TopBar;
  FBtnColor.SetBounds(290, 8, 108, 28);
  FBtnColor.Caption := 'Pick Color...';
  FBtnColor.OnClick := @Self.HandlePickColor;

  FBtnFont := TButton.Create(Self);
  FBtnFont.Parent := TopBar;
  FBtnFont.SetBounds(406, 8, 108, 28);
  FBtnFont.Caption := 'Pick Font...';
  FBtnFont.OnClick := @Self.HandlePickFont;

  FBtnExportMd := TButton.Create(Self);
  FBtnExportMd.Parent := TopBar;
  FBtnExportMd.SetBounds(522, 8, 150, 28);
  FBtnExportMd.Caption := 'Inspect libflatui.a';
  FBtnExportMd.OnClick := @Self.HandleExportLibInfo;

  LeftAcc := TPanel.Create(Self);
  LeftAcc.Parent := Self;
  LeftAcc.Align := alLeft;
  LeftAcc.Width := 250;

  FCollapsible1 := TCollapsiblePanel.Create(Self);
  FCollapsible1.Parent := LeftAcc;
  FCollapsible1.Align := alTop;
  FCollapsible1.Caption := 'Accordion Section A';
  FCollapsible1.ExpandedHeight := 160;
  FLblDemo := TLabel.Create(Self);
  FLblDemo.Parent := FCollapsible1.Body;
  FLblDemo.SetBounds(12, 12, 220, 60);
  FLblDemo.Caption := 'Click header above to collapse/expand this Win32 panel.';

  FCollapsible2 := TCollapsiblePanel.Create(Self);
  FCollapsible2.Parent := LeftAcc;
  FCollapsible2.Align := alTop;
  FCollapsible2.Caption := 'Accordion Section B';
  FCollapsible2.ExpandedHeight := 140;
  LblB := TLabel.Create(Self);
  LblB.Parent := FCollapsible2.Body;
  LblB.SetBounds(12, 12, 220, 48);
  LblB.Caption := 'TCollapsiblePanel automatically realigns siblings!';

  FCards := TCardPanel.Create(Self);
  FCards.Parent := Self;
  FCards.Align := alClient;

  Card0 := FCards.AddCard('Layouts');
  FlowP := TFlowPanel.Create(Self);
  FlowP.Parent := Card0;
  FlowP.Align := alTop;
  FlowP.Height := 110;
  FlowP.Padding := 10;
  FlowP.GapX := 8;
  FlowP.GapY := 8;
  for I := 1 to 6 do
  begin
    BtnItem := TButton.Create(Self);
    BtnItem.Parent := FlowP;
    BtnItem.SetBounds(0, 0, 96, 28);
    BtnItem.Caption := 'Flow #' + IntToStr(I);
    FToolTip.Attach(BtnItem, 'Item ' + IntToStr(I) + ' managed by TFlowPanel');
  end;

  GridP := TGridPanel.Create(Self);
  GridP.Parent := Card0;
  GridP.Align := alClient;
  GridP.Columns := 3;
  GridP.Padding := 10;
  GridP.GapX := 8;
  GridP.GapY := 8;
  for I := 1 to 6 do
  begin
    BtnItem := TButton.Create(Self);
    BtnItem.Parent := GridP;
    BtnItem.Caption := 'Grid Cell ' + IntToStr(I);
  end;

  Card1 := FCards.AddCard('LibInfo');
  FMemoApi := TMemo.Create(Self);
  FMemoApi.Parent := Card1;
  FMemoApi.Align := alClient;
  FMemoApi.ReadOnly := True;
  FMemoApi.Font.Name := 'Consolas';
  FMemoApi.Font.Size := 9;
  FMemoApi.Text := 'Click "Inspect libflatui.a" to run libinfo --export-md live.';
end;

destructor TLayoutsDemoForm.Destroy;
begin
  if FBtnCard0 <> nil then FBtnCard0.OnClick := nil;
  if FBtnCard1 <> nil then FBtnCard1.OnClick := nil;
  if FBtnExportMd <> nil then FBtnExportMd.OnClick := nil;
  if FBtnColor <> nil then FBtnColor.OnClick := nil;
  if FBtnFont <> nil then FBtnFont.OnClick := nil;
  inherited Destroy();
end;

procedure TLayoutsDemoForm.HandleShowCard0(Sender: TObject); begin FCards.ActiveCardIndex := 0; end;
procedure TLayoutsDemoForm.HandleShowCard1(Sender: TObject); begin FCards.ActiveCardIndex := 1; end;

procedure TLayoutsDemoForm.HandlePickColor(Sender: TObject);
var
  CD: TColorDialog;
begin
  CD := TColorDialog.Create(nil);
  try
    CD.Color := FLblDemo.Font.Color;
    if CD.Execute() then
    begin
      FLblDemo.Font.Color := CD.Color;
      FLblDemo.Invalidate();
    end;
  finally
    CD.Free();
  end;
end;

procedure TLayoutsDemoForm.HandlePickFont(Sender: TObject);
var
  FD: TFontDialog;
begin
  FD := TFontDialog.Create(nil);
  try
    FD.Font.Assign(FLblDemo.Font);
    if FD.Execute() then
      FLblDemo.Font.Assign(FD.Font);
  finally
    FD.Free();
  end;
end;

procedure TLayoutsDemoForm.HandleExportLibInfo(Sender: TObject);
begin
  FCards.ActiveCardIndex := 1;
  FMemoApi.Text := RunLibInfoMarkdown('flat.controls');
end;

function TLayoutsDemoForm.RunSelfTest(): Boolean;
var
  HOpen: Int32;
begin
  HandleNeeded();
  Realign();
  if FCards.CardCount() <> 2 then Exit(False);
  FCards.ActiveCardIndex := 1;
  if FCards.ActiveCardIndex <> 1 then Exit(False);
  HOpen := FCollapsible1.Height;
  FCollapsible1.Toggle();
  if (FCollapsible1.Expanded) or (FCollapsible1.Height >= HOpen) then Exit(False);
  FCollapsible1.Toggle();
  if (not FCollapsible1.Expanded) or (FCollapsible1.Height <> HOpen) then Exit(False);
  FToolTip.UpdateText(FBtnCard0, 'Updated balloon tooltip');
  WriteLn('GUI_LAYOUTS_LIBINFO_OK cards=', FCards.CardCount(), ' collapsed_h=', FCollapsible1.HeaderHeight);
  Result := True;
end;

var
  MainForm: TLayoutsDemoForm;
  Ok: Boolean;
begin
  Application.Initialize();
  MainForm := TLayoutsDemoForm.Create(nil);
  Application.MainForm := MainForm;
  if CmdLineHasArg('--test') then
  begin
    Ok := MainForm.RunSelfTest();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
    if not Ok then Halt(1);
  end
  else
  begin
    Application.Run();
    Application.MainForm := nil;
    MainForm := nil;
    Application := nil;
    Screen := nil;
  end;
end.
