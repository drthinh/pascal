{
  PDR Debugger - Windows Debug API Adapter

  Copyright (c) 2025-2026 Graeme Geldenhuys

  SPDX-License-Identifier: BSD-3-Clause

  Modified 2026: Ported to native Windows x86-64 (Blaise Win64 ABI) with
  ASLR load-base calculation and deferred INT3 re-arm breakpoint loop.
}
unit pdr_windows_debug;

interface

{$IFDEF WINDOWS}

uses
  SysUtils, StrUtils, pdr_ports;

type
  TBreakpointInfo = record
    Address: UInt64;
    OriginalByte: UInt8;
    Active: Boolean;
  end;

  TWatchSlotInfo = record
    Address: UInt64;
    Size: Byte;
    WatchType: TWatchpointType;
    Active: Boolean;
  end;

  TWinStartupInfoW = record
    Cb: UInt32;
    Pad0: UInt32;
    LpReserved: Pointer;
    LpDesktop: Pointer;
    LpTitle: Pointer;
    DwX: UInt32;
    DwY: UInt32;
    DwXSize: UInt32;
    DwYSize: UInt32;
    DwXCountChars: UInt32;
    DwYCountChars: UInt32;
    DwFillAttribute: UInt32;
    DwFlags: UInt32;
    WShowWindow: UInt16;
    CbReserved2: UInt16;
    Pad1: UInt32;
    LpReserved2: Pointer;
    HStdInput: Pointer;
    HStdOutput: Pointer;
    HStdError: Pointer;
  end;

  TWinProcessInfo = record
    HProcess: Pointer;
    HThread: Pointer;
    DwProcessId: UInt32;
    DwThreadId: UInt32;
  end;

  TWindowsDebugAdapter = class(TObject, IProcessController)
  private
    FProcessInfo: TWinProcessInfo;
    FAttached: Boolean;
    FRedirectChildIO: Boolean;
    FBreakpoints: array of TBreakpointInfo;
    FLastBreakpointAddr: UInt64;
    FLastBreakpointRBP: UInt64;
    FNeedReinsertBpAddr: UInt64;
    FStoppedNeedContinue: Boolean;
    FLastEventThreadId: UInt32;
    FPendingContinueStatus: UInt32;
    FCommandLineArgs: array of String;
    FWatchSlots: array[0..3] of TWatchSlotInfo;
    FLastFiredWatchpoint: Int;
    FMainThreadHandle: Pointer;
    FProcessHandle: Pointer;
    FProcessID: UInt32;
    FActualImageBase: UInt64;
    FInitialBreakpointHit: Boolean;

    function FindBreakpoint(Address: UInt64): Int;
    function RawStepOverStopped(ThreadHandle: Pointer): Boolean;
    procedure EnsureContinuedBeforeWait;
    procedure ReinsertDeferredBreakpoint;
    procedure UpdateDebugRegisters(ThreadHandle: Pointer);
  public
    constructor Create;
    destructor Destroy; override;

    function Launch(const BinaryPath: String): Boolean;
    function Attach(PID: Int): Boolean;
    function Detach: Boolean;
    function Resume: Boolean;
    function Step: Boolean;
    function ReadMemory(Address: UInt64; Size: UInt32; Buffer: Pointer): Boolean;
    function WriteMemory(Address: UInt64; Size: UInt32; Buffer: Pointer): Boolean;
    function GetCpuArch(): TCpuArch;
    function KillProcess(): Boolean;
    function GetRegisters(out Regs: TRegisters): Boolean;
    function SetRegisters(const Regs: TRegisters): Boolean;
    function SetBreakpoint(Address: UInt64): Boolean;
    function RemoveBreakpoint(Address: UInt64): Boolean;
    function GetCurrentAddress: UInt64;
    function GetFrameBasePointer: UInt64;
    function GetLastBreakpointAddress: UInt64;
    function GetLastBreakpointRBP: UInt64;
    function SetCommandLineArgs(const Args: array of String): Boolean;
    function SetWatchpoint(Address: UInt64; Size: Byte;
      WatchType: TWatchpointType): Int;
    function ClearWatchpoint(Slot: Int): Boolean;
    function GetFiredWatchpoint: Int;
    function InjectCall(MethodAddr, SelfPtr: UInt64;
      ManagedReturn: Boolean; out RetValue: UInt64): Boolean;
    function SendInterrupt: Boolean;
    function GetLoadBase(const BinaryPath: String): UInt64;
    function GetTLSBase: UInt64;

    property IsAttached: Boolean read FAttached;
    property RedirectChildIO: Boolean read FRedirectChildIO write FRedirectChildIO;
  end;

{$ENDIF}

implementation

{$IFDEF WINDOWS}

uses
  Streams;

