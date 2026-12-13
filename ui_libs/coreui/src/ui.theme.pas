{
  CoreUI Theme Engine — Semantic Color Tokens & Runtime Theme Switching (Light, Dark, Nord, HighContrast)
}
unit ui.theme;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d;

type
  TUiThemeKind = (utLight, utDark, utNord, utHighContrast);

  TUiTheme = record
    Kind: TUiThemeKind;
    Name: string;
    Background: TColor;
    Surface: TColor;
    SurfaceAlt: TColor;
    SurfaceHover: TColor;
    Border: TColor;
    TextPrimary: TColor;
    TextSecondary: TColor;
    TextOnAccent: TColor;
    Primary: TColor;
    PrimaryHover: TColor;
    PrimaryActive: TColor;
    Success: TColor;
    Warning: TColor;
    Danger: TColor;
    FocusRing: TColor;
    Radius: Int32;
    FontName: string;
    FontSize: Int32;
  end;

  TUiThemeSub = record
    [Weak] Ctrl: TWinControl;
  end;

  TUiThemeManager = class
  private
    FCurrent: TUiTheme;
    FSubs: array of TUiThemeSub;
    FOnChangeList: array of TNotifyEvent;
    procedure CompactSubs;
  public
    constructor Create;
    destructor Destroy; override;
    procedure ApplyPreset(AKind: TUiThemeKind);
    procedure SetTheme(const ATheme: TUiTheme);
    procedure SubscribeControl(ACtrl: TWinControl);
    procedure UnsubscribeControl(ACtrl: TWinControl);
    procedure Subscribe(AHandler: TNotifyEvent);
    procedure Unsubscribe(AHandler: TNotifyEvent);
    procedure NotifyAll;
    procedure ApplyToTree(ARoot: TWinControl);
    property Current: TUiTheme read FCurrent;
  end;

function CreateLightTheme(): TUiTheme;
function CreateDarkTheme(): TUiTheme;
function CreateNordTheme(): TUiTheme;
function CreateHighContrastTheme(): TUiTheme;
function GetThemePreset(AKind: TUiThemeKind): TUiTheme;

function UiThemeManager(): TUiThemeManager;
function UiCurrentTheme(): TUiTheme;
procedure ReleaseUiThemeManager();

function UiBlendColor(AC1, AC2: TColor; AT: Float32): TColor;
function UiDarkenColor(AC: TColor; AAmount: Float32): TColor;
function UiLightenColor(AC: TColor; AAmount: Float32): TColor;
function UiColorToD2D(AC: TColor; AAlpha: UInt8 = 255): TD2DColor;

implementation

var
  GThemeManager: TUiThemeManager;

function ClampByteI(V: Int32): UInt8;
begin
  if V < 0 then Exit(0);
  if V > 255 then Exit(255);
  Result := UInt8(V);
end;

function UiBlendColor(AC1, AC2: TColor; AT: Float32): TColor;
var
  R1, G1, B1, R2, G2, B2: Int32;
  R, G, B: UInt8;
begin
  if AT < 0.0 then AT := 0.0;
  if AT > 1.0 then AT := 1.0;
  R1 := Int32(AC1 and $FF);
  G1 := Int32((AC1 shr 8) and $FF);
  B1 := Int32((AC1 shr 16) and $FF);
  R2 := Int32(AC2 and $FF);
  G2 := Int32((AC2 shr 8) and $FF);
  B2 := Int32((AC2 shr 16) and $FF);
  R := ClampByteI(R1 + Trunc(Float32(R2 - R1) * AT));
  G := ClampByteI(G1 + Trunc(Float32(G2 - G1) * AT));
  B := ClampByteI(B1 + Trunc(Float32(B2 - B1) * AT));
  Result := RGB(R, G, B);
end;

function UiDarkenColor(AC: TColor; AAmount: Float32): TColor;
begin
  Result := UiBlendColor(AC, RGB(0, 0, 0), AAmount);
end;

function UiLightenColor(AC: TColor; AAmount: Float32): TColor;
begin
  Result := UiBlendColor(AC, RGB(255, 255, 255), AAmount);
end;

function UiColorToD2D(AC: TColor; AAlpha: UInt8 = 255): TD2DColor;
begin
  Result := D2DRGBA(
    UInt8(AC and $FF),
    UInt8((AC shr 8) and $FF),
    UInt8((AC shr 16) and $FF),
    AAlpha
  );
