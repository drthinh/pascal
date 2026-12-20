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
  StrUtils,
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

{ Handle one WebSocket connection end-to-end: read the HTTP upgrade head,
  complete the RFC 6455 handshake (101 + Sec-WebSocket-Accept), then echo
  masked text frames back as unmasked text frames until the peer closes. }
procedure ServeWebSocket(AConnFd: Int);
var
  Head, Key, Accept: string;
  Chunk: string;
  P: Int;
  FrameBuf: string;
  Frame: TWsFrame;
  OutFrame: string;
begin
  { 1. Read the HTTP upgrade request head up to CRLFCRLF. }
  Head := '';
  while True do
  begin
    Chunk := RecvString(AConnFd, 8192);
    if Chunk = '' then
    begin
      Close(AConnFd);
      Exit;
    end;
    Head := Head + Chunk;
    if PosEx(#13#10#13#10, Head, 0) >= 0 then
      Break;
  end;

  { 2. Extract Sec-WebSocket-Key (0-based strings). }
  P := PosEx('sec-websocket-key:', LowerCase(Head), 0);
  if P < 0 then
  begin
    Close(AConnFd);
    Exit;
  end;
  P := P + Length('sec-websocket-key:');
  while (P < Length(Head)) and ((Head[P] = ' ') or (Head[P] = #9)) do
    P := P + 1;
  Key := '';
  while (P < Length(Head)) and (Head[P] <> #13) and (Head[P] <> #10) do
  begin
    Key := Key + Chr(Byte(Head[P]));
    P := P + 1;
  end;
  Key := Trim(Key);

  { 3. Send 101 Switching Protocols with Sec-WebSocket-Accept. }
  Accept := WebSocketAccept(Key);
  Chunk := 'HTTP/1.1 101 Switching Protocols'#13#10 +
    'Upgrade: websocket'#13#10 +
    'Connection: Upgrade'#13#10 +
    'Sec-WebSocket-Accept: ' + Accept + #13#10 + #13#10;
  if not SendAll(AConnFd, Chunk) then
  begin
    Close(AConnFd);
    Exit;
  end;

  { 4. Echo loop: preserve any bytes received right after CRLFCRLF. }
  P := PosEx(#13#10#13#10, Head, 0);
  if (P >= 0) and (P + 4 < Length(Head)) then
    FrameBuf := Copy(Head, P + 4, Length(Head) - (P + 4))
  else
    FrameBuf := '';
  while True do
  begin
    if FrameBuf = '' then
    begin
      Chunk := RecvString(AConnFd, 8192);
      if Chunk = '' then
        Break;
      FrameBuf := FrameBuf + Chunk;
    end;
    while True do
    begin
      Frame := DecodeFrame(FrameBuf);
      if not Frame.Valid then
      begin
        Chunk := RecvString(AConnFd, 8192);
        if Chunk = '' then
        begin
          Close(AConnFd);
          Exit;
        end;
        FrameBuf := FrameBuf + Chunk;
        Continue;
      end;
      FrameBuf := Copy(FrameBuf, Frame.Consumed, Length(FrameBuf) - Frame.Consumed);
      if Frame.Opcode = WS_OP_CLOSE then
      begin
        SendAll(AConnFd, EncodeMaskedTextFrame(''));
        Close(AConnFd);
        Exit;
      end;
      if Frame.Opcode = WS_OP_TEXT then
      begin
        OutFrame := EncodeTextFrame(Frame.Payload);
        if not SendAll(AConnFd, OutFrame) then
          Break;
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

function StartEchoListener(out APort: Int; out AThread: TEchoListenerThread): Boolean;
var
  Lfd: Int;
begin
  Result := False;
  APort := 0;
  AThread := nil;
  Lfd := TcpListen(INADDR_LOOPBACK, 19100, 8);
  if Lfd < 0 then
    Exit;
  MakeNonBlocking(Lfd);
  AThread := TEchoListenerThread.Create(Lfd);
  APort := 19100;
  Result := True;
end;

procedure RunSelfTest;
var
  Port: Int;
  Listener: TEchoListenerThread;
  Client: TWebSocketClient;
  EchoBack: string;
  IsBinary: Boolean;
begin
  AssertTrue(StartEchoListener(Port, Listener), 'Could not bind loopback listener');
  try
    Sleep(30);

    Client := TWebSocketClient.Create();
    try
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
  finally
    if Listener <> nil then
    begin
      Listener.Terminate();
      Listener.WaitFor();
      Listener.Free();
    end;
  end;

  WriteLn('[PASS] 37_net_websocket_echo OK (port=', Port, ')');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: websocket_echo.exe --test');
end.