const
  EXCEPTION_DEBUG_EVENT      = 1;
  CREATE_THREAD_DEBUG_EVENT  = 2;
  CREATE_PROCESS_DEBUG_EVENT = 3;
  EXIT_THREAD_DEBUG_EVENT    = 4;
  EXIT_PROCESS_DEBUG_EVENT   = 5;
  LOAD_DLL_DEBUG_EVENT       = 6;
  UNLOAD_DLL_DEBUG_EVENT     = 7;
  OUTPUT_DEBUG_STRING_EVENT  = 8;
  RIP_EVENT                  = 9;

  STATUS_BREAKPOINT          = UInt32($80000003);
  STATUS_SINGLE_STEP         = UInt32($80000004);
  STATUS_ACCESS_VIOLATION    = UInt32($C0000005);

  DBG_CONTINUE               = UInt32($00010002);
  DBG_EXCEPTION_NOT_HANDLED  = UInt32($80010001);

  DEBUG_PROCESS              = $00000001;
  DEBUG_ONLY_THIS_PROCESS    = $00000002;
  CREATE_NEW_PROCESS_GROUP   = $00000200;
  PROCESS_ALL_ACCESS         = $001FFFFF;
  INFINITE_WAIT              = UInt32($FFFFFFFF);

  CONTEXT_AMD64              = UInt32($00100000);
  CONTEXT_CONTROL_FLAG       = CONTEXT_AMD64 or $00000001;
  CONTEXT_INTEGER_FLAG       = CONTEXT_AMD64 or $00000002;
  CONTEXT_DEBUG_REGISTERS_FLAG = CONTEXT_AMD64 or $00000010;
  CONTEXT_FULL_FLAG          = CONTEXT_CONTROL_FLAG or CONTEXT_INTEGER_FLAG or CONTEXT_DEBUG_REGISTERS_FLAG;
  TRAP_FLAG                  = UInt32($00000100);

type
  TWideBuf = array of UInt16;
  PUInt8 = ^UInt8;
  PUInt32 = ^UInt32;
  PUInt64 = ^UInt64;
  PPointer = ^Pointer;

function WinCreateProcessW(ALpAppName, ALpCmdLine, ALpProcAttr, ALpThreadAttr: Pointer;
  AInheritHandles: Int32; ADwCreationFlags: UInt32; ALpEnv, ALpCurDir: Pointer;
  ALpStartupInfo, ALpProcessInfo: Pointer): Int32; cdecl;
  external 'kernel32' name 'CreateProcessW';
function WinWaitForDebugEvent(ALpDebugEvent: Pointer; ADwMilliseconds: UInt32): Int32; cdecl;
  external 'kernel32' name 'WaitForDebugEvent';
function WinContinueDebugEvent(ADwProcId, ADwThreadId, ADwContinueStatus: UInt32): Int32; cdecl;
  external 'kernel32' name 'ContinueDebugEvent';
function WinReadProcessMemory(AHProc, ALpBaseAddr, ALpBuf: Pointer;
  ASize: UInt64; ALpBytesRead: Pointer): Int32; cdecl;
  external 'kernel32' name 'ReadProcessMemory';
function WinWriteProcessMemory(AHProc, ALpBaseAddr, ALpBuf: Pointer;
  ASize: UInt64; ALpBytesWritten: Pointer): Int32; cdecl;
  external 'kernel32' name 'WriteProcessMemory';
function WinFlushInstructionCache(AHProc, ALpBaseAddr: Pointer; ASize: UInt64): Int32; cdecl;
  external 'kernel32' name 'FlushInstructionCache';
function WinGetThreadContext(AHThread, ALpContext: Pointer): Int32; cdecl;
  external 'kernel32' name 'GetThreadContext';
function WinSetThreadContext(AHThread, ALpContext: Pointer): Int32; cdecl;
  external 'kernel32' name 'SetThreadContext';
function WinOpenProcess(ADwDesiredAccess: UInt32; ABInheritHandle: Int32;
  ADwProcessId: UInt32): Pointer; cdecl;
  external 'kernel32' name 'OpenProcess';
function WinCloseHandle(AHObject: Pointer): Int32; cdecl;
  external 'kernel32' name 'CloseHandle';
function WinTerminateProcess(AHProc: Pointer; AUExitCode: UInt32): Int32; cdecl;
  external 'kernel32' name 'TerminateProcess';
function WinDebugActiveProcess(ADwProcId: UInt32): Int32; cdecl;
  external 'kernel32' name 'DebugActiveProcess';
function WinDebugActiveProcessStop(ADwProcId: UInt32): Int32; cdecl;
  external 'kernel32' name 'DebugActiveProcessStop';
function WinDebugBreakProcess(AHProc: Pointer): Int32; cdecl;
  external 'kernel32' name 'DebugBreakProcess';
function WinGetLastError(): UInt32; cdecl;
  external 'kernel32' name 'GetLastError';

function ToWideBuf(const S: string): TWideBuf;
var
  I, N, L, SLen: Int;
  CP, B: UInt32;