end;

function CreateLightTheme(): TUiTheme;
begin
  Result.Kind := utLight;
  Result.Name := 'Light Modern';
  Result.Background := RGB(244, 246, 250);
  Result.Surface := RGB(255, 255, 255);
  Result.SurfaceAlt := RGB(236, 240, 246);
  Result.SurfaceHover := RGB(226, 232, 240);
  Result.Border := RGB(203, 213, 225);
  Result.TextPrimary := RGB(15, 23, 42);
  Result.TextSecondary := RGB(71, 85, 105);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(37, 99, 235);
  Result.PrimaryHover := RGB(29, 78, 216);
  Result.PrimaryActive := RGB(30, 64, 175);
  Result.Success := RGB(22, 163, 74);
  Result.Warning := RGB(217, 119, 6);
  Result.Danger := RGB(220, 38, 38);
  Result.FocusRing := RGB(96, 165, 250);
  Result.Radius := 8;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
end;

function CreateDarkTheme(): TUiTheme;
begin
  Result.Kind := utDark;
  Result.Name := 'Slate Dark';
  Result.Background := RGB(15, 23, 42);
  Result.Surface := RGB(30, 41, 59);
  Result.SurfaceAlt := RGB(38, 51, 73);
  Result.SurfaceHover := RGB(51, 65, 85);
  Result.Border := RGB(71, 85, 105);
  Result.TextPrimary := RGB(241, 245, 249);
  Result.TextSecondary := RGB(148, 163, 184);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(59, 130, 246);
  Result.PrimaryHover := RGB(96, 165, 250);
  Result.PrimaryActive := RGB(37, 99, 235);
  Result.Success := RGB(34, 197, 94);
  Result.Warning := RGB(245, 158, 11);
  Result.Danger := RGB(239, 68, 68);
  Result.FocusRing := RGB(147, 197, 253);
  Result.Radius := 8;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
end;

function CreateNordTheme(): TUiTheme;
begin
  Result.Kind := utNord;
  Result.Name := 'Nord Polar';
  Result.Background := RGB(46, 52, 64);
  Result.Surface := RGB(59, 66, 82);
  Result.SurfaceAlt := RGB(67, 76, 94);
  Result.SurfaceHover := RGB(76, 86, 106);
  Result.Border := RGB(94, 108, 132);
  Result.TextPrimary := RGB(236, 239, 244);
  Result.TextSecondary := RGB(216, 222, 233);
  Result.TextOnAccent := RGB(236, 239, 244);
  Result.Primary := RGB(94, 129, 172);
  Result.PrimaryHover := RGB(129, 161, 193);
  Result.PrimaryActive := RGB(76, 108, 148);
  Result.Success := RGB(163, 190, 140);
  Result.Warning := RGB(235, 203, 139);
  Result.Danger := RGB(191, 97, 106);
  Result.FocusRing := RGB(136, 192, 208);
  Result.Radius := 8;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
end;

function CreateHighContrastTheme(): TUiTheme;
begin
  Result.Kind := utHighContrast;
  Result.Name := 'High Contrast';
  Result.Background := RGB(0, 0, 0);
  Result.Surface := RGB(12, 12, 12);
  Result.SurfaceAlt := RGB(28, 28, 28);
  Result.SurfaceHover := RGB(48, 48, 48);
  Result.Border := RGB(255, 255, 255);
  Result.TextPrimary := RGB(255, 255, 255);
  Result.TextSecondary := RGB(255, 255, 0);
  Result.TextOnAccent := RGB(0, 0, 0);
  Result.Primary := RGB(0, 235, 255);
  Result.PrimaryHover := RGB(128, 245, 255);
  Result.PrimaryActive := RGB(0, 190, 220);
  Result.Success := RGB(0, 255, 128);
  Result.Warning := RGB(255, 230, 0);
  Result.Danger := RGB(255, 80, 80);
  Result.FocusRing := RGB(255, 255, 0);
  Result.Radius := 4;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
end;

function GetThemePreset(AKind: TUiThemeKind): TUiTheme;
begin
  case AKind of
    utDark: Result := CreateDarkTheme();
    utNord: Result := CreateNordTheme();
    utHighContrast: Result := CreateHighContrastTheme();
  else
    Result := CreateLightTheme();
  end;
end;

{ TUiThemeManager }

constructor TUiThemeManager.Create;
begin
  inherited Create();
  FCurrent := CreateLightTheme();
  SetLength(FSubs, 0);
  SetLength(FOnChangeList, 0);
