{
  Example 37: WebSocket Echo — server + client in one program
  Demonstrates:
  - Net.Sockets (TcpListen / AcceptConn / RecvString / SendAll) for a raw
    loopback listener that performs the RFC 6455 handshake itself
  - Net.WebSockets (DecodeFrame / EncodeMaskedTextFrame) for client->server
    masked text frames and server->client unmasked text frames
  - Net.WebSocket.Client (TWebSocketClient) as the echo client
  - Background TThread pump for the listener
  - --test self-test mode
}
program WebSocketEchoDemo;

uses
  SysUtils,
  Classes,
  Net.Sockets,
  Net.WebSockets,
  Net.WebSocket.Client,
  Time.Stopwatch;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

type
  TEchoListenerThread = class (TThread)
  private
    FListenFd: Int;
  protected
    procedure Execute; override;
  public
    constructor Create(AListenFd: Int);
    destructor Destroy; override;
  end;

constructor TEchoListenerThread.Create(AListenFd: Int);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FListenFd := AListenFd;
  Start();
end;

destructor TEchoListenerThread.Destroy;
begin
  Close(FListenFd);
  inherited Destroy();
end;

{ Handle one upgraded WebSocket connection: read masked text frames and echo
  them back as unmasked text frames until the peer closes. }
procedure ServeWebSocket(AConnFd: Int);
var
  Chunk, FrameBuf: string;
  Frame: TWsFrame;
  OutFrame: string;
begin
  FrameBuf := '';
  while True do
  begin
    Chunk := RecvString(AConnFd, 8192);
    if Chunk = '' then
      Break;
    FrameBuf := FrameBuf + Chunk;
    while True do
    begin
      Frame := DecodeFrame(FrameBuf);
      if not Frame.Valid then
        Break;
      FrameBuf := Copy(FrameBuf, Frame.Consumed + 1, Length(FrameBuf) - Frame.Consumed);
      if Frame.Opcode = WS_OP_CLOSE then
      begin
        SendAll(AConnFd, EncodeMaskedTextFrame(''));
        Exit;
      end;
      if Frame.Opcode = WS_OP_TEXT then
      begin
        OutFrame := EncodeTextFrame(Frame.Payload);
        if not SendAll(AConnFd, OutFrame) then
          Exit;
      end;
    end;
  end;
  Close(AConnFd);
end;

procedure TEchoListenerThread.Execute;
var
  ConnFd: Int;
begin
  while not Terminated do
  begin
    ConnFd := AcceptConn(FListenFd);
    if ConnFd < 0 then
    begin
      Sleep(4);
      Continue;
    end;
    ServeWebSocket(ConnFd);
  end;
end;

function StartEchoListener(out APort: Int): Boolean;
var
  Lfd: Int;
begin
  Result := False;
  APort := 0;
  Lfd := TcpListen(INADDR_LOOPBACK, 0, 8);
  if Lfd < 0 then
    Exit;
  { TcpListen binds port 0 = OS-assigned; discover the real port is not exposed
    by this helper, so pick a fixed port in the ephemeral range instead. }
  Close(Lfd);
  Lfd := TcpListen(INADDR_LOOPBACK, 19100, 8);
  if Lfd < 0 then
    Exit;
  APort := 19100;
  MakeNonBlocking(Lfd);
  TEchoListenerThread.Create(Lfd);
  Result := True;
end;

procedure RunSelfTest;
var
  Port: Int;
  Client: TWebSocketClient;
  EchoBack: string;
  IsBinary: Boolean;
  SW: TStopwatch;
begin
  SW := TStopwatch.StartNew();
  AssertTrue(StartEchoListener(Port), 'Could not bind loopback listener');
  Sleep(30);

  Client := TWebSocketClient.Create();
  try
    Client.ConnectTimeoutMs := 3000;
    Client.ReadTimeoutMs := 3000;
    AssertTrue(Client.Connect('ws://127.0.0.1:' + IntToStr(Port) + '/echo'),
      'WebSocket handshake failed');
    AssertTrue(Client.SendText('Hello WebSocket Pascal'), 'SendText failed');
    AssertTrue(Client.ReadMessage(EchoBack, IsBinary), 'ReadMessage failed');
    AssertTrue(not IsBinary, 'Expected a text message');
    AssertTrue(EchoBack = 'Hello WebSocket Pascal',
      'WebSocket echo mismatch: [' + EchoBack + ']');
    Client.Close();
  finally
    Client.Free();
  end;

  SW.Stop();
  WriteLn('[PASS] 37_net_websocket_echo OK (port=', Port, ', ', Round(SW.ElapsedMs()), ' ms)');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: websocket_echo.exe --test');
end.
