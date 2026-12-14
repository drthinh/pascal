{
  CoreUI Animation & Easing — Frame-Timer Tweening, Color Interpolation & Easing Curves
}
unit ui.animate;

interface

uses
  Math,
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
    ekEaseInOutCubic,
    ekEaseOutBack,
    ekEaseOutExpo,
    ekEaseOutBounce
  );

  TTweenStepEvent = procedure(AValue: Float32; ADone: Boolean) of object;
  TColorTweenStepEvent = procedure(AColor: TColor; ADone: Boolean) of object;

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

  TUiColorTween = class(TComponent)
  private
    FTween: TUiTween;
    FStartColor: TColor;
    FEndColor: TColor;
    FCurrentColor: TColor;
    FOnColorStep: TColorTweenStepEvent;
    procedure HandleStep(AValue: Float32; ADone: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Start(AStartClr, AEndClr: TColor; ADurationMs: Int32 = 220;
      AEasing: TEasingKind = ekEaseOutCubic);
    procedure Stop;
    property CurrentColor: TColor read FCurrentColor;
    property OnColorStep: TColorTweenStepEvent read FOnColorStep write FOnColorStep;
  end;

  TUiThemeTransition = class(TComponent)
  private
    FTween: TUiTween;
    FFromTheme: TUiTheme;
    FTargetTheme: TUiTheme;
    FOnComplete: TNotifyEvent;
    procedure HandleStep(AValue: Float32; ADone: Boolean);
    function GetIsRunning(): Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Start(const ATarget: TUiTheme; ADurationMs: Int32 = 220;
      AEasing: TEasingKind = ekEaseOutCubic);
    procedure StartPreset(AKind: TUiThemeKind; ADurationMs: Int32 = 220;
      AEasing: TEasingKind = ekEaseOutCubic);
    procedure Stop;
    property IsRunning: Boolean read GetIsRunning;
    property OnComplete: TNotifyEvent read FOnComplete write FOnComplete;
  end;

function UiEase(AKind: TEasingKind; AT: Float32): Float32;
function UiLerpF(A, B, AT: Float32): Float32;
function UiLerpI(A, B: Int32; AT: Float32): Int32;
function UiLerpColor(AC1, AC2: TColor; AT: Float32): TColor;
function UiLerpTheme(const AFrom, ATo: TUiTheme; AT: Float32): TUiTheme;
procedure UiAnimateTheme(const ATarget: TUiTheme; ADurationMs: Int32 = 220;
  AEasing: TEasingKind = ekEaseOutCubic);
procedure UiAnimateThemePreset(AKind: TUiThemeKind; ADurationMs: Int32 = 220;
  AEasing: TEasingKind = ekEaseOutCubic);
procedure ReleaseUiThemeAnimator();

implementation

function AnimGetTickCount64(): UInt64; cdecl;
  external 'kernel32' name 'GetTickCount64';

type
  TTweenSlot = class
  public
    TimerId: UInt64;
    [Weak] Tween: TUiTween;
  end;

var
  GTweens: array of TTweenSlot;

function UiEase(AKind: TEasingKind; AT: Float32): Float32;
var
  Inv, S, C1, C3, T2: Float32;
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
    ekEaseInOutCubic:
      if AT < 0.5 then
        Result := 4.0 * AT * AT * AT
      else
      begin
        Inv := -2.0 * AT + 2.0;
        Result := 1.0 - (Inv * Inv * Inv) * 0.5;
      end;
    ekEaseOutBack:
      begin
        C1 := 1.70158;
        C3 := C1 + 1.0;
        S := AT - 1.0;
        Result := 1.0 + C3 * S * S * S + C1 * S * S;
      end;
    ekEaseOutExpo:
      Result := 1.0 - Float32(Power(2.0, -10.0 * AT));
    ekEaseOutBounce:
      begin
        if AT < (1.0 / 2.75) then
          Result := 7.5625 * AT * AT
        else if AT < (2.0 / 2.75) then
        begin
          T2 := AT - (1.5 / 2.75);
          Result := 7.5625 * T2 * T2 + 0.75;
        end
        else if AT < (2.5 / 2.75) then
        begin
          T2 := AT - (2.25 / 2.75);
          Result := 7.5625 * T2 * T2 + 0.9375;
        end
        else
        begin
          T2 := AT - (2.625 / 2.75);
          Result := 7.5625 * T2 * T2 + 0.984375;
        end;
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
  Sl: TTweenSlot;
begin
  Sl := TTweenSlot.Create();
  Sl.TimerId := ATimerId;
  Sl.Tween := ATween;
  N := Length(GTweens);
  SetLength(GTweens, N + 1);
  GTweens[N] := Sl;
end;

procedure UnregisterTweenSlot(ATween: TUiTween);
var
  I, J, N: Int;
begin
  N := Length(GTweens);
  for I := N - 1 downto 0 do
    if (GTweens[I] = nil) or (GTweens[I].Tween = ATween) or (GTweens[I].Tween = nil) then
    begin
      for J := I to N - 2 do
        GTweens[J] := GTweens[J + 1];
      GTweens[N - 1] := nil;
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

{ TUiColorTween }

constructor TUiColorTween.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTween := TUiTween.Create(Self);
  FTween.StartVal := 0.0;
  FTween.EndVal := 1.0;
  FStartColor := clWhite;
  FEndColor := clWhite;
  FCurrentColor := clWhite;
end;

destructor TUiColorTween.Destroy;
begin
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
  FOnColorStep := nil;
  inherited Destroy();
end;

procedure TUiColorTween.HandleStep(AValue: Float32; ADone: Boolean);
var
  Ev: TColorTweenStepEvent;
begin
  FCurrentColor := UiBlendColor(FStartColor, FEndColor, AValue);
  Ev := FOnColorStep;
  if Assigned(Ev) then Ev(FCurrentColor, ADone);
end;

procedure TUiColorTween.Start(AStartClr, AEndClr: TColor; ADurationMs: Int32 = 220;
  AEasing: TEasingKind = ekEaseOutCubic);
begin
  FStartColor := AStartClr;
  FEndColor := AEndClr;
  FCurrentColor := AStartClr;
  FTween.DurationMs := ADurationMs;
  FTween.Easing := AEasing;
  FTween.OnStep := @Self.HandleStep;
  FTween.Start();
end;

procedure TUiColorTween.Stop;
begin
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
end;

function UiLerpTheme(const AFrom, ATo: TUiTheme; AT: Float32): TUiTheme;
var
  T: Float32;
begin
  if AT <= 0.0 then Exit(AFrom);
  if AT >= 1.0 then Exit(ATo);
  T := AT;
  if T >= 0.5 then
  begin
    Result.Kind := ATo.Kind;
    Result.Name := ATo.Name;
    Result.FontName := ATo.FontName;
    Result.FontSize := ATo.FontSize;
  end
  else
  begin
    Result.Kind := AFrom.Kind;
    Result.Name := AFrom.Name;
    Result.FontName := AFrom.FontName;
    Result.FontSize := AFrom.FontSize;
  end;
  Result.Background := UiBlendColor(AFrom.Background, ATo.Background, T);
  Result.Surface := UiBlendColor(AFrom.Surface, ATo.Surface, T);
  Result.SurfaceAlt := UiBlendColor(AFrom.SurfaceAlt, ATo.SurfaceAlt, T);
  Result.SurfaceHover := UiBlendColor(AFrom.SurfaceHover, ATo.SurfaceHover, T);
  Result.Border := UiBlendColor(AFrom.Border, ATo.Border, T);
  Result.TextPrimary := UiBlendColor(AFrom.TextPrimary, ATo.TextPrimary, T);
  Result.TextSecondary := UiBlendColor(AFrom.TextSecondary, ATo.TextSecondary, T);
  Result.TextOnAccent := UiBlendColor(AFrom.TextOnAccent, ATo.TextOnAccent, T);
  Result.Primary := UiBlendColor(AFrom.Primary, ATo.Primary, T);
  Result.PrimaryHover := UiBlendColor(AFrom.PrimaryHover, ATo.PrimaryHover, T);
  Result.PrimaryActive := UiBlendColor(AFrom.PrimaryActive, ATo.PrimaryActive, T);
  Result.Success := UiBlendColor(AFrom.Success, ATo.Success, T);
  Result.Warning := UiBlendColor(AFrom.Warning, ATo.Warning, T);
  Result.Danger := UiBlendColor(AFrom.Danger, ATo.Danger, T);
  Result.FocusRing := UiBlendColor(AFrom.FocusRing, ATo.FocusRing, T);
  Result.RibbonHeaderBg := UiBlendColor(AFrom.RibbonHeaderBg, ATo.RibbonHeaderBg, T);
  Result.RibbonBg := UiBlendColor(AFrom.RibbonBg, ATo.RibbonBg, T);
  Result.RibbonGroupBorder := UiBlendColor(AFrom.RibbonGroupBorder, ATo.RibbonGroupBorder, T);
  Result.StatusBarBg := UiBlendColor(AFrom.StatusBarBg, ATo.StatusBarBg, T);
  Result.StatusBarText := UiBlendColor(AFrom.StatusBarText, ATo.StatusBarText, T);
  Result.AccentSubtle := UiBlendColor(AFrom.AccentSubtle, ATo.AccentSubtle, T);
  Result.ShadowAlpha := UInt8(UiLerpI(Int32(AFrom.ShadowAlpha), Int32(ATo.ShadowAlpha), T));
  Result.Radius := UiLerpI(AFrom.Radius, ATo.Radius, T);
end;

{ TUiThemeTransition }

var
  GThemeTransition: TUiThemeTransition;

constructor TUiThemeTransition.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTween := TUiTween.Create(Self);
  FTween.StartVal := 0.0;
  FTween.EndVal := 1.0;
end;

destructor TUiThemeTransition.Destroy;
begin
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
  FOnComplete := nil;
  inherited Destroy();
end;

function TUiThemeTransition.GetIsRunning(): Boolean;
begin
  Result := (FTween <> nil) and FTween.IsRunning;
end;

procedure TUiThemeTransition.HandleStep(AValue: Float32; ADone: Boolean);
var
  Cur: TUiTheme;
  Ev: TNotifyEvent;
begin
  if ADone then
    Cur := FTargetTheme
  else
    Cur := UiLerpTheme(FFromTheme, FTargetTheme, AValue);
  UiThemeManager().SetTheme(Cur);
  if ADone then
  begin
    Ev := FOnComplete;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TUiThemeTransition.Start(const ATarget: TUiTheme; ADurationMs: Int32;
  AEasing: TEasingKind);
begin
  Stop();
  FFromTheme := UiCurrentTheme();
  FTargetTheme := ATarget;
  FTween.DurationMs := ADurationMs;
  FTween.Easing := AEasing;
  FTween.StartVal := 0.0;
  FTween.EndVal := 1.0;
  FTween.OnStep := @Self.HandleStep;
  FTween.Start();
end;

procedure TUiThemeTransition.StartPreset(AKind: TUiThemeKind; ADurationMs: Int32;
  AEasing: TEasingKind);
begin
  Start(GetThemePreset(AKind), ADurationMs, AEasing);
end;

procedure TUiThemeTransition.Stop;
begin
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
end;

procedure UiAnimateTheme(const ATarget: TUiTheme; ADurationMs: Int32;
  AEasing: TEasingKind);
begin
  if GThemeTransition = nil then
    GThemeTransition := TUiThemeTransition.Create(nil);
  GThemeTransition.Start(ATarget, ADurationMs, AEasing);
end;

procedure UiAnimateThemePreset(AKind: TUiThemeKind; ADurationMs: Int32;
  AEasing: TEasingKind);
begin
  UiAnimateTheme(GetThemePreset(AKind), ADurationMs, AEasing);
end;

procedure ReleaseUiThemeAnimator();
begin
  if GThemeTransition <> nil then
  begin
    GThemeTransition.Free();
    GThemeTransition := nil;
  end;
end;

end.
