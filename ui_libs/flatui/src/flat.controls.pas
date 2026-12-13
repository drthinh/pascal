{
  FlatUI Controls — Modern Theme-Aware Flat Controls & Rounded Widgets
  Components: TFlatButton, TFlatSwitch, TFlatCard, TFlatBadge,
              TFlatProgressBar, TFlatRingProgress, TFlatSearchBox
}
unit flat.controls;

interface

uses
  SysUtils,
  Math,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.d2d,
  ui.theme;

type
  TFlatVariant = (
    fvPrimary,
    fvSecondary,
    fvOutline,
    fvGhost,
    fvSuccess,
    fvWarning,
    fvDanger
  );

  TFlatButton = class(TWinControl)
  private
    FVariant: TFlatVariant;
    FRadius: Int32;
    FHover: Boolean;
    FPressed: Boolean;
    procedure SetVariant(AValue: TFlatVariant);
    procedure SetRadius(AValue: Int32);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Variant: TFlatVariant read FVariant write SetVariant;
    property Radius: Int32 read FRadius write SetRadius;
  end;

  TFlatSwitch = class(TWinControl)
  private
    FChecked: Boolean;
    FHover: Boolean;
    FOnChange: TNotifyEvent;
    procedure SetChecked(AValue: Boolean);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Toggle;
    property Checked: Boolean read FChecked write SetChecked;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFlatCard = class(TPanel)
  private
    FTitle: string;
    FSubtitle: string;
    FRadius: Int32;
    FAccentColor: TColor;
    FShowAccentBar: Boolean;
    FPadding: Int32;
    procedure SetTitle(const AValue: string);
    procedure SetSubtitle(const AValue: string);
    procedure SetRadius(AValue: Int32);
    procedure SetAccentColor(AValue: TColor);
    procedure SetShowAccentBar(AValue: Boolean);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Title: string read FTitle write SetTitle;
    property Subtitle: string read FSubtitle write SetSubtitle;
    property Radius: Int32 read FRadius write SetRadius;
    property AccentColor: TColor read FAccentColor write SetAccentColor;
    property ShowAccentBar: Boolean read FShowAccentBar write SetShowAccentBar;
    property Padding: Int32 read FPadding write FPadding;
  end;

  TFlatBadge = class(TWinControl)
  private
    FVariant: TFlatVariant;
    FRadius: Int32;
    procedure SetVariant(AValue: TFlatVariant);
    procedure SetRadius(AValue: Int32);
  protected
    procedure DoPaint; override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Variant: TFlatVariant read FVariant write SetVariant;
    property Radius: Int32 read FRadius write SetRadius;
  end;

  TFlatProgressBar = class(TWinControl)
  private
    FMin: Int32;
    FMax: Int32;
    FPosition: Int32;
    FVariant: TFlatVariant;
    FRadius: Int32;
    FShowPercent: Boolean;
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    procedure SetPosition(AValue: Int32);
    procedure SetVariant(AValue: TFlatVariant);
    procedure SetShowPercent(AValue: Boolean);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Min: Int32 read FMin write SetMin;
    property Max: Int32 read FMax write SetMax;
    property Position: Int32 read FPosition write SetPosition;
    property Variant: TFlatVariant read FVariant write SetVariant;
    property Radius: Int32 read FRadius write FRadius;
    property ShowPercent: Boolean read FShowPercent write SetShowPercent;
  end;

  TFlatRingProgress = class(TD2DPaintBox)
  private
    FPosition: Float32;
    FMax: Float32;
    FThickness: Float32;
    FAccentColor: TColor;
    FSubLabel: string;
    procedure SetPosition(AValue: Float32);
    procedure SetMax(AValue: Float32);
    procedure SetThickness(AValue: Float32);
    procedure SetAccentColor(AValue: TColor);
    procedure SetSubLabel(const AValue: string);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Position: Float32 read FPosition write SetPosition;
    property Max: Float32 read FMax write SetMax;
    property Thickness: Float32 read FThickness write SetThickness;
    property AccentColor: TColor read FAccentColor write SetAccentColor;
    property SubLabel: string read FSubLabel write SetSubLabel;
  end;

  TFlatSearchBox = class;

  TFlatInnerEdit = class(TEdit)
  private
    [Weak] FOwnerBox: TFlatSearchBox;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);
  end;

  TFlatSearchBox = class(TWinControl)
  private
    FEdit: TFlatInnerEdit;
    FPlaceholder: string;
    FOnChange: TNotifyEvent;
    FOnSearch: TNotifyEvent;
    function GetSearchText(): string;
    procedure SetSearchText(const AValue: string);
    procedure SetPlaceholder(const AValue: string);
  protected
    procedure DoPaint; override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure FireChange;
    procedure FireSearch;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Realign; override;
    procedure Clear;
    property Text: string read GetSearchText write SetSearchText;
    property Placeholder: string read FPlaceholder write SetPlaceholder;
    property EditControl: TFlatInnerEdit read FEdit;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnSearch: TNotifyEvent read FOnSearch write FOnSearch;
  end;

