{
  Win64 Process, Duplex Pipe, File I/O, Directory Enumeration & Path Helpers
  Zero implementation-section global vars (clean --debug-opdf & 0 ARC leaks).
}
unit ide.proc;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes;

const
  HANDLE_FLAG_INHERIT = $00000001;
  STARTF_USESTDHANDLES = $00000100;
  STARTF_USESHOWWINDOW = $00000001;
  CREATE_NO_WINDOW = $08000000;
  WAIT_OBJECT_0 = $00000000;
  WAIT_TIMEOUT = $00000102;
  INFINITE_WAIT = $FFFFFFFF;
  FILE_ATTRIBUTE_DIRECTORY = $00000010;
  INVALID_FILE_ATTRIBUTES = $FFFFFFFF;

type
  TIdleYieldProc = procedure() of object;

  TSecurityAttributes = record
    NLength: UInt32;
    Pad0: UInt32;
    LpSecurityDescriptor: Pointer;
    BInheritHandle: Int32;
    Pad1: UInt32;
  end;

  TStartupInfoW = record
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

  TProcessInformation = record
    HProcess: Pointer;
    HThread: Pointer;
    DwProcessId: UInt32;
    DwThreadId: UInt32;
  end;

  TWin32FindDataW = record
    DwFileAttributes: UInt32;
    FtCreationLow: UInt32;
    FtCreationHigh: UInt32;
    FtAccessLow: UInt32;
    FtAccessHigh: UInt32;
    FtWriteLow: UInt32;
    FtWriteHigh: UInt32;
    NFileSizeHigh: UInt32;
    NFileSizeLow: UInt32;
    DwReserved0: UInt32;
    DwReserved1: UInt32;
    CFileName: array[0..259] of UInt16;
    CAlternateFileName: array[0..13] of UInt16;
  end;

  TDirEntry = record
    Name: string;
    FullPath: string;
    IsDir: Boolean;
  end;
  TDirEntryList = array of TDirEntry;

  TStringArray = array of string;

  TDuplexPipeProcess = class
  private
    FHProc: Pointer;
    FHStdinWrite: Pointer;
    FHStdoutRead: Pointer;
    FReadBuf: string;
    FRunning: Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    function Start(const AExe, AArgs, AWorkDir: string): Boolean;
    procedure Stop;
    function IsRunning(): Boolean;
    function WriteBytes(const AData: string): Boolean;
    function PollAvailable(out AAvailable: UInt32): Boolean;
    function HasBufferedInput(): Boolean;
    function ReadChunk(AMaxBytes: UInt32): string;
    function ReadLine(ATimeoutMs: UInt32; out ALine: string): Boolean;
    function ReadExactBytes(ACount: Int; ATimeoutMs: UInt32; out AOut: string): Boolean;
  end;

function CreatePipe(AReadPtr, AWritePtr, ASecAttr: Pointer; ASize: UInt32): Int32; cdecl;
external 'kernel32' name 'CreatePipe';
function SetHandleInformation(AH: Pointer; AMask, AFlags: UInt32): Int32; cdecl;
external 'kernel32' name 'SetHandleInformation';
function CreateProcessW(AApp, ACmd, AProcAttr, AThrAttr: Pointer; AInherit: Int32;
  AFlags: UInt32; AEnv, ACurDir, AStartInfo, AProcInfo: Pointer): Int32; cdecl;
external 'kernel32' name 'CreateProcessW';
function WaitForSingleObject(AH: Pointer; AMs: UInt32): UInt32; cdecl;
external 'kernel32' name 'WaitForSingleObject';
function GetExitCodeProcess(AH: Pointer; ACodePtr: Pointer): Int32; cdecl;
external 'kernel32' name 'GetExitCodeProcess';
function PeekNamedPipe(AH, ABuf: Pointer; ABufSize: UInt32;
  AReadPtr, AAvailPtr, ALeftPtr: Pointer): Int32; cdecl;
