(*
  Win64 System Telemetry, Toolhelp Process, I/O, Network, SCM & Startup Helper
  All Win64 structs follow strict 8-byte alignment for windows-x86_64.
  Optional DLLs (ntdll, advapi32 SCM, iphlpapi) use cached lazy loading where helpful.
*)
unit task_winapi;

interface

uses
  gui.win32,
  gui.classes,
  gui.registry;

const
  TH32CS_SNAPPROCESS = $00000002;
  PROCESS_QUERY_LIMITED_INFORMATION = $1000;
  OPEN_ALWAYS = 4;
  FILE_END = 2;
  PROCESS_VM_READ = $0010;
  PROCESS_TERMINATE = $0001;
  PROCESS_SET_INFORMATION = $0200;
  PROCESS_SUSPEND_RESUME = $0800;

  IDLE_PRIORITY_CLASS = $00000040;
  BELOW_NORMAL_PRIORITY_CLASS = $00004000;
  NORMAL_PRIORITY_CLASS = $00000020;
  ABOVE_NORMAL_PRIORITY_CLASS = $00008000;
  HIGH_PRIORITY_CLASS = $00000080;
  REALTIME_PRIORITY_CLASS = $00000100;

  SC_MANAGER_CONNECT = $0001;
  SC_MANAGER_ENUMERATE_SERVICE = $0004;
  SERVICE_QUERY_STATUS = $0004;
  SERVICE_START = $0010;
  SERVICE_STOP = $0020;
  SERVICE_CONTROL_STOP = $00000001;
  SC_ENUM_PROCESS_INFO = 0;
  SERVICE_WIN32 = $00000030;
  SERVICE_STATE_ALL = $00000003;
  SERVICE_STOPPED = $00000001;
  SERVICE_START_PENDING = $00000002;
  SERVICE_STOP_PENDING = $00000003;
  SERVICE_RUNNING = $00000004;
  SERVICE_PAUSED = $00000007;

  IF_TYPE_SOFTWARE_LOOPBACK = 24;

type
  TFileTime = record
    DwLowDateTime: UInt32;
    DwHighDateTime: UInt32;
  end;

  TProcessEntry32W = record
    DwSize: UInt32;
    CntUsage: UInt32;
    Th32ProcessID: UInt32;
    Pad0: UInt32;
    Th32DefaultHeapID: UInt64;
    Th32ModuleID: UInt32;
    CntThreads: UInt32;
    Th32ParentProcessID: UInt32;
    PcPriClassBase: Int32;
    DwFlags: UInt32;
    SzExeFile: array[0..259] of UInt16;
    PadEnd: UInt32;
  end;

  TProcessMemoryCountersEx = record
    Cb: UInt32;
    PageFaultCount: UInt32;
    PeakWorkingSetSize: UInt64;
    WorkingSetSize: UInt64;
    QuotaPeakPagedPoolUsage: UInt64;
    QuotaPagedPoolUsage: UInt64;
    QuotaPeakNonPagedPoolUsage: UInt64;
    QuotaNonPagedPoolUsage: UInt64;
    PagefileUsage: UInt64;
    PeakPagefileUsage: UInt64;
    PrivateUsage: UInt64;
  end;

  TIoCounters = record
    ReadOperationCount: UInt64;
    WriteOperationCount: UInt64;
    OtherOperationCount: UInt64;
    ReadTransferCount: UInt64;
    WriteTransferCount: UInt64;
    OtherTransferCount: UInt64;
  end;

  TMemoryStatusEx = record
    DwLength: UInt32;
    DwMemoryLoad: UInt32;
    UllTotalPhys: UInt64;
    UllAvailPhys: UInt64;
    UllTotalPageFile: UInt64;
    UllAvailPageFile: UInt64;
    UllTotalVirtual: UInt64;
    UllAvailVirtual: UInt64;
    UllAvailExtendedVirtual: UInt64;
  end;

  TPerformanceInfo = record
    Cb: UInt32;
    Pad0: UInt32;
    CommitTotal: UInt64;
    CommitLimit: UInt64;
    CommitPeak: UInt64;
    PhysicalTotal: UInt64;
    PhysicalAvailable: UInt64;
    SystemCache: UInt64;
    KernelTotal: UInt64;
    KernelPaged: UInt64;
    KernelNonpaged: UInt64;
    PageSize: UInt64;
    HandleCount: UInt32;
    ProcessCount: UInt32;
    ThreadCount: UInt32;
    PadEnd: UInt32;
  end;

  TWinSystemInfo = record
    DwOemId: UInt32;
    DwPageSize: UInt32;
    LpMinimumApplicationAddress: Pointer;
    LpMaximumApplicationAddress: Pointer;
    DwActiveProcessorMask: UInt64;
    DwNumberOfProcessors: UInt32;
    DwProcessorType: UInt32;
    DwAllocationGranularity: UInt32;
    WProcessorLevel: UInt16;
    WProcessorRevision: UInt16;
  end;

  TEnumServiceStatusProcessW = record
    LpServiceName: Pointer;
    LpDisplayName: Pointer;
    DwServiceType: UInt32;
    DwCurrentState: UInt32;
    DwControlsAccepted: UInt32;
    DwWin32ExitCode: UInt32;
    DwServiceSpecificExitCode: UInt32;
    DwCheckPoint: UInt32;
    DwWaitHint: UInt32;
    DwProcessId: UInt32;
    DwServiceFlags: UInt32;
    PadEnd: UInt32;
  end;
  PEnumServiceStatusProcessW = ^TEnumServiceStatusProcessW;

  TServiceStatus = record
    DwServiceType: UInt32;
    DwCurrentState: UInt32;
    DwControlsAccepted: UInt32;
    DwWin32ExitCode: UInt32;
    DwServiceSpecificExitCode: UInt32;
    DwCheckPoint: UInt32;
    DwWaitHint: UInt32;
  end;

  TProcInfo = record
    Pid: UInt32;
    ParentPid: UInt32;
    Threads: UInt32;
    Handles: UInt32;
    SessionId: UInt32;
    PriorityClass: UInt32;
    PrivateKB: UInt64;
    WorkingSetKB: UInt64;
    IoTotalBytes: UInt64;
    IoRateKBps: UInt64;
    ProcTime100Ns: UInt64;
    CpuPercentX10: Int32; { e.g. 125 = 12.5% }
    IsWow64: Boolean;
    Suspended: Boolean;
    Name: string;
    ExePath: string;
  end;
  TProcList = array of TProcInfo;

  TServiceEntry = record
    Name: string;
    DisplayName: string;
    State: UInt32;
    Pid: UInt32;
  end;
  TServiceList = array of TServiceEntry;

  TStartupEntry = record
    Name: string;
    Scope: string;
    Command: string;
  end;
  TStartupList = array of TStartupEntry;

  TSysSnapshot = record
    CpuPercent: Int32;
    CpuKernelPercent: Int32;
    CpuUserPercent: Int32;
    MemLoadPercent: Int32;
    TotalPhysMB: UInt64;
    UsedPhysMB: UInt64;
    AvailPhysMB: UInt64;
    CommitUsedMB: UInt64;
    CommitLimitMB: UInt64;
    SystemCacheMB: UInt64;
    KernelPagedMB: UInt64;
    KernelNonPagedMB: UInt64;
    IoTotalKBps: UInt64;
    NetRecvKBps: UInt64;
    NetSendKBps: UInt64;
    ProcessCount: UInt32;
    ThreadCount: UInt32;
    HandleCount: UInt32;
    CpuCores: UInt32;
    CpuFreqMHz: UInt32;
    UptimeSec: UInt64;
    ComputerName: string;
    CpuBrand: string;
  end;

  TCpuSampleState = record
    PrevIdle: UInt64;
    PrevKernel: UInt64;
    PrevUser: UInt64;
    PrevNetIn: UInt64;
    PrevNetOut: UInt64;
    PrevTickMs: UInt64;
    LastDeltaMs: UInt64;
    CachedCpuMHz: UInt32;
    CachedCores: UInt32;
    CachedCpuBrand: string;
    CachedCompName: string;
    NetInitialized: Boolean;
    Initialized: Boolean;
    StaticReady: Boolean;
  end;

