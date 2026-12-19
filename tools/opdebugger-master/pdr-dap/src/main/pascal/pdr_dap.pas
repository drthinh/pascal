{
  PDR Debugger - Debug Adapter Protocol server

  Copyright (c) 2026 Graeme Geldenhuys

  SPDX-License-Identifier: BSD-3-Clause

  Speaks the Debug Adapter Protocol on stdin and stdout, for IDEs such as
  Hexagram and VS Code:

    pdr-dap

  stdin and stdout carry only the protocol.  Before anything else runs,
  the adapter keeps private copies of them and points fd 1 at stderr, so
  the engine's messages and the debuggee's output (which inherits fd 1
  and 2) go to stderr; the debuggee's stdin is /dev/null.
}
program pdr_dap;

uses
  Classes, SysUtils, Generics.Collections, Streams,{$IFNDEF WINDOWS} pdr_posix,{$ENDIF}
  dap_wire, dap_backend, dap_session, dap_engine_backend;

type
  TServer = class
  private
    FOut: TOutputStream;
  public
    constructor Create(AOut: TOutputStream);
    destructor Destroy; override;
    procedure Send(const AJson: string);
  end;

constructor TServer.Create(AOut: TOutputStream);
begin
  FOut := AOut;
end;

destructor TServer.Destroy;
begin
  FOut.Free();
  inherited Destroy();
end;

procedure TServer.Send(const AJson: string);
begin
  WriteDapMessage(FOut, AJson);
end;

type
  { Reads requests on its own thread so a pause can interrupt a blocked
    continue: pause is handled at once, the rest are queued for the main
    thread in order.  An empty entry marks the end of the input.

    The thread frees itself: it may be blocked reading when the session
    ends, and the process exit ends it, where releasing the last reference
    to a running thread would wait for it. }
  TReader = class(TThread)
  private
    FInput: TInputStream;
    FSession: TDapSession;
    FQueue: TQueue<string>;
    FLock: TCriticalSection;
    FReady: TEvent;
    procedure Push(const ABody: string);
  protected
    procedure Execute; override;
  public
    constructor Create(AInput: TInputStream; ASession: TDapSession);
    { The next request, waiting for one; False at the end of the input. }
    function Next(out ABody: string): Boolean;
  end;

constructor TReader.Create(AInput: TInputStream; ASession: TDapSession);
begin
  inherited Create(False);
  FInput := AInput;
  FSession := ASession;
  FQueue := TQueue<string>.Create();
  FLock := TCriticalSection.Create();
  FReady := TEvent.Create(False, False);
  FreeOnTerminate := True;
end;

procedure TReader.Push(const ABody: string);
begin
  FLock.Enter();
  try
    FQueue.Enqueue(ABody);
  finally
    FLock.Leave();
  end;
  FReady.SetEvent();
end;

procedure TReader.Execute;
var
  Body: string;
begin
  try
    while ReadDapMessage(FInput, Body) do
      if (Body <> '') and not FSession.HandleWhileRunning(Body) then
        Push(Body);
  except
    on E: Exception do
      { a failed read ends the input as the end of the stream does };
  end;
  Push('');
end;

function TReader.Next(out ABody: string): Boolean;
begin
  repeat
    FLock.Enter();
    try
      if FQueue.Count > 0 then
      begin
        ABody := FQueue.Dequeue();
        Exit(ABody <> '');
      end;
    finally
      FLock.Leave();
    end;
    FReady.WaitFor(INFINITE);
  until False;
end;

{$IFDEF WINDOWS}
const
  STD_INPUT_HANDLE  = UInt32($FFFFFFF6);
  STD_OUTPUT_HANDLE = UInt32($FFFFFFF5);
  STD_ERROR_HANDLE  = UInt32($FFFFFFF4);
  DUPLICATE_SAME_ACCESS = 2;
  WIN_GENERIC_READ  = UInt32($80000000);
  WIN_GENERIC_WRITE = UInt32($40000000);
  WIN_FILE_SHARE_RW = 3;
  WIN_OPEN_EXISTING = 3;

function GetCurrentProcess(): Pointer; cdecl; external 'kernel32' name 'GetCurrentProcess';
function GetStdHandle(AStdHandle: UInt32): Pointer; cdecl; external 'kernel32' name 'GetStdHandle';
function SetStdHandle(AStdHandle: UInt32; AHandle: Pointer): Int32; cdecl; external 'kernel32' name 'SetStdHandle';
function DuplicateHandle(ASrcProc, ASrcHandle, ADstProc: Pointer; ADstHandlePtr: Pointer;
  ADesiredAccess: UInt32; AInherit: Int32; AOptions: UInt32): Int32; cdecl; external 'kernel32' name 'DuplicateHandle';
function WinCreateFileA(AFileName: Pointer; AAccess, AShare: UInt32; ASec: Pointer;
  ACreateDisp, AFlags: UInt32; ATemplate: Pointer): Pointer; cdecl; external 'kernel32' name 'CreateFileA';
function WinReadFile(AH: Pointer; ABuf: Pointer; AToRead: UInt32; AReadPtr, AOverlapped: Pointer): Int32; cdecl; external 'kernel32' name 'ReadFile';
function WinWriteFile(AH: Pointer; ABuf: Pointer; AToWrite: UInt32; AWrittenPtr, AOverlapped: Pointer): Int32; cdecl; external 'kernel32' name 'WriteFile';
function WinCloseHandle(AH: Pointer): Int32; cdecl; external 'kernel32' name 'CloseHandle';

