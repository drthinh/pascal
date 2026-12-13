{
  CoreUI Animation & Easing — Frame-Timer Tweening with Multiple Easing Curves
}
unit ui.animate;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  ui.theme;

type
  TEasingKind = (
    ekLinear,
    ekEaseInQuad,
    ekEaseOutQuad,
    ekEaseInOutQuad,
    ekEaseOutCubic,
    ekEaseOutBack
  );

  TTweenStepEvent = procedure(AValue: Float32; ADone: Boolean) of object;

  TUiTween = class(TComponent)
  private
    FStartVal: Float32;
    FEndVal: Float32;
    FCurrentValue: Float32;
    FDurationMs: Int32;
    FIntervalMs: Int32;
    FEasing: TEasingKind;
    FRunning: Boolean;
    FStartTick: UInt64;
    FTimerId: UInt64;
    FOnStep: TTweenStepEvent;
    FOnComplete: TNotifyEvent;
    procedure FireTick;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Start;
    procedure Stop;
    property StartVal: Float32 read FStartVal write FStartVal;
    property EndVal: Float32 read FEndVal write FEndVal;
    property CurrentValue: Float32 read FCurrentValue;
    property DurationMs: Int32 read FDurationMs write FDurationMs;
    property IntervalMs: Int32 read FIntervalMs write FIntervalMs;
    property Easing: TEasingKind read FEasing write FEasing;
    property IsRunning: Boolean read FRunning;
    property OnStep: TTweenStepEvent read FOnStep write FOnStep;
    property OnComplete: TNotifyEvent read FOnComplete write FOnComplete;
  end;

function UiEase(AKind: TEasingKind; AT: Float32): Float32;
function UiLerpF(A, B, AT: Float32): Float32;
function UiLerpI(A, B: Int32; AT: Float32): Int32;
function UiLerpColor(AC1, AC2: TColor; AT: Float32): TColor;

implementation

function AnimGetTickCount64(): UInt64; cdecl;
  external 'kernel32' name 'GetTickCount64';

type
  TTweenSlot = record
    TimerId: UInt64;
    [Weak] Tween: TUiTween;
  end;

var
  GTweens: array of TTweenSlot;

function UiEase(AKind: TEasingKind; AT: Float32): Float32;
var
  Inv, S, C1, C3: Float32;
begin
  if AT <= 0.0 then Exit(0.0);
  if AT >= 1.0 then Exit(1.0);
  case AKind of
    ekEaseInQuad:
      Result := AT * AT;
    ekEaseOutQuad:
      Result := 1.0 - (1.0 - AT) * (1.0 - AT);
    ekEaseInOutQuad:
      if AT < 0.5 then
        Result := 2.0 * AT * AT
      else
      begin
        Inv := -2.0 * AT + 2.0;
        Result := 1.0 - (Inv * Inv) * 0.5;
      end;
    ekEaseOutCubic:
      begin
        Inv := 1.0 - AT;
        Result := 1.0 - Inv * Inv * Inv;
      end;
    ekEaseOutBack:
      begin
        C1 := 1.70158;
        C3 := C1 + 1.0;
        S := AT - 1.0;
        Result := 1.0 + C3 * S * S * S + C1 * S * S;
      end;
  else
    Result := AT;
  end;
end;

function UiLerpF(A, B, AT: Float32): Float32;
begin
  Result := A + (B - A) * AT;
end;

function UiLerpI(A, B: Int32; AT: Float32): Int32;
begin
  Result := A + Trunc(Float32(B - A) * AT);
end;

function UiLerpColor(AC1, AC2: TColor; AT: Float32): TColor;
begin
  Result := UiBlendColor(AC1, AC2, AT);
end;

procedure TweenTimerProc(AHwnd: Pointer; AMsg: UInt32;
  AIdEvent: UInt64; ADwTime: UInt32); cdecl;
var
  I: Int;
  Tw: TUiTween;
begin
  for I := 0 to Length(GTweens) - 1 do
    if GTweens[I].TimerId = AIdEvent then
    begin
      Tw := GTweens[I].Tween;
      if Tw <> nil then Tw.FireTick();
      Exit;
    end;
end;

procedure RegisterTweenSlot(ATimerId: UInt64; ATween: TUiTween);
var
  N: Int;
begin
  N := Length(GTweens);
  SetLength(GTweens, N + 1);
  GTweens[N].TimerId := ATimerId;
  GTweens[N].Tween := ATween;
end;

procedure UnregisterTweenSlot(ATween: TUiTween);
var
  I, J, N: Int;
begin
  N := Length(GTweens);
  for I := N - 1 downto 0 do
    if (GTweens[I].Tween = ATween) or (GTweens[I].Tween = nil) then
    begin
      for J := I to N - 2 do
        GTweens[J] := GTweens[J + 1];
      GTweens[N - 1].Tween := nil;
      GTweens[N - 1].TimerId := 0;
      Dec(N);
    end;
  SetLength(GTweens, N);
end;

{ TUiTween }

constructor TUiTween.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStartVal := 0.0;
  FEndVal := 1.0;
  FCurrentValue := 0.0;
  FDurationMs := 250;
  FIntervalMs := 16;
  FEasing := ekEaseOutCubic;
  FRunning := False;
  FStartTick := 0;
  FTimerId := 0;
end;

destructor TUiTween.Destroy;
begin
  Stop();
  FOnStep := nil;
  FOnComplete := nil;
  inherited Destroy();
end;

procedure TUiTween.Start;
begin
  Stop();
  if FDurationMs <= 0 then
  begin
    FCurrentValue := FEndVal;
    FRunning := False;
    if Assigned(FOnStep) then FOnStep(FCurrentValue, True);
    if Assigned(FOnComplete) then FOnComplete(Self);
    Exit;
  end;
  FCurrentValue := FStartVal;
  FStartTick := AnimGetTickCount64();
  FRunning := True;
  if FIntervalMs < 1 then FIntervalMs := 16;
  FTimerId := SetTimer(nil, 0, UInt32(FIntervalMs), Pointer(@TweenTimerProc));
  if FTimerId <> 0 then
    RegisterTweenSlot(FTimerId, Self);
  if Assigned(FOnStep) then
    FOnStep(FCurrentValue, False);
end;

procedure TUiTween.Stop;
begin
  FRunning := False;
  if FTimerId <> 0 then
  begin
    KillTimer(nil, FTimerId);
    FTimerId := 0;
  end;
  UnregisterTweenSlot(Self);
end;

procedure TUiTween.FireTick;
var
  Elapsed: UInt64;
  RawT, EasedT: Float32;
  Done: Boolean;
  StepEv: TTweenStepEvent;
  DoneEv: TNotifyEvent;
begin
  if not FRunning then Exit;
  Elapsed := AnimGetTickCount64() - FStartTick;
  if Int32(Elapsed) >= FDurationMs then
  begin
    RawT := 1.0;
    Done := True;
  end
  else
  begin
    RawT := Float32(Elapsed) / Float32(FDurationMs);
    Done := False;
  end;
  EasedT := UiEase(FEasing, RawT);
  FCurrentValue := UiLerpF(FStartVal, FEndVal, EasedT);
  if Done then
    Stop();
  StepEv := FOnStep;
  if Assigned(StepEv) then
    StepEv(FCurrentValue, Done);
  if Done then
  begin
    DoneEv := FOnComplete;
    if Assigned(DoneEv) then
      DoneEv(Self);
  end;
end;

end.