function GetCurrentProcess(): Pointer; cdecl;
external 'kernel32' name 'GetCurrentProcess';
function GetCurrentProcessId(): UInt32; cdecl;
external 'kernel32' name 'GetCurrentProcessId';
function GetTickCount64(): UInt64; cdecl;
external 'kernel32' name 'GetTickCount64';
function GetSystemTimes(AIdle, AKernel, AUser: Pointer): Int32; cdecl;
external 'kernel32' name 'GetSystemTimes';
function GlobalMemoryStatusEx(ABuf: Pointer): Int32; cdecl;
external 'kernel32' name 'GlobalMemoryStatusEx';
function K32GetPerformanceInfo(APerfInfo: Pointer; ACb: UInt32): Int32; cdecl;
external 'kernel32' name 'K32GetPerformanceInfo';
function GetSystemInfo(ASysInfo: Pointer): Int32; cdecl;
external 'kernel32' name 'GetSystemInfo';
function GetComputerNameW(ABuf: Pointer; ASizePtr: Pointer): Int32; cdecl;
external 'kernel32' name 'GetComputerNameW';

function CreateToolhelp32Snapshot(ADwFlags, ATh32Pid: UInt32): Pointer; cdecl;
external 'kernel32' name 'CreateToolhelp32Snapshot';
function Process32FirstW(AHSnap, APePtr: Pointer): Int32; cdecl;
external 'kernel32' name 'Process32FirstW';
function Process32NextW(AHSnap, APePtr: Pointer): Int32; cdecl;
external 'kernel32' name 'Process32NextW';
function OpenProcess(AAccess: UInt32; AInherit: Int32; APid: UInt32): Pointer; cdecl;
external 'kernel32' name 'OpenProcess';
function GetProcessTimes(AHProc, ACreat, AExit, AKernel, AUser: Pointer): Int32; cdecl;
external 'kernel32' name 'GetProcessTimes';
function K32GetProcessMemoryInfo(AHProc, APmc: Pointer; ACb: UInt32): Int32; cdecl;
external 'kernel32' name 'K32GetProcessMemoryInfo';
function GetProcessIoCounters(AHProc, AIoCounters: Pointer): Int32; cdecl;
external 'kernel32' name 'GetProcessIoCounters';
function GetProcessHandleCount(AHProc, ACountPtr: Pointer): Int32; cdecl;
external 'kernel32' name 'GetProcessHandleCount';
function IsWow64Process(AHProc, AResultPtr: Pointer): Int32; cdecl;
external 'kernel32' name 'IsWow64Process';
function ProcessIdToSessionId(APid: UInt32; ASessionIdPtr: Pointer): Int32; cdecl;
external 'kernel32' name 'ProcessIdToSessionId';
function QueryFullProcessImageNameW(AHProc: Pointer; ADwFlags: UInt32;
  ABuf, ASizePtr: Pointer): Int32; cdecl;