begin
  SLen := Length(S);
  SetLength(Result, SLen * 2 + 1);
  I := 0; N := 0;
  while I < SLen do
  begin
    B := UInt32(Ord(S[I]));
    if B < $80 then begin CP := B; L := 1; end
    else if (B and $E0) = $C0 then begin CP := B and $1F; L := 2; end
    else if (B and $F0) = $E0 then begin CP := B and $0F; L := 3; end
    else begin CP := B and $07; L := 4; end;
    if I + L <= SLen then
    begin
      if L >= 2 then CP := (CP shl 6) or (UInt32(Ord(S[I + 1])) and $3F);
      if L >= 3 then CP := (CP shl 6) or (UInt32(Ord(S[I + 2])) and $3F);
      if L = 4 then CP := (CP shl 6) or (UInt32(Ord(S[I + 3])) and $3F);
    end;
    if CP <= $FFFF then begin Result[N] := UInt16(CP); Inc(N); end
    else begin CP := CP - $10000; Result[N] := UInt16($D800 + (CP shr 10)); Result[N + 1] := UInt16($DC00 + (CP and $3FF)); Inc(N, 2); end;
    Inc(I, L);
  end;
  Result[N] := 0;
  SetLength(Result, N + 1);
end;

function BufU32(P: Pointer; AOff: Int): UInt32;
var
  Q: PUInt32;
begin
  Q := P + AOff;
  Result := Q^;
end;

procedure SetBufU32(P: Pointer; AOff: Int; AVal: UInt32);
var
  Q: PUInt32;
begin
  Q := P + AOff;
  Q^ := AVal;
end;

function BufU64(P: Pointer; AOff: Int): UInt64;
var
  Q: PUInt64;
begin
  Q := P + AOff;
  Result := Q^;
end;

procedure SetBufU64(P: Pointer; AOff: Int; AVal: UInt64);
var
  Q: PUInt64;
begin
  Q := P + AOff;
  Q^ := AVal;
end;

function BufPtr(P: Pointer; AOff: Int): Pointer;
var
  Q: PPointer;
begin
  Q := P + AOff;
  Result := Q^;
end;

procedure ZeroBuf(P: Pointer; ABytes: Int);
var
  I: Int;
  Q: PUInt8;
begin
  for I := 0 to ABytes - 1 do
  begin
    Q := P + I;
    Q^ := 0;
  end;
end;

function AlignedContextPtr(P: Pointer): Pointer;
var
  Addr: UInt64;
begin
  Addr := UInt64(P);
  Addr := (Addr + 15) and (not UInt64(15));
  Result := Pointer(Addr);
end;

{ TWindowsDebugAdapter }

constructor TWindowsDebugAdapter.Create;
var
  I: Int;
begin
  inherited Create();
  ZeroBuf(@FProcessInfo, SizeOf(FProcessInfo));
  FAttached := False;
  FRedirectChildIO := False;
  FLastBreakpointAddr := 0;
  FLastBreakpointRBP := 0;
  FNeedReinsertBpAddr := 0;
  FStoppedNeedContinue := False;
  FLastEventThreadId := 0;
  FPendingContinueStatus := DBG_CONTINUE;
  FLastFiredWatchpoint := -1;
  FMainThreadHandle := nil;
  FProcessHandle := nil;
  FProcessID := 0;
  FActualImageBase := 0;
  FInitialBreakpointHit := False;
  for I := 0 to 3 do
    FWatchSlots[I].Active := False;
end;

destructor TWindowsDebugAdapter.Destroy;
begin
  if FAttached then
    Detach();
  inherited Destroy();
end;

procedure TWindowsDebugAdapter.EnsureContinuedBeforeWait;
begin
  if FStoppedNeedContinue and (FProcessID <> 0) then
  begin
    WinContinueDebugEvent(FProcessID, FLastEventThreadId, FPendingContinueStatus);
    FStoppedNeedContinue := False;
    FPendingContinueStatus := DBG_CONTINUE;
  end;
end;

function TWindowsDebugAdapter.Launch(const BinaryPath: String): Boolean;
var
  StartupInfo: TWinStartupInfoW;
  DebugEvent: array[0..255] of UInt8;
  CommandLine: String;
  WBin, WCmd: TWideBuf;
  I: Int;
  EvCode, ExCode: UInt32;
  HF: Pointer;
