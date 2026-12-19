{$APPTYPE GUI}
{
  Example 33: GUI + Network HTTP Loopback Monitor
  Combines:
  - libgui + libcoreui (TUiDockLayout, ui.theme) + libflatui (TFlatCard, TFlatButton, TFlatTextBox, TFlatBadge)
  - Net.Http.Server (THttpServer running non-blocking PollOnce on background TThread)
  - Net.Http.Client (THttpClient GET & POST with timeouts)
  - Json.Types + Json.Parser, Encoding.Url, Compression.Gzip, Time.Stopwatch
}
program GuiNetHttpMonitor;

uses
  SysUtils,
  Classes,
  Net.Http.Server,
  Net.Http.Client,
  Json.Types,
  Json.Parser,
  Encoding.Url,
  Compression.Gzip,
  Time.Stopwatch,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.forms,
  ui.theme,
  ui.layout,
  flat.controls,
  flat.inputs;

type
  TMonitorHandler = class (IRequestHandler)
  private
    FCount: Int32;
  public
    constructor Create;
    procedure Handle(ARequest: THttpRequest; AResponse: THttpResponse);
  end;

  THttpLoopThread = class (TThread)
  private
    FServer: THttpServer;
    FHandler: IRequestHandler;
  protected
    procedure Execute; override;
  public
    constructor Create(AServer: THttpServer; AHandler: IRequestHandler);
  end;

  TNetMonitorForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    TopCard: TFlatCard;
    TopBarFlex: TUiFlexLayout;
    TxtUrl: TFlatTextBox;
    BtnGetStatus: TFlatButton;
    BtnPostEcho: TFlatButton;
    BadgeStatus: TFlatBadge;
    BodyCard: TFlatCard;
    LogCard: TFlatCard;
    MemJson: TMemo;
    ListLog: TListBox;

    Server: THttpServer;
    Handler: IRequestHandler;
    ServerThread: THttpLoopThread;
    Port: Int32;

    procedure InitUi;
    function StartLocalServer(): Boolean;
    procedure StopLocalServer;
    procedure FetchEndpoint(const AMethod, ARelUrl, ABody: string);
    procedure OnClickStatus(Sender: TObject);
    procedure OnClickEcho(Sender: TObject);
    procedure OnThemeChanged(Sender: TObject);
    procedure ClearEvents;
    function RunSelfTest(): Boolean;
  end;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

constructor TMonitorHandler.Create;
begin
  inherited Create();
  FCount := 0;
end;

procedure TMonitorHandler.Handle(ARequest: THttpRequest; AResponse: THttpResponse);
var
  Root: TJSONObject;
  Msg: string;
begin
  Inc(FCount);
  Root := TJSONObject.Create();
  try
    Root.Add('ok', True);
    Root.Add('method', ARequest.Method);
    Root.Add('path', ARequest.Path);
    Msg := ARequest.QueryParam('msg');
    Root.Add('msg', Msg);
    Root.Add('seq', Int64(FCount));
    AResponse.SetText(200, 'application/json', Root.AsJSON());
    AResponse.AddHeader('Cache-Control', 'no-cache');
  finally
    Root.Free();
  end;
end;

constructor THttpLoopThread.Create(AServer: THttpServer; AHandler: IRequestHandler);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FServer := AServer;
  FHandler := AHandler;
  Start();
end;

procedure THttpLoopThread.Execute;
begin
  while not Terminated do
  begin
    if not FServer.PollOnce(FHandler) then
      Sleep(4);
  end;
end;

function TNetMonitorForm.StartLocalServer(): Boolean;
var
  P: Int32;
  Srv: THttpServer;
begin
  Result := False;
  Port := 0;
  for P := 18940 to 18965 do
  begin
    Srv := THttpServer.Create(P);
    if Srv.Start() then
    begin
      Srv.SetNonBlocking();
      Server := Srv;
      Port := P;
      Handler := TMonitorHandler.Create();
      ServerThread := THttpLoopThread.Create(Server, Handler);
      Sleep(10);
      TxtUrl.Text := 'http://127.0.0.1:' + IntToStr(Port) + '/api/status?msg=' +
        UrlEncode('Pascal Win64 Ready', False);
      Exit(True);
    end;
    Srv.Free();
  end;
end;

procedure TNetMonitorForm.StopLocalServer;
begin
  if ServerThread <> nil then
  begin
    ServerThread.Terminate();
    ServerThread.WaitFor();
    ServerThread.Free();
    ServerThread := nil;
  end;
  if Server <> nil then
  begin
    Server.Free();
    Server := nil;
  end;
  Handler := nil;
end;

procedure TNetMonitorForm.OnThemeChanged(Sender: TObject);
begin
  Self.Color := UiCurrentTheme().Background;
  Self.Invalidate();