external 'kernel32' name 'QueryFullProcessImageNameW';
function GetPriorityClass(AHProc: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetPriorityClass';
function SetPriorityClass(AHProc: Pointer; ADwPriority: UInt32): Int32; cdecl;
external 'kernel32' name 'SetPriorityClass';
function TerminateProcess(AHProc: Pointer; AExitCode: UInt32): Int32; cdecl;
external 'kernel32' name 'TerminateProcess';
function DeleteFileW(AFileName: Pointer): Int32; cdecl;
external 'kernel32' name 'DeleteFileW';
function GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetTempPathW';
function SetFilePointer(AHFile: Pointer; ADistToMove: Int32; ADistToMoveHigh: Pointer; ADwMoveMethod: UInt32): UInt32; cdecl;
external 'kernel32' name 'SetFilePointer';

function PriorityClassToStr(APri: UInt32): string;
function ServiceStateToStr(AState: UInt32): string;
function FormatUptime(ASec: UInt64): string;
function StrContainsCaseInsensitive(const AHays, ANeedle: string): Boolean;
procedure ReadCpuHwInfo(out ABrand: string; out AFreqMHz: UInt32);

procedure CollectSystemSnapshot(var ACpuState: TCpuSampleState; out ASnap: TSysSnapshot);
procedure CollectProcessList(const APrevList: TProcList; const ASuspendedPids: array of UInt32;
  ASysDelta100Ns, ADeltaMs: UInt64; out AOutList: TProcList; out ATotalIoKBps: UInt64);
procedure SortProcesses(var AList: TProcList; ASortCol: Int32; AAscending: Boolean);
function TerminatePid(APid: UInt32): Boolean;
function TerminateProcessTree(ARootPid: UInt32; const AList: TProcList): Int32;
function SetPidPriority(APid, APriorityClass: UInt32): Boolean;
function SuspendResumePid(APid: UInt32; ASuspend: Boolean): Boolean;
procedure CollectServices(ARunningOnly: Boolean; out AOut: TServiceList);
function ControlServiceByName(const AName: string; AStart: Boolean): Boolean;
procedure CollectStartupEntries(out AOut: TStartupList);
procedure GetSelfMemoryKB(out AWorkingSetKB, APrivateKB: UInt64);

{ ========================================================================
  Network connections / file locks / process classification (Win64 telemetry extensions)
  ======================================================================== }

const
  AF_INET = 2;
  TCP_TABLE_OWNER_PID_ALL = 5;

  TCP_STATE_CLOSED = 1;
  TCP_STATE_LISTEN = 2;
  TCP_STATE_SYN_SENT = 3;
  TCP_STATE_SYN_RECEIVED = 4;
  TCP_STATE_ESTABLISHED = 5;
  TCP_STATE_FIN_WAIT1 = 6;
  TCP_STATE_FIN_WAIT2 = 7;
  TCP_STATE_CLOSE_WAIT = 8;
  TCP_STATE_CLOSING = 9;
  TCP_STATE_LAST_ACK = 10;
  TCP_STATE_TIME_WAIT = 11;
  TCP_STATE_DELETE_TCB = 12;

type
  TProcKind = (pkUserApp, pkSystemService, pkSystemProcess, pkUnknown);

  TNetConnState = (ncsClosed, ncsListen, ncsSynSent, ncsSynReceived, ncsEstablished,
    ncsFinWait1, ncsFinWait2, ncsCloseWait, ncsClosing, ncsLastAck, ncsTimeWait,
    ncsDeleteTcb, ncsUnknown);

  TNetConnection = record
    LocalAddr: string;
    LocalPort: UInt16;
    RemoteAddr: string;
    RemotePort: UInt16;
    State: TNetConnState;
    OwningPid: UInt32;
    ProcessName: string;
  end;
  TNetConnectionList = array of TNetConnection;

  TFileAccessKind = (fakRead, fakWrite, fakDelete, fakUnknown);
  TFileLock = record
    Pid: UInt32;
    ProcessName: string;
    FilePath: string;
    AccessKind: TFileAccessKind;
  end;
  TFileLockList = array of TFileLock;

function ProcKindByName(const AName: string): TProcKind;
function TcpStateToStr(AState: TNetConnState): string;
function FileAccessKindToStr(AKind: TFileAccessKind): string;
procedure CollectNetworkConnections(out AOut: TNetConnectionList);
function FindFileLocks(const APath: string; out AOut: TFileLockList): Int32;

implementation

type
  TNtSuspendResumeFn = function(AHProc: Pointer): Int32; cdecl;
  TGetIfTableFn = function(PIfTable, PdwSize: Pointer; BOrder: Int32): UInt32; cdecl;
  TOpenSCManagerWFn = function(AMachine, ADb: Pointer; AAccess: UInt32): Pointer; cdecl;
  TEnumServicesExWFn = function(AHScm: Pointer; AInfoLevel: Int32;
    AServiceType, AServiceState: UInt32; AServices: Pointer; ACbBufSize: UInt32;
    APcbBytesNeeded, ALpServicesReturned, ALpResumeHandle, AGroupName: Pointer): Int32; cdecl;
  TOpenServiceWFn = function(AHScm, AName: Pointer; AAccess: UInt32): Pointer; cdecl;
  TStartServiceWFn = function(AHSvc: Pointer; ANumArgs: UInt32; AArgs: Pointer): Int32; cdecl;
  TControlServiceFn = function(AHSvc: Pointer; ACtrl: UInt32; AStatus: Pointer): Int32; cdecl;
  TCloseServiceHandleFn = function(AHScObj: Pointer): Int32; cdecl;

function LoadMod(const ADll: string): Pointer;
var
  W: TWideBuf;
begin
  W := Utf8ToWide(ADll);
  Result := GetModuleHandleW(WidePtr(W));
  if Result = nil then
    Result := LoadLibraryW(WidePtr(W));
end;

function FileTimeToU64(const FT: TFileTime): UInt64;
begin
  Result := (UInt64(FT.DwHighDateTime) shl 32) or UInt64(FT.DwLowDateTime);
end;

function PriorityClassToStr(APri: UInt32): string;
begin
  case APri of
    IDLE_PRIORITY_CLASS: Result := 'Idle';
    BELOW_NORMAL_PRIORITY_CLASS: Result := 'Below Normal';
    NORMAL_PRIORITY_CLASS: Result := 'Normal';
    ABOVE_NORMAL_PRIORITY_CLASS: Result := 'Above Normal';
    HIGH_PRIORITY_CLASS: Result := 'High';
    REALTIME_PRIORITY_CLASS: Result := 'Realtime';
  else
    Result := 'Protected';
  end;
end;

function ServiceStateToStr(AState: UInt32): string;
begin
  case AState of
    SERVICE_RUNNING: Result := 'Running';
    SERVICE_STOPPED: Result := 'Stopped';
    SERVICE_PAUSED: Result := 'Paused';
    SERVICE_START_PENDING: Result := 'Starting';
    SERVICE_STOP_PENDING: Result := 'Stopping';
  else
    Result := 'Pending';
  end;
end;

function FormatUptime(ASec: UInt64): string;
var
  D, H, M, S: UInt64;
begin
  D := ASec div 86400;
  H := (ASec mod 86400) div 3600;
  M := (ASec mod 3600) div 60;
  S := ASec mod 60;
  Result := '';
  if D > 0 then Result := IntToStrTiny(Int64(D)) + 'd ';
  if H < 10 then Result := Result + '0';
  Result := Result + IntToStrTiny(Int64(H)) + ':';
  if M < 10 then Result := Result + '0';
  Result := Result + IntToStrTiny(Int64(M)) + ':';
  if S < 10 then Result := Result + '0';
  Result := Result + IntToStrTiny(Int64(S));
end;

function StrContainsCaseInsensitive(const AHays, ANeedle: string): Boolean;
var
  UH, UN: string;
  HLen, NLen, I, J: Int;
  Match: Boolean;
begin
  if ANeedle = '' then Exit(True);
  UH := UpperAsciiStr(AHays);
  UN := UpperAsciiStr(ANeedle);
  HLen := Length(UH);
  NLen := Length(UN);
  if NLen > HLen then Exit(False);
  for I := 0 to HLen - NLen do
  begin
    Match := True;
    for J := 0 to NLen - 1 do
      if UH[I + J] <> UN[J] then
    begin
      Match := False;
      Break;
    end;
    if Match then Exit(True);
  end;
  Result := False;
end;

function TrimStr(const S: string): string;
var
  L, R, N: Int;
begin
  N := Length(S);
  L := 0;
  while (L < N) and ((S[L] = ' ') or (S[L] = #9)) do Inc(L);
  R := N - 1;
  while (R >= L) and ((S[R] = ' ') or (S[R] = #9)) do Dec(R);
  if R < L then Exit('');
  Result := Copy(S, L, R - L + 1);
end;

procedure ReadCpuHwInfo(out ABrand: string; out AFreqMHz: UInt32);
var
  Reg: TRegistry;
begin
  ABrand := 'x86-64 Processor';
  AFreqMHz := 0;
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    if Reg.OpenKeyReadOnly('HARDWARE\DESCRIPTION\System\CentralProcessor\0') then
    begin
      ABrand := TrimStr(Reg.ReadString('ProcessorNameString'));
      if ABrand = '' then ABrand := 'x86-64 Processor';
      AFreqMHz := UInt32(Reg.ReadInteger('~MHz'));
      Reg.CloseKey();
    end;
  finally
    Reg.Free();
  end;
end;

procedure SampleNetOctets(out ATotIn, ATotOut: UInt64);
const
  IFROW_STRIDE = 860;
  OFF_TYPE = 516;
  OFF_INOCT = 552;
  OFF_OUTOCT = 576;
var
  HMod, PFn: Pointer;
  Fn: TGetIfTableFn;
  Sz, Err, NumEnt, I: UInt32;
  Buf: array of UInt8;
  Base, RowPtr: Pointer;
  IfTyp, InOct, OutOct: UInt32;
begin
  ATotIn := 0;
  ATotOut := 0;
  HMod := LoadMod('iphlpapi.dll');
  if HMod = nil then Exit;
  PFn := GetProcAddress(HMod, PChar('GetIfTable'));
  if PFn = nil then Exit;
  Fn := TGetIfTableFn(PFn);
  Sz := 0;
  Err := Fn(nil, @Sz, 0);
  if (Sz = 0) or (Sz > 4194304) then Exit;
  SetLength(Buf, Int(Sz));
  Err := Fn(@Buf[0], @Sz, 0);
  if Err <> 0 then Exit;
  Base := @Buf[0];
  NumEnt := PUInt32(Base)^;
  for I := 0 to NumEnt - 1 do
  begin
    if 4 + Int(I) * IFROW_STRIDE + IFROW_STRIDE > Int(Sz) then Break;
    RowPtr := Base + 4 + Int(I) * IFROW_STRIDE;
    IfTyp := PUInt32(RowPtr + OFF_TYPE)^;
    if IfTyp = IF_TYPE_SOFTWARE_LOOPBACK then Continue;
    InOct := PUInt32(RowPtr + OFF_INOCT)^;
    OutOct := PUInt32(RowPtr + OFF_OUTOCT)^;
    ATotIn := ATotIn + UInt64(InOct);
    ATotOut := ATotOut + UInt64(OutOct);
  end;
end;

procedure EnsureStaticSysInfo(var ACpuState: TCpuSampleState);
var
  Si: TWinSystemInfo;
  WName: array[0..127] of UInt16;
  NameLen: UInt32;
begin
  if ACpuState.StaticReady then Exit;
  ACpuState.StaticReady := True;
  GetSystemInfo(@Si);
  if Si.DwNumberOfProcessors >= 1 then ACpuState.CachedCores := Si.DwNumberOfProcessors
  else ACpuState.CachedCores := 1;
  NameLen := 127;
  WName[0] := 0;
  if GetComputerNameW(@WName[0], @NameLen) <> 0 then
    ACpuState.CachedCompName := WideToUtf8(@WName[0], Int(NameLen))
  else
    ACpuState.CachedCompName := 'WINDOWS';
  ReadCpuHwInfo(ACpuState.CachedCpuBrand, ACpuState.CachedCpuMHz);
end;

procedure CollectSystemSnapshot(var ACpuState: TCpuSampleState; out ASnap: TSysSnapshot);
var
  FtIdle, FtKernel, FtUser: TFileTime;
  Idle64, Kernel64, User64, DIdle, DKer, DKerBusy, DUsr, SysTotal, Busy: UInt64;
  Ms: TMemoryStatusEx;
  Pi: TPerformanceInfo;
  CurTickMs, DMs, NetIn, NetOut, DNetIn, DNetOut: UInt64;
begin
  EnsureStaticSysInfo(ACpuState);
  CurTickMs := GetTickCount64();
  if (ACpuState.PrevTickMs > 0) and (CurTickMs > ACpuState.PrevTickMs) then
    DMs := CurTickMs - ACpuState.PrevTickMs
  else
    DMs := 1000;
  ACpuState.PrevTickMs := CurTickMs;
  ACpuState.LastDeltaMs := DMs;

  ASnap.CpuPercent := 0;
  ASnap.CpuKernelPercent := 0;
  ASnap.CpuUserPercent := 0;
  ASnap.MemLoadPercent := 0;
  ASnap.TotalPhysMB := 0;
  ASnap.UsedPhysMB := 0;
  ASnap.AvailPhysMB := 0;
  ASnap.CommitUsedMB := 0;
  ASnap.CommitLimitMB := 0;
  ASnap.SystemCacheMB := 0;
  ASnap.KernelPagedMB := 0;
  ASnap.KernelNonPagedMB := 0;
  ASnap.IoTotalKBps := 0;
  ASnap.NetRecvKBps := 0;
  ASnap.NetSendKBps := 0;
  ASnap.ProcessCount := 0;
  ASnap.ThreadCount := 0;
  ASnap.HandleCount := 0;
  ASnap.CpuCores := ACpuState.CachedCores;
  ASnap.CpuFreqMHz := ACpuState.CachedCpuMHz;
  ASnap.UptimeSec := CurTickMs div 1000;
  ASnap.ComputerName := ACpuState.CachedCompName;
  ASnap.CpuBrand := ACpuState.CachedCpuBrand;

  if GetSystemTimes(@FtIdle, @FtKernel, @FtUser) <> 0 then
  begin
    Idle64 := FileTimeToU64(FtIdle);
    Kernel64 := FileTimeToU64(FtKernel);
    User64 := FileTimeToU64(FtUser);
    if ACpuState.Initialized then
    begin
      DIdle := Idle64 - ACpuState.PrevIdle;
      DKer := Kernel64 - ACpuState.PrevKernel; { includes Idle time on Windows }
      DUsr := User64 - ACpuState.PrevUser;
      SysTotal := DKer + DUsr;
      if (SysTotal > 0) and (SysTotal >= DIdle) then
      begin
        Busy := SysTotal - DIdle;
        ASnap.CpuPercent := Int32((Busy * 100) div SysTotal);
        if ASnap.CpuPercent > 100 then ASnap.CpuPercent := 100;
        if DKer >= DIdle then DKerBusy := DKer - DIdle else DKerBusy := 0;
        ASnap.CpuKernelPercent := Int32((DKerBusy * 100) div SysTotal);
        if ASnap.CpuKernelPercent > ASnap.CpuPercent then
          ASnap.CpuKernelPercent := ASnap.CpuPercent;
        ASnap.CpuUserPercent := ASnap.CpuPercent - ASnap.CpuKernelPercent;
      end;
    end;
    ACpuState.PrevIdle := Idle64;
    ACpuState.PrevKernel := Kernel64;
    ACpuState.PrevUser := User64;
    ACpuState.Initialized := True;
  end;

  Ms.DwLength := SizeOf(TMemoryStatusEx);
  if GlobalMemoryStatusEx(@Ms) <> 0 then
  begin
    ASnap.MemLoadPercent := Int32(Ms.DwMemoryLoad);
    ASnap.TotalPhysMB := Ms.UllTotalPhys div (1024 * 1024);
    ASnap.AvailPhysMB := Ms.UllAvailPhys div (1024 * 1024);
    if ASnap.TotalPhysMB >= ASnap.AvailPhysMB then
      ASnap.UsedPhysMB := ASnap.TotalPhysMB - ASnap.AvailPhysMB;
  end;

  Pi.Cb := SizeOf(TPerformanceInfo);
  if K32GetPerformanceInfo(@Pi, SizeOf(TPerformanceInfo)) <> 0 then
  begin
    ASnap.CommitUsedMB := (Pi.CommitTotal * Pi.PageSize) div (1024 * 1024);
    ASnap.CommitLimitMB := (Pi.CommitLimit * Pi.PageSize) div (1024 * 1024);
    ASnap.SystemCacheMB := (Pi.SystemCache * Pi.PageSize) div (1024 * 1024);
    ASnap.KernelPagedMB := (Pi.KernelPaged * Pi.PageSize) div (1024 * 1024);
    ASnap.KernelNonPagedMB := (Pi.KernelNonpaged * Pi.PageSize) div (1024 * 1024);
    ASnap.ProcessCount := Pi.ProcessCount;
    ASnap.ThreadCount := Pi.ThreadCount;
    ASnap.HandleCount := Pi.HandleCount;
  end;

  SampleNetOctets(NetIn, NetOut);
  if ACpuState.NetInitialized and (DMs > 0) then
  begin
    if NetIn >= ACpuState.PrevNetIn then DNetIn := NetIn - ACpuState.PrevNetIn
    else DNetIn := 0;
    if NetOut >= ACpuState.PrevNetOut then DNetOut := NetOut - ACpuState.PrevNetOut
    else DNetOut := 0;
    ASnap.NetRecvKBps := (DNetIn * 1000) div (DMs * 1024);
    ASnap.NetSendKBps := (DNetOut * 1000) div (DMs * 1024);
  end;
  ACpuState.PrevNetIn := NetIn;
  ACpuState.PrevNetOut := NetOut;
  ACpuState.NetInitialized := True;
end;

function FindPrevProc(const APrevList: TProcList; APid: UInt32;
  out APrevTime, APrevIo: UInt64): Boolean;
var
  I: Int;
begin
  for I := 0 to Length(APrevList) - 1 do
    if APrevList[I].Pid = APid then
  begin
    APrevTime := APrevList[I].ProcTime100Ns;
    APrevIo := APrevList[I].IoTotalBytes;
    Exit(True);
  end;
  APrevTime := 0;
  APrevIo := 0;
  Result := False;
end;

function IsPidInList(const APids: array of UInt32; APid: UInt32): Boolean;
var
  I: Int;
begin
  for I := 0 to Length(APids) - 1 do
    if APids[I] = APid then Exit(True);
  Result := False;
end;

procedure CollectProcessList(const APrevList: TProcList; const ASuspendedPids: array of UInt32;
  ASysDelta100Ns, ADeltaMs: UInt64; out AOutList: TProcList; out ATotalIoKBps: UInt64);
var
  HSnap, HProc: Pointer;
  Pe: TProcessEntry32W;
  Pmc: TProcessMemoryCountersEx;
  Io: TIoCounters;
  FtC, FtE, FtK, FtU: TFileTime;
  WPath: array[0..511] of UInt16;
  PathLen, HCnt, Sess: UInt32;
  WowFlag: Int32;
  Cnt, Cap, Ok: Int;
  Item: TProcInfo;
  PrevT, PrevIo, CurT, DT, DIo, RateKB: UInt64;
begin
  SetLength(AOutList, 0);
  ATotalIoKBps := 0;
  HSnap := CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
  if Int64(HSnap) = -1 then Exit;

  Cap := 192;
  Cnt := 0;
  SetLength(AOutList, Cap);
  try
    Pe.DwSize := SizeOf(TProcessEntry32W);
    Ok := Process32FirstW(HSnap, @Pe);
    while Ok <> 0 do
    begin
      Item.Pid := Pe.Th32ProcessID;
      Item.ParentPid := Pe.Th32ParentProcessID;
      Item.Threads := Pe.CntThreads;
      Item.Handles := 0;
      Item.SessionId := 0;
      Item.PriorityClass := 0;
      Item.PrivateKB := 0;
      Item.WorkingSetKB := 0;
      Item.IoTotalBytes := 0;
      Item.IoRateKBps := 0;
      Item.ProcTime100Ns := 0;
      Item.CpuPercentX10 := 0;
      Item.IsWow64 := False;
      Item.Suspended := IsPidInList(ASuspendedPids, Item.Pid);
      Item.Name := WideToUtf8(@Pe.SzExeFile[0], -1);
      Item.ExePath := '';

      if Item.Pid > 0 then
      begin
        Sess := 0;
        if ProcessIdToSessionId(Item.Pid, @Sess) <> 0 then
          Item.SessionId := Sess;

        HProc := OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION or PROCESS_VM_READ, 0, Item.Pid);
        if HProc = nil then
          HProc := OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, 0, Item.Pid);
        if HProc <> nil then
        begin
          try
            Pmc.Cb := SizeOf(TProcessMemoryCountersEx);
            if K32GetProcessMemoryInfo(HProc, @Pmc, SizeOf(TProcessMemoryCountersEx)) <> 0 then
            begin
              Item.WorkingSetKB := Pmc.WorkingSetSize div 1024;
              Item.PrivateKB := Pmc.PrivateUsage div 1024;
              if Item.PrivateKB = 0 then Item.PrivateKB := Item.WorkingSetKB;
            end;
            HCnt := 0;
            if GetProcessHandleCount(HProc, @HCnt) <> 0 then
              Item.Handles := HCnt;
            WowFlag := 0;
            if IsWow64Process(HProc, @WowFlag) <> 0 then
              Item.IsWow64 := (WowFlag <> 0);
            if GetProcessIoCounters(HProc, @Io) <> 0 then
              Item.IoTotalBytes := Io.ReadTransferCount + Io.WriteTransferCount;

            if GetProcessTimes(HProc, @FtC, @FtE, @FtK, @FtU) <> 0 then
            begin
              CurT := FileTimeToU64(FtK) + FileTimeToU64(FtU);
              Item.ProcTime100Ns := CurT;
              if FindPrevProc(APrevList, Item.Pid, PrevT, PrevIo) then
              begin
                if (ASysDelta100Ns > 0) and (CurT >= PrevT) then
                begin
                  DT := CurT - PrevT;
                  Item.CpuPercentX10 := Int32((DT * 1000) div ASysDelta100Ns);
                  if Item.CpuPercentX10 > 1000 then Item.CpuPercentX10 := 1000;
                end;
                if (ADeltaMs > 0) and (Item.IoTotalBytes >= PrevIo) then
                begin
                  DIo := Item.IoTotalBytes - PrevIo;
                  RateKB := (DIo * 1000) div (ADeltaMs * 1024);
                  Item.IoRateKBps := RateKB;
                  ATotalIoKBps := ATotalIoKBps + RateKB;
                end;
              end;
            end;
            Item.PriorityClass := GetPriorityClass(HProc);
            PathLen := 511;
            WPath[0] := 0;
            if QueryFullProcessImageNameW(HProc, 0, @WPath[0], @PathLen) <> 0 then
              Item.ExePath := WideToUtf8(@WPath[0], Int(PathLen));
          finally
            CloseHandle(HProc);
          end;
        end;
      end;

      if Cnt >= Cap then
      begin
        Cap := Cap * 2;
        SetLength(AOutList, Cap);
      end;
      AOutList[Cnt] := Item;
      Inc(Cnt);
      Ok := Process32NextW(HSnap, @Pe);
    end;
    SetLength(AOutList, Cnt);
  finally
    CloseHandle(HSnap);
  end;
end;

function CompareProc(const A, B: TProcInfo; ASortCol: Int32; AAscending: Boolean): Boolean;
var
  Cmp: Int32;
begin
  Cmp := 0;
  case ASortCol of
    0: begin { Name }
      if UpperAsciiStr(A.Name) < UpperAsciiStr(B.Name) then Cmp := -1
      else if UpperAsciiStr(A.Name) > UpperAsciiStr(B.Name) then Cmp := 1;
    end;
    1: begin { PID }
      if A.Pid < B.Pid then Cmp := -1
      else if A.Pid > B.Pid then Cmp := 1;
    end;
    2: begin { Status }
      if (not A.Suspended) and B.Suspended then Cmp := -1
      else if A.Suspended and (not B.Suspended) then Cmp := 1;
    end;
    3: begin { CPU % }
      if A.CpuPercentX10 < B.CpuPercentX10 then Cmp := -1
      else if A.CpuPercentX10 > B.CpuPercentX10 then Cmp := 1;
    end;
    4: begin { Memory PrivateKB }
      if A.PrivateKB < B.PrivateKB then Cmp := -1
      else if A.PrivateKB > B.PrivateKB then Cmp := 1;
    end;
    5: begin { I/O Rate }
      if A.IoRateKBps < B.IoRateKBps then Cmp := -1
      else if A.IoRateKBps > B.IoRateKBps then Cmp := 1;
    end;
    6: begin { Threads }
      if A.Threads < B.Threads then Cmp := -1
      else if A.Threads > B.Threads then Cmp := 1;
    end;
    7: begin { Handles }
      if A.Handles < B.Handles then Cmp := -1
      else if A.Handles > B.Handles then Cmp := 1;
    end;
    8: begin { Arch }
      if (not A.IsWow64) and B.IsWow64 then Cmp := -1
      else if A.IsWow64 and (not B.IsWow64) then Cmp := 1;
    end;
    9: begin { Priority }
      if A.PriorityClass < B.PriorityClass then Cmp := -1
      else if A.PriorityClass > B.PriorityClass then Cmp := 1;
    end;
    10: begin { Session }
      if A.SessionId < B.SessionId then Cmp := -1
      else if A.SessionId > B.SessionId then Cmp := 1;
    end;
  else
    begin { Image Path }
      if UpperAsciiStr(A.ExePath) < UpperAsciiStr(B.ExePath) then Cmp := -1
      else if UpperAsciiStr(A.ExePath) > UpperAsciiStr(B.ExePath) then Cmp := 1;
    end;
  end;
  if Cmp = 0 then
  begin
    if A.PrivateKB <> B.PrivateKB then
    begin
      if A.PrivateKB > B.PrivateKB then Exit(True)
      else Exit(False);
    end;
    Exit(A.Pid < B.Pid);
  end;
  if AAscending then Result := Cmp < 0
  else Result := Cmp > 0;
end;

procedure SortProcesses(var AList: TProcList; ASortCol: Int32; AAscending: Boolean);
var
  I, J, Best, N: Int;
  Tmp: TProcInfo;
begin
  N := Length(AList);
  for I := 0 to N - 2 do
  begin
    Best := I;
    for J := I + 1 to N - 1 do
      if CompareProc(AList[J], AList[Best], ASortCol, AAscending) then
        Best := J;
    if Best <> I then
    begin
      Tmp := AList[I];
      AList[I] := AList[Best];
      AList[Best] := Tmp;
    end;
  end;
end;

function TerminatePid(APid: UInt32): Boolean;
var
  HProc: Pointer;
begin
  Result := False;
  if APid = 0 then Exit;
  HProc := OpenProcess(PROCESS_TERMINATE, 0, APid);
  if HProc = nil then Exit;
  try
    Result := TerminateProcess(HProc, 1) <> 0;
  finally
    CloseHandle(HProc);
  end;
end;

function TerminateProcessTree(ARootPid: UInt32; const AList: TProcList): Int32;
var
  I: Int;
begin
  Result := 0;
  if ARootPid = 0 then Exit;
  for I := 0 to Length(AList) - 1 do
    if (AList[I].ParentPid = ARootPid) and (AList[I].Pid <> ARootPid) and (AList[I].Pid <> 0) then
      Result := Result + TerminateProcessTree(AList[I].Pid, AList);
  if TerminatePid(ARootPid) then
    Inc(Result);
end;

function SetPidPriority(APid, APriorityClass: UInt32): Boolean;
var
  HProc: Pointer;
begin
  Result := False;
  if APid = 0 then Exit;
  HProc := OpenProcess(PROCESS_SET_INFORMATION, 0, APid);
  if HProc = nil then Exit;
  try
    Result := SetPriorityClass(HProc, APriorityClass) <> 0;
  finally
    CloseHandle(HProc);
  end;
end;

function SuspendResumePid(APid: UInt32; ASuspend: Boolean): Boolean;
var
  HMod, PFn, HProc: Pointer;
  Fn: TNtSuspendResumeFn;
  NameStr: string;
begin
  Result := False;
  if APid = 0 then Exit;
  HMod := LoadMod('ntdll.dll');
  if HMod = nil then Exit;
  if ASuspend then NameStr := 'NtSuspendProcess'
  else NameStr := 'NtResumeProcess';
  PFn := GetProcAddress(HMod, PChar(NameStr));
  if PFn = nil then Exit;
  Fn := TNtSuspendResumeFn(PFn);
  HProc := OpenProcess(PROCESS_SUSPEND_RESUME, 0, APid);
  if HProc = nil then Exit;
  try
    Result := Fn(HProc) >= 0;
  finally
    CloseHandle(HProc);
  end;
end;

procedure CollectServices(ARunningOnly: Boolean; out AOut: TServiceList);
var
  HMod, POpen, PEnum, PClose, HScm, PBase: Pointer;
  FnOpen: TOpenSCManagerWFn;
  FnEnum: TEnumServicesExWFn;
  FnClose: TCloseServiceHandleFn;
  Buf: array of UInt8;
  Needed, Returned, ResumeH, BufSz, I, OutCnt: UInt32;
  Ok: Int32;
  Ent: PEnumServiceStatusProcessW;
  Item: TServiceEntry;
begin
  SetLength(AOut, 0);
  HMod := LoadMod('advapi32.dll');
  if HMod = nil then Exit;
  POpen := GetProcAddress(HMod, PChar('OpenSCManagerW'));
  PEnum := GetProcAddress(HMod, PChar('EnumServicesStatusExW'));
  PClose := GetProcAddress(HMod, PChar('CloseServiceHandle'));
  if (POpen = nil) or (PEnum = nil) or (PClose = nil) then Exit;
  FnOpen := TOpenSCManagerWFn(POpen);
  FnEnum := TEnumServicesExWFn(PEnum);
  FnClose := TCloseServiceHandleFn(PClose);

  HScm := FnOpen(nil, nil, SC_MANAGER_ENUMERATE_SERVICE);
  if HScm = nil then Exit;
  try
    BufSz := 16384;
    SetLength(Buf, Int(BufSz));
    Needed := 0;
    Returned := 0;
    ResumeH := 0;
    Ok := FnEnum(HScm, SC_ENUM_PROCESS_INFO, SERVICE_WIN32,
      SERVICE_STATE_ALL, @Buf[0], BufSz, @Needed, @Returned, @ResumeH, nil);
    if (Ok = 0) and (Needed > 0) then
    begin
      BufSz := Needed + 1024;
      SetLength(Buf, Int(BufSz));
      ResumeH := 0;
      Ok := FnEnum(HScm, SC_ENUM_PROCESS_INFO, SERVICE_WIN32,
        SERVICE_STATE_ALL, @Buf[0], BufSz, @Needed, @Returned, @ResumeH, nil);
    end;
    if Returned = 0 then Exit;

    SetLength(AOut, Int(Returned));
    OutCnt := 0;
    PBase := @Buf[0];
    for I := 0 to Returned - 1 do
    begin
      Ent := PEnumServiceStatusProcessW(PBase + Int(I) * SizeOf(TEnumServiceStatusProcessW));
      if ARunningOnly and (Ent^.DwCurrentState <> SERVICE_RUNNING) then Continue;
      Item.Name := WideToUtf8(Ent^.LpServiceName, -1);
      Item.DisplayName := WideToUtf8(Ent^.LpDisplayName, -1);
      Item.State := Ent^.DwCurrentState;
      Item.Pid := Ent^.DwProcessId;
      AOut[Int(OutCnt)] := Item;
      Inc(OutCnt);
    end;
    SetLength(AOut, Int(OutCnt));
  finally
    FnClose(HScm);
  end;
end;

function ControlServiceByName(const AName: string; AStart: Boolean): Boolean;
var
  HMod, POpenM, POpenS, PStartS, PCtrlS, PClose, HScm, HSvc: Pointer;
  FnOpenM: TOpenSCManagerWFn;
  FnOpenS: TOpenServiceWFn;
  FnStartS: TStartServiceWFn;
  FnCtrlS: TControlServiceFn;
  FnClose: TCloseServiceHandleFn;
  WName: TWideBuf;
  St: TServiceStatus;
  Access: UInt32;
begin
  Result := False;
  if AName = '' then Exit;
  HMod := LoadMod('advapi32.dll');
  if HMod = nil then Exit;
  POpenM := GetProcAddress(HMod, PChar('OpenSCManagerW'));
  POpenS := GetProcAddress(HMod, PChar('OpenServiceW'));
  PStartS := GetProcAddress(HMod, PChar('StartServiceW'));
  PCtrlS := GetProcAddress(HMod, PChar('ControlService'));
  PClose := GetProcAddress(HMod, PChar('CloseServiceHandle'));
  if (POpenM = nil) or (POpenS = nil) or (PStartS = nil) or (PCtrlS = nil) or (PClose = nil) then Exit;

  FnOpenM := TOpenSCManagerWFn(POpenM);
  FnOpenS := TOpenServiceWFn(POpenS);
  FnStartS := TStartServiceWFn(PStartS);
  FnCtrlS := TControlServiceFn(PCtrlS);
  FnClose := TCloseServiceHandleFn(PClose);

  HScm := FnOpenM(nil, nil, SC_MANAGER_CONNECT);
  if HScm = nil then Exit;
  try
    if AStart then Access := SERVICE_START else Access := SERVICE_STOP;
    WName := Utf8ToWide(AName);
    HSvc := FnOpenS(HScm, WidePtr(WName), Access);
    if HSvc = nil then Exit;
    try
      if AStart then
        Result := FnStartS(HSvc, 0, nil) <> 0
      else
        Result := FnCtrlS(HSvc, SERVICE_CONTROL_STOP, @St) <> 0;
    finally
      FnClose(HSvc);
    end;
  finally
    FnClose(HScm);
  end;
end;

procedure ReadRunKey(ARoot: Pointer; const AScope: string; var AList: TStartupList);
var
  Reg: TRegistry;
  Names: TStringItems;
  I, OldN, K, Cnt: Int;
begin
  Reg := TRegistry.Create(KEY_READ);
  Names := TStringItems.Create();
  try
    Reg.RootKey := ARoot;
    if Reg.OpenKeyReadOnly('Software\Microsoft\Windows\CurrentVersion\Run') then
    begin
      Reg.GetValueNames(Names);
      Cnt := Int(Names.Count());
      if Cnt > 0 then
      begin
        OldN := Length(AList);
        SetLength(AList, OldN + Cnt);
        K := OldN;
        for I := 0 to Cnt - 1 do
        begin
          AList[K].Name := Names.GetString(Int32(I));
          AList[K].Scope := AScope;
          AList[K].Command := Reg.ReadString(AList[K].Name);
          Inc(K);
        end;
      end;
      Reg.CloseKey();
    end;
  finally
    Names.Free();
    Reg.Free();
  end;
end;

procedure CollectStartupEntries(out AOut: TStartupList);
begin
  SetLength(AOut, 0);
  ReadRunKey(HKEY_CURRENT_USER, 'HKCU (User)', AOut);
  ReadRunKey(HKEY_LOCAL_MACHINE, 'HKLM (Machine)', AOut);
end;

procedure GetSelfMemoryKB(out AWorkingSetKB, APrivateKB: UInt64);
var
  Pmc: TProcessMemoryCountersEx;
begin
  AWorkingSetKB := 0;
  APrivateKB := 0;
  Pmc.Cb := SizeOf(TProcessMemoryCountersEx);
  if K32GetProcessMemoryInfo(GetCurrentProcess(), @Pmc, SizeOf(TProcessMemoryCountersEx)) <> 0 then
  begin
    AWorkingSetKB := Pmc.WorkingSetSize div 1024;
    APrivateKB := Pmc.PrivateUsage div 1024;
    if APrivateKB = 0 then APrivateKB := AWorkingSetKB;
  end;
end;

{ ----------------------------------------------------------------------
  Process classification
  ---------------------------------------------------------------------- }

function ProcKindByName(const AName: string): TProcKind;
var
  S: string;
begin
  S := UpperAsciiStr(AName);
  if (S = 'SYSTEM') or (S = 'SYSTEM IDLE PROCESS') or (S = 'SMSS.EXE') or
     (S = 'CSRSS.EXE') or (S = 'WININIT.EXE') or (S = 'WINLOGON.EXE') or
     (S = 'SERVICES.EXE') or (S = 'LSAS.EXE') or (S = 'SVCHOST.EXE') or
     (S = 'DLLHOST.EXE') or (S = 'SPOOLSV.EXE') or (S = 'TASKHOST.EXE') or
     (S = 'TASKHOSTW.EXE') or (S = 'DWM.EXE') or (S = 'EXPLORER.EXE') then
    Result := pkSystemProcess
  else if (S = 'TASK_MANAGER.EXE') or (S = 'PASCAL.EXE') or
          (S = 'BLAISE.EXE') then
    Result := pkSystemService
  else
    Result := pkUserApp;
end;

function FormatIpv4(AAddr: UInt32): string;
var
  B0, B1, B2, B3: UInt32;
begin
  B0 := AAddr and $FF;
  B1 := (AAddr shr 8) and $FF;
  B2 := (AAddr shr 16) and $FF;
  B3 := (AAddr shr 24) and $FF;
  Result := IntToStrTiny(Int64(B0)) + '.' + IntToStrTiny(Int64(B1)) + '.' +
    IntToStrTiny(Int64(B2)) + '.' + IntToStrTiny(Int64(B3));
end;

function TcpStateToStr(AState: TNetConnState): string;
begin
  case AState of
    ncsClosed: Result := 'CLOSED';
    ncsListen: Result := 'LISTEN';
    ncsSynSent: Result := 'SYN_SENT';
    ncsSynReceived: Result := 'SYN_RECEIVED';
    ncsEstablished: Result := 'ESTABLISHED';
    ncsFinWait1: Result := 'FIN_WAIT_1';
    ncsFinWait2: Result := 'FIN_WAIT_2';
    ncsCloseWait: Result := 'CLOSE_WAIT';
    ncsClosing: Result := 'CLOSING';
    ncsLastAck: Result := 'LAST_ACK';
    ncsTimeWait: Result := 'TIME_WAIT';
    ncsDeleteTcb: Result := 'DELETE_TCB';
  else
    Result := 'UNKNOWN';
  end;
end;

function FileAccessKindToStr(AKind: TFileAccessKind): string;
begin
  case AKind of
    fakRead: Result := 'READ';
    fakWrite: Result := 'WRITE/DELETE';
    fakDelete: Result := 'DELETE';
  else
    Result := 'UNKNOWN';
  end;
end;

type
  TGetExtendedTcpTableFn = function(pTcpTable: Pointer; pdwSize: PUInt32;
    bOrder: Int32; ulAf: UInt32; TableClass: UInt32; Reserved: UInt32): UInt32; cdecl;
  TRmStartSessionFn = function(psSessionHandle: Pointer; dwSessionFlags: UInt32;
    strSessionKey: PUInt16): UInt32; cdecl;
  TRmRegisterResourceFn = function(hSession: Pointer; nFiles: UInt32;
    rgsFileNames: PPointer; nApplications: UInt32; rgApplications: Pointer;
    nServices: UInt32; rgServiceNames: Pointer): UInt32; cdecl;
  TRmGetListFn = function(hSession: Pointer; pnProcInfoNeeded: PUInt32;
    lpnProcInfo: PPointer; lpnMuiFilesNeeded: PUInt32; plpNumMuiFiles: PUInt32): UInt32; cdecl;
  TRmEndSessionFn = function(hSession: Pointer): UInt32; cdecl;

{ ========================================================================
  Debug tracing helper - writes each step to D:\taskmgr_net_dbg.txt so the
  exact crash point in CollectNetworkConnections can be identified on Windows.
  ======================================================================== }
procedure DbgTraceNet(const Msg: string);
var
  WPath, WMsg: TWideBuf;
  FH: Pointer;
  Written: UInt32;
begin
  WPath := Utf8ToWide('D:\taskmgr_net_dbg.txt');
  FH := CreateFileW(WidePtr(WPath), GENERIC_WRITE, FILE_SHARE_READ, nil,
    OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit;
  try
    SetFilePointer(FH, 0, nil, FILE_END);
    WMsg := Utf8ToWide(Msg + #13#10);
    WriteFile(FH, Pointer(@WMsg[0]), UInt32(Length(WMsg) * 2), @Written, nil);
  finally
    CloseHandle(FH);
  end;
end;

procedure CollectNetworkConnections(out AOut: TNetConnectionList);
const
  GETEXTENDETABLE = 'GetExtendedTcpTable';
var
  HMod: Pointer;
  PFn: Pointer;
  Fn: TGetExtendedTcpTableFn;
  Buf: array of UInt8;
  Size: UInt32;
  Err: UInt32;
  Count, I: UInt32;
  Base: Pointer;
  Row: Pointer;
  RowOff: UInt32;
  Pid: UInt32;
  State: UInt32;
  Item: TNetConnection;
  ProcName: string;
begin
  SetLength(AOut, 0);
  DbgTraceNet('CollectNetworkConnections: start');
  HMod := LoadMod('iphlpapi.dll');
  if HMod = nil then begin DbgTraceNet('CollectNetworkConnections: HMod nil'); Exit; end;
  DbgTraceNet('CollectNetworkConnections: HMod ok');
  PFn := GetProcAddress(HMod, PChar(GETEXTENDETABLE));
  if PFn = nil then begin DbgTraceNet('CollectNetworkConnections: PFn nil'); Exit; end;
  DbgTraceNet('CollectNetworkConnections: PFn ok');
  Size := 0;
  Err := Fn(nil, @Size, 0, AF_INET, TCP_TABLE_OWNER_PID_ALL, 0);
  DbgTraceNet('CollectNetworkConnections: first call Size=' + IntToStrTiny(Int64(Size)) + ' Err=' + IntToStrTiny(Int64(Err)));
  if (Size = 0) or (Size > 16777216) then begin DbgTraceNet('CollectNetworkConnections: bad Size'); Exit; end;
  SetLength(Buf, Int(Size));
  Err := Fn(@Buf[0], @Size, 0, AF_INET, TCP_TABLE_OWNER_PID_ALL, 0);
  DbgTraceNet('CollectNetworkConnections: second call Err=' + IntToStrTiny(Int64(Err)) + ' Size=' + IntToStrTiny(Int64(Size)));
  if Err <> 0 then begin DbgTraceNet('CollectNetworkConnections: Err <> 0'); Exit; end;
  try
    Base := @Buf[0];
    Count := PUInt32(Base)^;
    DbgTraceNet('CollectNetworkConnections: Count=' + IntToStrTiny(Int64(Count)) + ' Size=' + IntToStrTiny(Int64(Size)));
    { Defensive: buffer must hold header + at least one row; Count must fit }
    if (Size < 4 + 24) or (Count = 0) or (Count > 65536) then begin DbgTraceNet('CollectNetworkConnections: bad Count/Size'); Exit; end;
    if UInt64(Count) * 24 + 4 > UInt64(Size) then Count := (Size - 4) div 24;
    SetLength(AOut, Int(Count));
    for I := 0 to Count - 1 do
    begin
      { Row offset from buffer start: header(4) + I * row(24) }
      RowOff := 4 + UInt32(I) * 24;
      { Bounds-check every field read (each field is 4 bytes, row is 24 bytes) }
      if RowOff + 24 > Size then begin DbgTraceNet('CollectNetworkConnections: break at I=' + IntToStrTiny(Int64(I))); Break; end;
      Row := Pointer(UInt64(Base) + RowOff);
      DbgTraceNet('CollectNetworkConnections: reading row I=' + IntToStrTiny(Int64(I)) + ' RowOff=' + IntToStrTiny(Int64(RowOff)));
      State := PUInt32(Row)^;          { dwState at offset 0 }
      Item.LocalAddr := FormatIpv4(PUInt32(Row + 4)^);   { dwLocalAddr at offset 4 }
      Item.LocalPort := PUInt32(Row + 8)^;               { dwLocalPort at offset 8 }
      Item.RemoteAddr := FormatIpv4(PUInt32(Row + 12)^); { dwRemoteAddr at offset 12 }
      Item.RemotePort := PUInt32(Row + 16)^;             { dwRemotePort at offset 16 }
      case State of
        1: Item.State := ncsClosed;
        2: Item.State := ncsListen;
        3: Item.State := ncsSynSent;
        4: Item.State := ncsSynReceived;
        5: Item.State := ncsEstablished;
        6: Item.State := ncsFinWait1;
        7: Item.State := ncsFinWait2;
        8: Item.State := ncsCloseWait;
        9: Item.State := ncsClosing;
        10: Item.State := ncsLastAck;
        11: Item.State := ncsTimeWait;
        12: Item.State := ncsDeleteTcb;
      else
        Item.State := ncsUnknown;
      end;
      Pid := PUInt32(Row + 20)^;       { dwOwningPid at offset 20 }
      { Only accept sane PIDs; reject garbage that would crash ProcessNameByPid }
      Item.OwningPid := Pid;
      Item.ProcessName := '';
      if (Pid > 0) and (Pid < 4000000) then
      begin
        DbgTraceNet('CollectNetworkConnections: getting process name for Pid=' + IntToStrTiny(Int64(Pid)));
        ProcName := ProcessNameByPid(Pid);
        Item.ProcessName := ProcName;
      end;
      AOut[I] := Item;
    end;
  except
    { Swallow any unexpected access violation so the Network tab never crashes }
    DbgTraceNet('CollectNetworkConnections: EXCEPTION caught');
    SetLength(AOut, 0);
  end;
  DbgTraceNet('CollectNetworkConnections: done, count=' + IntToStrTiny(Int64(Length(AOut))));
end;

function ProcessNameByPid(APid: UInt32): string;
var
  HProc: Pointer;
  WBuf: array[0..511] of UInt16;
  PathLen: UInt32;
begin
  Result := '';
  if APid = 0 then Exit;
  HProc := OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, 0, APid);
  if HProc = nil then Exit;
  try
    PathLen := 511;
    WBuf[0] := 0;
    if QueryFullProcessImageNameW(HProc, 0, @WBuf[0], @PathLen) <> 0 then
      Result := WideToUtf8(@WBuf[0], Int(PathLen));
  finally
    CloseHandle(HProc);
  end;
end;

function FindFileLocks(const APath: string; out AOut: TFileLockList): Int32;
var
  HMod: Pointer;
  PFnRsmStartSession: TRmStartSessionFn;
  PFnRsmRegisterResource: TRmRegisterResourceFn;
  PFnRsmGetList: TRmGetListFn;
  PFnRsmEndSession: TRmEndSessionFn;
  SessionHandle: Pointer;
  SessionKeys: array of UInt8;
  ResourceCount: UInt32;
  Flags: UInt32;
  Info: Pointer;
  I: UInt32;
  Item: TFileLock;
  WPath: TWideBuf;
  FilePtr: Pointer;
  SessionKey: array[0..31] of UInt16;
  KLen: Int32;
begin
  Result := 0;
  SetLength(AOut, 0);
  HMod := LoadMod('rstrtmgr.dll');
  if HMod = nil then Exit;
  PFnRsmStartSession := TRmStartSessionFn(GetProcAddress(HMod, PChar('RmStartSession')));
  PFnRsmRegisterResource := TRmRegisterResourceFn(GetProcAddress(HMod, PChar('RmRegisterResource')));
  PFnRsmGetList := TRmGetListFn(GetProcAddress(HMod, PChar('RmGetList')));
  PFnRsmEndSession := TRmEndSessionFn(GetProcAddress(HMod, PChar('RmEndSession')));
  if (PFnRsmStartSession = nil) or (PFnRsmRegisterResource = nil) or
     (PFnRsmGetList = nil) or (PFnRsmEndSession = nil) then Exit;

  { Build session key as UTF-16 buffer }
  KLen := 0;
  for I := 0 to 15 do
  begin
    case I of
      0: SessionKey[I] := Ord('T');
      1: SessionKey[I] := Ord('a');
      2: SessionKey[I] := Ord('s');
      3: SessionKey[I] := Ord('k');
      4: SessionKey[I] := Ord('M');
      5: SessionKey[I] := Ord('g');
      6: SessionKey[I] := Ord('r');
      7: SessionKey[I] := Ord('F');
      8: SessionKey[I] := Ord('L');
      9: SessionKey[I] := Ord('o');
      10: SessionKey[I] := Ord('c');
      11: SessionKey[I] := Ord('k');
      12: SessionKey[I] := 0;
    else
      SessionKey[I] := 0;
    end;
  end;

  SessionHandle := nil;
  if PFnRsmStartSession(@SessionHandle, 0, @SessionKey[0]) <> 0 then Exit;
  try
    WPath := Utf8ToWide(APath);
    ResourceCount := 0;
    Flags := 0;
    FilePtr := @WPath[0];
    if PFnRsmRegisterResource(SessionHandle, 1, @FilePtr, 0, nil, 0, nil) <> 0 then Exit;
    ResourceCount := 0;
    if PFnRsmGetList(SessionHandle, @ResourceCount, nil, nil, @ResourceCount) <> 0 then Exit;
    if ResourceCount = 0 then Exit;
    SetLength(SessionKeys, Int(ResourceCount) * 256);
    Info := @SessionKeys[0];
    if PFnRsmGetList(SessionHandle, @ResourceCount, @Info, nil, @ResourceCount) <> 0 then Exit;
    SetLength(AOut, Int(ResourceCount));
    for I := 0 to ResourceCount - 1 do
    begin
      Item.Pid := PUInt32(Info + UInt32(I) * 256 + 4)^;
      Item.ProcessName := ProcessNameByPid(Item.Pid);
      Item.FilePath := APath;
      Item.AccessKind := fakWrite;
      AOut[I] := Item;
      Inc(Result);
    end;
    SetLength(AOut, Result);
  finally
    PFnRsmEndSession(SessionHandle);
  end;
end;

end.
