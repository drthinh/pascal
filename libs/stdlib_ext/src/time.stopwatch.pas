{
  Time.Stopwatch - High-resolution monotonic timer backed by Win32 QueryPerformanceCounter.
}
unit Time.Stopwatch;

interface

type
  TStopwatch = class
  private
    FFreq: Int64;
    FStartTick: Int64;
    FAccumTicks: Int64;
    FRunning: Boolean;
    function RawTicks(): Int64;
    function QueryTick(): Int64;
  public
    constructor Create(AAutoStart: Boolean = False);
    static function StartNew(): TStopwatch;
    procedure Start;
    procedure Stop;
    procedure Reset;
    procedure Restart;
    function ElapsedNs(): Int64;
    function ElapsedUs(): Float64;
    function ElapsedMs(): Float64;
    function ElapsedSec(): Float64;

    property Running: Boolean read FRunning;
  end;

implementation

type
  PInt64Ptr = ^Int64;

function sw_QueryPerformanceFrequency(AFreq: PInt64Ptr): Int32;
  external 'kernel32' name 'QueryPerformanceFrequency';
function sw_QueryPerformanceCounter(ACnt: PInt64Ptr): Int32;
  external 'kernel32' name 'QueryPerformanceCounter';

constructor TStopwatch.Create(AAutoStart: Boolean = False);
var
  F: Int64;
begin
  inherited Create();
  F := 10000000;
  sw_QueryPerformanceFrequency(@F);
  if F <= 0 then F := 10000000;
  FFreq := F;
  FAccumTicks := 0;
  FStartTick := 0;
  FRunning := False;
  if AAutoStart then Start();
end;

static function TStopwatch.StartNew(): TStopwatch;
begin
  Result := TStopwatch.Create(True);
end;

function TStopwatch.QueryTick(): Int64;
var
  V: Int64;
begin
  V := 0;
  sw_QueryPerformanceCounter(@V);
  Result := V;
end;

procedure TStopwatch.Start;
begin
  if not FRunning then
  begin
    FStartTick := QueryTick();
    FRunning := True;
  end;
end;

procedure TStopwatch.Stop;
var
  NowTick: Int64;
begin
  if FRunning then
  begin
    NowTick := QueryTick();
    if NowTick > FStartTick then
      FAccumTicks := FAccumTicks + (NowTick - FStartTick);
    FRunning := False;
  end;
end;

procedure TStopwatch.Reset;
begin
  FAccumTicks := 0;
  FStartTick := 0;
  FRunning := False;
end;

procedure TStopwatch.Restart;
begin
  FAccumTicks := 0;
  FStartTick := QueryTick();
  FRunning := True;
end;

function TStopwatch.RawTicks(): Int64;
var
  NowTick: Int64;
begin
  Result := FAccumTicks;
  if FRunning then
  begin
    NowTick := QueryTick();
    if NowTick > FStartTick then
      Result := Result + (NowTick - FStartTick);
  end;
end;

function TStopwatch.ElapsedNs(): Int64;
var
  T: Int64;
begin
  T := RawTicks();
  Result := (T * 1000000000) div FFreq;
end;

function TStopwatch.ElapsedUs(): Float64;
begin
  Result := (Float64(RawTicks()) * 1000000.0) / Float64(FFreq);
end;

function TStopwatch.ElapsedMs(): Float64;
begin
  Result := (Float64(RawTicks()) * 1000.0) / Float64(FFreq);
end;

function TStopwatch.ElapsedSec(): Float64;
begin
  Result := Float64(RawTicks()) / Float64(FFreq);
end;

end.