begin
  Result := False;
  if FAttached then Exit;
  if not FileExists(BinaryPath) then
  begin
    WriteLn(StdErr, '[ERROR] Binary file not found: ', BinaryPath);
    Exit;
  end;

  ZeroBuf(@StartupInfo, SizeOf(StartupInfo));
  StartupInfo.Cb := SizeOf(TWinStartupInfoW);
  ZeroBuf(@FProcessInfo, SizeOf(FProcessInfo));

  CommandLine := '"' + BinaryPath + '"';
  for I := 0 to High(FCommandLineArgs) do
    CommandLine := CommandLine + ' ' + FCommandLineArgs[I];

  WBin := ToWideBuf(BinaryPath);
  WCmd := ToWideBuf(CommandLine);
  if WinCreateProcessW(@WBin[0], @WCmd[0], nil, nil, 0,
       DEBUG_PROCESS or DEBUG_ONLY_THIS_PROCESS or CREATE_NEW_PROCESS_GROUP,
       nil, nil, @StartupInfo, @FProcessInfo) = 0 then
  begin
    WriteLn(StdErr, '[ERROR] Failed to create process (err=', WinGetLastError(), ')');
    Exit;
  end;

  FProcessHandle := FProcessInfo.HProcess;
  FMainThreadHandle := FProcessInfo.HThread;
  FProcessID := FProcessInfo.DwProcessId;
  FAttached := True;
  FInitialBreakpointHit := False;
  FNeedReinsertBpAddr := 0;
  FStoppedNeedContinue := False;
  FActualImageBase := 0;

  while not FInitialBreakpointHit do
  begin
    ZeroBuf(@DebugEvent[0], 256);
    if WinWaitForDebugEvent(@DebugEvent[0], INFINITE_WAIT) = 0 then
    begin
      WriteLn(StdErr, '[ERROR] WaitForDebugEvent failed (err=', WinGetLastError(), ')');
      FAttached := False;
      Exit;
    end;

    EvCode := BufU32(@DebugEvent[0], 0);
    FLastEventThreadId := BufU32(@DebugEvent[0], 8);
    case EvCode of
      CREATE_PROCESS_DEBUG_EVENT:
        begin
          HF := BufPtr(@DebugEvent[0], 16);
          FActualImageBase := BufU64(@DebugEvent[0], 40);
          if HF <> nil then WinCloseHandle(HF);
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
        end;
      LOAD_DLL_DEBUG_EVENT:
        begin
          HF := BufPtr(@DebugEvent[0], 16);
          if HF <> nil then WinCloseHandle(HF);
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
        end;
      EXCEPTION_DEBUG_EVENT:
        begin
          ExCode := BufU32(@DebugEvent[0], 16);
          if ExCode = STATUS_BREAKPOINT then
          begin
            FInitialBreakpointHit := True;
            FStoppedNeedContinue := True;
            FPendingContinueStatus := DBG_CONTINUE;
            if gVerbose then
              WriteLn(StdErr, '[INFO] Process stopped at loader breakpoint, base=$',
                IntToHex(FActualImageBase, 16));
          end
          else
            WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_EXCEPTION_NOT_HANDLED);
        end;
      EXIT_PROCESS_DEBUG_EVENT:
        begin
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
          FAttached := False;
          Exit;
        end;
    else
      WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
    end;
  end;

  Result := True;
end;

function TWindowsDebugAdapter.Attach(PID: Int): Boolean;
var
  DebugEvent: array[0..255] of UInt8;
  EvCode, ExCode: UInt32;
  HF: Pointer;
begin
  Result := False;
  if FAttached then Exit;
  if WinDebugActiveProcess(UInt32(PID)) = 0 then Exit;
  FProcessHandle := WinOpenProcess(PROCESS_ALL_ACCESS, 0, UInt32(PID));
  if FProcessHandle = nil then
  begin
    WinDebugActiveProcessStop(UInt32(PID));
    Exit;
  end;
  FProcessID := UInt32(PID);
  FMainThreadHandle := nil;
  FAttached := True;
  FInitialBreakpointHit := False;
  FNeedReinsertBpAddr := 0;
  FStoppedNeedContinue := False;
  FActualImageBase := 0;

  while not FInitialBreakpointHit do
  begin
    ZeroBuf(@DebugEvent[0], 256);
    if WinWaitForDebugEvent(@DebugEvent[0], INFINITE_WAIT) = 0 then
    begin
      FAttached := False;
      Exit;
    end;
    EvCode := BufU32(@DebugEvent[0], 0);
    FLastEventThreadId := BufU32(@DebugEvent[0], 8);
    case EvCode of
      CREATE_PROCESS_DEBUG_EVENT:
        begin
          HF := BufPtr(@DebugEvent[0], 16);
          FMainThreadHandle := BufPtr(@DebugEvent[0], 32);
          FActualImageBase := BufU64(@DebugEvent[0], 40);
          if HF <> nil then WinCloseHandle(HF);
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
        end;
      LOAD_DLL_DEBUG_EVENT:
        begin
          HF := BufPtr(@DebugEvent[0], 16);
          if HF <> nil then WinCloseHandle(HF);
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
        end;
      EXCEPTION_DEBUG_EVENT:
        begin
          ExCode := BufU32(@DebugEvent[0], 16);
          if ExCode = STATUS_BREAKPOINT then
          begin
            FInitialBreakpointHit := True;
            FStoppedNeedContinue := True;
            FPendingContinueStatus := DBG_CONTINUE;
          end
          else
            WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_EXCEPTION_NOT_HANDLED);
        end;
      EXIT_PROCESS_DEBUG_EVENT:
        begin
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
          FAttached := False;
          Exit;
        end;
    else
      WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
    end;
  end;
  Result := True;
end;

function TWindowsDebugAdapter.Detach: Boolean;
var
  I: Int;
