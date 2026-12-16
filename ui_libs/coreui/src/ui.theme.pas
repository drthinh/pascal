{
  CoreUI Theme Engine — Semantic Tokens, Office 2019 Themes & Parent Background Resolution
  Supports: Light, Dark, Nord, HighContrast, OfficeColorful, OfficeDarkGray, OfficeBlack, OfficeWhite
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
  TUiThemeKind = (
    utLight,
    utDark,
    utNord,
    utHighContrast,
    utOfficeColorful,
    utOfficeDarkGray,
    utOfficeBlack,
    utOfficeWhite
  );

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
    RibbonHeaderBg: TColor;
    RibbonBg: TColor;
    RibbonGroupBorder: TColor;
    StatusBarBg: TColor;
    StatusBarText: TColor;
    AccentSubtle: TColor;
    ShadowAlpha: UInt8;
    Radius: Int32;
    FontName: string;
    FontSize: Int32;
  end;

  TUiThemeSub = class
  public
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
function CreateOfficeColorfulTheme(): TUiTheme;
function CreateOfficeDarkGrayTheme(): TUiTheme;
function CreateOfficeBlackTheme(): TUiTheme;
function CreateOfficeWhiteTheme(): TUiTheme;
function GetThemePreset(AKind: TUiThemeKind): TUiTheme;

function UiThemeManager(): TUiThemeManager;
function UiCurrentTheme(): TUiTheme;
procedure ReleaseUiThemeManager();
procedure UiSubscribeControl(ACtrl: TWinControl);
procedure UiUnsubscribeControl(ACtrl: TWinControl);

function UiBlendColor(AC1, AC2: TColor; AT: Float32): TColor;
function UiDarkenColor(AC: TColor; AAmount: Float32): TColor;
function UiLightenColor(AC: TColor; AAmount: Float32): TColor;
function UiColorToD2D(AC: TColor; AAlpha: UInt8 = 255): TD2DColor;
function UiIsDarkTheme(): Boolean;
function UiResolveParentBg(ACtrl: TWinControl): TColor;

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

procedure FillDerivedTokens(var T: TUiTheme; AShadow: UInt8);
begin
  T.AccentSubtle := UiBlendColor(T.Surface, T.Primary, 0.14);
  T.ShadowAlpha := AShadow;
end;

function CreateLightTheme(): TUiTheme;
begin
  Result.Kind := utLight;
  Result.Name := 'Light Modern';
  Result.Background := RGB(243, 244, 248);
  Result.Surface := RGB(255, 255, 255);
  Result.SurfaceAlt := RGB(237, 240, 245);
  Result.SurfaceHover := RGB(226, 232, 240);
  Result.Border := RGB(212, 218, 228);
  Result.TextPrimary := RGB(24, 29, 39);
  Result.TextSecondary := RGB(94, 104, 120);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(15, 108, 189);
  Result.PrimaryHover := RGB(17, 94, 163);
  Result.PrimaryActive := RGB(12, 74, 132);
  Result.Success := RGB(16, 124, 16);
  Result.Warning := RGB(202, 80, 16);
  Result.Danger := RGB(197, 15, 31);
  Result.FocusRing := RGB(71, 158, 245);
  Result.RibbonHeaderBg := RGB(240, 242, 246);
  Result.RibbonBg := RGB(255, 255, 255);
  Result.RibbonGroupBorder := RGB(218, 222, 230);
  Result.StatusBarBg := RGB(237, 240, 245);
  Result.StatusBarText := RGB(56, 65, 78);
  Result.Radius := 6;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 22);
end;

function CreateDarkTheme(): TUiTheme;
begin
  Result.Kind := utDark;
  Result.Name := 'Slate Dark';
  Result.Background := RGB(20, 25, 35);
  Result.Surface := RGB(31, 38, 52);
  Result.SurfaceAlt := RGB(40, 49, 66);
  Result.SurfaceHover := RGB(53, 64, 86);
  Result.Border := RGB(68, 80, 104);
  Result.TextPrimary := RGB(241, 245, 249);
  Result.TextSecondary := RGB(156, 168, 188);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(59, 130, 246);
  Result.PrimaryHover := RGB(96, 165, 250);
  Result.PrimaryActive := RGB(37, 99, 235);
  Result.Success := RGB(34, 197, 94);
  Result.Warning := RGB(245, 158, 11);
  Result.Danger := RGB(239, 68, 68);
  Result.FocusRing := RGB(147, 197, 253);
  Result.RibbonHeaderBg := RGB(24, 30, 42);
  Result.RibbonBg := RGB(31, 38, 52);
  Result.RibbonGroupBorder := RGB(60, 72, 95);
  Result.StatusBarBg := RGB(37, 99, 235);
  Result.StatusBarText := RGB(255, 255, 255);
  Result.Radius := 6;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 45);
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
  Result.RibbonHeaderBg := RGB(46, 52, 64);
  Result.RibbonBg := RGB(59, 66, 82);
  Result.RibbonGroupBorder := RGB(82, 94, 118);
  Result.StatusBarBg := RGB(67, 76, 94);
  Result.StatusBarText := RGB(236, 239, 244);
  Result.Radius := 6;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 38);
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
  Result.RibbonHeaderBg := RGB(0, 0, 0);
  Result.RibbonBg := RGB(12, 12, 12);
  Result.RibbonGroupBorder := RGB(255, 255, 255);
  Result.StatusBarBg := RGB(0, 0, 0);
  Result.StatusBarText := RGB(255, 255, 0);
  Result.Radius := 2;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 0);
