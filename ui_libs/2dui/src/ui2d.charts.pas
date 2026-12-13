{
  2DUI Charts — Hardware-Accelerated Direct2D Data Visualization Controls
  Components: TLineChart, TBarChart, TPieChart (Pie & Donut), TGaugeControl, TSparkline
}
unit ui2d.charts;

interface

uses
  SysUtils,
  Math,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme;

type
  TChartSeries = record
    Name: string;
    Color: TColor;
    Values: array of Float64;
    FillArea: Boolean;
  end;

  TLineChart = class(TD2DPaintBox)
  private
    FTitle: string;
    FShowGrid: Boolean;
    FShowLegend: Boolean;
    FShowPoints: Boolean;
    FOuterBgColor: TColor;
    FSurfaceColor: TColor;
    FBorderColor: TColor;
    FCornerRadius: Float32;
    FShowBorder: Boolean;
    FShowShadow: Boolean;
    FSeries: array of TChartSeries;
    FLabels: array of string;
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ClearSeries;
    function AddSeries(const AName: string; AColor: TColor;
      const AValues: array of Float64; AFillArea: Boolean = False): Int32;
    procedure SetLabels(const ALabels: array of string);
    property Title: string read FTitle write FTitle;
    property ShowGrid: Boolean read FShowGrid write FShowGrid;
    property ShowLegend: Boolean read FShowLegend write FShowLegend;
    property ShowPoints: Boolean read FShowPoints write FShowPoints;
    property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    property ShowBorder: Boolean read FShowBorder write FShowBorder;
    property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;

  TBarItem = record
    LabelText: string;
    Value: Float64;
    Color: TColor;
  end;

  TBarChart = class(TD2DPaintBox)
  private
    FTitle: string;
    FShowGrid: Boolean;
    FShowValues: Boolean;
    FDefaultColor: TColor;
    FOuterBgColor: TColor;
    FSurfaceColor: TColor;
    FBorderColor: TColor;
    FCornerRadius: Float32;
    FShowBorder: Boolean;
    FShowShadow: Boolean;
    FBars: array of TBarItem;
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Clear;
    function AddBar(const ALabel: string; AValue: Float64; AColor: TColor = 0): Int32;
    property Title: string read FTitle write FTitle;
    property ShowGrid: Boolean read FShowGrid write FShowGrid;
    property ShowValues: Boolean read FShowValues write FShowValues;
    property DefaultColor: TColor read FDefaultColor write FDefaultColor;
    property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    property ShowBorder: Boolean read FShowBorder write FShowBorder;
    property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;

  TPieSlice = record
    LabelText: string;
    Value: Float64;
    Color: TColor;
  end;

  TPieChart = class(TD2DPaintBox)
  private
    FTitle: string;
    FDonutRatio: Float32;
    FCenterText: string;
    FOuterBgColor: TColor;
    FSurfaceColor: TColor;
    FBorderColor: TColor;
    FCornerRadius: Float32;
    FShowBorder: Boolean;
    FShowShadow: Boolean;
    FSlices: array of TPieSlice;
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Clear;
    function AddSlice(const ALabel: string; AValue: Float64; AColor: TColor): Int32;
    property Title: string read FTitle write FTitle;
    property DonutRatio: Float32 read FDonutRatio write FDonutRatio;
    property CenterText: string read FCenterText write FCenterText;
    property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    property ShowBorder: Boolean read FShowBorder write FShowBorder;
    property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;

  TGaugeControl = class(TD2DPaintBox)
  private
    FTitle: string;
    FUnitText: string;
    FMinVal: Float64;
    FMaxVal: Float64;
    FValue: Float64;
    FAccentColor: TColor;
    FWarnThreshold: Float64;
    FDangerThreshold: Float64;
    FOuterBgColor: TColor;
    FSurfaceColor: TColor;
    FBorderColor: TColor;
    FCornerRadius: Float32;
    FShowBorder: Boolean;
    FShowShadow: Boolean;
    procedure SetValue(AValue: Float64);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Title: string read FTitle write FTitle;
    property UnitText: string read FUnitText write FUnitText;
    property MinVal: Float64 read FMinVal write FMinVal;
    property MaxVal: Float64 read FMaxVal write FMaxVal;
    property Value: Float64 read FValue write SetValue;
    property AccentColor: TColor read FAccentColor write FAccentColor;
    property WarnThreshold: Float64 read FWarnThreshold write FWarnThreshold;
    property DangerThreshold: Float64 read FDangerThreshold write FDangerThreshold;
    property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    property ShowBorder: Boolean read FShowBorder write FShowBorder;
    property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;

  TSparkline = class(TD2DPaintBox)
  private
    FLineColor: TColor;
    FFillColor: TColor;
    FMaxPoints: Int32;
    FOuterBgColor: TColor;
    FSurfaceColor: TColor;
    FBorderColor: TColor;
    FCornerRadius: Float32;
    FShowBorder: Boolean;
    FShowShadow: Boolean;
    FValues: array of Float64;
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetValues(const AVals: array of Float64);
    procedure PushValue(AVal: Float64);
    property LineColor: TColor read FLineColor write FLineColor;
    property FillColor: TColor read FFillColor write FFillColor;
    property MaxPoints: Int32 read FMaxPoints write FMaxPoints;
    property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    property ShowBorder: Boolean read FShowBorder write FShowBorder;
    property ShowShadow: Boolean read FShowShadow write FShowShadow;
  end;