end;

destructor TUiThemeManager.Destroy;
begin
  SetLength(FOnChangeList, 0);
  SetLength(FSubs, 0);
  inherited Destroy();
end;

procedure TUiThemeManager.CompactSubs;
var
  I, W: Int;
begin
  W := 0;
  for I := 0 to Length(FSubs) - 1 do
    if FSubs[I].Ctrl <> nil then
    begin
      if W <> I then FSubs[W] := FSubs[I];
      Inc(W);
    end;
  if W <> Length(FSubs) then
    SetLength(FSubs, W);
end;

procedure TUiThemeManager.SubscribeControl(ACtrl: TWinControl);
var
  I, N: Int;
begin
  if ACtrl = nil then Exit;
  CompactSubs();
  for I := 0 to Length(FSubs) - 1 do
    if FSubs[I].Ctrl = ACtrl then Exit;
  N := Length(FSubs);
  SetLength(FSubs, N + 1);
  FSubs[N].Ctrl := ACtrl;
end;

procedure TUiThemeManager.UnsubscribeControl(ACtrl: TWinControl);
var
  I, J, N: Int;
begin
  if ACtrl = nil then Exit;
  N := Length(FSubs);
  for I := 0 to N - 1 do
    if FSubs[I].Ctrl = ACtrl then
    begin
      for J := I to N - 2 do
        FSubs[J] := FSubs[J + 1];
      FSubs[N - 1].Ctrl := nil;
      SetLength(FSubs, N - 1);
      Exit;
    end;
end;

procedure TUiThemeManager.Subscribe(AHandler: TNotifyEvent);
var
  N: Int;
begin
  if not Assigned(AHandler) then Exit;
  N := Length(FOnChangeList);
  SetLength(FOnChangeList, N + 1);
  FOnChangeList[N] := AHandler;
end;

procedure TUiThemeManager.Unsubscribe(AHandler: TNotifyEvent);
var
  I, J, N: Int;
begin
  N := Length(FOnChangeList);
  for I := N - 1 downto 0 do
    if @FOnChangeList[I] = @AHandler then
    begin
      for J := I to N - 2 do
        FOnChangeList[J] := FOnChangeList[J + 1];
      FOnChangeList[N - 1] := nil;
      Dec(N);
    end;
  SetLength(FOnChangeList, N);
end;

procedure TUiThemeManager.NotifyAll;
var
  I: Int;
  Ev: TNotifyEvent;
begin
  CompactSubs();
  for I := 0 to Length(FSubs) - 1 do
    if FSubs[I].Ctrl <> nil then
      FSubs[I].Ctrl.Invalidate();
  for I := 0 to Length(FOnChangeList) - 1 do
  begin
    Ev := FOnChangeList[I];
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TUiThemeManager.ApplyToTree(ARoot: TWinControl);
var
  I: Int32;
  Child: TControl;
begin
  if ARoot = nil then Exit;
  ARoot.Color := FCurrent.Background;
  ARoot.Font.Color := FCurrent.TextPrimary;
  ARoot.Invalidate();
  for I := 0 to ARoot.ControlCount() - 1 do
  begin
    Child := ARoot.GetControl(I);
    if Child <> nil then
    begin
      if Child is TWinControl then
      begin
        ApplyToTree(TWinControl(Child));
        TWinControl(Child).Color := FCurrent.Surface;
        TWinControl(Child).Invalidate();
      end
      else
      begin
        Child.Font.Color := FCurrent.TextPrimary;
        Child.Invalidate();
      end;
    end;
  end;
end;

procedure TUiThemeManager.ApplyPreset(AKind: TUiThemeKind);
begin
  FCurrent := GetThemePreset(AKind);
  NotifyAll();
end;

procedure TUiThemeManager.SetTheme(const ATheme: TUiTheme);
begin
  FCurrent := ATheme;
  NotifyAll();
end;

function UiThemeManager(): TUiThemeManager;
begin
  if GThemeManager = nil then
    GThemeManager := TUiThemeManager.Create();
  Result := GThemeManager;
end;

function UiCurrentTheme(): TUiTheme;
begin
  Result := UiThemeManager().Current;
end;

procedure ReleaseUiThemeManager();
begin
  if GThemeManager <> nil then
  begin
    GThemeManager.Free();
    GThemeManager := nil;
  end;
end;

end.
