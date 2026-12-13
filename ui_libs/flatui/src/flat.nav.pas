{
  FlatUI Navigation & Notifications — TFlatNavBar, TFlatTabBar, TFlatToast
}
unit flat.nav;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  ui.theme,
  flat.controls;

type
  TFlatNavSelectEvent = procedure(Sender: TObject; AIndex: Int32; const ATitle: string) of object;

  TFlatNavBar = class(TWinControl)
  private
    FHeaderTitle: string;
    FItems: array of string;
    FSelectedIndex: Int32;
    FHoverIndex: Int32;
    FItemHeight: Int32;
    FOnSelect: TFlatNavSelectEvent;
    procedure SetHeaderTitle(const AValue: string);
    procedure SetSelectedIndex(AValue: Int32);
    procedure SetItemHeight(AValue: Int32);
    function HitItemIndex(AY: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddItem(const ATitle: string): Int32;
    procedure Clear;
    function ItemCount(): Int32;
    function GetItem(AIndex: Int32): string;
    property HeaderTitle: string read FHeaderTitle write SetHeaderTitle;
    property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    property ItemHeight: Int32 read FItemHeight write SetItemHeight;
    property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;

  TFlatTabBar = class(TWinControl)
  private
    FTabs: array of string;
    FSelectedIndex: Int32;
    FHoverIndex: Int32;
    FTabWidth: Int32;
    FOnSelect: TFlatNavSelectEvent;
    procedure SetSelectedIndex(AValue: Int32);
    procedure SetTabWidth(AValue: Int32);
    function HitTabIndex(AX: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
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

  TFlatToast = class(TWinControl)
  private
    FMessage: string;
    FVariant: TFlatVariant;
    FTimerId: UInt64;
    procedure StopAutoHideTimer;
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
    property Variant: TFlatVariant read FVariant write FVariant;
  end;

implementation

type
  TToastSlot = record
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
begin
  N := Length(GToasts);
  SetLength(GToasts, N + 1);
  GToasts[N].TimerId := ATimerId;
  GToasts[N].Toast := AToast;
end;

procedure UnregisterToastSlot(AToast: TFlatToast);
var
  I, J, N: Int;
begin
  N := Length(GToasts);
  for I := N - 1 downto 0 do
    if (GToasts[I].Toast = AToast) or (GToasts[I].Toast = nil) then
    begin
      for J := I to N - 2 do
        GToasts[J] := GToasts[J + 1];
      GToasts[N - 1].Toast := nil;
      GToasts[N - 1].TimerId := 0;
      Dec(N);
    end;
  SetLength(GToasts, N);
end;

{ TFlatNavBar }

constructor TFlatNavBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 400;
  CustomPaint := True;
  DoubleBuffered := True;
  Cursor := crHandPoint;
  FHeaderTitle := 'Navigation';
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FItemHeight := 38;
  SetLength(FItems, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatNavBar.Destroy;
begin
  FOnSelect := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatNavBar.SetHeaderTitle(const AValue: string);
begin
  FHeaderTitle := AValue;
  Invalidate();
end;

procedure TFlatNavBar.SetItemHeight(AValue: Int32);
begin
  if AValue < 24 then AValue := 24;
  FItemHeight := AValue;
  Invalidate();
end;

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

function TFlatNavBar.AddItem(const ATitle: string): Int32;
var
  N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N] := ATitle;
  if FSelectedIndex < 0 then FSelectedIndex := 0;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatNavBar.Clear;
begin
  SetLength(FItems, 0);
  FSelectedIndex := -1;
  FHoverIndex := -1;
  Invalidate();
end;

function TFlatNavBar.ItemCount(): Int32;
begin
  Result := Int32(Length(FItems));
end;

function TFlatNavBar.GetItem(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit('');
  Result := FItems[AIndex];
end;

function TFlatNavBar.HitItemIndex(AY: Int32): Int32;
var
  TopStart, Idx: Int32;
begin
  if FHeaderTitle <> '' then TopStart := 44 else TopStart := 10;
  if AY < TopStart then Exit(-1);
  Idx := (AY - TopStart) div FItemHeight;
  if (Idx < 0) or (Idx >= Int32(Length(FItems))) then Exit(-1);
  Result := Idx;
end;

procedure TFlatNavBar.DoMouseMove(AX, AY: Int32);
var
  H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitItemIndex(AY);
  if H <> FHoverIndex then begin FHoverIndex := H; Invalidate(); end;
end;

procedure TFlatNavBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Idx: Int32;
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
  FHoverIndex := -1;
  Invalidate();
end;

procedure TFlatNavBar.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H, Y, TopStart: Int32;
  I: Int;
  Bg, Fg: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();

  C.Brush.Color := Th.Surface;
  C.Pen.Color := Th.Border;
  C.FillRect(0, 0, W, H);
  C.MoveTo(W - 1, 0);
  C.LineTo(W - 1, H);

  TopStart := 10;
  if FHeaderTitle <> '' then
  begin
    C.Font.Name := Th.FontName;
    C.Font.Size := 11;
    C.Font.Bold := True;
    C.Font.Color := Th.TextPrimary;
      C.TextOut(14, 12, FHeaderTitle);
    TopStart := 44;
  end;

  for I := 0 to Length(FItems) - 1 do
  begin
    Y := TopStart + Int32(I) * FItemHeight;
    if Int32(I) = FSelectedIndex then
    begin
      Bg := UiBlendColor(Th.Surface, Th.Primary, 0.16);
      Fg := Th.Primary;
      C.Brush.Color := Bg;
      C.Pen.Color := Bg;
      C.RoundRect(8, Y + 2, W - 10, Y + FItemHeight - 2, 8, 8);
      C.Brush.Color := Th.Primary;
      C.Pen.Color := Th.Primary;
      C.RoundRect(8, Y + 8, 12, Y + FItemHeight - 8, 4, 4);
    end
    else if Int32(I) = FHoverIndex then
    begin
      C.Brush.Color := Th.SurfaceHover;
      C.Pen.Color := Th.SurfaceHover;
      C.RoundRect(8, Y + 2, W - 10, Y + FItemHeight - 2, 8, 8);
      Fg := Th.TextPrimary;
    end
    else
      Fg := Th.TextSecondary;

    C.Font.Name := Th.FontName;
    C.Font.Size := Th.FontSize;
    C.Font.Bold := (Int32(I) = FSelectedIndex);
    C.Font.Color := Fg;
      C.TextRect(20, Y, W - 14, Y + FItemHeight, FItems[I], DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
  end;
end;

{ TFlatTabBar }

constructor TFlatTabBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 360;
  Height := 36;
  CustomPaint := True;
  DoubleBuffered := True;
  Cursor := crHandPoint;
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FTabWidth := 118;
  SetLength(FTabs, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatTabBar.Destroy;
begin
  FOnSelect := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatTabBar.SetSelectedIndex(AValue: Int32);
var
  Ev: TFlatNavSelectEvent;
begin
  if Length(FTabs) = 0 then begin FSelectedIndex := -1; Exit; end;
  if AValue < 0 then AValue := 0;
  if AValue >= Int32(Length(FTabs)) then AValue := Int32(Length(FTabs)) - 1;
  if FSelectedIndex <> AValue then
  begin
    FSelectedIndex := AValue;
    Invalidate();
    Ev := FOnSelect;
    if Assigned(Ev) then Ev(Self, FSelectedIndex, FTabs[FSelectedIndex]);
  end;
end;

procedure TFlatTabBar.SetTabWidth(AValue: Int32);
begin
  if AValue < 48 then AValue := 48;
  FTabWidth := AValue;
  Invalidate();
end;

function TFlatTabBar.AddTab(const ATitle: string): Int32;
var
  N: Int;
begin
  N := Length(FTabs);
  SetLength(FTabs, N + 1);
  FTabs[N] := ATitle;
  if FSelectedIndex < 0 then FSelectedIndex := 0;
  Invalidate();
  Result := Int32(N);
end;

procedure TFlatTabBar.Clear;
begin
  SetLength(FTabs, 0);
  FSelectedIndex := -1;
  FHoverIndex := -1;
  Invalidate();
end;

function TFlatTabBar.TabCount(): Int32;
begin
  Result := Int32(Length(FTabs));
end;

function TFlatTabBar.HitTabIndex(AX: Int32): Int32;
var
  Idx: Int32;
begin
  if (AX < 4) or (FTabWidth <= 0) then Exit(-1);
  Idx := (AX - 4) div FTabWidth;
  if (Idx < 0) or (Idx >= Int32(Length(FTabs))) then Exit(-1);
  Result := Idx;
end;

procedure TFlatTabBar.DoMouseMove(AX, AY: Int32);
var
  H: Int32;
begin
  inherited DoMouseMove(AX, AY);
  H := HitTabIndex(AX);
  if H <> FHoverIndex then begin FHoverIndex := H; Invalidate(); end;
end;

procedure TFlatTabBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Idx: Int32;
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
  FHoverIndex := -1;
  Invalidate();
end;

procedure TFlatTabBar.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H, X: Int32;
  I: Int;
  Fg: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();

  C.Brush.Color := Th.Surface;
  C.Pen.Color := Th.Border;
  C.FillRect(0, 0, W, H);
  C.MoveTo(0, H - 1);
  C.LineTo(W, H - 1);

  for I := 0 to Length(FTabs) - 1 do
  begin
    X := 4 + Int32(I) * FTabWidth;
    if Int32(I) = FSelectedIndex then
    begin
      C.Brush.Color := Th.Primary;
      C.FillRect(X + 8, H - 3, X + FTabWidth - 8, H);
      Fg := Th.Primary;
    end
    else if Int32(I) = FHoverIndex then
    begin
      C.Brush.Color := Th.SurfaceHover;
      C.FillRect(X + 2, 2, X + FTabWidth - 2, H - 3);
      Fg := Th.TextPrimary;
    end
    else
      Fg := Th.TextSecondary;

    C.Font.Name := Th.FontName;
    C.Font.Size := Th.FontSize;
    C.Font.Bold := (Int32(I) = FSelectedIndex);
    C.Font.Color := Fg;
      C.TextRect(X + 4, 0, X + FTabWidth - 4, H - 3, FTabs[I], DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
  end;
end;

{ TFlatToast }

constructor TFlatToast.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 40;
  Visible := False;
  CustomPaint := True;
  DoubleBuffered := True;
  Cursor := crHandPoint;
  FVariant := fvPrimary;
  FTimerId := 0;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatToast.Destroy;
begin
  StopAutoHideTimer();
  UiThemeManager().UnsubscribeControl(Self);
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
    if FTimerId <> 0 then
      RegisterToastSlot(FTimerId, Self);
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
  if AButton = mbLeft then
    HideToast();
end;

procedure TFlatToast.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H: Int32;
  ParentBg, Accent, Bg: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  if Self.Parent <> nil then ParentBg := Self.Parent.Color else ParentBg := Th.Background;
  C.Brush.Color := ParentBg;
  C.FillRect(0, 0, W, H);

  case FVariant of
    fvSuccess: Accent := Th.Success;
    fvWarning: Accent := Th.Warning;
    fvDanger:  Accent := Th.Danger;
  else
    Accent := Th.Primary;
  end;
  Bg := UiBlendColor(Th.Surface, Accent, 0.14);
  C.Brush.Color := Bg;
  C.Pen.Color := Accent;
  C.RoundRect(0, 0, W, H, 10, 10);
  C.Brush.Color := Accent;
  C.FillRect(2, 6, 6, H - 6);

  C.Font.Name := Th.FontName;
  C.Font.Size := Th.FontSize;
  C.Font.Bold := True;
  C.Font.Color := Th.TextPrimary;
  C.TextRect(14, 0, W - 12, H, FMessage, DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
end;

end.