type
  TWinHandleInputStream = class(TInputStream)
  private
    FH: Pointer;
  public
    constructor Create(AH: Pointer);
    function Read(Buf: Pointer; Count: Int): Int; override;
    procedure Close; override;
  end;

  TWinHandleOutputStream = class(TOutputStream)
  private
    FH: Pointer;
  public
    constructor Create(AH: Pointer);
    function Write(Buf: Pointer; Count: Int): Int; override;
    procedure Flush; override;
    procedure Close; override;
  end;

constructor TWinHandleInputStream.Create(AH: Pointer);
begin
  inherited Create();
  FH := AH;
end;

function TWinHandleInputStream.Read(Buf: Pointer; Count: Int): Int;
var
  Want, Got: UInt32;
begin
  if (FH = nil) or (Int64(FH) = -1) or (Count <= 0) then Exit(0);
  if Count > $7FFFFFFF then Want := $7FFFFFFF else Want := UInt32(Count);
  Got := 0;
  if WinReadFile(FH, Buf, Want, @Got, nil) = 0 then
    Exit(0);
  Result := Int(Got);
end;

procedure TWinHandleInputStream.Close;
begin
  FH := nil;
end;

constructor TWinHandleOutputStream.Create(AH: Pointer);
begin
  inherited Create();
  FH := AH;
end;

function TWinHandleOutputStream.Write(Buf: Pointer; Count: Int): Int;
var
  Want, Written: UInt32;
begin
  if (FH = nil) or (Int64(FH) = -1) or (Count <= 0) then Exit(0);
  if Count > $7FFFFFFF then Want := $7FFFFFFF else Want := UInt32(Count);
  Written := 0;
  if WinWriteFile(FH, Buf, Want, @Written, nil) = 0 then
    Exit(-1);
  Result := Int(Written);
end;

procedure TWinHandleOutputStream.Flush;
begin
end;

procedure TWinHandleOutputStream.Close;
begin
  FH := nil;
end;

function DuplicatePrivateStd(AStdId: UInt32): Pointer;
var
  Orig, Proc, DupH: Pointer;
begin
  Orig := GetStdHandle(AStdId);
  if (Orig = nil) or (Int64(Orig) = -1) then Exit(nil);
  Proc := GetCurrentProcess();
  DupH := nil;
  if DuplicateHandle(Proc, Orig, Proc, @DupH, 0, 0, DUPLICATE_SAME_ACCESS) <> 0 then
    Result := DupH
  else
    Result := Orig;
end;
{$ELSE}
{ A private copy of AFd that children do not inherit. }
function PrivateCopy(AFd: Int32): Int32;
begin
  Result := FpDup(AFd);
  FpFcntl(Result, F_SETFD, FD_CLOEXEC);
end;
{$ENDIF}

var
  {$IFDEF WINDOWS}
  InHandle, OutHandle, NullHandle, ErrHandle: Pointer;
  {$ELSE}
  InFd, OutFd, NullFd: Int32;
  {$ENDIF}
  InStream: TInputStream;
  OutStream: TOutputStream;
  Server: TServer;
  Session: TDapSession;
  Reader: TReader;
  Body: string;
begin
  if (ParamCount() >= 1) and ((ParamStr(1) = '--help') or (ParamStr(1) = '-h')) then
  begin
    WriteLn('pdr-dap 0.5.0 - Debug Adapter Protocol (DAP) server for OPDF binaries');
    WriteLn('Listens for Content-Length JSON-RPC requests on stdin and responds on stdout.');
    WriteLn('Note: For interactive CLI debugging, use pdr.exe instead of pdr-dap.exe.');
    Halt(0);
  end;
  if (ParamCount() >= 1) and ((ParamStr(1) = '--version') or (ParamStr(1) = '-v')) then
  begin
    WriteLn('pdr-dap 0.5.0 (Windows x64 DAP server)');
    Halt(0);
  end;

  {$IFDEF WINDOWS}
  InHandle := DuplicatePrivateStd(STD_INPUT_HANDLE);
  OutHandle := DuplicatePrivateStd(STD_OUTPUT_HANDLE);
  NullHandle := WinCreateFileA(PChar('NUL'), WIN_GENERIC_READ or WIN_GENERIC_WRITE,
    WIN_FILE_SHARE_RW, nil, WIN_OPEN_EXISTING, 0, nil);
  if (NullHandle <> nil) and (Int64(NullHandle) <> -1) then
    SetStdHandle(STD_INPUT_HANDLE, NullHandle);
  ErrHandle := GetStdHandle(STD_ERROR_HANDLE);
  if (ErrHandle <> nil) and (Int64(ErrHandle) <> -1) then
    SetStdHandle(STD_OUTPUT_HANDLE, ErrHandle);
  InStream := TWinHandleInputStream.Create(InHandle);
  OutStream := TWinHandleOutputStream.Create(OutHandle);
  {$ELSE}
  InFd := PrivateCopy(0);
  OutFd := PrivateCopy(1);
  NullFd := FpOpen('/dev/null', O_RDWR);
  if NullFd >= 0 then
  begin
    FpDup2(NullFd, 0);
    if NullFd > 2 then
      FpClose(NullFd);
  end;
  FpDup2(2, 1);
  InStream := TFileInputStream.FromHandle(InFd);
  OutStream := TFileOutputStream.FromHandle(OutFd);
  {$ENDIF}

  Server := TServer.Create(OutStream);
  Session := TDapSession.Create(TEngineBackend.Create(), @Server.Send);
  Reader := TReader.Create(InStream, Session);
  while Reader.Next(Body) do
  begin
    Session.Handle(Body);
    if Session.Finished then
      Break;
  end;
  {$IFDEF WINDOWS}
  if InHandle <> nil then WinCloseHandle(InHandle);
  if OutHandle <> nil then WinCloseHandle(OutHandle);
  if (NullHandle <> nil) and (Int64(NullHandle) <> -1) then WinCloseHandle(NullHandle);
  {$ENDIF}
end.
