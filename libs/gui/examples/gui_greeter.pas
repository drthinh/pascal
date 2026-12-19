{
  GUI Greeter Example - Object Pascal Win32 GUI OOP equivalent of BlaiseUI Greeter
  Features TMainMenu, Anchors, TEdit, TCheckBox, TButton, TListBox, TStatusBar.
}
program gui_greeter;

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.comctrls,
  gui.dialogs,
  gui.forms;

type
  TGreeterForm = class(TForm)
  private
    FEditName: TEdit;
    FChkShout: TCheckBox;
    FBtnGreet: TButton;
    FBtnQuit: TButton;
    FLblGreeting: TLabel;
    FListHistory: TListBox;
    FStatus: TStatusBar;
    FMenuClear: TMenuItem;
    function MakeGreeting(): string;
    procedure UpdateStatus;
    procedure GreetClick(Sender: TObject);
    procedure ClearHistoryClick(Sender: TObject);
    procedure CopyGreetingClick(Sender: TObject);
    procedure AboutClick(Sender: TObject);
    procedure QuitClick(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
  end;

constructor TGreeterForm.Create(AOwner: TComponent);
var
  MainMenu: TMainMenu;
  FileMenu, HelpMenu: TMenuItem;
  LblName, LblHist: TLabel;
begin
  inherited Create(AOwner);
  Caption := 'Greeter — GUI Object Pascal Win32 GUI';
  SetBounds(0, 0, 500, 410);
  Constraints.MinWidth := 400;
  Constraints.MinHeight := 300;
  Position := poScreenCenter;

  MainMenu := TMainMenu.Create(Self);
  FileMenu := MainMenu.AddMenu('&Tệp');
  FileMenu.AddItem('&Chào lại', @Self.GreetClick);
  FileMenu.AddItem('Copy lời chào', @Self.CopyGreetingClick);
  FMenuClear := FileMenu.AddItem('Xóa lịch sử', @Self.ClearHistoryClick);
  FileMenu.AddSeparator();
  FileMenu.AddItem('&Thoát', @Self.QuitClick);
  HelpMenu := MainMenu.AddMenu('Trợ &giúp');
  HelpMenu.AddItem('Giới thiệu...', @Self.AboutClick);
  Menu := MainMenu;

  LblName := TLabel.Create(Self);
  LblName.Parent := Self;
  LblName.SetBounds(16, 18, 54, 20);
  LblName.Caption := 'Name:';

  FEditName := TEdit.Create(Self);
  FEditName.Parent := Self;
  FEditName.SetBounds(74, 15, 260, 24);
  FEditName.Text := 'Graeme';
  FEditName.Anchors := [akLeft, akTop, akRight];

  FChkShout := TCheckBox.Create(Self);
  FChkShout.Parent := Self;
  FChkShout.SetBounds(348, 17, 110, 22);
  FChkShout.Caption := 'Shout';
  FChkShout.Anchors := [akTop, akRight];

  FBtnGreet := TButton.Create(Self);
  FBtnGreet.Parent := Self;
  FBtnGreet.SetBounds(16, 52, 96, 30);
  FBtnGreet.Caption := 'Greet';
  FBtnGreet.Default := True;
  FBtnGreet.OnClick := @Self.GreetClick;

  FLblGreeting := TLabel.Create(Self);
  FLblGreeting.Parent := Self;
  FLblGreeting.SetBounds(124, 58, 220, 22);
  FLblGreeting.Font.Bold := True;
  FLblGreeting.Font.Size := 10;
  FLblGreeting.Caption := 'Hello, Graeme!';
  FLblGreeting.Anchors := [akLeft, akTop, akRight];

  FBtnQuit := TButton.Create(Self);
  FBtnQuit.Parent := Self;
  FBtnQuit.SetBounds(368, 52, 96, 30);
  FBtnQuit.Caption := 'Quit';
  FBtnQuit.Anchors := [akTop, akRight];
  FBtnQuit.OnClick := @Self.QuitClick;

  LblHist := TLabel.Create(Self);
  LblHist.Parent := Self;
  LblHist.SetBounds(16, 94, 120, 20);
  LblHist.Caption := 'History:';

  FListHistory := TListBox.Create(Self);
  FListHistory.Parent := Self;
  FListHistory.SetBounds(16, 118, 448, 200);
  FListHistory.Anchors := [akLeft, akTop, akRight, akBottom];
  FListHistory.Items.Add('1. Hello, Ada');
  FListHistory.Items.Add('2. Hello, Niklaus');
  FListHistory.Items.Add('3. Hello, Anders');
  FListHistory.Items.Add('4. Hello, Ελένη');

  FStatus := TStatusBar.Create(Self);
  FStatus.Parent := Self;
  UpdateStatus();
end;

function TGreeterForm.MakeGreeting(): string;
var
  Who: string;
begin
  Who := FEditName.Text;
  if Who = '' then Who := 'stranger';
  Result := 'Hello, ' + Who + '!';
  if FChkShout.Checked then
    Result := UpperAsciiStr(Result);
end;

procedure TGreeterForm.UpdateStatus;
begin
  FStatus.SimpleText := 'Lịch sử: ' + IntToStrTiny(FListHistory.Items.Count()) +
    ' mục | ComCtl v' + IntToStrTiny(Application.ComCtlMajorVersion()) +
    ' | DPI ' + IntToStrTiny(CurrentDpi);
end;

procedure TGreeterForm.GreetClick(Sender: TObject);
var
  Msg: string;
begin
  Msg := MakeGreeting();
  FLblGreeting.Caption := Msg;
  FListHistory.Items.Add(IntToStrTiny(FListHistory.Items.Count() + 1) + '. ' + Msg);
  FListHistory.ItemIndex := FListHistory.Items.Count() - 1;
  UpdateStatus();
end;

procedure TGreeterForm.ClearHistoryClick(Sender: TObject);
begin
  FListHistory.Items.Clear();
  FLblGreeting.Caption := 'Lịch sử đã xóa';
  UpdateStatus();
end;

procedure TGreeterForm.CopyGreetingClick(Sender: TObject);
begin
  Clipboard.AsText := FLblGreeting.Caption;
  FStatus.SimpleText := 'Đã copy: ' + FLblGreeting.Caption;
end;

procedure TGreeterForm.AboutClick(Sender: TObject);
begin
  ShowMessage('GUI Greeter — Viết theo mô hình class/event Object Pascal, hỗ trợ ComCtl 6 & HiDPI.');
end;

procedure TGreeterForm.QuitClick(Sender: TObject);
begin
  Close();
end;

var
  MainForm: TGreeterForm;

begin
  Application.Initialize();
  MainForm := TGreeterForm.Create(nil);
  Application.MainForm := MainForm;

  if CmdLineHasArg('--test') then
  begin
    MainForm.Show();
    Application.ProcessMessages();
    if Application.ComCtlMajorVersion() < 6 then Halt(10);
    if MainForm.CurrentDpi < 96 then Halt(11);
    MainForm.FChkShout.Checked := True;
    MainForm.FBtnGreet.Click();
    Application.ProcessMessages();
    if MainForm.FLblGreeting.Caption <> 'HELLO, GRAEME!' then Halt(12);
    if MainForm.FListHistory.Items.Count() <> 5 then Halt(13);
    if MainForm.FListHistory.Items[4] <> '5. HELLO, GRAEME!' then Halt(14);
    MainForm.TriggerMenuCommand(MainForm.FMenuClear);
    Application.ProcessMessages();
    if MainForm.FListHistory.Items.Count() <> 0 then Halt(15);
    MainForm.Close();
    Application.ProcessMessages();
    Halt(0);
  end;

  Application.Run();
end.
