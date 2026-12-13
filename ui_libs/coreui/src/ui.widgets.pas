{
  CoreUI Meaning-Rich Widgets — TUiDivider, TUiSectionHeader, TUiKpiTile, TUiEmptyState
  Hardware-accelerated Direct2D rendering blended seamlessly onto parent surfaces.
}
unit ui.widgets;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme;

type
  TUiDivider = class(TD2DPaintBox)
  private
    FLabel: string;
    FVertical: Boolean;
    procedure SetLabelText(const AValue: string);
    procedure SetVertical(AValue: Boolean);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property LabelText: string read FLabel write SetLabelText;
    property Vertical: Boolean read FVertical write SetVertical;
  end;

  TUiSectionHeader = class(TD2DPaintBox)
  private
    FTitle: string;
    FSubtitle: string;
    FAccentColor: TColor;
    procedure SetTitle(const AValue: string);
    procedure SetSubtitle(const AValue: string);
    procedure SetAccentColor(AValue: TColor);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Title: string read FTitle write SetTitle;
    property Subtitle: string read FSubtitle write SetSubtitle;
    property AccentColor: TColor read FAccentColor write SetAccentColor;
  end;

  TUiKpiTile = class(TD2DPaintBox)
  private
    FTitle: string;
    FValueText: string;
    FDeltaText: string;
    FHintText: string;
    FAccentColor: TColor;
    FPositiveDelta: Boolean;
    FHover: Boolean;
    procedure SetTitle(const AValue: string);
    procedure SetValueText(const AValue: string);
    procedure SetDeltaText(const AValue: string);
    procedure SetHintText(const AValue: string);
    procedure SetAccentColor(AValue: TColor);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseLeave; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Title: string read FTitle write SetTitle;
    property ValueText: string read FValueText write SetValueText;
    property DeltaText: string read FDeltaText write SetDeltaText;
    property HintText: string read FHintText write SetHintText;
    property AccentColor: TColor read FAccentColor write SetAccentColor;
    property PositiveDelta: Boolean read FPositiveDelta write FPositiveDelta;
  end;

  TUiEmptyState = class(TD2DPaintBox)
  private
    FBadgeSymbol: string;
    FTitle: string;
    FDescription: string;
    procedure SetBadgeSymbol(const AValue: string);
    procedure SetTitle(const AValue: string);
    procedure SetDescription(const AValue: string);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property BadgeSymbol: string read FBadgeSymbol write SetBadgeSymbol;
    property Title: string read FTitle write SetTitle;
    property Description: string read FDescription write SetDescription;
  end;

implementation

{ TUiDivider }

constructor TUiDivider.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 20;
  FLabel := '';
  FVertical := False;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TUiDivider.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TUiDivider.SetLabelText(const AValue: string);
begin
  FLabel := AValue;
  Invalidate();
end;

procedure TUiDivider.SetVertical(AValue: Boolean);
begin
  FVertical := AValue;
  Invalidate();
end;

procedure TUiDivider.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, MidY, MidX, Tw, ThText: Float32;
  OuterBg: TColor;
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
    W := Float32(ClientWidth); if W < 4.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 4.0 then H := Float32(PH);

    if FVertical then
    begin
      MidX := W * 0.5;
      D.DrawLine(MidX, 2.0, MidX, H - 2.0, UiColorToD2D(Th.Border, 200), 1.0);
    end
    else
    begin
      MidY := H * 0.5;
      if FLabel = '' then
        D.DrawLine(0.0, MidY, W, MidY, UiColorToD2D(Th.Border, 200), 1.0)
      else
      begin
        if D.MeasureText(FLabel, W - 40.0, H, Tw, ThText, Th.FontName, 8.5, True, False, False) then
        begin
          MidX := W * 0.5;
          D.DrawLine(0.0, MidY, MidX - Tw * 0.5 - 10.0, MidY, UiColorToD2D(Th.Border, 200), 1.0);
          D.DrawLine(MidX + Tw * 0.5 + 10.0, MidY, W, MidY, UiColorToD2D(Th.Border, 200), 1.0);
          D.DrawText(FLabel, MidX - Tw * 0.5 - 6.0, 0.0, MidX + Tw * 0.5 + 6.0, H,
            UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.5, True, False, dtaCenter, dvaMiddle, False);
        end
        else
          D.DrawLine(0.0, MidY, W, MidY, UiColorToD2D(Th.Border, 200), 1.0);
      end;
    end;
  finally
    D.EndPaint();
  end;