end;

function CreateOfficeColorfulTheme(): TUiTheme;
begin
  Result.Kind := utOfficeColorful;
  Result.Name := 'Office 2019 Colorful';
  Result.Background := RGB(243, 242, 241);
  Result.Surface := RGB(255, 255, 255);
  Result.SurfaceAlt := RGB(237, 235, 233);
  Result.SurfaceHover := RGB(225, 223, 221);
  Result.Border := RGB(210, 208, 206);
  Result.TextPrimary := RGB(50, 49, 48);
  Result.TextSecondary := RGB(96, 94, 92);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(43, 87, 154);     { Classic Word/Office 2019 Blue }
  Result.PrimaryHover := RGB(31, 72, 134);
  Result.PrimaryActive := RGB(22, 56, 108);
  Result.Success := RGB(33, 115, 70);     { Excel 2019 Green }
  Result.Warning := RGB(210, 71, 38);     { PowerPoint 2019 Orange }
  Result.Danger := RGB(197, 15, 31);
  Result.FocusRing := RGB(0, 120, 212);
  Result.RibbonHeaderBg := RGB(43, 87, 154);
  Result.RibbonBg := RGB(243, 242, 241);
  Result.RibbonGroupBorder := RGB(210, 208, 206);
  Result.StatusBarBg := RGB(43, 87, 154);
  Result.StatusBarText := RGB(255, 255, 255);
  Result.Radius := 4;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 20);
end;

function CreateOfficeDarkGrayTheme(): TUiTheme;
begin
  Result.Kind := utOfficeDarkGray;
  Result.Name := 'Office 2019 Dark Gray';
  Result.Background := RGB(68, 68, 68);
  Result.Surface := RGB(82, 82, 82);
  Result.SurfaceAlt := RGB(94, 94, 94);
  Result.SurfaceHover := RGB(106, 106, 106);
  Result.Border := RGB(122, 122, 122);
  Result.TextPrimary := RGB(242, 242, 242);
  Result.TextSecondary := RGB(200, 200, 200);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(43, 113, 184);
  Result.PrimaryHover := RGB(64, 134, 206);
  Result.PrimaryActive := RGB(31, 90, 152);
  Result.Success := RGB(52, 168, 83);
  Result.Warning := RGB(230, 126, 34);
  Result.Danger := RGB(229, 72, 77);
  Result.FocusRing := RGB(104, 178, 248);
  Result.RibbonHeaderBg := RGB(54, 54, 54);
  Result.RibbonBg := RGB(82, 82, 82);
  Result.RibbonGroupBorder := RGB(106, 106, 106);
  Result.StatusBarBg := RGB(54, 54, 54);
  Result.StatusBarText := RGB(230, 230, 230);
  Result.Radius := 4;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 38);
end;

function CreateOfficeBlackTheme(): TUiTheme;
begin
  Result.Kind := utOfficeBlack;
  Result.Name := 'Office 2019 Black';
  Result.Background := RGB(10, 10, 10);
  Result.Surface := RGB(30, 30, 30);
  Result.SurfaceAlt := RGB(45, 45, 48);
  Result.SurfaceHover := RGB(62, 62, 66);
  Result.Border := RGB(76, 76, 80);
  Result.TextPrimary := RGB(245, 245, 245);
  Result.TextSecondary := RGB(178, 178, 178);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(0, 120, 212);
  Result.PrimaryHover := RGB(28, 144, 234);
  Result.PrimaryActive := RGB(0, 96, 172);
  Result.Success := RGB(46, 184, 92);
  Result.Warning := RGB(245, 158, 11);
  Result.Danger := RGB(244, 71, 71);
  Result.FocusRing := RGB(96, 180, 246);
  Result.RibbonHeaderBg := RGB(18, 18, 18);
  Result.RibbonBg := RGB(38, 38, 38);
  Result.RibbonGroupBorder := RGB(68, 68, 72);
  Result.StatusBarBg := RGB(18, 18, 18);
  Result.StatusBarText := RGB(220, 220, 220);
  Result.Radius := 4;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 50);
end;

