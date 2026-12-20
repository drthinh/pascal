{
  Clean-Room Delphi 2010 Compatibility - SyncObjs
  Original implementation using Win32 kernel32 synchronization primitives on Windows x64.
}
unit SyncObjs;

interface

const
  INFINITE = $FFFFFFFF;

type
  TWaitResult = (wrSignaled, wrTimeout, wrAbandoned, wrError);

  TSynchroObject = class
  public
    procedure Acquire; virtual;
    procedure Release; virtual;
  end;

  TCriticalSection = class (TSynchroObject)
  private
    FCS: array[0..4] of UInt64; { Win64 CRITICAL_SECTION = 40 bytes }
  public
    constructor Create;
    destructor Destroy; override;
    procedure Enter;
    procedure Leave;
    procedure Acquire; override;
    procedure Release; override;
    function TryEnter(): Boolean;
  end;

  THandleObject = class (TSynchroObject)
  protected
    FHandle: Pointer;
    FLastError: UInt32;
  public
    destructor Destroy; override;
    function WaitFor(ATimeout: UInt32 = INFINITE): TWaitResult;
    property Handle: Pointer read FHandle;
    property LastError: UInt32 read FLastError;
  end;

  TEvent = class (THandleObject)
  public
    constructor Create(AManualReset: Boolean = False; AInitialState: Boolean = False;
      const AName: string = '');
    procedure SetEvent;
    procedure ResetEvent;
  end;

  TSemaphore = class (THandleObject)
  public
    constructor Create(AInitialCount: Int32 = 1; AMaxCount: Int32 = 1;
      const AName: string = '');
    procedure Acquire; override;
    procedure Release; override;
    function ReleaseCount(ACount: Int32): Int32;
  end;

  TCountdownEvent = class
  private
    FCount: Int32;
    FLock: TCriticalSection;
    FEvent: TEvent;
    function GetIsSet(): Boolean;
    function GetCurrentCount(): Int32;
  public
    constructor Create(AInitialCount: Int32 = 1);
    destructor Destroy; override;
    procedure AddCount(ACount: Int32 = 1);
    function Signal(ACount: Int32 = 1): Boolean;
    procedure Reset(ANewCount: Int32 = 1);
    function WaitFor(ATimeout: UInt32 = INFINITE): TWaitResult;
    property CurrentCount: Int32 read GetCurrentCount;
    property IsSet: Boolean read GetIsSet;
  end;

implementation

uses
  gui.win32;

const
  WAIT_OBJECT_0 = $00000000;
  WAIT_ABANDONED = $00000080;
  WAIT_TIMEOUT = $00000102;

procedure so_InitializeCriticalSection(ACs: Pointer); cdecl;
external 'kernel32' name 'InitializeCriticalSection';
procedure so_DeleteCriticalSection(ACs: Pointer); cdecl;
external 'kernel32' name 'DeleteCriticalSection';
procedure so_EnterCriticalSection(ACs: Pointer); cdecl;
external 'kernel32' name 'EnterCriticalSection';
procedure so_LeaveCriticalSection(ACs: Pointer); cdecl;
external 'kernel32' name 'LeaveCriticalSection';
function so_TryEnterCriticalSection(ACs: Pointer): Int32; cdecl;
external 'kernel32' name 'TryEnterCriticalSection';
function so_WaitForSingleObject(AHandle: Pointer; AMs: UInt32): UInt32; cdecl;
external 'kernel32' name 'WaitForSingleObject';
function so_CreateEventW(ASec: Pointer; AManual, AInitial: Int32; AName: Pointer): Pointer; cdecl;
external 'kernel32' name 'CreateEventW';
function so_SetEvent(AHandle: Pointer): Int32; cdecl;
external 'kernel32' name 'SetEvent';
function so_ResetEvent(AHandle: Pointer): Int32; cdecl;
external 'kernel32' name 'ResetEvent';
function so_CreateSemaphoreW(ASec: Pointer; AInit, AMax: Int32; AName: Pointer): Pointer; cdecl;
external 'kernel32' name 'CreateSemaphoreW';
function so_ReleaseSemaphore(AHandle: Pointer; ACount: Int32; APrev: Pointer): Int32; cdecl;
external 'kernel32' name 'ReleaseSemaphore';
function so_GetLastError(): UInt32; cdecl;
external 'kernel32' name 'GetLastError';

{ TSynchroObject }

procedure TSynchroObject.Acquire;
begin
end;

procedure TSynchroObject.Release;
begin
end;

{ TCriticalSection }

constructor TCriticalSection.Create;
begin
  inherited Create();
  so_InitializeCriticalSection(@FCS[0]);
end;

destructor TCriticalSection.Destroy;
begin
  so_DeleteCriticalSection(@FCS[0]);
  inherited Destroy();
end;

procedure TCriticalSection.Enter;
begin
  so_EnterCriticalSection(@FCS[0]);
end;

procedure TCriticalSection.Leave;
begin
  so_LeaveCriticalSection(@FCS[0]);
end;