end;

{ TUiSectionHeader }

constructor TUiSectionHeader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 360;
  Height := 48;
  FTitle := 'Section';
  FSubtitle := '';
  FAccentColor := 0;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TUiSectionHeader.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TUiSectionHeader.SetTitle(const AValue: string);
begin
  FTitle := AValue;
  Invalidate();
end;

procedure TUiSectionHeader.SetSubtitle(const AValue: string);
begin
  FSubtitle := AValue;
  Invalidate();
end;

procedure TUiSectionHeader.SetAccentColor(AValue: TColor);
begin
  FAccentColor := AValue;
  Invalidate();
end;

procedure TUiSectionHeader.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H: Float32;
  OuterBg, Acc: TColor;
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
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    if FAccentColor <> 0 then Acc := FAccentColor else Acc := Th.Primary;

    D.PushClip(0.0, 0.0, W, H);
    if H > 16.0 then
      D.FillRoundRect(0.0, 6.0, 4.0, H - 8.0, 2.0, 2.0, UiColorToD2D(Acc, 255));
    if (FSubtitle <> '') and (H >= 40.0) then
    begin
      D.DrawText(FTitle, 12.0, 4.0, W - 8.0, 26.0, UiColorToD2D(Th.TextPrimary, 255),
        Th.FontName, 13.0, True, False, dtaLeft, dvaMiddle, False);
      D.DrawText(FSubtitle, 12.0, 26.0, W - 8.0, H - 4.0, UiColorToD2D(Th.TextSecondary, 255),
        Th.FontName, 9.5, False, False, dtaLeft, dvaTop, False);
    end
    else
      D.DrawText(FTitle, 12.0, 2.0, W - 8.0, H - 4.0, UiColorToD2D(Th.TextPrimary, 255),
        Th.FontName, 13.0, True, False, dtaLeft, dvaMiddle, False);
    D.DrawLine(0.0, H - 1.5, W, H - 1.5, UiColorToD2D(Th.Border, 180), 1.0);
    D.PopClip();
  finally
    D.EndPaint();
  end;
end;

{ TUiKpiTile }

constructor TUiKpiTile.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 220;
  Height := 112;
  FTitle := 'Metric';
  FValueText := '0';
  FDeltaText := '';
  FHintText := '';
  FAccentColor := 0;
  FPositiveDelta := True;
  FHover := False;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TUiKpiTile.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TUiKpiTile.SetTitle(const AValue: string); begin FTitle := AValue; Invalidate(); end;
procedure TUiKpiTile.SetValueText(const AValue: string); begin FValueText := AValue; Invalidate(); end;
procedure TUiKpiTile.SetDeltaText(const AValue: string); begin FDeltaText := AValue; Invalidate(); end;
procedure TUiKpiTile.SetHintText(const AValue: string); begin FHintText := AValue; Invalidate(); end;
procedure TUiKpiTile.SetAccentColor(AValue: TColor); begin FAccentColor := AValue; Invalidate(); end;

procedure TUiKpiTile.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TUiKpiTile.DoMouseLeave;
begin
  inherited DoMouseLeave();
  FHover := False;
  Invalidate();
end;