implementation

const
  LOCAL_VK_RETURN = 13;
  LOCAL_TWO_PI    = 6.283185307179586;

function VariantAccentColor(AVar: TFlatVariant; const AT: TUiTheme): TColor;
begin
  case AVar of
    fvSuccess: Result := AT.Success;
    fvWarning: Result := AT.Warning;
    fvDanger:  Result := AT.Danger;
  else
    Result := AT.Primary;
  end;
end;

{ TFlatButton }

constructor TFlatButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 120;
  Height := 34;
  CustomPaint := True;
  DoubleBuffered := True;
  Cursor := crHandPoint;
  FVariant := fvPrimary;
  FRadius := 6;
  FHover := False;
  FPressed := False;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatButton.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatButton.SetVariant(AValue: TFlatVariant);
begin
  if FVariant <> AValue then begin FVariant := AValue; Invalidate(); end;
end;

procedure TFlatButton.SetRadius(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  if FRadius <> AValue then begin FRadius := AValue; Invalidate(); end;
end;

procedure TFlatButton.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TFlatButton.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then
  begin
    FHover := True;
    Invalidate();
  end;
end;

procedure TFlatButton.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    FPressed := True;
    Invalidate();
  end;
end;

procedure TFlatButton.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Inside: Boolean;
begin
  inherited DoMouseUp(AButton, AX, AY);
  Inside := (AX >= 0) and (AX < ClientWidth) and (AY >= 0) and (AY < ClientHeight);
  if AButton = mbLeft then
  begin
    FPressed := False;
    Invalidate();
    if Inside and Enabled then
      Click();
  end;
end;

procedure TFlatButton.DoMouseLeave;
begin
  inherited DoMouseLeave();
  FHover := False;
  FPressed := False;
  Invalidate();
end;

procedure TFlatButton.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H, R: Int32;
  ParentBg, FillClr, BorderClr, TextClr: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  if Self.Parent <> nil then ParentBg := Self.Parent.Color else ParentBg := Th.Background;

  FillClr := Th.Primary;
  BorderClr := Th.Primary;
  TextClr := Th.TextOnAccent;

  case FVariant of
    fvSecondary:
      begin
        FillClr := Th.SurfaceAlt;
        BorderClr := Th.Border;
        TextClr := Th.TextPrimary;
        if FPressed then FillClr := UiDarkenColor(Th.SurfaceAlt, 0.12)
        else if FHover then FillClr := Th.SurfaceHover;
      end;
    fvOutline:
      begin
        FillClr := Th.Surface;
        BorderClr := Th.Primary;
        TextClr := Th.Primary;
        if FPressed then FillClr := UiBlendColor(Th.Surface, Th.Primary, 0.22)
        else if FHover then FillClr := UiBlendColor(Th.Surface, Th.Primary, 0.10);
      end;
    fvGhost:
      begin
        FillClr := ParentBg;
        BorderClr := ParentBg;
        TextClr := Th.TextPrimary;
        if FPressed then
        begin
          FillClr := Th.SurfaceAlt;
          BorderClr := Th.Border;
        end
        else if FHover then
        begin
          FillClr := Th.SurfaceHover;
          BorderClr := Th.SurfaceHover;
        end;
      end;
  else
    begin
      FillClr := VariantAccentColor(FVariant, Th);
      if FPressed then FillClr := UiDarkenColor(FillClr, 0.18)
      else if FHover then FillClr := UiLightenColor(FillClr, 0.12);
      BorderClr := FillClr;
      TextClr := Th.TextOnAccent;
    end;
  end;

  if not Enabled then
  begin
    FillClr := Th.SurfaceAlt;
    BorderClr := Th.Border;
    TextClr := Th.TextSecondary;
  end;

  C.Brush.Color := ParentBg;
  C.FillRect(0, 0, W, H);
  R := FRadius * 2;
  if R > H then R := H;
  C.Brush.Color := FillClr;
  C.Pen.Color := BorderClr;
  C.Pen.Width := 1;
  C.RoundRect(0, 0, W, H, R, R);

  C.Font.Name := Th.FontName;
  C.Font.Size := Th.FontSize;
  C.Font.Bold := (FVariant = fvPrimary);
  C.Font.Color := TextClr;
  C.TextRect(4, 0, W - 4, H, Caption, DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
end;

{ TFlatSwitch }

constructor TFlatSwitch.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 140;
  Height := 28;
  CustomPaint := True;
  DoubleBuffered := True;
  Cursor := crHandPoint;
  FChecked := False;
  FHover := False;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatSwitch.Destroy;
begin
  FOnChange := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatSwitch.SetChecked(AValue: Boolean);
var
  Ev: TNotifyEvent;
begin
  if FChecked <> AValue then
  begin
    FChecked := AValue;
    Invalidate();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TFlatSwitch.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TFlatSwitch.Toggle;
begin
  Checked := not FChecked;
end;

procedure TFlatSwitch.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TFlatSwitch.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and Enabled and
     (AX >= 0) and (AX < ClientWidth) and (AY >= 0) and (AY < ClientHeight) then
  begin
    Toggle();
    Click();
  end;
end;

procedure TFlatSwitch.DoMouseLeave;
begin
  inherited DoMouseLeave();
  FHover := False;
  Invalidate();
end;

procedure TFlatSwitch.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H, TrackW, TrackH, TrackY, KnobD, KnobX, KnobY: Int32;
  ParentBg, TrackClr, KnobClr: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  if Self.Parent <> nil then ParentBg := Self.Parent.Color else ParentBg := Th.Background;

  C.Brush.Color := ParentBg;
  C.FillRect(0, 0, W, H);

  TrackW := 42;
  TrackH := 22;
  TrackY := (H - TrackH) div 2;
  if FChecked then
  begin
    TrackClr := Th.Primary;
    if FHover then TrackClr := Th.PrimaryHover;
  end
  else
  begin
    TrackClr := Th.Border;
    if FHover then TrackClr := UiDarkenColor(Th.Border, 0.15);
  end;

  C.Brush.Color := TrackClr;
  C.Pen.Color := TrackClr;
  C.RoundRect(2, TrackY, 2 + TrackW, TrackY + TrackH, TrackH, TrackH);

  KnobD := TrackH - 6;
  KnobY := TrackY + 3;
  if FChecked then KnobX := 2 + TrackW - KnobD - 3 else KnobX := 5;
  KnobClr := Th.Surface;
  if FChecked then KnobClr := Th.TextOnAccent;
  C.Brush.Color := KnobClr;
  C.Pen.Color := KnobClr;
  C.Ellipse(KnobX, KnobY, KnobX + KnobD, KnobY + KnobD);

  if Caption <> '' then
  begin
    C.Font.Name := Th.FontName;
    C.Font.Size := Th.FontSize;
    C.Font.Color := Th.TextPrimary;
      C.TextRect(TrackW + 10, 0, W, H, Caption, DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
  end;
end;

{ TFlatCard }

constructor TFlatCard.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 240;
  Height := 160;
  CustomPaint := True;
  DoubleBuffered := True;
  FRadius := 10;
  FAccentColor := RGB(37, 99, 235);
  FShowAccentBar := True;
  FPadding := 14;
  Color := UiCurrentTheme().Surface;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatCard.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatCard.SetTitle(const AValue: string);
begin
  FTitle := AValue;
  Invalidate();
end;

procedure TFlatCard.SetSubtitle(const AValue: string);
begin
  FSubtitle := AValue;
  Invalidate();
end;

procedure TFlatCard.SetRadius(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  FRadius := AValue;
  Invalidate();
end;

procedure TFlatCard.SetAccentColor(AValue: TColor);
begin
  FAccentColor := AValue;
  Invalidate();
end;

procedure TFlatCard.SetShowAccentBar(AValue: Boolean);
begin
  FShowAccentBar := AValue;
  Invalidate();
end;

procedure TFlatCard.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H, R, TopY: Int32;
  ParentBg: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  Color := Th.Surface;
  if Self.Parent <> nil then ParentBg := Self.Parent.Color else ParentBg := Th.Background;

  C.Brush.Color := ParentBg;
  C.FillRect(0, 0, W, H);

  R := FRadius * 2;
  C.Brush.Color := Th.Surface;
  C.Pen.Color := Th.Border;
  C.Pen.Width := 1;
  C.RoundRect(0, 0, W - 1, H - 1, R, R);

  if FShowAccentBar then
  begin
    C.Brush.Color := FAccentColor;
    C.FillRect(4, 1, W - 5, 4);
  end;

  TopY := 12;
  if FTitle <> '' then
  begin
    C.Font.Name := Th.FontName;
    C.Font.Size := Th.FontSize + 1;
    C.Font.Bold := True;
    C.Font.Color := Th.TextPrimary;
    C.TextOut(FPadding, TopY, FTitle);
    TopY := TopY + 22;
  end;
  if FSubtitle <> '' then
  begin
    C.Font.Name := Th.FontName;
    C.Font.Size := Th.FontSize - 1;
    C.Font.Bold := False;
    C.Font.Color := Th.TextSecondary;
    C.TextOut(FPadding, TopY, FSubtitle);
  end;
end;

{ TFlatBadge }

constructor TFlatBadge.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 82;
  Height := 24;
  CustomPaint := True;
  DoubleBuffered := True;
  FVariant := fvPrimary;
  FRadius := 12;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatBadge.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatBadge.SetVariant(AValue: TFlatVariant);
begin
  FVariant := AValue;
  Invalidate();
end;

procedure TFlatBadge.SetRadius(AValue: Int32);
begin
  FRadius := AValue;
  Invalidate();
end;

procedure TFlatBadge.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TFlatBadge.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H, R: Int32;
  ParentBg, Accent, Bg, Fg: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  if Self.Parent <> nil then ParentBg := Self.Parent.Color else ParentBg := Th.Background;
  C.Brush.Color := ParentBg;
  C.FillRect(0, 0, W, H);

  Accent := VariantAccentColor(FVariant, Th);
  if FVariant = fvSecondary then
  begin
    Bg := Th.SurfaceAlt;
    Fg := Th.TextSecondary;
  end
  else
  begin
    Bg := UiBlendColor(Th.Surface, Accent, 0.18);
    Fg := Accent;
  end;
  R := FRadius * 2;
  if R > H then R := H;
  C.Brush.Color := Bg;
  C.Pen.Color := UiBlendColor(Bg, Accent, 0.35);
  C.RoundRect(0, 0, W, H, R, R);

  C.Font.Name := Th.FontName;
  C.Font.Size := 8;
  C.Font.Bold := True;
  C.Font.Color := Fg;
  C.TextRect(4, 0, W - 4, H, Caption, DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
end;

{ TFlatProgressBar }

constructor TFlatProgressBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 220;
  Height := 16;
  CustomPaint := True;
  DoubleBuffered := True;
  FMin := 0;
  FMax := 100;
  FPosition := 40;
  FVariant := fvPrimary;
  FRadius := 8;
  FShowPercent := True;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatProgressBar.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatProgressBar.SetMin(AValue: Int32);
begin
  FMin := AValue;
  Invalidate();
end;

procedure TFlatProgressBar.SetMax(AValue: Int32);
begin
  if AValue <= FMin then AValue := FMin + 1;
  FMax := AValue;
  Invalidate();
end;

procedure TFlatProgressBar.SetPosition(AValue: Int32);
begin
  if AValue < FMin then AValue := FMin;
  if AValue > FMax then AValue := FMax;
  if FPosition <> AValue then begin FPosition := AValue; Invalidate(); end;
end;

procedure TFlatProgressBar.SetVariant(AValue: TFlatVariant);
begin
  FVariant := AValue;
  Invalidate();
end;

procedure TFlatProgressBar.SetShowPercent(AValue: Boolean);
begin
  FShowPercent := AValue;
  Invalidate();
end;

procedure TFlatProgressBar.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H, R, FillW, Pct: Int32;
  ParentBg, Accent: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  if Self.Parent <> nil then ParentBg := Self.Parent.Color else ParentBg := Th.Background;
  C.Brush.Color := ParentBg;
  C.FillRect(0, 0, W, H);

  R := FRadius * 2;
  if R > H then R := H;
  C.Brush.Color := Th.SurfaceAlt;
  C.Pen.Color := Th.Border;
  C.RoundRect(0, 0, W, H, R, R);

  Pct := ((FPosition - FMin) * 100) div (FMax - FMin);
  if Pct < 0 then Pct := 0;
  if Pct > 100 then Pct := 100;
  FillW := (W * Pct) div 100;
  Accent := VariantAccentColor(FVariant, Th);
  if FillW >= 4 then
  begin
    C.Brush.Color := Accent;
    C.Pen.Color := Accent;
    C.RoundRect(0, 0, FillW, H, R, R);
  end;

  if FShowPercent and (H >= 14) then
  begin
    C.Font.Name := Th.FontName;
    C.Font.Size := 8;
    C.Font.Bold := True;
    if Pct >= 55 then C.Font.Color := Th.TextOnAccent else C.Font.Color := Th.TextPrimary;
      C.TextRect(0, 0, W, H, IntToStr(Pct) + '%', DT_CENTER or DT_VCENTER or DT_SINGLELINE);
  end;
end;

{ TFlatRingProgress }

constructor TFlatRingProgress.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 120;
  Height := 120;
  FPosition := 65.0;
  FMax := 100.0;
  FThickness := 10.0;
  FAccentColor := RGB(37, 99, 235);
  FSubLabel := '';
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatRingProgress.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatRingProgress.SetPosition(AValue: Float32);
begin
  if AValue < 0.0 then AValue := 0.0;
  if AValue > FMax then AValue := FMax;
  FPosition := AValue;
  Invalidate();
end;

procedure TFlatRingProgress.SetMax(AValue: Float32);
begin
  if AValue <= 0.0 then AValue := 1.0;
  FMax := AValue;
  Invalidate();
end;

procedure TFlatRingProgress.SetThickness(AValue: Float32);
begin
  if AValue < 2.0 then AValue := 2.0;
  FThickness := AValue;
  Invalidate();
end;

procedure TFlatRingProgress.SetAccentColor(AValue: TColor);
begin
  FAccentColor := AValue;
  Invalidate();
end;

procedure TFlatRingProgress.SetSubLabel(const AValue: string);
begin
  FSubLabel := AValue;
  Invalidate();
end;

procedure TFlatRingProgress.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  Th: TUiTheme;
  D: TD2DCanvas;
  W, H, Cx, Cy, Rad, Frac, StartA, SweepA, A0, A1, X0, Y0, X1, Y1: Float32;
  Segs, I: Int32;
  Pct: Int32;
  PctStr: string;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := D2D;

  if (D <> nil) and D.BeginPaint(Handle, EffectiveDpi(), PW, PH) then
  begin
    try
      D.Clear(UiColorToD2D(Th.Surface, 255));
      W := Float32(ClientWidth);
      H := Float32(ClientHeight);
      if W < 20.0 then W := Float32(PW);
      if H < 20.0 then H := Float32(PH);
      Cx := W * 0.5;
      Cy := H * 0.5;
      if W < H then Rad := (W - FThickness - 8.0) * 0.5
      else Rad := (H - FThickness - 8.0) * 0.5;
      if Rad < 6.0 then Rad := 6.0;

      D.DrawEllipse(Cx, Cy, Rad, Rad, UiColorToD2D(Th.SurfaceAlt, 255), FThickness);

      Frac := FPosition / FMax;
      if Frac < 0.0 then Frac := 0.0;
      if Frac > 1.0 then Frac := 1.0;
      Segs := Trunc(48.0 * Frac);
      if Segs >= 1 then
      begin
        StartA := -LOCAL_TWO_PI * 0.25;
        SweepA := LOCAL_TWO_PI * Frac;
        for I := 0 to Segs - 1 do
        begin
          A0 := StartA + SweepA * (Float32(I) / Float32(Segs));
          A1 := StartA + SweepA * (Float32(I + 1) / Float32(Segs));
          X0 := Cx + Float32(Cos(A0)) * Rad;
          Y0 := Cy + Float32(Sin(A0)) * Rad;
          X1 := Cx + Float32(Cos(A1)) * Rad;
          Y1 := Cy + Float32(Sin(A1)) * Rad;
          D.DrawLine(X0, Y0, X1, Y1, UiColorToD2D(FAccentColor, 255), FThickness);
        end;
      end;

      Pct := Trunc(Frac * 100.0 + 0.5);
      PctStr := IntToStr(Pct) + '%';
      if FSubLabel <> '' then
      begin
        D.DrawText(PctStr, 4.0, Cy - 18.0, W - 4.0, Cy + 6.0,
          UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 14.0, True, False, dtaCenter, dvaMiddle, False);
        D.DrawText(FSubLabel, 4.0, Cy + 4.0, W - 4.0, Cy + 24.0,
          UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 9.0, False, False, dtaCenter, dvaMiddle, False);
      end
      else
        D.DrawText(PctStr, 4.0, Cy - 14.0, W - 4.0, Cy + 14.0,
          UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 14.0, True, False, dtaCenter, dvaMiddle, False);
    finally
      D.EndPaint();
    end;
  end
  else
  begin
    Color := Th.Surface;
    inherited DoPaint();
  end;
end;

{ TFlatInnerEdit }

constructor TFlatInnerEdit.CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);
begin
  inherited Create(AOwner);
  FOwnerBox := ABox;
end;

procedure TFlatInnerEdit.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  inherited GetWindowParams(AClassName, AExStyle, AStyle, AParentHwnd);
  AExStyle := 0;
end;

procedure TFlatInnerEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
  if (ANotifyCode = EN_CHANGE) and (FOwnerBox <> nil) then
    FOwnerBox.FireChange();
end;

procedure TFlatInnerEdit.HandleKeyDown(AVKey: UInt16);
begin
  inherited HandleKeyDown(AVKey);
  if (AVKey = LOCAL_VK_RETURN) and (FOwnerBox <> nil) then
    FOwnerBox.FireSearch();
end;

{ TFlatSearchBox }

constructor TFlatSearchBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 240;
  Height := 32;
  CustomPaint := True;
  DoubleBuffered := True;
  FPlaceholder := 'Search...';
  FEdit := TFlatInnerEdit.CreateWithOwner(Self, Self);
  FEdit.Parent := Self;
  FEdit.SetBounds(10, 5, Width - 36, 22);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatSearchBox.Destroy;
begin
  FOnChange := nil;
  FOnSearch := nil;
  if FEdit <> nil then FEdit.FOwnerBox := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatSearchBox.Realign;
var
  EW, EH: Int32;
begin
  if (Handle = nil) or (FEdit = nil) then Exit;
  EW := ClientWidth - 38;
  if EW < 40 then EW := 40;
  EH := ClientHeight - 10;
  if EH < 18 then EH := 18;
  FEdit.SetBounds(10, 5, EW, EH);
end;

function TFlatSearchBox.GetSearchText(): string;
begin
  if FEdit <> nil then Result := FEdit.Text else Result := '';
end;

procedure TFlatSearchBox.SetSearchText(const AValue: string);
begin
  if FEdit <> nil then FEdit.Text := AValue;
  Invalidate();
end;

procedure TFlatSearchBox.SetPlaceholder(const AValue: string);
begin
  FPlaceholder := AValue;
  Invalidate();
end;

procedure TFlatSearchBox.Clear;
begin
  if FEdit <> nil then FEdit.Text := '';
  Invalidate();
  FireSearch();
end;

procedure TFlatSearchBox.FireChange;
var
  Ev: TNotifyEvent;
begin
  Invalidate();
  Ev := FOnChange;
  if Assigned(Ev) then Ev(Self);
end;

procedure TFlatSearchBox.FireSearch;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnSearch;
  if Assigned(Ev) then Ev(Self);
end;

procedure TFlatSearchBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and (AX >= ClientWidth - 26) and (AX <= ClientWidth) then
  begin
    if Text <> '' then Clear() else FireSearch();
  end
  else if FEdit <> nil then
    FEdit.SetFocus();
end;

procedure TFlatSearchBox.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H: Int32;
  ParentBg: TColor;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  if FEdit <> nil then
  begin
    FEdit.Color := Th.Surface;
    FEdit.Font.Color := Th.TextPrimary;
  end;
  if Self.Parent <> nil then ParentBg := Self.Parent.Color else ParentBg := Th.Background;
  C.Brush.Color := ParentBg;
  C.FillRect(0, 0, W, H);

  C.Brush.Color := Th.Surface;
  C.Pen.Color := Th.Border;
  C.RoundRect(0, 0, W, H, 12, 12);

  C.Font.Name := Th.FontName;
  C.Font.Size := Th.FontSize;
  C.Font.Color := Th.TextSecondary;
  if Text <> '' then
    C.TextRect(W - 26, 0, W - 4, H, 'x', DT_CENTER or DT_VCENTER or DT_SINGLELINE)
  else
    C.TextRect(W - 26, 0, W - 4, H, '>', DT_CENTER or DT_VCENTER or DT_SINGLELINE);
end;

end.