end;

procedure TNetMonitorForm.FetchEndpoint(const AMethod, ARelUrl, ABody: string);
var
  Cli: THttpClient;
  Resp: THttpClientResponse;
  SW: TStopwatch;
  Parser: TJSONParser;
  Dom: TJSONData;
  Obj: TJSONObject;
  Gz, RawBack, FullUrl: string;
begin
  FullUrl := 'http://127.0.0.1:' + IntToStr(Port) + ARelUrl;
  Cli := THttpClient.Create();
  SW := TStopwatch.StartNew();
  Resp := nil;
  try
    Cli.ConnectTimeoutMs := 2000;
    Cli.ReadTimeoutMs := 2000;
    if AMethod = 'POST' then
      Resp := Cli.Post(FullUrl, ABody, 'application/json')
    else
      Resp := Cli.Get(FullUrl);
    SW.Stop();

    AssertTrue(Resp <> nil, 'HTTP response object non-nil');
    AssertTrue(Resp.Status = 200, 'Expected HTTP 200 got ' + IntToStr(Resp.Status));
    AssertTrue((Length(Resp.Body) > 0) and (Byte(Resp.Body[0]) = 123),
      'Expected JSON body starting with "{", len=' + IntToStr(Length(Resp.Body)) +
      ' body=[' + Resp.Body + ']');

    Gz := GzipCompress(Resp.Body, 6, 'resp.json');
    RawBack := GzipDecompress(Gz);
    AssertTrue(RawBack = Resp.Body, 'Gzip compress/decompress mismatch');

    Parser := TJSONParser.Create(Resp.Body);
    try
      Dom := Parser.Parse();
      try
        Obj := TJSONObject(Dom);
        AssertTrue(Obj.Booleans['ok'], 'JSON ok field true');
        MemJson.Text := Obj.FormatJSON();
        BadgeStatus.Caption := 'HTTP ' + IntToStr(Resp.Status) + ' (' +
          IntToStr(Round(SW.ElapsedMs())) + ' ms | gz=' + IntToStr(Length(Gz)) + 'B)';
        ListLog.Items.Add(AMethod + ' ' + ARelUrl + ' -> ' + IntToStr(Resp.Status) +
          ' seq=' + IntToStr(Obj.Integers['seq']));
      finally
        Dom.Free();
      end;
    finally
      Parser.Free();
    end;
  finally
    if Resp <> nil then Resp.Free();
    SW.Free();
    Cli.Free();
  end;
end;

procedure TNetMonitorForm.OnClickStatus(Sender: TObject);
begin
  FetchEndpoint('GET', '/api/status?msg=' + UrlEncode('Manual Ping', False), '');
end;

procedure TNetMonitorForm.OnClickEcho(Sender: TObject);
begin
  FetchEndpoint('POST', '/api/echo?msg=' + UrlEncode('Async Check', False), '{"ping":true}');
end;

procedure TNetMonitorForm.InitUi;
begin
  Self.Caption := 'Example 33 — HTTP Loopback Monitor (libgui + FlatUI + Net.Http + Gzip)';
  Self.Width := 920;
  Self.Height := 600;
  Self.Position := poScreenCenter;
  Self.Color := UiCurrentTheme().Background;
  UiThemeManager().Subscribe(@Self.OnThemeChanged);

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(12);
  RootDock.Gap := 10;

  TopCard := TFlatCard.Create(RootDock);
  TopCard.Parent := RootDock;
  TopCard.Title := 'HTTP/1.1 Loopback Server & Client Monitor';
  TopCard.Subtitle := 'Background TThread PollOnce + THttpClient + Json.Parser + Compression.Gzip';
  TopCard.Padding := 10;

  TopBarFlex := TUiFlexLayout.Create(TopCard);
  TopBarFlex.Parent := TopCard;
  TopBarFlex.Align := alClient;
  TopBarFlex.Direction := uoHorizontal;
  TopBarFlex.Gap := 8;
  TopBarFlex.CrossAlign := uaCenter;
  TopBarFlex.SetPadding(0);

  TxtUrl := TFlatTextBox.Create(TopBarFlex);
  TxtUrl.Parent := TopBarFlex;
  TxtUrl.Height := 32;
  TopBarFlex.AddFlex(TxtUrl, 1.0);

  BtnGetStatus := TFlatButton.Create(TopBarFlex);
  BtnGetStatus.Parent := TopBarFlex;
  BtnGetStatus.Height := 32;
  BtnGetStatus.Variant := fvPrimary;
  BtnGetStatus.Caption := 'GET Status';
  BtnGetStatus.OnClick := @Self.OnClickStatus;
  TopBarFlex.AddFixed(BtnGetStatus, 112);

  BtnPostEcho := TFlatButton.Create(TopBarFlex);
  BtnPostEcho.Parent := TopBarFlex;
  BtnPostEcho.Height := 32;
  BtnPostEcho.Variant := fvSuccess;
  BtnPostEcho.Caption := 'POST Echo';
  BtnPostEcho.OnClick := @Self.OnClickEcho;
  TopBarFlex.AddFixed(BtnPostEcho, 112);

  BadgeStatus := TFlatBadge.Create(TopBarFlex);
  BadgeStatus.Parent := TopBarFlex;
  BadgeStatus.Height := 26;
  BadgeStatus.Variant := fvPrimary;
  BadgeStatus.Caption := 'Ready';
  TopBarFlex.AddFixed(BadgeStatus, 180);

  LogCard := TFlatCard.Create(RootDock);
  LogCard.Parent := RootDock;
  LogCard.Title := 'Request History';
  LogCard.Padding := 8;

  ListLog := TListBox.Create(LogCard);
  ListLog.Parent := LogCard;
  ListLog.Align := alClient;

  BodyCard := TFlatCard.Create(RootDock);
  BodyCard.Parent := RootDock;
  BodyCard.Title := 'JSON Response Payload';
  BodyCard.Padding := 8;

  MemJson := TMemo.Create(BodyCard);
  MemJson.Parent := BodyCard;
  MemJson.Align := alClient;
  MemJson.ReadOnly := True;
  MemJson.Font.Name := 'Consolas';
  MemJson.Font.Size := 10;

  RootDock.DockTop(TopCard, 108);
  RootDock.DockBottom(LogCard, 155);
  RootDock.DockCenter(BodyCard);
  Self.HandleNeeded();
  RootDock.Realign();