procedure TUiKpiTile.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Rad, Pad: Float32;
  OuterBg, Acc, DeltaClr, BordClr: TColor;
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
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    if FAccentColor <> 0 then Acc := FAccentColor else Acc := Th.Primary;
    Rad := Float32(Th.Radius);
    if Rad < 4.0 then Rad := 4.0;
    Pad := 2.0;

    if Th.ShadowAlpha > 0 then
      D.FillRoundRect(Pad + 1.0, Pad + 2.0, W - Pad + 1.0, H - Pad + 2.0, Rad, Rad,
        D2DRGBA(0, 0, 0, Th.ShadowAlpha));

    D.FillRoundRect(Pad, Pad, W - Pad, H - Pad, Rad, Rad, UiColorToD2D(Th.Surface, 255));
    D.FillRoundRect(Pad + 10.0, Pad + 12.0, Pad + 14.0, Pad + 30.0, 2.0, 2.0, UiColorToD2D(Acc, 255));

    D.DrawText(FTitle, Pad + 22.0, Pad + 10.0, W - Pad - 12.0, Pad + 32.0,
      UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 10.0, True, False, dtaLeft, dvaMiddle, False);

    D.DrawText(FValueText, Pad + 14.0, Pad + 36.0, W - Pad - 92.0, Pad + 76.0,
      UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 21.0, True, False, dtaLeft, dvaMiddle, False);

    if FDeltaText <> '' then
    begin
      if FPositiveDelta then DeltaClr := Th.Success else DeltaClr := Th.Danger;
      D.FillRoundRect(W - Pad - 86.0, Pad + 44.0, W - Pad - 12.0, Pad + 68.0, 11.0, 11.0,
        UiColorToD2D(UiBlendColor(Th.Surface, DeltaClr, 0.16), 255));
      D.DrawText(FDeltaText, W - Pad - 84.0, Pad + 44.0, W - Pad - 14.0, Pad + 68.0,
        UiColorToD2D(DeltaClr, 255), Th.FontName, 9.0, True, False, dtaCenter, dvaMiddle, False);
    end;

    if FHintText <> '' then
      D.DrawText(FHintText, Pad + 14.0, H - Pad - 26.0, W - Pad - 12.0, H - Pad - 6.0,
        UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.8, False, False, dtaLeft, dvaMiddle, False);

    if FHover then BordClr := Acc else BordClr := Th.Border;
    D.DrawRoundRect(Pad + 0.5, Pad + 0.5, W - Pad - 0.5, H - Pad - 0.5, Rad, Rad,
      UiColorToD2D(BordClr, 255), 1.0);
  finally
    D.EndPaint();
  end;
end;

{ TUiEmptyState }

constructor TUiEmptyState.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 200;
  FBadgeSymbol := 'i';
  FTitle := 'Nothing to display';
  FDescription := 'Add items or adjust your current filter.';
  UiThemeManager().SubscribeControl(Self);
end;

destructor TUiEmptyState.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TUiEmptyState.SetBadgeSymbol(const AValue: string); begin FBadgeSymbol := AValue; Invalidate(); end;
procedure TUiEmptyState.SetTitle(const AValue: string); begin FTitle := AValue; Invalidate(); end;
procedure TUiEmptyState.SetDescription(const AValue: string); begin FDescription := AValue; Invalidate(); end;

procedure TUiEmptyState.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Cx, Cy: Float32;
  OuterBg: TColor;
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
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    D.FillRoundRect(2.0, 2.0, W - 2.0, H - 2.0, Float32(Th.Radius), Float32(Th.Radius),
      UiColorToD2D(Th.Surface, 255));
    D.DrawRoundRect(2.5, 2.5, W - 2.5, H - 2.5, Float32(Th.Radius), Float32(Th.Radius),
      UiColorToD2D(Th.Border, 255), 1.0);

    Cx := W * 0.5;
    Cy := H * 0.36;
    D.FillEllipse(Cx, Cy, 24.0, 24.0, UiColorToD2D(Th.AccentSubtle, 255));
    D.DrawEllipse(Cx, Cy, 24.0, 24.0, UiColorToD2D(Th.Primary, 160), 1.5);
    D.DrawText(FBadgeSymbol, Cx - 20.0, Cy - 18.0, Cx + 20.0, Cy + 18.0,
      UiColorToD2D(Th.Primary, 255), Th.FontName, 16.0, True, False, dtaCenter, dvaMiddle, False);

    D.DrawText(FTitle, 16.0, Cy + 34.0, W - 16.0, Cy + 60.0,
      UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 12.0, True, False, dtaCenter, dvaMiddle, False);
    D.DrawText(FDescription, 24.0, Cy + 62.0, W - 24.0, H - 12.0,
      UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 9.5, False, False, dtaCenter, dvaTop, True);
  finally
    D.EndPaint();
  end;
end;

end.