begin
  if not FAttached then Exit(True);
  for I := 0 to High(FBreakpoints) do
    if FBreakpoints[I].Active then
      RemoveBreakpoint(FBreakpoints[I].Address);
  SetLength(FBreakpoints, 0);
  EnsureContinuedBeforeWait();
  WinDebugActiveProcessStop(FProcessID);
  if FProcessHandle <> nil then WinCloseHandle(FProcessHandle);
  if FMainThreadHandle <> nil then WinCloseHandle(FMainThreadHandle);
  FAttached := False;
  FProcessHandle := nil;
  FMainThreadHandle := nil;
  FProcessID := 0;
  Result := True;
end;

procedure TWindowsDebugAdapter.ReinsertDeferredBreakpoint;
var
  TrapByte: UInt8;
begin
  if FNeedReinsertBpAddr <> 0 then
  begin
    if RawStepOverStopped(FMainThreadHandle) then
    begin
      TrapByte := $CC;
      WriteMemory(FNeedReinsertBpAddr, 1, @TrapByte);
    end;
    FNeedReinsertBpAddr := 0;
  end;
end;

function TWindowsDebugAdapter.RawStepOverStopped(ThreadHandle: Pointer): Boolean;
var
  CtxRaw: array[0..1263] of UInt8;
  Ctx: Pointer;
  DbgEv: array[0..255] of UInt8;
  EvCode, ExCode: UInt32;
  HF: Pointer;
begin
  Result := False;
  Ctx := AlignedContextPtr(@CtxRaw[0]);
  ZeroBuf(Ctx, 1232);
  SetBufU32(Ctx, 48, CONTEXT_FULL_FLAG);
  if WinGetThreadContext(ThreadHandle, Ctx) = 0 then Exit;
  SetBufU32(Ctx, 68, BufU32(Ctx, 68) or TRAP_FLAG);
  if WinSetThreadContext(ThreadHandle, Ctx) = 0 then Exit;

  EnsureContinuedBeforeWait();
  while True do
  begin
    ZeroBuf(@DbgEv[0], 256);
    if WinWaitForDebugEvent(@DbgEv[0], 10000) = 0 then Exit;
    EvCode := BufU32(@DbgEv[0], 0);
    FLastEventThreadId := BufU32(@DbgEv[0], 8);
    case EvCode of
      LOAD_DLL_DEBUG_EVENT:
        begin
          HF := BufPtr(@DbgEv[0], 16);
          if HF <> nil then WinCloseHandle(HF);
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
        end;
      EXIT_PROCESS_DEBUG_EVENT:
        begin
          FStoppedNeedContinue := True;
          FPendingContinueStatus := DBG_CONTINUE;
          FAttached := False;
          Exit(False);
        end;
      EXCEPTION_DEBUG_EVENT:
        begin
          ExCode := BufU32(@DbgEv[0], 16);
          if ExCode = STATUS_SINGLE_STEP then
          begin
            FStoppedNeedContinue := True;
            FPendingContinueStatus := DBG_CONTINUE;
            Exit(True);
          end;
          FStoppedNeedContinue := True;
          FPendingContinueStatus := DBG_EXCEPTION_NOT_HANDLED;
          Exit(False);
        end;
    else
      WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
    end;
  end;
end;

function TWindowsDebugAdapter.Resume: Boolean;
var
  DbgEv: array[0..255] of UInt8;
  EvCode, ExCode: UInt32;
  Regs: TRegisters;
  BpAddr, Dr6Val: UInt64;
  Idx, WI: Int;
  OrigByte: UInt8;
  HF, Ctx: Pointer;
  CtxRaw: array[0..1263] of UInt8;