procedure Ui2DBeginCardFrame(ACtrl: TWinControl; D: TD2DCanvas; const Th: TUiTheme;
  W, H: Float32; AOuterBg, ASurfaceClr: TColor;
  ACornerRadius: Float32; AShowShadow: Boolean;
  out APad, ALeft, ATop, ARight, ABottom: Float32);

procedure Ui2DEndCardFrame(D: TD2DCanvas; const Th: TUiTheme;
  ALeft, ATop, ARight, ABottom: Float32; ABorderClr: TColor;
  ACornerRadius: Float32; AShowBorder: Boolean);

implementation

const
  CHART_TWO_PI = 6.283185307179586;

procedure Ui2DBeginCardFrame(ACtrl: TWinControl; D: TD2DCanvas; const Th: TUiTheme;
  W, H: Float32; AOuterBg, ASurfaceClr: TColor;
  ACornerRadius: Float32; AShowShadow: Boolean;
  out APad, ALeft, ATop, ARight, ABottom: Float32);
var
  OuterBg, SurfClr: TColor;
  Rad: Float32;
begin
  if AOuterBg <> 0 then OuterBg := AOuterBg else OuterBg := UiResolveParentBg(ACtrl);
  if ASurfaceClr <> 0 then SurfClr := ASurfaceClr else SurfClr := Th.Surface;
  if AShowShadow then APad := 2.0 else APad := 0.5;
  Rad := ACornerRadius;
  if Rad < 0.0 then Rad := 0.0;
  ALeft := APad;
  ATop := APad;
  ARight := W - APad;
  ABottom := H - APad;

  { Clear full HWND bounds to parent outer background so outside rounded corners never show artifacts }
  D.Clear(UiColorToD2D(OuterBg, 255));

  if AShowShadow and (Th.ShadowAlpha > 0) then
  begin
    D.FillRoundRect(ALeft + 1.0, ATop + 2.0, ARight + 1.0, ABottom + 2.0, Rad, Rad,
      D2DRGBA(0, 0, 0, UInt8(Th.ShadowAlpha div 2)));
    D.FillRoundRect(ALeft + 0.5, ATop + 1.0, ARight + 0.5, ABottom + 1.5, Rad, Rad,
      D2DRGBA(0, 0, 0, Th.ShadowAlpha));
  end;

  D.FillRoundRect(ALeft, ATop, ARight, ABottom, Rad, Rad, UiColorToD2D(SurfClr, 255));
  D.PushClip(ALeft + 1.0, ATop + 1.0, ARight - 1.0, ABottom - 1.0);
end;

procedure Ui2DEndCardFrame(D: TD2DCanvas; const Th: TUiTheme;
  ALeft, ATop, ARight, ABottom: Float32; ABorderClr: TColor;
  ACornerRadius: Float32; AShowBorder: Boolean);