function CreateOfficeWhiteTheme(): TUiTheme;
begin
  Result.Kind := utOfficeWhite;
  Result.Name := 'Office 2019 White';
  Result.Background := RGB(250, 250, 250);
  Result.Surface := RGB(255, 255, 255);
  Result.SurfaceAlt := RGB(240, 240, 240);
  Result.SurfaceHover := RGB(229, 241, 251);
  Result.Border := RGB(217, 217, 217);
  Result.TextPrimary := RGB(38, 38, 38);
  Result.TextSecondary := RGB(102, 102, 102);
  Result.TextOnAccent := RGB(255, 255, 255);
  Result.Primary := RGB(43, 87, 154);
  Result.PrimaryHover := RGB(31, 72, 134);
  Result.PrimaryActive := RGB(22, 56, 108);
  Result.Success := RGB(33, 115, 70);
  Result.Warning := RGB(210, 71, 38);
  Result.Danger := RGB(197, 15, 31);
  Result.FocusRing := RGB(0, 120, 212);
  Result.RibbonHeaderBg := RGB(255, 255, 255);
  Result.RibbonBg := RGB(250, 250, 250);
  Result.RibbonGroupBorder := RGB(217, 217, 217);
  Result.StatusBarBg := RGB(240, 240, 240);
  Result.StatusBarText := RGB(64, 64, 64);
  Result.Radius := 4;
  Result.FontName := 'Segoe UI';
  Result.FontSize := 10;
  FillDerivedTokens(Result, 18);
end;

function GetThemePreset(AKind: TUiThemeKind): TUiTheme;
begin
  case AKind of
    utDark: Result := CreateDarkTheme();
    utNord: Result := CreateNordTheme();
    utHighContrast: Result := CreateHighContrastTheme();
    utOfficeColorful: Result := CreateOfficeColorfulTheme();
    utOfficeDarkGray: Result := CreateOfficeDarkGrayTheme();
    utOfficeBlack: Result := CreateOfficeBlackTheme();
    utOfficeWhite: Result := CreateOfficeWhiteTheme();
  else
    Result := CreateLightTheme();
  end;
end;

function UiIsDarkTheme(): Boolean;
var
  K: TUiThemeKind;
begin
  K := UiCurrentTheme().Kind;
  Result := (K = utDark) or (K = utNord) or (K = utHighContrast) or
            (K = utOfficeDarkGray) or (K = utOfficeBlack);
end;

function UiResolveParentBg(ACtrl: TWinControl): TColor;
var
  Th: TUiTheme;
  P: TWinControl;
  C: TColor;
begin
  Th := UiCurrentTheme();
  if ACtrl = nil then Exit(Th.Background);
  P := ACtrl.Parent;
  if P = nil then Exit(Th.Background);
  C := P.Color;
  if UiIsDarkTheme() and ((C = clWindow) or (C = clBtnFace)) then
    Exit(Th.Background);
  Result := C;
end;

{ TUiThemeManager }

constructor TUiThemeManager.Create;
begin
  inherited Create();
  FCurrent := CreateOfficeColorfulTheme();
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
    if (FSubs[I] <> nil) and (FSubs[I].Ctrl <> nil) then
    begin
      if W <> I then FSubs[W] := FSubs[I];
      Inc(W);
    end;
  if W <> Length(FSubs) then
  begin
    for I := W to Length(FSubs) - 1 do
      FSubs[I] := nil;
    SetLength(FSubs, W);
  end;
end;

procedure TUiThemeManager.SubscribeControl(ACtrl: TWinControl);
var
  I, N: Int;
  Box: TUiThemeSub;
begin
  if ACtrl = nil then Exit;
  CompactSubs();
  for I := 0 to Length(FSubs) - 1 do
    if (FSubs[I] <> nil) and (FSubs[I].Ctrl = ACtrl) then Exit;
  Box := TUiThemeSub.Create();
  Box.Ctrl := ACtrl;
  N := Length(FSubs);
  SetLength(FSubs, N + 1);
  FSubs[N] := Box;
end;

procedure TUiThemeManager.UnsubscribeControl(ACtrl: TWinControl);
var
  I, J, N: Int;
begin
  if ACtrl = nil then Exit;
  N := Length(FSubs);
  for I := 0 to N - 1 do
    if (FSubs[I] <> nil) and (FSubs[I].Ctrl = ACtrl) then
    begin
      for J := I to N - 2 do
        FSubs[J] := FSubs[J + 1];
      FSubs[N - 1] := nil;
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
    if (FSubs[I] <> nil) and (FSubs[I].Ctrl <> nil) then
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
        TWinControl(Child).Color := FCurrent.Background;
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

procedure UiSubscribeControl(ACtrl: TWinControl);
begin
  if GThemeManager = nil then
    GThemeManager := TUiThemeManager.Create();
  GThemeManager.SubscribeControl(ACtrl);
end;

procedure UiUnsubscribeControl(ACtrl: TWinControl);
begin
  if GThemeManager <> nil then
    GThemeManager.UnsubscribeControl(ACtrl);
end;

end.