begin
  Result := False;
  FLastFiredWatchpoint := -1;
  if not FAttached then Exit;

  ReinsertDeferredBreakpoint();
  EnsureContinuedBeforeWait();

  while True do
  begin
    ZeroBuf(@DbgEv[0], 256);
    if WinWaitForDebugEvent(@DbgEv[0], INFINITE_WAIT) = 0 then Exit;
    EvCode := BufU32(@DbgEv[0], 0);
    FLastEventThreadId := BufU32(@DbgEv[0], 8);

    case EvCode of
      LOAD_DLL_DEBUG_EVENT:
        begin
          HF := BufPtr(@DbgEv[0], 16);
          if HF <> nil then WinCloseHandle(HF);
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
        end;
      CREATE_THREAD_DEBUG_EVENT, EXIT_THREAD_DEBUG_EVENT,
      UNLOAD_DLL_DEBUG_EVENT, OUTPUT_DEBUG_STRING_EVENT:
        WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
      EXIT_PROCESS_DEBUG_EVENT:
        begin
          WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
          FAttached := False;
          Exit(True);
        end;
      EXCEPTION_DEBUG_EVENT:
        begin
          ExCode := BufU32(@DbgEv[0], 16);
          if ExCode = STATUS_BREAKPOINT then
          begin
            if GetRegisters(Regs) then
            begin
              BpAddr := Regs.PC - 1;
              Idx := FindBreakpoint(BpAddr);
              if Idx >= 0 then
              begin
                FLastBreakpointAddr := BpAddr;
                FLastBreakpointRBP := Regs.R[X86_RBP];
                Regs.PC := BpAddr;
                SetRegisters(Regs);
                OrigByte := FBreakpoints[Idx].OriginalByte;
                WriteMemory(BpAddr, 1, @OrigByte);
                FNeedReinsertBpAddr := BpAddr;
              end;
            end;
            FStoppedNeedContinue := True;
            FPendingContinueStatus := DBG_CONTINUE;
            Exit(True);
          end
          else if ExCode = STATUS_SINGLE_STEP then
          begin
            if FMainThreadHandle <> nil then
            begin
              Ctx := AlignedContextPtr(@CtxRaw[0]);
              ZeroBuf(Ctx, 1232);
              SetBufU32(Ctx, 48, CONTEXT_DEBUG_REGISTERS_FLAG);
              if WinGetThreadContext(FMainThreadHandle, Ctx) <> 0 then
              begin
                Dr6Val := BufU64(Ctx, 104);
                for WI := 0 to 3 do
                  if ((Dr6Val and (UInt64(1) shl WI)) <> 0) and FWatchSlots[WI].Active then
                  begin
                    FLastFiredWatchpoint := WI;
                    Break;
                  end;
                if (Dr6Val and $0F) <> 0 then
                begin
                  SetBufU64(Ctx, 104, Dr6Val and (not UInt64($0F)));
                  WinSetThreadContext(FMainThreadHandle, Ctx);
                end;
              end;
            end;
            FStoppedNeedContinue := True;
            FPendingContinueStatus := DBG_CONTINUE;
            Exit(True);
          end
          else
          begin
            FStoppedNeedContinue := True;
            FPendingContinueStatus := DBG_EXCEPTION_NOT_HANDLED;
            Exit(True);
          end;
        end;
    else
      WinContinueDebugEvent(FProcessID, FLastEventThreadId, DBG_CONTINUE);
    end;
  end;
end;

function TWindowsDebugAdapter.Step: Boolean;
var
  Deferred: UInt64;
  TrapByte: UInt8;
begin
  Result := False;
  if not FAttached then Exit;
  if FNeedReinsertBpAddr <> 0 then
  begin
    Deferred := FNeedReinsertBpAddr;
    FNeedReinsertBpAddr := 0;
    Result := RawStepOverStopped(FMainThreadHandle);
    TrapByte := $CC;
    WriteMemory(Deferred, 1, @TrapByte);
    Exit;
  end;
  Result := RawStepOverStopped(FMainThreadHandle);
end;

function TWindowsDebugAdapter.ReadMemory(Address: UInt64; Size: UInt32;
  Buffer: Pointer): Boolean;
var
  BytesRead: UInt64;
begin
  Result := False;
  if (not FAttached) or (FProcessHandle = nil) or (Buffer = nil) then Exit;
  BytesRead := 0;
  Result := WinReadProcessMemory(FProcessHandle, Pointer(Address), Buffer,
    UInt64(Size), @BytesRead) <> 0;
end;

function TWindowsDebugAdapter.WriteMemory(Address: UInt64; Size: UInt32;
  Buffer: Pointer): Boolean;
var
  BytesWritten: UInt64;
begin
  Result := False;
  if (not FAttached) or (FProcessHandle = nil) or (Buffer = nil) then Exit;
  BytesWritten := 0;
  Result := WinWriteProcessMemory(FProcessHandle, Pointer(Address), Buffer,
    UInt64(Size), @BytesWritten) <> 0;
  if Result then
    WinFlushInstructionCache(FProcessHandle, Pointer(Address), UInt64(Size));
end;

function TWindowsDebugAdapter.GetCpuArch(): TCpuArch;
begin
  Result := caX86_64;
end;

function TWindowsDebugAdapter.KillProcess(): Boolean;
begin
  Result := False;
  if FProcessHandle <> nil then
  begin
    Result := WinTerminateProcess(FProcessHandle, 1) <> 0;
    FAttached := False;
  end;
end;

function TWindowsDebugAdapter.GetRegisters(out Regs: TRegisters): Boolean;
var
  CtxRaw: array[0..1263] of UInt8;
  Ctx: Pointer;
begin
  Result := False;
  ZeroBuf(@Regs, SizeOf(TRegisters));
  if (not FAttached) or (FMainThreadHandle = nil) then Exit;
  Ctx := AlignedContextPtr(@CtxRaw[0]);
  ZeroBuf(Ctx, 1232);
  SetBufU32(Ctx, 48, CONTEXT_FULL_FLAG);
  if WinGetThreadContext(FMainThreadHandle, Ctx) = 0 then Exit;

  Regs.Flags        := UInt64(BufU32(Ctx, 68));
  Regs.R[X86_RAX]   := BufU64(Ctx, 120);
  Regs.R[X86_RCX]   := BufU64(Ctx, 128);
  Regs.R[X86_RDX]   := BufU64(Ctx, 136);
  Regs.R[X86_RBX]   := BufU64(Ctx, 144);
  Regs.SP           := BufU64(Ctx, 152);
  Regs.R[X86_RBP]   := BufU64(Ctx, 160);
  Regs.R[X86_RSI]   := BufU64(Ctx, 168);
  Regs.R[X86_RDI]   := BufU64(Ctx, 176);
  Regs.R[X86_R8]    := BufU64(Ctx, 184);
  Regs.R[X86_R9]    := BufU64(Ctx, 192);
  Regs.R[X86_R10]   := BufU64(Ctx, 200);
  Regs.R[X86_R11]   := BufU64(Ctx, 208);
  Regs.R[X86_R12]   := BufU64(Ctx, 216);
  Regs.R[X86_R13]   := BufU64(Ctx, 224);
  Regs.R[X86_R14]   := BufU64(Ctx, 232);
  Regs.R[X86_R15]   := BufU64(Ctx, 240);
  Regs.PC           := BufU64(Ctx, 248);
  Result := True;
