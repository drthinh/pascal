{
  FlatUI Navigation & Notifications — Office 2019 Direct2D Navigation Components
  Components: TFlatNavBar, TFlatTabBar, TFlatBreadcrumb, TFlatStepper, TFlatToast
}
unit flat.nav;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme,
  ui.animate,
  flat.base,
  flat.controls;

type
  TFlatNavSelectEvent = flat.base.TFlatNavSelectEvent;

  TFlatNavBar = class(TD2DPaintBox)
  private
    FHeaderTitle: string;
    FItems: array of string;
    FIcons: array of TFlatIcon;
    FSelectedIndex: Int32;
    FHoverIndex: Int32;
    FItemHeight: Int32;
    FScrollY: Int32;
    FOnSelect: TFlatNavSelectEvent;
    procedure SetHeaderTitle(const AValue: string);
    procedure SetSelectedIndex(AValue: Int32);
    procedure SetItemHeight(AValue: Int32);
    procedure ClampScroll;
    function HitItemIndex(AY: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseWheel(ADelta: Int32; AX, AY: Int32); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function CanHandleMouseWheel(): Boolean; override;
    function AddItem(const ATitle: string; AIcon: TFlatIcon = fiNone): Int32;
    procedure Clear;
    function ItemCount(): Int32;
    function GetItem(AIndex: Int32): string;
    property HeaderTitle: string read FHeaderTitle write SetHeaderTitle;
    property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    property ItemHeight: Int32 read FItemHeight write SetItemHeight;
    property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;

  TFlatTabBar = class(TD2DPaintBox)
  private
    FTabs: array of string;
    FSelectedIndex: Int32;
    FHoverIndex: Int32;
    FTabWidth: Int32;
    FIndicatorX: Float32;
    FTween: TUiTween;
    FOnSelect: TFlatNavSelectEvent;
    procedure SetSelectedIndex(AValue: Int32);
    procedure SetTabWidth(AValue: Int32);
    function EffectiveTabWidth(): Float32;
    function HitTabIndex(AX: Int32): Int32;
    procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddTab(const ATitle: string): Int32;
    procedure Clear;
    function TabCount(): Int32;
    property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    property TabWidth: Int32 read FTabWidth write SetTabWidth;
    property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;

  TFlatBreadcrumb = class(TD2DPaintBox)
  private
    FItems: array of string;
    FItemLefts: array of Float32;
    FItemRights: array of Float32;
    FHoverIndex: Int32;
    FOnItemClick: TFlatNavSelectEvent;
    function HitSegment(AX: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Clear;
    function AddItem(const ATitle: string): Int32;
    procedure SetPathItems(const AItems: array of string);
    property OnItemClick: TFlatNavSelectEvent read FOnItemClick write FOnItemClick;
  end;

  TFlatStepper = class(TD2DPaintBox)
  private
    FSteps: array of string;
    FActiveStep: Int32;
    procedure SetActiveStep(AValue: Int32);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Clear;
    function AddStep(const ATitle: string): Int32;
    function StepCount(): Int32;
    property ActiveStep: Int32 read FActiveStep write SetActiveStep;
  end;

  TFlatToast = class(TD2DPaintBox)
  private
    FMessage: string;
    FVariant: TFlatVariant;
    FTimerId: UInt64;
    procedure StopAutoHideTimer;
    procedure SetVariant(AValue: TFlatVariant);
  protected
    procedure DoPaint; override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ShowToast(const AMsg: string; AVariant: TFlatVariant = fvPrimary;
      ADurationMs: Int32 = 3000);
    procedure HideToast;
    property MessageText: string read FMessage;
    property Variant: TFlatVariant read FVariant write SetVariant;
  end;

implementation

type
  TToastSlot = class
  public
    TimerId: UInt64;
    [Weak] Toast: TFlatToast;
  end;

var
  GToasts: array of TToastSlot;

procedure ToastTimerProc(AHwnd: Pointer; AMsg: UInt32;
  AIdEvent: UInt64; ADwTime: UInt32); cdecl;
var
  I: Int;
  T: TFlatToast;
begin
  for I := 0 to Length(GToasts) - 1 do
    if GToasts[I].TimerId = AIdEvent then
    begin
      T := GToasts[I].Toast;
      if T <> nil then T.HideToast();
      Exit;
    end;
end;

procedure RegisterToastSlot(ATimerId: UInt64; AToast: TFlatToast);
var
  N: Int;
  Sl: TToastSlot;
begin
  Sl := TToastSlot.Create();
  Sl.TimerId := ATimerId;
  Sl.Toast := AToast;
  N := Length(GToasts);
  SetLength(GToasts, N + 1);
  GToasts[N] := Sl;
end;

procedure UnregisterToastSlot(AToast: TFlatToast);
var
  I, J, N: Int;
begin
  N := Length(GToasts);
  for I := N - 1 downto 0 do
    if (GToasts[I] = nil) or (GToasts[I].Toast = AToast) or (GToasts[I].Toast = nil) then
    begin
      for J := I to N - 2 do
        GToasts[J] := GToasts[J + 1];
      GToasts[N - 1] := nil;
      Dec(N);
    end;
  SetLength(GToasts, N);
end;

{ TFlatNavBar }

constructor TFlatNavBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 204;
  Height := 420;
  Cursor := crHandPoint;
  FHeaderTitle := 'Navigation';
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FItemHeight := 38;
  SetLength(FItems, 0);
  SetLength(FIcons, 0);
  UiSubscribeControl(Self);
end;

destructor TFlatNavBar.Destroy;
begin
  FOnSelect := nil;
  UiUnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatNavBar.SetHeaderTitle(const AValue: string); begin FHeaderTitle := AValue; Invalidate(); end;
procedure TFlatNavBar.SetItemHeight(AValue: Int32); begin if AValue < 26 then AValue := 26; FItemHeight := AValue; Invalidate(); end;

procedure TFlatNavBar.SetSelectedIndex(AValue: Int32);
var
  Ev: TFlatNavSelectEvent;
begin
  if Length(FItems) = 0 then begin FSelectedIndex := -1; Exit; end;
  if AValue < 0 then AValue := 0;
  if AValue >= Int32(Length(FItems)) then AValue := Int32(Length(FItems)) - 1;
  if FSelectedIndex <> AValue then
  begin
    FSelectedIndex := AValue;
    Invalidate();
    Ev := FOnSelect;
    if Assigned(Ev) then Ev(Self, FSelectedIndex, FItems[FSelectedIndex]);
  end;
end;

function TFlatNavBar.AddItem(const ATitle: string; AIcon: TFlatIcon = fiNone): Int32;
var
  N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  SetLength(FIcons, N + 1);
  FItems[N] := ATitle;
  FIcons[N] := AIcon;
  if FSelectedIndex < 0 then FSelectedIndex := 0;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatNavBar.Clear;
begin
  SetLength(FItems, 0);
  SetLength(FIcons, 0);
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FScrollY := 0;
  Invalidate();
end;

procedure TFlatNavBar.ClampScroll;
var
  TopStart, ViewH, ContentH, MaxS: Int32;
begin
  if FHeaderTitle <> '' then TopStart := 46 else TopStart := 10;
  ViewH := ClientHeight - TopStart - 6;
  if ViewH < 10 then ViewH := 10;
  ContentH := Int32(Length(FItems)) * FItemHeight;
  MaxS := ContentH - ViewH;
  if MaxS < 0 then MaxS := 0;
  if FScrollY < 0 then FScrollY := 0;
  if FScrollY > MaxS then FScrollY := MaxS;
end;

procedure TFlatNavBar.DoResize;
begin
  ClampScroll();
  inherited DoResize();
end;

function TFlatNavBar.CanHandleMouseWheel(): Boolean;
begin
  Result := True;
end;

procedure TFlatNavBar.DoMouseWheel(ADelta: Int32; AX, AY: Int32);
var
  Step: Int32;
begin
  inherited DoMouseWheel(ADelta, AX, AY);
  Step := (ADelta * FItemHeight) div 120;
  if (Step = 0) and (ADelta <> 0) then
  begin
    if ADelta > 0 then Step := 12 else Step := -12;
  end;
  FScrollY := FScrollY - Step;
  ClampScroll();
  Invalidate();
end;

function TFlatNavBar.ItemCount(): Int32; begin Result := Int32(Length(FItems)); end;
function TFlatNavBar.GetItem(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit('');
  Result := FItems[AIndex];
end;

function TFlatNavBar.HitItemIndex(AY: Int32): Int32;
var
  TopStart, Idx: Int32;
begin
  if FHeaderTitle <> '' then TopStart := 46 else TopStart := 10;
  if AY < TopStart then Exit(-1);
  Idx := (AY - TopStart + FScrollY) div FItemHeight;
  if (Idx < 0) or (Idx >= Int32(Length(FItems))) then Exit(-1);
  Result := Idx;
end;

procedure TFlatNavBar.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitItemIndex(AY);
  if H <> FHoverIndex then begin FHoverIndex := H; Invalidate(); end;
end;

procedure TFlatNavBar.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatNavBar.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    35: if Length(FItems) > 0 then SelectedIndex := Int32(Length(FItems)) - 1;
    36: if Length(FItems) > 0 then SelectedIndex := 0;
    38: if FSelectedIndex > 0 then SelectedIndex := FSelectedIndex - 1;
    40: if FSelectedIndex + 1 < Int32(Length(FItems)) then SelectedIndex := FSelectedIndex + 1;
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatNavBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Idx: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    Idx := HitItemIndex(AY);
    if Idx >= 0 then SelectedIndex := Idx;
  end;
end;

procedure TFlatNavBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverIndex <> -1 then
  begin
    FHoverIndex := -1;
    Invalidate();
  end;
end;

procedure TFlatNavBar.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, TopStart, Y, TextX: Float32;
  I: Int;
  Fg: TColor;
  ViewH, ContentH: Int32;
  TrackH, ThumbH, ThumbY: Float32;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(Th.Surface, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 40.0 then H := Float32(PH);
    D.DrawLine(W - 0.5, 0.0, W - 0.5, H, UiColorToD2D(Th.Border, 255), 1.0);

    TopStart := 10.0;
    if FHeaderTitle <> '' then
    begin
      D.DrawText(FHeaderTitle, 16.0, 12.0, W - 12.0, 38.0, UiColorToD2D(Th.TextPrimary, 255),
        Th.FontName, 11.5, True, False, dtaLeft, dvaMiddle, False);
      TopStart := 46.0;
    end;

    D.PushClip(0.0, TopStart, W - 1.0, H - 2.0);
    for I := 0 to Length(FItems) - 1 do
    begin
      Y := TopStart + Float32(I * FItemHeight - FScrollY);
      if (Y + Float32(FItemHeight) < TopStart) or (Y > H) then Continue;
      if Int32(I) = FSelectedIndex then
      begin
        D.FillRoundRect(8.0, Y + 2.0, W - 10.0, Y + Float32(FItemHeight) - 2.0, 6.0, 6.0,
          UiColorToD2D(Th.AccentSubtle, 255));
        D.FillRoundRect(8.0, Y + 9.0, 11.5, Y + Float32(FItemHeight) - 9.0, 1.8, 1.8,
          UiColorToD2D(Th.Primary, 255));
        Fg := Th.Primary;
      end
      else if Int32(I) = FHoverIndex then
      begin
        D.FillRoundRect(8.0, Y + 2.0, W - 10.0, Y + Float32(FItemHeight) - 2.0, 6.0, 6.0,
          UiColorToD2D(Th.SurfaceHover, 255));
        Fg := Th.TextPrimary;
      end
      else
        Fg := Th.TextSecondary;

      if FIcons[I] <> fiNone then
      begin
        DrawFlatIcon(D, FIcons[I], 18.0, Y + (Float32(FItemHeight) - 16.0) * 0.5, 16.0, UiColorToD2D(Fg, 255));
        TextX := 42.0;
      end
      else
        TextX := 20.0;

      D.DrawText(FItems[I], TextX, Y, W - 12.0, Y + Float32(FItemHeight),
        UiColorToD2D(Fg, 255), Th.FontName, Float32(Th.FontSize), (Int32(I) = FSelectedIndex), False, dtaLeft, dvaMiddle, False);
    end;

    ViewH := Trunc(H - TopStart - 4.0);
    ContentH := Int32(Length(FItems)) * FItemHeight;
    if (ViewH > 20) and (ContentH > ViewH) then
    begin
      TrackH := Float32(ViewH);
      ThumbH := (TrackH / Float32(ContentH)) * TrackH;
      if ThumbH < 20.0 then ThumbH := 20.0;
      ThumbY := TopStart + (Float32(FScrollY) / Float32(ContentH - ViewH)) * (TrackH - ThumbH);
      D.FillRoundRect(W - 6.0, ThumbY, W - 2.0, ThumbY + ThumbH, 2.0, 2.0, UiColorToD2D(Th.Border, 210));
    end;
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

{ TFlatTabBar }

constructor TFlatTabBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 380;
  Height := 36;
  Cursor := crHandPoint;
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FTabWidth := 124;
  FIndicatorX := 6.0;
  FTween := TUiTween.Create(Self);
  FTween.DurationMs := 150;
  FTween.Easing := ekEaseOutCubic;
  FTween.OnStep := @Self.HandleTweenStep;
  SetLength(FTabs, 0);
  UiSubscribeControl(Self);
end;

destructor TFlatTabBar.Destroy;
begin
  FOnSelect := nil;
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
  UiUnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatTabBar.HandleTweenStep(AValue: Float32; ADone: Boolean);
begin
  FIndicatorX := AValue;
  Invalidate();
end;

function TFlatTabBar.EffectiveTabWidth(): Float32;
var
  N: Int32;
  AvailW, EffW: Float32;
begin
  EffW := Float32(FTabWidth);
  N := Int32(Length(FTabs));
  if (N > 0) and (ClientWidth > 20) then
  begin
    AvailW := Float32(ClientWidth - 12);
    if Float32(N) * EffW > AvailW then
    begin
      EffW := AvailW / Float32(N);
      if EffW < 48.0 then EffW := 48.0;
    end;
  end;
  Result := EffW;
end;

procedure TFlatTabBar.DoResize;
begin
  if (FSelectedIndex >= 0) and (Length(FTabs) > 0) then
    FIndicatorX := 6.0 + Float32(FSelectedIndex) * EffectiveTabWidth();
  inherited DoResize();
end;

procedure TFlatTabBar.SetSelectedIndex(AValue: Int32);
var
  Ev: TFlatNavSelectEvent;
  TargetX: Float32;
begin
  if Length(FTabs) = 0 then begin FSelectedIndex := -1; Exit; end;
  if AValue < 0 then AValue := 0;
  if AValue >= Int32(Length(FTabs)) then AValue := Int32(Length(FTabs)) - 1;
  if FSelectedIndex <> AValue then
  begin
    FSelectedIndex := AValue;
    TargetX := 6.0 + Float32(FSelectedIndex) * EffectiveTabWidth();
    if Handle <> nil then
    begin
      FTween.Stop();
      FTween.StartVal := FIndicatorX;
      FTween.EndVal := TargetX;
      FTween.Start();
    end
    else
    begin
      FIndicatorX := TargetX;
      Invalidate();
    end;
    Ev := FOnSelect;
    if Assigned(Ev) then Ev(Self, FSelectedIndex, FTabs[FSelectedIndex]);
  end;
end;

procedure TFlatTabBar.SetTabWidth(AValue: Int32); begin if AValue < 56 then AValue := 56; if FTabWidth <> AValue then begin FTabWidth := AValue; Invalidate(); end; end;

function TFlatTabBar.AddTab(const ATitle: string): Int32;
var N: Int;
begin
  N := Length(FTabs);
  SetLength(FTabs, N + 1);
  FTabs[N] := ATitle;
  if FSelectedIndex < 0 then FSelectedIndex := 0;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatTabBar.Clear; begin SetLength(FTabs, 0); FSelectedIndex := -1; FHoverIndex := -1; Invalidate(); end;
function TFlatTabBar.TabCount(): Int32; begin Result := Int32(Length(FTabs)); end;

function TFlatTabBar.HitTabIndex(AX: Int32): Int32;
var
  Idx: Int32;
  EffW: Float32;
begin
  EffW := EffectiveTabWidth();
  if (AX < 6) or (EffW <= 0.0) then Exit(-1);
  Idx := Trunc(Float32(AX - 6) / EffW);
  if (Idx < 0) or (Idx >= Int32(Length(FTabs))) then Exit(-1);
  Result := Idx;
end;

procedure TFlatTabBar.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitTabIndex(AX);
  if H <> FHoverIndex then begin FHoverIndex := H; Invalidate(); end;
end;

procedure TFlatTabBar.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatTabBar.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    37: if FSelectedIndex > 0 then SelectedIndex := FSelectedIndex - 1;
    39: if FSelectedIndex + 1 < Int32(Length(FTabs)) then SelectedIndex := FSelectedIndex + 1;
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatTabBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Idx: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    Idx := HitTabIndex(AX);
    if Idx >= 0 then SelectedIndex := Idx;
  end;
end;

procedure TFlatTabBar.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverIndex <> -1 then
  begin
    FHoverIndex := -1;
    Invalidate();
  end;
end;

procedure TFlatTabBar.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, X, EffW: Float32;
  I: Int;
  Fg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(Th.Surface, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    D.DrawLine(0.0, H - 0.5, W, H - 0.5, UiColorToD2D(Th.Border, 255), 1.0);

    EffW := EffectiveTabWidth();
    D.PushClip(2.0, 0.0, W - 2.0, H);
    for I := 0 to Length(FTabs) - 1 do
    begin
      X := 6.0 + Float32(I) * EffW;
      if Int32(I) = FSelectedIndex then
        Fg := Th.Primary
      else if Int32(I) = FHoverIndex then
      begin
        D.FillRoundRect(X + 4.0, 4.0, X + EffW - 4.0, H - 4.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceHover, 255));
        Fg := Th.TextPrimary;
      end
      else
        Fg := Th.TextSecondary;

      D.DrawText(FTabs[I], X + 4.0, 0.0, X + EffW - 4.0, H - 3.0,
        UiColorToD2D(Fg, 255), Th.FontName, Float32(Th.FontSize), (Int32(I) = FSelectedIndex), False, dtaCenter, dvaMiddle, False);
    end;
    if (FSelectedIndex >= 0) and (Length(FTabs) > 0) then
      D.FillRoundRect(FIndicatorX + 10.0, H - 3.5, FIndicatorX + EffW - 10.0, H, 1.5, 1.5, UiColorToD2D(Th.Primary, 255));
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

{ TFlatBreadcrumb }

constructor TFlatBreadcrumb.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 340;
  Height := 28;
  Cursor := crHandPoint;
  FHoverIndex := -1;
  SetLength(FItems, 0);
  UiSubscribeControl(Self);
end;

destructor TFlatBreadcrumb.Destroy;
begin
  FOnItemClick := nil;
  UiUnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatBreadcrumb.Clear; begin SetLength(FItems, 0); Invalidate(); end;

function TFlatBreadcrumb.AddItem(const ATitle: string): Int32;
var N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N] := ATitle;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatBreadcrumb.SetPathItems(const AItems: array of string);
var I: Int;
begin
  SetLength(FItems, Length(AItems));
  for I := 0 to Length(AItems) - 1 do FItems[I] := AItems[I];
  Invalidate();
end;

function TFlatBreadcrumb.HitSegment(AX: Int32): Int32;
var I: Int;
begin
  for I := 0 to Length(FItemLefts) - 1 do
    if (Float32(AX) >= FItemLefts[I]) and (Float32(AX) <= FItemRights[I]) then
      Exit(Int32(I));
  Result := -1;
end;

procedure TFlatBreadcrumb.DoMouseMove(AX, AY: Int32);
var H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitSegment(AX);
  if H <> FHoverIndex then begin FHoverIndex := H; Invalidate(); end;
end;

procedure TFlatBreadcrumb.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var Idx: Int32; Ev: TFlatNavSelectEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    Idx := HitSegment(AX);
    if Idx >= 0 then
    begin
      Ev := FOnItemClick;
      if Assigned(Ev) then Ev(Self, Idx, FItems[Idx]);
    end;
  end;
end;

procedure TFlatBreadcrumb.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverIndex <> -1 then
  begin
    FHoverIndex := -1;
    Invalidate();
  end;
end;

procedure TFlatBreadcrumb.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, X, Tw, ThTxt: Float32;
  I: Int;
  OuterBg, Fg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 18.0 then H := Float32(PH);
    D.PushClip(2.0, 0.0, W - 2.0, H);
    SetLength(FItemLefts, Length(FItems));
    SetLength(FItemRights, Length(FItems));
    X := 4.0;
    for I := 0 to Length(FItems) - 1 do
    begin
      if not D.MeasureText(FItems[I], W, H, Tw, ThTxt, Th.FontName, 9.5, (I = Length(FItems) - 1), False, False) then
        Tw := 60.0;
      FItemLefts[I] := X;
      FItemRights[I] := X + Tw + 12.0;
      if Int32(I) = FHoverIndex then
        D.FillRoundRect(FItemLefts[I], 2.0, FItemRights[I], H - 2.0, 4.0, 4.0, UiColorToD2D(Th.SurfaceHover, 255));
      if I = Length(FItems) - 1 then Fg := Th.TextPrimary else Fg := Th.TextSecondary;
      D.DrawText(FItems[I], FItemLefts[I] + 6.0, 0.0, FItemRights[I] - 4.0, H,
        UiColorToD2D(Fg, 255), Th.FontName, 9.5, (I = Length(FItems) - 1), False, dtaLeft, dvaMiddle, False);
      X := FItemRights[I] + 2.0;
      if I < Length(FItems) - 1 then
      begin
        D.DrawText('>', X, 0.0, X + 14.0, H, UiColorToD2D(Th.TextSecondary, 255),
          Th.FontName, 9.0, False, False, dtaCenter, dvaMiddle, False);
        X := X + 16.0;
      end;
    end;
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

{ TFlatStepper }

constructor TFlatStepper.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 440;
  Height := 54;
  FActiveStep := 0;
  SetLength(FSteps, 0);
  UiSubscribeControl(Self);
end;

destructor TFlatStepper.Destroy;
begin
  UiUnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatStepper.Clear; begin SetLength(FSteps, 0); FActiveStep := 0; Invalidate(); end;
function TFlatStepper.AddStep(const ATitle: string): Int32;
var N: Int;
begin
  N := Length(FSteps); SetLength(FSteps, N + 1); FSteps[N] := ATitle; Invalidate(); Result := Int32(N);
end;
function TFlatStepper.StepCount(): Int32; begin Result := Int32(Length(FSteps)); end;
procedure TFlatStepper.SetActiveStep(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  if (Length(FSteps) > 0) and (AValue >= Int32(Length(FSteps))) then AValue := Int32(Length(FSteps));
  FActiveStep := AValue;
  Invalidate();
end;

procedure TFlatStepper.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Cy, SlotW, Cx, NextCx: Float32;
  I, N: Int;
  OuterBg, LineClr, FillClr, TxtClr: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    N := Length(FSteps);
    if N <= 0 then Exit;
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 30.0 then H := Float32(PH);
    Cy := 18.0;
    SlotW := W / Float32(N);

    for I := 0 to N - 2 do
    begin
      Cx := SlotW * (Float32(I) + 0.5);
      NextCx := SlotW * (Float32(I + 1) + 0.5);
      if Int32(I) < FActiveStep then LineClr := Th.Primary else LineClr := Th.Border;
      D.DrawLine(Cx + 14.0, Cy, NextCx - 14.0, Cy, UiColorToD2D(LineClr, 255), 2.0);
    end;

    for I := 0 to N - 1 do
    begin
      Cx := SlotW * (Float32(I) + 0.5);
      if Int32(I) < FActiveStep then
      begin
        FillClr := Th.Success;
        TxtClr := Th.TextPrimary;
        D.FillEllipse(Cx, Cy, 12.0, 12.0, UiColorToD2D(FillClr, 255));
        DrawFlatIcon(D, fiCheck, Cx - 7.0, Cy - 7.0, 14.0, UiColorToD2D(Th.TextOnAccent, 255));
      end
      else if Int32(I) = FActiveStep then
      begin
        FillClr := Th.Primary;
        TxtClr := Th.Primary;
        D.FillEllipse(Cx, Cy, 14.5, 14.5, UiColorToD2D(Th.AccentSubtle, 255));
        D.FillEllipse(Cx, Cy, 12.0, 12.0, UiColorToD2D(FillClr, 255));
        D.DrawText(IntToStr(I + 1), Cx - 12.0, Cy - 12.0, Cx + 12.0, Cy + 12.0,
          UiColorToD2D(Th.TextOnAccent, 255), Th.FontName, 9.0, True, False, dtaCenter, dvaMiddle, False);
      end
      else
      begin
        TxtClr := Th.TextSecondary;
        D.FillEllipse(Cx, Cy, 12.0, 12.0, UiColorToD2D(Th.Surface, 255));
        D.DrawEllipse(Cx, Cy, 12.0, 12.0, UiColorToD2D(Th.Border, 255), 1.5);
        D.DrawText(IntToStr(I + 1), Cx - 12.0, Cy - 12.0, Cx + 12.0, Cy + 12.0,
          UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 9.0, True, False, dtaCenter, dvaMiddle, False);
      end;
      D.DrawText(FSteps[I], Cx - SlotW * 0.48, Cy + 14.0, Cx + SlotW * 0.48, H - 2.0,
        UiColorToD2D(TxtClr, 255), Th.FontName, 8.8, (Int32(I) = FActiveStep), False, dtaCenter, dvaMiddle, False);
    end;
  finally
    D.EndPaint();
  end;
end;

{ TFlatToast }

constructor TFlatToast.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 340;
  Height := 44;
  Visible := False;
  Cursor := crHandPoint;
  FVariant := fvPrimary;
  FTimerId := 0;
  UiSubscribeControl(Self);
end;

destructor TFlatToast.Destroy;
begin
  StopAutoHideTimer();
  UiUnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatToast.StopAutoHideTimer;
begin
  if FTimerId <> 0 then
  begin
    KillTimer(nil, FTimerId);
    FTimerId := 0;
  end;
  UnregisterToastSlot(Self);
end;

procedure TFlatToast.SetVariant(AValue: TFlatVariant);
begin
  if FVariant <> AValue then
  begin
    FVariant := AValue;
    Invalidate();
  end;
end;

procedure TFlatToast.ShowToast(const AMsg: string; AVariant: TFlatVariant = fvPrimary;
  ADurationMs: Int32 = 3000);
begin
  StopAutoHideTimer();
  FMessage := AMsg;
  FVariant := AVariant;
  Visible := True;
  BringToFront();
  Invalidate();
  if ADurationMs > 0 then
  begin
    FTimerId := SetTimer(nil, 0, UInt32(ADurationMs), Pointer(@ToastTimerProc));
    if FTimerId <> 0 then RegisterToastSlot(FTimerId, Self);
  end;
end;

procedure TFlatToast.HideToast;
begin
  StopAutoHideTimer();
  Visible := False;
end;

procedure TFlatToast.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then HideToast();
end;

procedure TFlatToast.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Pad, Rad: Float32;
  OuterBg, Accent, Bg: TColor;
  Ic: TFlatIcon;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 24.0 then H := Float32(PH);
    Pad := 2.0;
    Rad := 6.0;
    Accent := FlatVariantAccent(FVariant, Th);
    Bg := UiBlendColor(Th.Surface, Accent, 0.12);

    if Th.ShadowAlpha > 0 then
      D.FillRoundRect(Pad + 1.0, Pad + 2.0, W - Pad + 1.0, H - Pad + 2.0, Rad, Rad,
        D2DRGBA(0, 0, 0, Th.ShadowAlpha));

    D.FillRoundRect(Pad, Pad, W - Pad, H - Pad, Rad, Rad, UiColorToD2D(Bg, 255));
    D.FillRoundRect(Pad + 1.0, Pad + 6.0, Pad + 4.5, H - Pad - 6.0, 1.5, 1.5, UiColorToD2D(Accent, 255));
    D.DrawRoundRect(Pad + 0.5, Pad + 0.5, W - Pad - 0.5, H - Pad - 0.5, Rad, Rad, UiColorToD2D(Accent, 220), 1.0);

    case FVariant of
      fvSuccess: Ic := fiCheck;
      fvWarning, fvDanger: Ic := fiWarning;
    else
      Ic := fiInfo;
    end;
    D.FillEllipse(Pad + 20.0, H * 0.5, 9.0, 9.0, UiColorToD2D(Accent, 255));
    DrawFlatIcon(D, Ic, Pad + 14.0, H * 0.5 - 6.0, 12.0, UiColorToD2D(Th.TextOnAccent, 255));
    D.DrawText(FMessage, Pad + 36.0, 0.0, W - Pad - 26.0, H,
      UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 9.5, True, False, dtaLeft, dvaMiddle, False);
    DrawFlatIcon(D, fiClose, W - Pad - 18.0, H * 0.5 - 5.0, 10.0, UiColorToD2D(Th.TextSecondary, 255));
  finally
    D.EndPaint();
  end;
end;

end.