var
  BordClr: TColor;
  Rad: Float32;
begin
  D.PopClip();
  if AShowBorder then
  begin
    if ABorderClr <> 0 then BordClr := ABorderClr else BordClr := Th.Border;
    Rad := ACornerRadius;
    if Rad < 0.0 then Rad := 0.0;
    D.DrawRoundRect(ALeft + 0.5, ATop + 0.5, ARight - 0.5, ABottom - 0.5,
      Rad, Rad, UiColorToD2D(BordClr, 255), 1.0);
  end;
end;

function FmtNumShort(V: Float64): string;
var
  I10: Int64;
  Whole, Dec: Int64;
begin
  if Abs(V) >= 100.0 then
    Exit(IntToStr(Trunc(V + 0.5)));
  I10 := Trunc(V * 10.0);
  Whole := I10 div 10;
  Dec := Abs(I10 mod 10);
  if Dec = 0 then
    Result := IntToStr(Whole)
  else
    Result := IntToStr(Whole) + '.' + IntToStr(Dec);
end;

{ TLineChart }

constructor TLineChart.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 420;
  Height := 240;
  FShowGrid := True;
  FShowLegend := True;
  FShowPoints := True;
  FOuterBgColor := 0;
  FSurfaceColor := 0;
  FBorderColor := 0;
  FCornerRadius := 8.0;
  FShowBorder := True;
  FShowShadow := True;
  SetLength(FSeries, 0);
  SetLength(FLabels, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TLineChart.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TLineChart.ClearSeries;
begin
  SetLength(FSeries, 0);
  Invalidate();
end;

function TLineChart.AddSeries(const AName: string; AColor: TColor;
  const AValues: array of Float64; AFillArea: Boolean = False): Int32;
var
  N, I: Int;
begin
  N := Length(FSeries);
  SetLength(FSeries, N + 1);
  FSeries[N].Name := AName;
  FSeries[N].Color := AColor;
  FSeries[N].FillArea := AFillArea;
  SetLength(FSeries[N].Values, Length(AValues));
  for I := 0 to Length(AValues) - 1 do
    FSeries[N].Values[I] := AValues[I];
  Invalidate();
  Result := Int32(N);
end;

procedure TLineChart.SetLabels(const ALabels: array of string);
var
  I: Int;
begin
  SetLength(FLabels, Length(ALabels));
  for I := 0 to Length(ALabels) - 1 do
    FLabels[I] := ALabels[I];
  Invalidate();
end;

procedure TLineChart.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Pad, FL, FT, FR, FB: Float32;
  PlotL, PlotT, PlotR, PlotB, PlotW, PlotH, Gy, X, Y: Float32;
  MinV, MaxV, SpanV, V: Float64;
  MaxLen, I, J, S, PolyN: Int;
  Pts, AreaPts: array of TD2DPoint;
  FirstV: Boolean;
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
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Ui2DBeginCardFrame(Self, D, Th, W, H, FOuterBgColor, FSurfaceColor,
      FCornerRadius, FShowShadow, Pad, FL, FT, FR, FB);
    try
      PlotL := FL + 44.0;
      PlotR := FR - 14.0;
      if FTitle <> '' then
      begin
        D.DrawText(FTitle, FL + 12.0, FT + 6.0, FR - 12.0, FT + 30.0, UiColorToD2D(Th.TextPrimary, 255),
          Th.FontName, 11.0, True);
        PlotT := FT + 36.0;
      end
      else
        PlotT := FT + 14.0;
      PlotB := FB - 26.0;
      PlotW := PlotR - PlotL;
      PlotH := PlotB - PlotT;
      if (PlotW < 20.0) or (PlotH < 20.0) then Exit;

      MinV := 0.0;
      MaxV := 10.0;
      MaxLen := 0;
      FirstV := True;
      for S := 0 to Length(FSeries) - 1 do
      begin
        if Length(FSeries[S].Values) > MaxLen then MaxLen := Length(FSeries[S].Values);
        for I := 0 to Length(FSeries[S].Values) - 1 do
        begin
          V := FSeries[S].Values[I];
          if FirstV then begin MinV := V; MaxV := V; FirstV := False; end
          else
          begin
            if V < MinV then MinV := V;
            if V > MaxV then MaxV := V;
          end;
        end;
      end;
      if MinV > 0.0 then MinV := 0.0;
      SpanV := MaxV - MinV;
      if SpanV <= 0.0001 then SpanV := 1.0;

      if FShowGrid then
      begin
        for I := 0 to 4 do
        begin
          Gy := PlotT + PlotH * (Float32(I) / 4.0);
          D.DrawLine(PlotL, Gy, PlotR, Gy, UiColorToD2D(Th.Border, 120), 1.0, ddsDash);
          V := MaxV - SpanV * (Float64(I) / 4.0);
          D.DrawText(FmtNumShort(V), FL + 2.0, Gy - 8.0, PlotL - 6.0, Gy + 8.0,
            UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.5, False, False, dtaRight, dvaMiddle, False);
        end;
      end;

      D.DrawLine(PlotL, PlotB, PlotR, PlotB, UiColorToD2D(Th.Border, 255), 1.0);

      for I := 0 to Length(FLabels) - 1 do
      begin
        if Length(FLabels) > 1 then
          X := PlotL + PlotW * (Float32(I) / Float32(Length(FLabels) - 1))
        else
          X := PlotL + PlotW * 0.5;
        D.DrawText(FLabels[I], X - 26.0, PlotB + 4.0, X + 26.0, FB - 2.0,
          UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.5, False, False, dtaCenter, dvaTop, False);
      end;

      for S := 0 to Length(FSeries) - 1 do
      begin
        PolyN := Length(FSeries[S].Values);
        if PolyN < 1 then Continue;
        SetLength(Pts, PolyN);
        for I := 0 to PolyN - 1 do
        begin
          if PolyN > 1 then
            X := PlotL + PlotW * (Float32(I) / Float32(PolyN - 1))
          else
            X := PlotL + PlotW * 0.5;
          Y := PlotB - Float32((FSeries[S].Values[I] - MinV) / SpanV) * PlotH;
          Pts[I] := D2DPt(X, Y);
        end;

        if FSeries[S].FillArea and (PolyN >= 2) then
        begin
          SetLength(AreaPts, PolyN + 2);
          for I := 0 to PolyN - 1 do AreaPts[I] := Pts[I];
          AreaPts[PolyN] := D2DPt(Pts[PolyN - 1].X, PlotB);
          AreaPts[PolyN + 1] := D2DPt(Pts[0].X, PlotB);
          D.FillPolygon(AreaPts, UiColorToD2D(FSeries[S].Color, 48));
        end;

        if PolyN >= 2 then
          D.DrawPolyline(Pts, UiColorToD2D(FSeries[S].Color, 255), 2.2);

        if FShowPoints then
          for I := 0 to PolyN - 1 do
            D.FillEllipse(Pts[I].X, Pts[I].Y, 3.5, 3.5, UiColorToD2D(FSeries[S].Color, 255));
      end;

      if FShowLegend and (Length(FSeries) > 0) then
      begin
        X := PlotR - 8.0;
        for J := Length(FSeries) - 1 downto 0 do
        begin
          X := X - 84.0;
          if X < PlotL + 80.0 then Break;
          D.FillRoundRect(X, FT + 10.0, X + 10.0, FT + 20.0, 2.0, 2.0, UiColorToD2D(FSeries[J].Color, 255));
          D.DrawText(FSeries[J].Name, X + 14.0, FT + 7.0, X + 82.0, FT + 24.0,
            UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.5, False);
        end;
      end;
    finally
      Ui2DEndCardFrame(D, Th, FL, FT, FR, FB, FBorderColor, FCornerRadius, FShowBorder);
    end;
  finally
    D.EndPaint();
  end;
end;

{ TBarChart }

constructor TBarChart.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 380;
  Height := 240;
  FShowGrid := True;
  FShowValues := True;
  FDefaultColor := RGB(59, 130, 246);
  FOuterBgColor := 0;
  FSurfaceColor := 0;
  FBorderColor := 0;
  FCornerRadius := 8.0;
  FShowBorder := True;
  FShowShadow := True;
  SetLength(FBars, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TBarChart.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TBarChart.Clear;
begin
  SetLength(FBars, 0);
  Invalidate();
end;

function TBarChart.AddBar(const ALabel: string; AValue: Float64; AColor: TColor = 0): Int32;
var
  N: Int;
begin
  N := Length(FBars);
  SetLength(FBars, N + 1);
  FBars[N].LabelText := ALabel;
  FBars[N].Value := AValue;
  if AColor = 0 then FBars[N].Color := FDefaultColor else FBars[N].Color := AColor;
  Invalidate();
  Result := Int32(N);
end;

procedure TBarChart.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Pad, FL, FT, FR, FB: Float32;
  PlotL, PlotT, PlotR, PlotB, PlotW, PlotH, SlotW, BarW, Bx, By, Gy: Float32;
  MaxV: Float64;
  I, N: Int;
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
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Ui2DBeginCardFrame(Self, D, Th, W, H, FOuterBgColor, FSurfaceColor,
      FCornerRadius, FShowShadow, Pad, FL, FT, FR, FB);
    try
      PlotL := FL + 40.0;
      PlotR := FR - 12.0;
      if FTitle <> '' then
      begin
        D.DrawText(FTitle, FL + 12.0, FT + 6.0, FR - 12.0, FT + 30.0, UiColorToD2D(Th.TextPrimary, 255),
          Th.FontName, 11.0, True);
        PlotT := FT + 36.0;
      end
      else
        PlotT := FT + 16.0;
      PlotB := FB - 26.0;
      PlotW := PlotR - PlotL;
      PlotH := PlotB - PlotT;
      N := Length(FBars);
      if (N <= 0) or (PlotW < 20.0) or (PlotH < 20.0) then Exit;

      MaxV := 1.0;
      for I := 0 to N - 1 do
        if FBars[I].Value > MaxV then MaxV := FBars[I].Value;

      if FShowGrid then
        for I := 0 to 4 do
        begin
          Gy := PlotT + PlotH * (Float32(I) / 4.0);
          D.DrawLine(PlotL, Gy, PlotR, Gy, UiColorToD2D(Th.Border, 115), 1.0, ddsDash);
          D.DrawText(FmtNumShort(MaxV * (1.0 - Float64(I) / 4.0)), FL + 2.0, Gy - 8.0, PlotL - 6.0, Gy + 8.0,
            UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.5, False, False, dtaRight, dvaMiddle, False);
        end;

      D.DrawLine(PlotL, PlotB, PlotR, PlotB, UiColorToD2D(Th.Border, 255), 1.0);

      SlotW := PlotW / Float32(N);
      BarW := SlotW * 0.56;
      if BarW > 48.0 then BarW := 48.0;
      if BarW < 6.0 then BarW := 6.0;

      for I := 0 to N - 1 do
      begin
        Bx := PlotL + SlotW * Float32(I) + (SlotW - BarW) * 0.5;
        By := PlotB - Float32(FBars[I].Value / MaxV) * PlotH;
        if By > PlotB - 2.0 then By := PlotB - 2.0;
        D.FillRoundRect(Bx, By, Bx + BarW, PlotB, 4.0, 4.0, UiColorToD2D(FBars[I].Color, 255));
        if FShowValues then
          D.DrawText(FmtNumShort(FBars[I].Value), Bx - 6.0, By - 16.0, Bx + BarW + 6.0, By - 1.0,
            UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 8.5, True, False, dtaCenter, dvaBottom, False);
        D.DrawText(FBars[I].LabelText, Bx - 12.0, PlotB + 4.0, Bx + BarW + 12.0, FB - 2.0,
          UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 8.5, False, False, dtaCenter, dvaTop, False);
      end;
    finally
      Ui2DEndCardFrame(D, Th, FL, FT, FR, FB, FBorderColor, FCornerRadius, FShowBorder);
    end;
  finally
    D.EndPaint();
  end;
end;

{ TPieChart }

constructor TPieChart.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 220;
  FDonutRatio := 0.52;
  FCenterText := '';
  FOuterBgColor := 0;
  FSurfaceColor := 0;
  FBorderColor := 0;
  FCornerRadius := 8.0;
  FShowBorder := True;
  FShowShadow := True;
  SetLength(FSlices, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TPieChart.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TPieChart.Clear;
begin
  SetLength(FSlices, 0);
  Invalidate();
end;

function TPieChart.AddSlice(const ALabel: string; AValue: Float64; AColor: TColor): Int32;
var
  N: Int;
begin
  if AValue < 0.0 then AValue := 0.0;
  N := Length(FSlices);
  SetLength(FSlices, N + 1);
  FSlices[N].LabelText := ALabel;
  FSlices[N].Value := AValue;
  FSlices[N].Color := AColor;
  Invalidate();
  Result := Int32(N);
end;

procedure TPieChart.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  SurfClr: TColor;
  W, H, Pad, FL, FT, FR, FB, Cx, Cy, Rad, InnerR, CurA, SweepA, A, Ly: Float32;
  Total: Float64;
  I, K, Segs, Pct: Int;
  Poly: array of TD2DPoint;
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
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    if FSurfaceColor <> 0 then SurfClr := FSurfaceColor else SurfClr := Th.Surface;
    Ui2DBeginCardFrame(Self, D, Th, W, H, FOuterBgColor, SurfClr,
      FCornerRadius, FShowShadow, Pad, FL, FT, FR, FB);
    try
      if FTitle <> '' then
        D.DrawText(FTitle, FL + 12.0, FT + 6.0, FR - 12.0, FT + 30.0, UiColorToD2D(Th.TextPrimary, 255),
          Th.FontName, 11.0, True);

      Total := 0.0;
      for I := 0 to Length(FSlices) - 1 do
        Total := Total + FSlices[I].Value;
      if Total <= 0.0 then Exit;

      Rad := ((FB - FT) - 48.0) * 0.45;
      if ((FR - FL) * 0.56 - 24.0) * 0.5 < Rad then Rad := ((FR - FL) * 0.56 - 24.0) * 0.5;
      if Rad < 16.0 then Rad := 16.0;
      Cx := FL + 16.0 + Rad + 6.0;
      Cy := FT + 32.0 + ((FB - FT) - 36.0) * 0.5;

      CurA := -CHART_TWO_PI * 0.25;
      for I := 0 to Length(FSlices) - 1 do
      begin
        SweepA := Float32(FSlices[I].Value / Total) * CHART_TWO_PI;
        Segs := Trunc((SweepA / CHART_TWO_PI) * 48.0) + 4;
        SetLength(Poly, Segs + 2);
        Poly[0] := D2DPt(Cx, Cy);
        for K := 0 to Segs do
        begin
          A := CurA + SweepA * (Float32(K) / Float32(Segs));
          Poly[K + 1] := D2DPt(Cx + Float32(Cos(A)) * Rad, Cy + Float32(Sin(A)) * Rad);
        end;
        D.FillPolygon(Poly, UiColorToD2D(FSlices[I].Color, 255));
        CurA := CurA + SweepA;
      end;

      if FDonutRatio > 0.05 then
      begin
        InnerR := Rad * FDonutRatio;
        D.FillEllipse(Cx, Cy, InnerR, InnerR, UiColorToD2D(SurfClr, 255));
        if FCenterText <> '' then
          D.DrawText(FCenterText, Cx - InnerR, Cy - 14.0, Cx + InnerR, Cy + 14.0,
            UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 10.5, True, False, dtaCenter, dvaMiddle, False);
      end;

      Ly := FT + 42.0;
      for I := 0 to Length(FSlices) - 1 do
      begin
        if Ly + 20.0 > FB then Break;
        Pct := Trunc((FSlices[I].Value / Total) * 100.0 + 0.5);
        D.FillRoundRect(Cx + Rad + 18.0, Ly + 3.0, Cx + Rad + 28.0, Ly + 13.0, 2.0, 2.0,
          UiColorToD2D(FSlices[I].Color, 255));
        D.DrawText(FSlices[I].LabelText + ' (' + IntToStr(Pct) + '%)',
          Cx + Rad + 34.0, Ly, FR - 8.0, Ly + 18.0,
          UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 9.0, False);
        Ly := Ly + 22.0;
      end;
    finally
      Ui2DEndCardFrame(D, Th, FL, FT, FR, FB, FBorderColor, FCornerRadius, FShowBorder);
    end;
  finally
    D.EndPaint();
  end;
end;

{ TGaugeControl }

constructor TGaugeControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 180;
  FTitle := 'Load';
  FUnitText := '%';
  FMinVal := 0.0;
  FMaxVal := 100.0;
  FValue := 62.0;
  FAccentColor := RGB(37, 99, 235);
  FWarnThreshold := 75.0;
  FDangerThreshold := 90.0;
  FOuterBgColor := 0;
  FSurfaceColor := 0;
  FBorderColor := 0;
  FCornerRadius := 8.0;
  FShowBorder := True;
  FShowShadow := True;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TGaugeControl.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TGaugeControl.SetValue(AValue: Float64);
begin
  if AValue < FMinVal then AValue := FMinVal;
  if AValue > FMaxVal then AValue := FMaxVal;
  FValue := AValue;
  Invalidate();
end;

procedure TGaugeControl.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Pad, FL, FT, FR, FB, Cx, Cy, Rad, Frac, StartA, SpanA, A0, A1, ValA: Float32;
  ActiveClr: TColor;
  I, Segs, ActiveSegs: Int32;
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
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Ui2DBeginCardFrame(Self, D, Th, W, H, FOuterBgColor, FSurfaceColor,
      FCornerRadius, FShowShadow, Pad, FL, FT, FR, FB);
    try
      if FTitle <> '' then
        D.DrawText(FTitle, FL + 8.0, FT + 6.0, FR - 8.0, FT + 26.0, UiColorToD2D(Th.TextSecondary, 255),
          Th.FontName, 10.0, True, False, dtaCenter, dvaMiddle, False);

      Cx := (FL + FR) * 0.5;
      Cy := FT + (FB - FT) * 0.58;
      if (FR - FL) < (FB - FT) then
        Rad := ((FR - FL) - 34.0) * 0.42
      else
        Rad := ((FB - FT) - 44.0) * 0.45;
      if Rad < 20.0 then Rad := 20.0;

      StartA := (150.0 / 360.0) * CHART_TWO_PI;
      SpanA := (240.0 / 360.0) * CHART_TWO_PI;
      Segs := 40;
      for I := 0 to Segs - 1 do
      begin
        A0 := StartA + SpanA * (Float32(I) / Float32(Segs));
        A1 := StartA + SpanA * (Float32(I + 1) / Float32(Segs));
        D.DrawLine(
          Cx + Float32(Cos(A0)) * Rad, Cy + Float32(Sin(A0)) * Rad,
          Cx + Float32(Cos(A1)) * Rad, Cy + Float32(Sin(A1)) * Rad,
          UiColorToD2D(Th.SurfaceAlt, 255), 10.0
        );
      end;

      if FMaxVal > FMinVal then
        Frac := Float32((FValue - FMinVal) / (FMaxVal - FMinVal))
      else
        Frac := 0.0;
      if Frac < 0.0 then Frac := 0.0;
      if Frac > 1.0 then Frac := 1.0;

      if FValue >= FDangerThreshold then ActiveClr := Th.Danger
      else if FValue >= FWarnThreshold then ActiveClr := Th.Warning
      else ActiveClr := FAccentColor;

      ActiveSegs := Trunc(Float32(Segs) * Frac);
      for I := 0 to ActiveSegs - 1 do
      begin
        A0 := StartA + SpanA * (Float32(I) / Float32(Segs));
        A1 := StartA + SpanA * (Float32(I + 1) / Float32(Segs));
        D.DrawLine(
          Cx + Float32(Cos(A0)) * Rad, Cy + Float32(Sin(A0)) * Rad,
          Cx + Float32(Cos(A1)) * Rad, Cy + Float32(Sin(A1)) * Rad,
          UiColorToD2D(ActiveClr, 255), 10.0
        );
      end;

      ValA := StartA + SpanA * Frac;
      D.DrawLine(Cx, Cy, Cx + Float32(Cos(ValA)) * (Rad - 10.0), Cy + Float32(Sin(ValA)) * (Rad - 10.0),
        UiColorToD2D(Th.TextPrimary, 255), 2.5);
      D.FillEllipse(Cx, Cy, 5.0, 5.0, UiColorToD2D(ActiveClr, 255));

      D.DrawText(FmtNumShort(FValue) + FUnitText, FL + 8.0, Cy + 10.0, FR - 8.0, FB - 6.0,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 14.0, True, False, dtaCenter, dvaMiddle, False);
    finally
      Ui2DEndCardFrame(D, Th, FL, FT, FR, FB, FBorderColor, FCornerRadius, FShowBorder);
    end;
  finally
    D.EndPaint();
  end;
end;

{ TSparkline }

constructor TSparkline.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 48;
  FLineColor := RGB(37, 99, 235);
  FFillColor := RGB(59, 130, 246);
  FMaxPoints := 32;
  FOuterBgColor := 0;
  FSurfaceColor := 0;
  FBorderColor := 0;
  FCornerRadius := 6.0;
  FShowBorder := True;
  FShowShadow := False;
  SetLength(FValues, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TSparkline.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TSparkline.SetValues(const AVals: array of Float64);
var
  I: Int;
begin
  SetLength(FValues, Length(AVals));
  for I := 0 to Length(AVals) - 1 do FValues[I] := AVals[I];
  Invalidate();
end;

procedure TSparkline.PushValue(AVal: Float64);
var
  I, N: Int;
begin
  N := Length(FValues);
  if (FMaxPoints > 1) and (N >= FMaxPoints) then
  begin
    for I := 0 to N - 2 do FValues[I] := FValues[I + 1];
    FValues[N - 1] := AVal;
  end
  else
  begin
    SetLength(FValues, N + 1);
    FValues[N] := AVal;
  end;
  Invalidate();
end;

procedure TSparkline.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Pad, FL, FT, FR, FB, InnerPad, X, Y: Float32;
  MinV, MaxV, SpanV: Float64;
  I, N: Int;
  Pts, AreaPts: array of TD2DPoint;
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
    W := Float32(ClientWidth); if W < 10.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 10.0 then H := Float32(PH);
    Ui2DBeginCardFrame(Self, D, Th, W, H, FOuterBgColor, FSurfaceColor,
      FCornerRadius, FShowShadow, Pad, FL, FT, FR, FB);
    try
      N := Length(FValues);
      if N < 2 then Exit;
      MinV := FValues[0];
      MaxV := FValues[0];
      for I := 1 to N - 1 do
      begin
        if FValues[I] < MinV then MinV := FValues[I];
        if FValues[I] > MaxV then MaxV := FValues[I];
      end;
      SpanV := MaxV - MinV;
      if SpanV <= 0.0001 then SpanV := 1.0;

      InnerPad := 6.0;
      SetLength(Pts, N);
      SetLength(AreaPts, N + 2);
      for I := 0 to N - 1 do
      begin
        X := (FL + InnerPad) + ((FR - FL) - InnerPad * 2.0) * (Float32(I) / Float32(N - 1));
        Y := (FB - InnerPad) - Float32((FValues[I] - MinV) / SpanV) * ((FB - FT) - InnerPad * 2.0);
        Pts[I] := D2DPt(X, Y);
        AreaPts[I] := Pts[I];
      end;
      AreaPts[N] := D2DPt(Pts[N - 1].X, FB - InnerPad);
      AreaPts[N + 1] := D2DPt(Pts[0].X, FB - InnerPad);
      D.FillPolygon(AreaPts, UiColorToD2D(FFillColor, 55));
      D.DrawPolyline(Pts, UiColorToD2D(FLineColor, 255), 2.0);
      D.FillEllipse(Pts[N - 1].X, Pts[N - 1].Y, 3.2, 3.2, UiColorToD2D(FLineColor, 255));
    finally
      Ui2DEndCardFrame(D, Th, FL, FT, FR, FB, FBorderColor, FCornerRadius, FShowBorder);
    end;
  finally
    D.EndPaint();
  end;
end;

end.