end;

function TWindowsDebugAdapter.SetRegisters(const Regs: TRegisters): Boolean;
var
  CtxRaw: array[0..1263] of UInt8;
  Ctx: Pointer;
begin
  Result := False;
  if (not FAttached) or (FMainThreadHandle = nil) then Exit;
  Ctx := AlignedContextPtr(@CtxRaw[0]);
  ZeroBuf(Ctx, 1232);
  SetBufU32(Ctx, 48, CONTEXT_FULL_FLAG);
  if WinGetThreadContext(FMainThreadHandle, Ctx) = 0 then Exit;

  SetBufU32(Ctx, 68, UInt32(Regs.Flags));
  SetBufU64(Ctx, 120, Regs.R[X86_RAX]);
  SetBufU64(Ctx, 128, Regs.R[X86_RCX]);
  SetBufU64(Ctx, 136, Regs.R[X86_RDX]);
  SetBufU64(Ctx, 144, Regs.R[X86_RBX]);
  SetBufU64(Ctx, 152, Regs.SP);
  SetBufU64(Ctx, 160, Regs.R[X86_RBP]);
  SetBufU64(Ctx, 168, Regs.R[X86_RSI]);
  SetBufU64(Ctx, 176, Regs.R[X86_RDI]);
  SetBufU64(Ctx, 184, Regs.R[X86_R8]);
  SetBufU64(Ctx, 192, Regs.R[X86_R9]);
  SetBufU64(Ctx, 200, Regs.R[X86_R10]);
  SetBufU64(Ctx, 208, Regs.R[X86_R11]);
  SetBufU64(Ctx, 216, Regs.R[X86_R12]);
  SetBufU64(Ctx, 224, Regs.R[X86_R13]);
  SetBufU64(Ctx, 232, Regs.R[X86_R14]);
  SetBufU64(Ctx, 240, Regs.R[X86_R15]);
  SetBufU64(Ctx, 248, Regs.PC);
  Result := WinSetThreadContext(FMainThreadHandle, Ctx) <> 0;
end;

function TWindowsDebugAdapter.FindBreakpoint(Address: UInt64): Int;
var
  I: Int;
begin
  Result := -1;
  for I := 0 to High(FBreakpoints) do
    if FBreakpoints[I].Address = Address then
      Exit(I);
end;

function TWindowsDebugAdapter.SetBreakpoint(Address: UInt64): Boolean;
var
  OrigByte, TrapByte: UInt8;
  Idx, N: Int;
begin
  Result := False;
  if not FAttached then Exit;
  Idx := FindBreakpoint(Address);
  if Idx >= 0 then
  begin
    if FBreakpoints[Idx].Active then Exit(True);
    TrapByte := $CC;
    if not WriteMemory(Address, 1, @TrapByte) then Exit;
    FBreakpoints[Idx].Active := True;
    Exit(True);
  end;

  OrigByte := 0;
  if not ReadMemory(Address, 1, @OrigByte) then Exit;
  TrapByte := $CC;
  if not WriteMemory(Address, 1, @TrapByte) then Exit;

  N := Length(FBreakpoints);
  SetLength(FBreakpoints, N + 1);
  FBreakpoints[N].Address := Address;
  FBreakpoints[N].OriginalByte := OrigByte;
  FBreakpoints[N].Active := True;
  Result := True;
end;

function TWindowsDebugAdapter.RemoveBreakpoint(Address: UInt64): Boolean;
var
  Idx: Int;
  Orig: UInt8;
begin
  Idx := FindBreakpoint(Address);
  if Idx < 0 then Exit(False);
  if FBreakpoints[Idx].Active then
  begin
    Orig := FBreakpoints[Idx].OriginalByte;
    WriteMemory(Address, 1, @Orig);
    FBreakpoints[Idx].Active := False;
  end;
  if FNeedReinsertBpAddr = Address then
    FNeedReinsertBpAddr := 0;
  Result := True;
end;

function TWindowsDebugAdapter.GetCurrentAddress: UInt64;
var
  Regs: TRegisters;
begin
  if GetRegisters(Regs) then Result := Regs.PC
  else Result := 0;
end;

function TWindowsDebugAdapter.GetFrameBasePointer: UInt64;
var
  Regs: TRegisters;