procedure TCriticalSection.Acquire;
begin
  Enter();
end;

procedure TCriticalSection.Release;
begin
  Leave();
end;

function TCriticalSection.TryEnter(): Boolean;
begin
  Result := (so_TryEnterCriticalSection(@FCS[0]) <> 0);
end;

{ THandleObject }

destructor THandleObject.Destroy;
begin
  if FHandle <> nil then
  begin
    CloseHandle(FHandle);
    FHandle := nil;
  end;
  inherited Destroy();
end;

function THandleObject.WaitFor(ATimeout: UInt32 = INFINITE): TWaitResult;
var
  R: UInt32;
begin
  if FHandle = nil then Exit(wrError);
  R := so_WaitForSingleObject(FHandle, ATimeout);
  case R of
    WAIT_OBJECT_0: Result := wrSignaled;
    WAIT_TIMEOUT: Result := wrTimeout;
    WAIT_ABANDONED: Result := wrAbandoned;
  else
    begin
      FLastError := so_GetLastError();
      Result := wrError;
    end;
  end;
end;

{ TEvent }

constructor TEvent.Create(AManualReset: Boolean = False; AInitialState: Boolean = False;
  const AName: string = '');
var
  M, S: Int32;
  WName: TWideBuf;
  NamePtr: Pointer;
begin
  inherited Create();
  if AManualReset then M := 1 else M := 0;
  if AInitialState then S := 1 else S := 0;
  if AName = '' then
    NamePtr := nil
  else
  begin
    WName := Utf8ToWide(AName);
    NamePtr := WidePtr(WName);
  end;
  FHandle := so_CreateEventW(nil, M, S, NamePtr);
  if FHandle = nil then
    FLastError := so_GetLastError();
end;

procedure TEvent.SetEvent;
begin
  if FHandle <> nil then
    so_SetEvent(FHandle);
end;

procedure TEvent.ResetEvent;
begin
  if FHandle <> nil then
    so_ResetEvent(FHandle);
end;

{ TSemaphore }

constructor TSemaphore.Create(AInitialCount: Int32 = 1; AMaxCount: Int32 = 1;
  const AName: string = '');
var
  WName: TWideBuf;
  NamePtr: Pointer;
begin
  inherited Create();
  if AName = '' then
    NamePtr := nil
  else
  begin
    WName := Utf8ToWide(AName);
    NamePtr := WidePtr(WName);
  end;
  FHandle := so_CreateSemaphoreW(nil, AInitialCount, AMaxCount, NamePtr);
  if FHandle = nil then
    FLastError := so_GetLastError();
end;

procedure TSemaphore.Acquire;
begin
  WaitFor(INFINITE);
end;

procedure TSemaphore.Release;
begin
  ReleaseCount(1);
end;

function TSemaphore.ReleaseCount(ACount: Int32): Int32;
var
  Prev: Int32;
begin
  Prev := 0;
  if FHandle <> nil then
    so_ReleaseSemaphore(FHandle, ACount, @Prev);
  Result := Prev;
end;

{ TCountdownEvent }

constructor TCountdownEvent.Create(AInitialCount: Int32 = 1);
begin
  inherited Create();
  FCount := AInitialCount;
  if FCount < 0 then FCount := 0;
  FLock := TCriticalSection.Create();
  FEvent := TEvent.Create(True, FCount = 0);
end;

destructor TCountdownEvent.Destroy;
begin
  FEvent.Free();
  FLock.Free();
  inherited Destroy();
end;

function TCountdownEvent.GetCurrentCount(): Int32;
begin
  FLock.Enter();
  try
    Result := FCount;
  finally
    FLock.Leave();
  end;
end;

function TCountdownEvent.GetIsSet(): Boolean;
begin
  Result := (GetCurrentCount() = 0);
end;

procedure TCountdownEvent.AddCount(ACount: Int32 = 1);
begin
  if ACount <= 0 then Exit;
  FLock.Enter();
  try
    FCount := FCount + ACount;
    if FCount > 0 then
      FEvent.ResetEvent();
  finally
    FLock.Leave();
  end;
end;

function TCountdownEvent.Signal(ACount: Int32 = 1): Boolean;
begin
  Result := False;
  if ACount <= 0 then Exit(IsSet);
  FLock.Enter();
  try
    if FCount <= 0 then Exit(True);
    FCount := FCount - ACount;
    if FCount <= 0 then
    begin
      FCount := 0;
      FEvent.SetEvent();
      Result := True;
    end;
  finally
    FLock.Leave();
  end;
end;

procedure TCountdownEvent.Reset(ANewCount: Int32 = 1);
begin
  if ANewCount < 0 then ANewCount := 0;
  FLock.Enter();
  try
    FCount := ANewCount;
    if FCount = 0 then FEvent.SetEvent()
    else FEvent.ResetEvent();
  finally
    FLock.Leave();
  end;
end;

function TCountdownEvent.WaitFor(ATimeout: UInt32 = INFINITE): TWaitResult;
begin
  Result := FEvent.WaitFor(ATimeout);
end;

end.