end;

procedure TNetMonitorForm.ClearEvents;
begin
  UiThemeManager().Unsubscribe(@Self.OnThemeChanged);
  if BtnGetStatus <> nil then BtnGetStatus.OnClick := nil;
  if BtnPostEcho <> nil then BtnPostEcho.OnClick := nil;
end;

function TNetMonitorForm.RunSelfTest(): Boolean;
begin
  Self.Show();
  Application.ProcessMessages();
  AssertTrue(TopCard.Width > 500, 'TopCard width expected > 500, got ' + IntToStr(TopCard.Width));
  AssertTrue(BodyCard.Top >= TopCard.Top + TopCard.Height, 'BodyCard must sit below TopCard');
  AssertTrue(LogCard.Top >= BodyCard.Top + BodyCard.Height, 'LogCard must sit below BodyCard');
  AssertTrue(LogCard.Top + LogCard.Height <= RootDock.Height, 'LogCard inside RootDock height');
  AssertTrue(TxtUrl.Width > 180, 'TxtUrl flex width expected > 180');
  AssertTrue(BtnGetStatus.Left >= TxtUrl.Left + TxtUrl.Width, 'BtnGetStatus must not overlap TxtUrl');
  AssertTrue(BadgeStatus.Left + BadgeStatus.Width <= TopBarFlex.Width + 2, 'BadgeStatus fits inside TopBarFlex');

  Self.Width := 1060;
  Self.Height := 680;
  Application.ProcessMessages();
  AssertTrue(BodyCard.Height > 180, 'BodyCard grew on resize');
  AssertTrue(LogCard.Top >= BodyCard.Top + BodyCard.Height, 'No overlap after resize');

  AssertTrue(StartLocalServer(), 'Start loopback server');
  FetchEndpoint('GET', '/api/status?msg=' + UrlEncode('Win64 HTTP OK', False), '');
  FetchEndpoint('POST', '/api/echo?msg=' + UrlEncode('RoundTrip OK', False), '{"demo":33}');
  AssertTrue(ListLog.Items.Count() = 2, 'Expected 2 logged requests');
  StopLocalServer();
  Self.Hide();
  WriteLn('[PASS] 33_gui_net_http_monitor OK (port=', Port, ', requests=2)');
  Result := True;
end;

function HasCmdArg(const AFlag: string): Boolean;
var
  I: Int;
begin
  for I := 1 to ParamCount() do
    if SameText(ParamStr(I), AFlag) then Exit(True);
  Result := False;
end;

procedure RunApp;
var
  F: TNetMonitorForm;
begin
  F := TNetMonitorForm.Create(nil);
  try
    F.InitUi();
    if HasCmdArg('--test') then
    begin
      if not F.RunSelfTest() then Halt(1);
    end
    else
    begin
      F.StartLocalServer();
      F.Show();
      Application.MainForm := F;
      Application.Run();
      F.StopLocalServer();
    end;
  finally
    F.StopLocalServer();
    F.ClearEvents();
    F.Free();
    F := nil;
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'HTTP Loopback Monitor';
  RunApp();
end.