begin
  if GetRegisters(Regs) then Result := Regs.R[X86_RBP]
  else Result := 0;
end;

function TWindowsDebugAdapter.GetLastBreakpointAddress: UInt64;
begin
  Result := FLastBreakpointAddr;
end;

function TWindowsDebugAdapter.GetLastBreakpointRBP: UInt64;
begin
  Result := FLastBreakpointRBP;
end;

function TWindowsDebugAdapter.SetCommandLineArgs(const Args: array of String): Boolean;
var
  I: Int;
begin
  SetLength(FCommandLineArgs, Length(Args));
  for I := 0 to High(Args) do
    FCommandLineArgs[I] := Args[I];
  Result := True;
end;

procedure TWindowsDebugAdapter.UpdateDebugRegisters(ThreadHandle: Pointer);
var
  CtxRaw: array[0..1263] of UInt8;
  Ctx: Pointer;
  Dr7Val, RwBits, LenBits: UInt64;
  I: Int;
begin
  if ThreadHandle = nil then Exit;
  Ctx := AlignedContextPtr(@CtxRaw[0]);
  ZeroBuf(Ctx, 1232);
  SetBufU32(Ctx, 48, CONTEXT_DEBUG_REGISTERS_FLAG);
  if WinGetThreadContext(ThreadHandle, Ctx) = 0 then Exit;
  Dr7Val := 0;
  for I := 0 to 3 do
  begin
    if FWatchSlots[I].Active then
    begin
      SetBufU64(Ctx, 72 + I * 8, FWatchSlots[I].Address);
      if FWatchSlots[I].WatchType = wtReadWrite then RwBits := 3
      else RwBits := 1;
      if FWatchSlots[I].Size = 8 then LenBits := 2
      else if FWatchSlots[I].Size = 4 then LenBits := 3
      else if FWatchSlots[I].Size = 2 then LenBits := 1
      else LenBits := 0;
      Dr7Val := Dr7Val or (UInt64(1) shl (I * 2)) or
                (RwBits shl (16 + I * 4)) or (LenBits shl (18 + I * 4));
    end
    else
      SetBufU64(Ctx, 72 + I * 8, 0);
  end;
  SetBufU64(Ctx, 112, Dr7Val);
  WinSetThreadContext(ThreadHandle, Ctx);
end;

function TWindowsDebugAdapter.SetWatchpoint(Address: UInt64; Size: Byte;
  WatchType: TWatchpointType): Int;
var
  I: Int;
begin
  Result := -1;
  if not FAttached then Exit;
  for I := 0 to 3 do
    if not FWatchSlots[I].Active then
    begin
      FWatchSlots[I].Address := Address;
      FWatchSlots[I].Size := Size;
      FWatchSlots[I].WatchType := WatchType;
      FWatchSlots[I].Active := True;
      UpdateDebugRegisters(FMainThreadHandle);
      Exit(I);
    end;
end;

function TWindowsDebugAdapter.ClearWatchpoint(Slot: Int): Boolean;
begin
  if (Slot < 0) or (Slot > 3) then Exit(False);
  FWatchSlots[Slot].Active := False;
  UpdateDebugRegisters(FMainThreadHandle);
  Result := True;
end;

function TWindowsDebugAdapter.GetFiredWatchpoint: Int;
begin
  Result := FLastFiredWatchpoint;
end;

function TWindowsDebugAdapter.InjectCall(MethodAddr, SelfPtr: UInt64;
  ManagedReturn: Boolean; out RetValue: UInt64): Boolean;
begin
  RetValue := 0;
  Result := False;
end;

function TWindowsDebugAdapter.SendInterrupt: Boolean;
begin
  Result := False;
  if (FProcessHandle = nil) or (not FAttached) then Exit;
  Result := WinDebugBreakProcess(FProcessHandle) <> 0;
end;

function TWindowsDebugAdapter.GetLoadBase(const BinaryPath: String): UInt64;
var
  FS: TFileInputStream;
  Buf: array[0..511] of UInt8;
  PeOff: UInt32;
  PrefBase: UInt64;
  NRead: Int;
begin
  Result := 0;
  if FActualImageBase = 0 then Exit;
  PrefBase := 0;
  try
    FS := TFileInputStream.Create(BinaryPath);
    try
      NRead := FS.Read(@Buf[0], 512);
      if (NRead >= 256) and (BufU32(@Buf[0], 0) and $FFFF = $5A4D) then
      begin
        PeOff := BufU32(@Buf[0], 60);
        if PeOff + 56 <= UInt32(NRead) then
          PrefBase := BufU64(@Buf[0], Int(PeOff) + 48);
      end;
    finally
      FS.Free();
    end;
  except
    Exit;
  end;
  if (PrefBase <> 0) and (FActualImageBase <> PrefBase) then
    Result := UInt64(FActualImageBase - PrefBase);
end;

function TWindowsDebugAdapter.GetTLSBase: UInt64;
begin
  Result := 0;
end;

{$ENDIF}

end.