external 'kernel32' name 'PeekNamedPipe';
function TerminateProcess(AH: Pointer; AExitCode: UInt32): Int32; cdecl;
external 'kernel32' name 'TerminateProcess';
function FindFirstFileW(APattern, ADataPtr: Pointer): Pointer; cdecl;
external 'kernel32' name 'FindFirstFileW';
function FindNextFileW(AHFind, ADataPtr: Pointer): Int32; cdecl;
external 'kernel32' name 'FindNextFileW';
function FindClose(AHFind: Pointer): Int32; cdecl;
external 'kernel32' name 'FindClose';
function GetFileAttributesW(APath: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetFileAttributesW';
function DeleteFileW(APath: Pointer): Int32; cdecl;
external 'kernel32' name 'DeleteFileW';
function CreateDirectoryW(APath, ASecAttrs: Pointer): Int32; cdecl;
external 'kernel32' name 'CreateDirectoryW';
function GetTempPathW(ABufLen: UInt32; ABuf: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetTempPathW';
function GetTickCount64(): UInt64; cdecl;
external 'kernel32' name 'GetTickCount64';
procedure Sleep(AMs: UInt32); cdecl;
external 'kernel32' name 'Sleep';
procedure RtlMoveMemory(ADst, ASrc: Pointer; ASize: UInt64); cdecl;
external 'kernel32' name 'RtlMoveMemory';
function GetFullPathNameW(AFileName: Pointer; ANBufferLength: UInt32;
  ABuffer: Pointer; AFilePart: Pointer): UInt32; cdecl;
external 'kernel32' name 'GetFullPathNameW';
function GetEnvironmentVariableW(AName, ABuffer: Pointer; ASize: UInt32): UInt32; cdecl;
external 'kernel32' name 'GetEnvironmentVariableW';

function BytesToStr(ASrc: Pointer; ACount: Int): string;
function LowerAsciiStr(const S: string): string;
function RunCommandCapture(const AExe, AArgs, AWorkDir: string;
  out AStdOut: string; out AExitCode: Int32): Boolean;
function RunCommandCaptureYield(const AExe, AArgs, AWorkDir: string;
  AOnYield: TIdleYieldProc; out AStdOut: string; out AExitCode: Int32): Boolean;
function RunCommandCaptureStdin(const AExe, AArgs, AWorkDir: string;
  const AStdin: string; out AStdOut: string; out AExitCode: Int32): Boolean;
function LaunchDetached(const AExe, AArgs, AWorkDir: string): Boolean;
function GetFileSizeBytes(const APath: string): Int64;

function ReadFileUtf8(const APath: string; out AText: string): Boolean;
function WriteFileUtf8(const APath, AText: string): Boolean;
function FileExistsW(const APath: string): Boolean;
function DirExistsW(const APath: string): Boolean;
function EnsureDirW(const ADir: string): Boolean;
function DeleteFilePath(const APath: string): Boolean;
function GetTempDirPath(): string;
function GetExeDirPath(): string;
function CanonicalPath(const APath: string): string;
function GetEnvVar(const AName: string): string;

function PathJoin(const ABase, AChild: string): string;
function ExtractFileDir(const APath: string): string;
function ExtractFileNameOnly(const APath: string): string;
function ExtractFileExtLower(const APath: string): string;
function NormalizeBackslashes(const APath: string): string;

function ListDirEntries(const ADir: string): TDirEntryList;
procedure SplitLines(const AText: string; out ALines: TStringArray);
procedure SplitTab(const ALine: string; out AParts: TStringArray);
function StrPosCI(const AHays, ANeedle: string): Int;
function StrStartsWithCI(const S, APrefix: string): Boolean;

implementation

procedure ZeroMem(P: Pointer; Size: Int);
var
  I: Int;
begin
  for I := 0 to Size - 1 do
    PUInt8(P + I)^ := 0;
end;

function NormalizeBackslashes(const APath: string): string;
var
  I, N: Int;
begin
  Result := APath;
  N := Length(Result);
  for I := 0 to N - 1 do
    if Result[I] = '/' then
      Result[I] := '\';
end;

function PathJoin(const ABase, AChild: string): string;
var
  B, C: string;
begin
  B := NormalizeBackslashes(ABase);
  C := NormalizeBackslashes(AChild);
  if B = '' then Exit(C);
  if C = '' then Exit(B);
  while (Length(B) > 0) and (B[Length(B) - 1] = '\') do
    B := Copy(B, 0, Length(B) - 1);
  while (Length(C) > 0) and (C[0] = '\') do
    C := Copy(C, 1, Length(C) - 1);
  Result := B + '\' + C;
end;

function ExtractFileDir(const APath: string): string;
var
  S: string;
  I, LastSep: Int;
begin
  S := NormalizeBackslashes(APath);
  LastSep := -1;
  for I := 0 to Length(S) - 1 do
    if S[I] = '\' then LastSep := I;
  if LastSep <= 0 then Exit('');
  Result := Copy(S, 0, LastSep);
end;

function ExtractFileNameOnly(const APath: string): string;
var
  S: string;
  I, LastSep: Int;
begin
  S := NormalizeBackslashes(APath);
  LastSep := -1;
  for I := 0 to Length(S) - 1 do
    if S[I] = '\' then LastSep := I;
  if LastSep < 0 then Exit(S);
  Result := Copy(S, LastSep + 1, Length(S) - LastSep - 1);
end;

function ExtractFileExtLower(const APath: string): string;
var
  Name: string;
  I, LastDot: Int;
begin
  Name := ExtractFileNameOnly(APath);
  LastDot := -1;
  for I := 0 to Length(Name) - 1 do
    if Name[I] = '.' then LastDot := I;
  if LastDot < 0 then Exit('');
  Result := LowerCase(Copy(Name, LastDot, Length(Name) - LastDot));
end;

function FileExistsW(const APath: string): Boolean;
var
  W: TWideBuf;
  Attr: UInt32;
begin
  if APath = '' then Exit(False);
  W := Utf8ToWide(NormalizeBackslashes(APath));
  Attr := GetFileAttributesW(WidePtr(W));
  Result := (Attr <> INVALID_FILE_ATTRIBUTES) and ((Attr and FILE_ATTRIBUTE_DIRECTORY) = 0);
end;

function DirExistsW(const APath: string): Boolean;
var
  W: TWideBuf;
  Attr: UInt32;
begin
  if APath = '' then Exit(False);
  W := Utf8ToWide(NormalizeBackslashes(APath));
  Attr := GetFileAttributesW(WidePtr(W));
  Result := (Attr <> INVALID_FILE_ATTRIBUTES) and ((Attr and FILE_ATTRIBUTE_DIRECTORY) <> 0);
end;

function EnsureDirW(const ADir: string): Boolean;
var
  W: TWideBuf;
begin
  if ADir = '' then Exit(False);
  if DirExistsW(ADir) then Exit(True);
  W := Utf8ToWide(NormalizeBackslashes(ADir));
  Result := CreateDirectoryW(WidePtr(W), nil) <> 0;
end;

function DeleteFilePath(const APath: string): Boolean;
var
  W: TWideBuf;
begin
  if APath = '' then Exit(False);
  W := Utf8ToWide(NormalizeBackslashes(APath));
  Result := DeleteFileW(WidePtr(W)) <> 0;
end;

function GetTempDirPath(): string;
var
  Buf: TWideBuf;
  N: UInt32;
begin
  SetLength(Buf, 512);
  N := GetTempPathW(512, @Buf[0]);
  if N = 0 then Exit('C:\Windows\Temp\');
  Result := WideToUtf8(@Buf[0], Int(N));
end;

function GetExeDirPath(): string;
var
  Buf: TWideBuf;
  N: UInt32;
  Full: string;
begin
  SetLength(Buf, 512);
  N := GetModuleFileNameW(nil, @Buf[0], 512);
  if N = 0 then Exit('');
  Full := WideToUtf8(@Buf[0], Int(N));
  Result := ExtractFileDir(Full);
end;

function CanonicalPath(const APath: string): string;
var
  WinP: string;
  WIn, WOut: TWideBuf;
  N: UInt32;
begin
  WinP := NormalizeBackslashes(Trim(APath));
  if WinP = '' then Exit('');
  WIn := Utf8ToWide(WinP);
  SetLength(WOut, 1024);
  N := GetFullPathNameW(WidePtr(WIn), 1024, @WOut[0], nil);
  if (N > 0) and (N < 1024) then
    Result := WideToUtf8(@WOut[0], Int(N))
  else
    Result := WinP;
  while (Length(Result) > 3) and (Result[Length(Result) - 1] = '\') do
    Result := Copy(Result, 0, Length(Result) - 1);
end;

function GetEnvVar(const AName: string): string;
var
  WN, WVal: TWideBuf;
  N: UInt32;
begin
  if Trim(AName) = '' then Exit('');
  WN := Utf8ToWide(AName);
  SetLength(WVal, 1024);
  N := GetEnvironmentVariableW(WidePtr(WN), @WVal[0], 1024);
  if (N = 0) or (N >= 1024) then Exit('');
  Result := WideToUtf8(@WVal[0], Int(N));
end;

function BytesToStr(ASrc: Pointer; ACount: Int): string;
begin
  Result := '';
  if (ASrc = nil) or (ACount <= 0) then Exit;
  SetLength(Result, ACount);
  RtlMoveMemory(Pointer(PChar(Result)), ASrc, UInt64(ACount));
end;

function LowerAsciiStr(const S: string): string;
begin
  Result := LowerCase(S);
end;

function ReadFileUtf8(const APath: string; out AText: string): Boolean;
var
  W: TWideBuf;
  FH: Pointer;
  Sz, ReadBytes: UInt32;
  Buf: array of UInt8;
begin
  AText := '';
  W := Utf8ToWide(NormalizeBackslashes(APath));
  FH := CreateFileW(WidePtr(W), GENERIC_READ, FILE_SHARE_READ, nil,
    OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit(False);
  try
    Sz := GetFileSize(FH, nil);
    if Sz = 0 then Exit(True);
    if Sz > 32 * 1024 * 1024 then Exit(False);
    SetLength(Buf, Int(Sz) + 1);
    ReadBytes := 0;
    if ReadFile(FH, @Buf[0], Sz, @ReadBytes, nil) = 0 then Exit(False);
    Buf[Int(ReadBytes)] := 0;
    { Strip UTF-8 BOM if present }
    if (ReadBytes >= 3) and (Buf[0] = $EF) and (Buf[1] = $BB) and (Buf[2] = $BF) then
      AText := BytesToStr(@Buf[3], Int(ReadBytes) - 3)
    else
      AText := BytesToStr(@Buf[0], Int(ReadBytes));
    Result := True;
  finally
    CloseHandle(FH);
  end;
end;

function WriteFileUtf8(const APath, AText: string): Boolean;
var
  W: TWideBuf;
  FH: Pointer;
  Written, Total: UInt32;
begin
  W := Utf8ToWide(NormalizeBackslashes(APath));
  FH := CreateFileW(WidePtr(W), GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit(False);
  try
    Total := UInt32(Length(AText));
    if Total = 0 then Exit(True);
    Written := 0;
    Result := (WriteFile(FH, PChar(AText), Total, @Written, nil) <> 0) and (Written = Total);
  finally
    CloseHandle(FH);
  end;
end;

function RunCommandCapture(const AExe, AArgs, AWorkDir: string;
  out AStdOut: string; out AExitCode: Int32): Boolean;
begin
  Result := RunCommandCaptureYield(AExe, AArgs, AWorkDir, nil, AStdOut, AExitCode);
end;

function RunCommandCaptureStdin(const AExe, AArgs, AWorkDir: string;
  const AStdin: string; out AStdOut: string; out AExitCode: Int32): Boolean;
var
  Sa: TSecurityAttributes;
  HInRead, HInWrite, HOutRead, HOutWrite: Pointer;
  Si: TStartupInfoW;
  Pi: TProcessInformation;
  CmdLine, WorkPath: string;
  WExe, WCmd, WDir: TWideBuf;
  PDir: Pointer;
  Buf: array[0..4095] of UInt8;
  GotBytes, AvailBytes, ExCode: UInt32;
  Chunk: string;
  DoneWait: UInt32;
  Written: UInt32;
begin
  AStdOut := '';
  AExitCode := -1;
  Result := False;

  ZeroMem(@Sa, SizeOf(TSecurityAttributes));
  Sa.NLength := SizeOf(TSecurityAttributes);
  Sa.BInheritHandle := 1;
  if CreatePipe(@HInRead, @HInWrite, @Sa, 65536) = 0 then Exit(False);
  if CreatePipe(@HOutRead, @HOutWrite, @Sa, 65536) = 0 then
  begin
    CloseHandle(HInRead);
    CloseHandle(HInWrite);
    Exit(False);
  end;
  SetHandleInformation(HOutRead, HANDLE_FLAG_INHERIT, 0);

  ZeroMem(@Si, SizeOf(TStartupInfoW));
  Si.Cb := SizeOf(TStartupInfoW);
  Si.DwFlags := STARTF_USESTDHANDLES or STARTF_USESHOWWINDOW;
  Si.WShowWindow := SW_HIDE;
  Si.HStdInput := HInRead;
  Si.HStdOutput := HOutWrite;
  Si.HStdError := HOutWrite;
  ZeroMem(@Pi, SizeOf(TProcessInformation));

  CmdLine := '"' + NormalizeBackslashes(AExe) + '"';
  if AArgs <> '' then CmdLine := CmdLine + ' ' + AArgs;

  WExe := Utf8ToWide(NormalizeBackslashes(AExe));
  WCmd := Utf8ToWide(CmdLine);
  WorkPath := NormalizeBackslashes(AWorkDir);
  if WorkPath <> '' then
  begin
    WDir := Utf8ToWide(WorkPath);
    PDir := WidePtr(WDir);
  end
  else
    PDir := nil;

  if CreateProcessW(WidePtr(WExe), WidePtr(WCmd), nil, nil, 1, CREATE_NO_WINDOW,
    nil, PDir, @Si, @Pi) = 0 then
  begin
    CloseHandle(HInRead);
    CloseHandle(HInWrite);
    CloseHandle(HOutRead);
    CloseHandle(HOutWrite);
    Exit(False);
  end;

  CloseHandle(HInRead);
  CloseHandle(HOutWrite);

  { Write stdin }
  if Length(AStdin) > 0 then
  begin
    Written := 0;
    WriteFile(HInWrite, Pointer(PChar(AStdin)), Length(AStdin), @Written, nil);
  end;
  CloseHandle(HInWrite);

  try
    while True do
    begin
      AvailBytes := 0;
      if PeekNamedPipe(HOutRead, nil, 0, nil, @AvailBytes, nil) = 0 then Break;
      if AvailBytes > 0 then
      begin
        GotBytes := 0;
        if ReadFile(HOutRead, @Buf[0], 4096, @GotBytes, nil) = 0 then Break;
        if GotBytes > 0 then
        begin
          Chunk := BytesToStr(@Buf[0], Int(GotBytes));
          AStdOut := AStdOut + Chunk;
        end;
        Continue;
      end;
      DoneWait := WaitForSingleObject(Pi.HProcess, 0);
      if DoneWait = WAIT_OBJECT_0 then
      begin
        if (PeekNamedPipe(HOutRead, nil, 0, nil, @AvailBytes, nil) <> 0) and (AvailBytes > 0) then
          Continue;
        Break;
      end;
      Sleep(8);
    end;
    WaitForSingleObject(Pi.HProcess, INFINITE_WAIT);
    ExCode := 0;
    if GetExitCodeProcess(Pi.HProcess, @ExCode) <> 0 then
      AExitCode := Int32(ExCode);
    Result := True;
  finally
    CloseHandle(HOutRead);
    CloseHandle(Pi.HThread);
    CloseHandle(Pi.HProcess);
  end;
end;

function RunCommandCaptureYield(const AExe, AArgs, AWorkDir: string;
  AOnYield: TIdleYieldProc; out AStdOut: string; out AExitCode: Int32): Boolean;
var
  Sa: TSecurityAttributes;
  HRead, HWrite: Pointer;
  Si: TStartupInfoW;
  Pi: TProcessInformation;
  CmdLine, WorkPath: string;
  WExe, WCmd, WDir: TWideBuf;
  PDir: Pointer;
  Buf: array[0..4095] of UInt8;
  GotBytes, AvailBytes, ExCode: UInt32;
  Chunk: string;
  DoneWait: UInt32;
begin
  AStdOut := '';
  AExitCode := -1;
  Result := False;

  ZeroMem(@Sa, SizeOf(TSecurityAttributes));
  Sa.NLength := SizeOf(TSecurityAttributes);
  Sa.BInheritHandle := 1;
  if CreatePipe(@HRead, @HWrite, @Sa, 65536) = 0 then Exit(False);
  SetHandleInformation(HRead, HANDLE_FLAG_INHERIT, 0);

  ZeroMem(@Si, SizeOf(TStartupInfoW));
  Si.Cb := SizeOf(TStartupInfoW);
  Si.DwFlags := STARTF_USESTDHANDLES or STARTF_USESHOWWINDOW;
  Si.WShowWindow := SW_HIDE;
  Si.HStdInput := nil;
  Si.HStdOutput := HWrite;
  Si.HStdError := HWrite;
  ZeroMem(@Pi, SizeOf(TProcessInformation));

  CmdLine := '"' + NormalizeBackslashes(AExe) + '"';
  if AArgs <> '' then CmdLine := CmdLine + ' ' + AArgs;

  WExe := Utf8ToWide(NormalizeBackslashes(AExe));
  WCmd := Utf8ToWide(CmdLine);
  WorkPath := NormalizeBackslashes(AWorkDir);
  if WorkPath <> '' then
  begin
    WDir := Utf8ToWide(WorkPath);
    PDir := WidePtr(WDir);
  end
  else
    PDir := nil;

  if CreateProcessW(WidePtr(WExe), WidePtr(WCmd), nil, nil, 1, CREATE_NO_WINDOW,
    nil, PDir, @Si, @Pi) = 0 then
  begin
    CloseHandle(HRead);
    CloseHandle(HWrite);
    Exit(False);
  end;

  CloseHandle(HWrite);
  try
    while True do
    begin
      AvailBytes := 0;
      if PeekNamedPipe(HRead, nil, 0, nil, @AvailBytes, nil) = 0 then Break;
      if AvailBytes > 0 then
      begin
        GotBytes := 0;
        if ReadFile(HRead, @Buf[0], 4096, @GotBytes, nil) = 0 then Break;
        if GotBytes > 0 then
        begin
          Chunk := BytesToStr(@Buf[0], Int(GotBytes));
          AStdOut := AStdOut + Chunk;
        end;
        Continue;
      end;
      DoneWait := WaitForSingleObject(Pi.HProcess, 0);
      if DoneWait = WAIT_OBJECT_0 then
      begin
        if (PeekNamedPipe(HRead, nil, 0, nil, @AvailBytes, nil) <> 0) and (AvailBytes > 0) then
          Continue;
        Break;
      end;
      if Assigned(AOnYield) then AOnYield();
      Sleep(8);
    end;
    WaitForSingleObject(Pi.HProcess, INFINITE_WAIT);
    ExCode := 0;
    if GetExitCodeProcess(Pi.HProcess, @ExCode) <> 0 then
      AExitCode := Int32(ExCode);
    Result := True;
  finally
    CloseHandle(HRead);
    CloseHandle(Pi.HThread);
    CloseHandle(Pi.HProcess);
  end;
end;

function GetFileSizeBytes(const APath: string): Int64;
var
  W: TWideBuf;
  FH: Pointer;
  Sz: UInt32;
begin
  Result := -1;
  if not FileExistsW(APath) then Exit;
  W := Utf8ToWide(NormalizeBackslashes(APath));
  FH := CreateFileW(WidePtr(W), GENERIC_READ, FILE_SHARE_READ, nil,
    OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nil);
  if Int64(FH) = -1 then Exit;
  try
    Sz := GetFileSize(FH, nil);
    if Sz <> $FFFFFFFF then Result := Int64(Sz);
  finally
    CloseHandle(FH);
  end;
end;

function LaunchDetached(const AExe, AArgs, AWorkDir: string): Boolean;
var
  Si: TStartupInfoW;
  Pi: TProcessInformation;
  CmdLine, WorkPath: string;
  WExe, WCmd, WDir: TWideBuf;
  PDir: Pointer;
begin
  ZeroMem(@Si, SizeOf(TStartupInfoW));
  Si.Cb := SizeOf(TStartupInfoW);
  ZeroMem(@Pi, SizeOf(TProcessInformation));
  CmdLine := '"' + NormalizeBackslashes(AExe) + '"';
  if AArgs <> '' then CmdLine := CmdLine + ' ' + AArgs;
  WExe := Utf8ToWide(NormalizeBackslashes(AExe));
  WCmd := Utf8ToWide(CmdLine);
  WorkPath := NormalizeBackslashes(AWorkDir);
  if WorkPath <> '' then
  begin
    WDir := Utf8ToWide(WorkPath);
    PDir := WidePtr(WDir);
  end
  else
    PDir := nil;
  if CreateProcessW(WidePtr(WExe), WidePtr(WCmd), nil, nil, 0, 0,
    nil, PDir, @Si, @Pi) = 0 then
    Exit(False);
  CloseHandle(Pi.HThread);
  CloseHandle(Pi.HProcess);
  Result := True;
end;

function ListDirEntries(const ADir: string): TDirEntryList;
var
  Pat, Name: string;
  WPat: TWideBuf;
  Fd: TWin32FindDataW;
  HF: Pointer;
  Cap, Cnt: Int;
  Item: TDirEntry;
begin
  SetLength(Result, 0);
  if not DirExistsW(ADir) then Exit;
  Pat := PathJoin(ADir, '*');
  WPat := Utf8ToWide(Pat);
  HF := FindFirstFileW(WidePtr(WPat), @Fd);
  if Int64(HF) = -1 then Exit;

  Cap := 64;
  Cnt := 0;
  SetLength(Result, Cap);
  try
    repeat
      Name := WideToUtf8(@Fd.CFileName[0], -1);
      if (Name <> '.') and (Name <> '..') then
      begin
        if Cnt >= Cap then
        begin
          Cap := Cap * 2;
          SetLength(Result, Cap);
        end;
        Item.Name := Name;
        Item.FullPath := PathJoin(ADir, Name);
        Item.IsDir := (Fd.DwFileAttributes and FILE_ATTRIBUTE_DIRECTORY) <> 0;
        Result[Cnt] := Item;
        Inc(Cnt);
      end;
    until FindNextFileW(HF, @Fd) = 0;
    SetLength(Result, Cnt);
  finally
    FindClose(HF);
  end;
end;

procedure SplitLines(const AText: string; out ALines: TStringArray);
var
  I, Start, N, Cap, Cnt, LineEnd: Int;
begin
  SetLength(ALines, 0);
  N := Length(AText);
  if N = 0 then Exit;
  Cap := 32;
  Cnt := 0;
  SetLength(ALines, Cap);
  Start := 0;
  for I := 0 to N - 1 do
  begin
    if AText[I] = #10 then
    begin
      LineEnd := I;
      if (LineEnd > Start) and (AText[LineEnd - 1] = #13) then Dec(LineEnd);
      if Cnt >= Cap then begin Cap := Cap * 2; SetLength(ALines, Cap); end;
      ALines[Cnt] := Copy(AText, Start, LineEnd - Start);
      Inc(Cnt);
      Start := I + 1;
    end;
  end;
  if Start < N then
  begin
    LineEnd := N;
    if (LineEnd > Start) and (AText[LineEnd - 1] = #13) then Dec(LineEnd);
    if Cnt >= Cap then begin Cap := Cap * 2; SetLength(ALines, Cap); end;
    ALines[Cnt] := Copy(AText, Start, LineEnd - Start);
    Inc(Cnt);
  end;
  SetLength(ALines, Cnt);
end;

procedure SplitTab(const ALine: string; out AParts: TStringArray);
var
  I, Start, N, Cap, Cnt: Int;
begin
  SetLength(AParts, 0);
  N := Length(ALine);
  Cap := 8;
  Cnt := 0;
  SetLength(AParts, Cap);
  Start := 0;
  for I := 0 to N - 1 do
  begin
    if ALine[I] = #9 then
    begin
      if Cnt >= Cap then begin Cap := Cap * 2; SetLength(AParts, Cap); end;
      AParts[Cnt] := Copy(ALine, Start, I - Start);
      Inc(Cnt);
      Start := I + 1;
    end;
  end;
  if Cnt >= Cap then begin Cap := Cap * 2; SetLength(AParts, Cap); end;
  AParts[Cnt] := Copy(ALine, Start, N - Start);
  Inc(Cnt);
  SetLength(AParts, Cnt);
end;

function StrPosCI(const AHays, ANeedle: string): Int;
var
  UH, UN: string;
begin
  if ANeedle = '' then Exit(0);
  UH := UpperAsciiStr(AHays);
  UN := UpperAsciiStr(ANeedle);
  Result := Pos(UN, UH);
end;

function StrStartsWithCI(const S, APrefix: string): Boolean;
begin
  if Length(APrefix) > Length(S) then Exit(False);
  Result := UpperAsciiStr(Copy(S, 0, Length(APrefix))) = UpperAsciiStr(APrefix);
end;

{ TDuplexPipeProcess }

constructor TDuplexPipeProcess.Create;
begin
  inherited Create();
  FHProc := nil;
  FHStdinWrite := nil;
  FHStdoutRead := nil;
  FReadBuf := '';
  FRunning := False;
end;

destructor TDuplexPipeProcess.Destroy;
begin
  Stop();
  inherited Destroy();
end;

function TDuplexPipeProcess.Start(const AExe, AArgs, AWorkDir: string): Boolean;
var
  Sa: TSecurityAttributes;
  InR, InW, OutR, OutW: Pointer;
  Si: TStartupInfoW;
  Pi: TProcessInformation;
  CmdLine, WorkPath: string;
  WExe, WCmd, WDir: TWideBuf;
  PDir: Pointer;
begin
  Stop();
  ZeroMem(@Sa, SizeOf(TSecurityAttributes));
  Sa.NLength := SizeOf(TSecurityAttributes);
  Sa.BInheritHandle := 1;

  if CreatePipe(@InR, @InW, @Sa, 65536) = 0 then Exit(False);
  SetHandleInformation(InW, HANDLE_FLAG_INHERIT, 0);

  if CreatePipe(@OutR, @OutW, @Sa, 65536) = 0 then
  begin
    CloseHandle(InR);
    CloseHandle(InW);
    Exit(False);
  end;
  SetHandleInformation(OutR, HANDLE_FLAG_INHERIT, 0);

  ZeroMem(@Si, SizeOf(TStartupInfoW));
  Si.Cb := SizeOf(TStartupInfoW);
  Si.DwFlags := STARTF_USESTDHANDLES or STARTF_USESHOWWINDOW;
  Si.WShowWindow := SW_HIDE;
  Si.HStdInput := InR;
  Si.HStdOutput := OutW;
  Si.HStdError := nil;
  ZeroMem(@Pi, SizeOf(TProcessInformation));

  CmdLine := '"' + NormalizeBackslashes(AExe) + '"';
  if AArgs <> '' then CmdLine := CmdLine + ' ' + AArgs;
  WExe := Utf8ToWide(NormalizeBackslashes(AExe));
  WCmd := Utf8ToWide(CmdLine);
  WorkPath := NormalizeBackslashes(AWorkDir);
  if WorkPath <> '' then
  begin
    WDir := Utf8ToWide(WorkPath);
    PDir := WidePtr(WDir);
  end
  else
    PDir := nil;

  if CreateProcessW(WidePtr(WExe), WidePtr(WCmd), nil, nil, 1, CREATE_NO_WINDOW,
    nil, PDir, @Si, @Pi) = 0 then
  begin
    CloseHandle(InR); CloseHandle(InW);
    CloseHandle(OutR); CloseHandle(OutW);
    Exit(False);
  end;

  CloseHandle(InR);
  CloseHandle(OutW);
  CloseHandle(Pi.HThread);

  FHProc := Pi.HProcess;
  FHStdinWrite := InW;
  FHStdoutRead := OutR;
  FReadBuf := '';
  FRunning := True;
  Result := True;
end;

procedure TDuplexPipeProcess.Stop;
begin
  if FHStdinWrite <> nil then
  begin
    CloseHandle(FHStdinWrite);
    FHStdinWrite := nil;
  end;
  if FHStdoutRead <> nil then
  begin
    CloseHandle(FHStdoutRead);
    FHStdoutRead := nil;
  end;
  if FHProc <> nil then
  begin
    if WaitForSingleObject(FHProc, 150) = WAIT_TIMEOUT then
      TerminateProcess(FHProc, 1);
    CloseHandle(FHProc);
    FHProc := nil;
  end;
  FRunning := False;
  FReadBuf := '';
end;

function TDuplexPipeProcess.IsRunning(): Boolean;
begin
  if (not FRunning) or (FHProc = nil) then Exit(False);
  if WaitForSingleObject(FHProc, 0) = WAIT_OBJECT_0 then
  begin
    FRunning := False;
    Exit(False);
  end;
  Result := True;
end;

function TDuplexPipeProcess.WriteBytes(const AData: string): Boolean;
var
  Total, Written: UInt32;
begin
  if (FHStdinWrite = nil) or (Length(AData) = 0) then Exit(False);
  Total := UInt32(Length(AData));
  Written := 0;
  Result := (WriteFile(FHStdinWrite, PChar(AData), Total, @Written, nil) <> 0) and (Written = Total);
end;

function TDuplexPipeProcess.PollAvailable(out AAvailable: UInt32): Boolean;
begin
  AAvailable := 0;
  if FHStdoutRead = nil then Exit(False);
  Result := PeekNamedPipe(FHStdoutRead, nil, 0, nil, @AAvailable, nil) <> 0;
end;

function TDuplexPipeProcess.HasBufferedInput(): Boolean;
begin
  Result := (Length(FReadBuf) > 0);
end;

function TDuplexPipeProcess.ReadChunk(AMaxBytes: UInt32): string;
var
  Buf: array of UInt8;
  Got, Want: UInt32;
begin
  Result := '';
  if (FHStdoutRead = nil) or (AMaxBytes = 0) then Exit;
  Want := AMaxBytes;
  if Want > 65536 then Want := 65536;
  SetLength(Buf, Int(Want));
  Got := 0;
  if (ReadFile(FHStdoutRead, @Buf[0], Want, @Got, nil) <> 0) and (Got > 0) then
    Result := BytesToStr(@Buf[0], Int(Got));
end;

function TDuplexPipeProcess.ReadLine(ATimeoutMs: UInt32; out ALine: string): Boolean;
var
  Deadline: UInt64;
  P, Cut: Int;
  Avail: UInt32;
  Chunk: string;
begin
  ALine := '';
  Deadline := GetTickCount64() + UInt64(ATimeoutMs);
  while True do
  begin
    P := Pos(#10, FReadBuf);
    if P >= 0 then
    begin
      Cut := P;
      if (Cut > 0) and (FReadBuf[Cut - 1] = #13) then Dec(Cut);
      ALine := Copy(FReadBuf, 0, Cut);
      FReadBuf := Copy(FReadBuf, P + 1, Length(FReadBuf) - P - 1);
      Exit(True);
    end;
    if not PollAvailable(Avail) then Exit(False);
    if Avail > 0 then
    begin
      Chunk := ReadChunk(Avail);
      if Chunk <> '' then
      begin
        FReadBuf := FReadBuf + Chunk;
        Continue;
      end;
    end;
    if (not IsRunning()) then
    begin
      if PollAvailable(Avail) and (Avail > 0) then Continue;
      Exit(False);
    end;
    if GetTickCount64() >= Deadline then Exit(False);
    Sleep(8);
  end;
end;

function TDuplexPipeProcess.ReadExactBytes(ACount: Int; ATimeoutMs: UInt32; out AOut: string): Boolean;
var
  Deadline: UInt64;
  Avail, Want: UInt32;
  Chunk: string;
begin
  AOut := '';
  if ACount <= 0 then Exit(True);
  Deadline := GetTickCount64() + UInt64(ATimeoutMs);
  while Length(FReadBuf) < ACount do
  begin
    if not PollAvailable(Avail) then Exit(False);
    if Avail > 0 then
    begin
      Want := UInt32(ACount - Length(FReadBuf));
      if Avail < Want then Want := Avail;
      Chunk := ReadChunk(Want);
      if Chunk <> '' then
      begin
        FReadBuf := FReadBuf + Chunk;
        Continue;
      end;
    end;
    if not IsRunning() then
    begin
      if PollAvailable(Avail) and (Avail > 0) then Continue;
      Exit(False);
    end;
    if GetTickCount64() >= Deadline then Exit(False);
    Sleep(8);
  end;
  AOut := Copy(FReadBuf, 0, ACount);
  FReadBuf := Copy(FReadBuf, ACount, Length(FReadBuf) - ACount);
  Result := True;
end;

end.
