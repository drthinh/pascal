{
  2DUI Interactive Scene — Pan/Zoom Direct2D Canvas with Retained Shape Nodes & Hit-Testing
}
unit ui2d.scene;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme,
  ui2d.charts;

type
  TSceneNodeKind = (snRect, snRoundRect, snEllipse, snLine, snText);

  TSceneNode = record
    Id: Int32;
    Kind: TSceneNodeKind;
    X: Float32;
    Y: Float32;
    W: Float32;
    H: Float32;
    Radius: Float32;
    StrokeWidth: Float32;
    FillColor: TColor;
    StrokeColor: TColor;
    FillAlpha: UInt8;
    LabelText: string;
    Tag: Int64;
    Selected: Boolean;
  end;

  TSceneNodeEvent = procedure(Sender: TObject; ANodeIndex: Int32) of object;

  TCanvas2DScene = class(TD2DPaintBox)
  private
    FNodes: array of TSceneNode;
    FPanX: Float32;
    FPanY: Float32;
    FZoom: Float32;
    FShowGrid: Boolean;
    FSelectedIndex: Int32;
    FDragging: Boolean;
    FDragStartX: Int32;
    FDragStartY: Int32;
    FDragStartPanX: Float32;
    FDragStartPanY: Float32;
    FDragMoved: Boolean;
    FOuterBgColor: TColor;
    FSurfaceColor: TColor;
    FBorderColor: TColor;
    FCornerRadius: Float32;
    FShowBorder: Boolean;
    FShowShadow: Boolean;
    FOnNodeClick: TSceneNodeEvent;
    procedure SetZoom(AValue: Float32);
    procedure SetShowGrid(AValue: Boolean);
  protected
    procedure DoPaint; override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseWheel(ADelta, AX, AY: Int32); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ClearNodes;
    function NodeCount(): Int32;
    function AddRect(AX, AY, AW, AH: Float32; AFill, AStroke: TColor;
      const ALabel: string = ''; ATag: Int64 = 0): Int32;
    function AddRoundRect(AX, AY, AW, AH, ARadius: Float32; AFill, AStroke: TColor;
      const ALabel: string = ''; ATag: Int64 = 0): Int32;
    function AddEllipse(ACx, ACy, ARx, ARy: Float32; AFill, AStroke: TColor;
      const ALabel: string = ''; ATag: Int64 = 0): Int32;
    function AddLine(AX1, AY1, AX2, AY2: Float32; AStroke: TColor;
      AWidth: Float32 = 2.0): Int32;
    function AddText(AX, AY, AW, AH: Float32; const AText: string; AColor: TColor): Int32;
    function HitTest(AScreenX, AScreenY: Int32): Int32;
    procedure SelectNode(AIndex: Int32);
    procedure ZoomBy(AFactor: Float32);
    procedure ResetView;
    property PanX: Float32 read FPanX write FPanX;
    property PanY: Float32 read FPanY write FPanY;
    property Zoom: Float32 read FZoom write SetZoom;
    property ShowGrid: Boolean read FShowGrid write SetShowGrid;
    property SelectedIndex: Int32 read FSelectedIndex;
    property OuterBackgroundColor: TColor read FOuterBgColor write FOuterBgColor;
    property SurfaceColor: TColor read FSurfaceColor write FSurfaceColor;
    property BorderColor: TColor read FBorderColor write FBorderColor;
    property CornerRadius: Float32 read FCornerRadius write FCornerRadius;
    property ShowBorder: Boolean read FShowBorder write FShowBorder;
    property ShowShadow: Boolean read FShowShadow write FShowShadow;
    property OnNodeClick: TSceneNodeEvent read FOnNodeClick write FOnNodeClick;
  end;

implementation

constructor TCanvas2DScene.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 480;
  Height := 320;
  FPanX := 0.0;
  FPanY := 0.0;
  FZoom := 1.0;
  FShowGrid := True;
  FSelectedIndex := -1;
  FDragging := False;
  FDragMoved := False;
  FOuterBgColor := 0;
  FSurfaceColor := 0;
  FBorderColor := 0;
  FCornerRadius := 6.0;
  FShowBorder := True;
  FShowShadow := True;
  SetLength(FNodes, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TCanvas2DScene.Destroy;
begin
  FOnNodeClick := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TCanvas2DScene.SetZoom(AValue: Float32);
begin
  if AValue < 0.25 then AValue := 0.25;
  if AValue > 4.0 then AValue := 4.0;
  FZoom := AValue;
  Invalidate();
end;

procedure TCanvas2DScene.SetShowGrid(AValue: Boolean);
begin
  FShowGrid := AValue;
  Invalidate();
end;

procedure TCanvas2DScene.ClearNodes;
begin
  SetLength(FNodes, 0);
  FSelectedIndex := -1;
  Invalidate();
end;

function TCanvas2DScene.NodeCount(): Int32;
begin
  Result := Int32(Length(FNodes));
end;

function TCanvas2DScene.AddRect(AX, AY, AW, AH: Float32; AFill, AStroke: TColor;
  const ALabel: string = ''; ATag: Int64 = 0): Int32;
var
  N: Int;
begin
  N := Length(FNodes);
  SetLength(FNodes, N + 1);
  FNodes[N].Id := Int32(N);
  FNodes[N].Kind := snRect;
  FNodes[N].X := AX; FNodes[N].Y := AY; FNodes[N].W := AW; FNodes[N].H := AH;
  FNodes[N].Radius := 0.0; FNodes[N].StrokeWidth := 1.5;
  FNodes[N].FillColor := AFill; FNodes[N].StrokeColor := AStroke;
  FNodes[N].FillAlpha := 230; FNodes[N].LabelText := ALabel;
  FNodes[N].Tag := ATag; FNodes[N].Selected := False;
  Invalidate();
  Result := Int32(N);
end;

function TCanvas2DScene.AddRoundRect(AX, AY, AW, AH, ARadius: Float32; AFill, AStroke: TColor;
  const ALabel: string = ''; ATag: Int64 = 0): Int32;
var
  N: Int;
begin
  N := Length(FNodes);
  SetLength(FNodes, N + 1);
  FNodes[N].Id := Int32(N);
  FNodes[N].Kind := snRoundRect;
  FNodes[N].X := AX; FNodes[N].Y := AY; FNodes[N].W := AW; FNodes[N].H := AH;
  FNodes[N].Radius := ARadius; FNodes[N].StrokeWidth := 1.5;
  FNodes[N].FillColor := AFill; FNodes[N].StrokeColor := AStroke;
  FNodes[N].FillAlpha := 230; FNodes[N].LabelText := ALabel;
  FNodes[N].Tag := ATag; FNodes[N].Selected := False;
  Invalidate();
  Result := Int32(N);
end;

function TCanvas2DScene.AddEllipse(ACx, ACy, ARx, ARy: Float32; AFill, AStroke: TColor;
  const ALabel: string = ''; ATag: Int64 = 0): Int32;
var
  N: Int;
begin
  N := Length(FNodes);
  SetLength(FNodes, N + 1);
  FNodes[N].Id := Int32(N);
  FNodes[N].Kind := snEllipse;
  FNodes[N].X := ACx - ARx; FNodes[N].Y := ACy - ARy;
  FNodes[N].W := ARx * 2.0; FNodes[N].H := ARy * 2.0;
  FNodes[N].Radius := 0.0; FNodes[N].StrokeWidth := 1.5;
  FNodes[N].FillColor := AFill; FNodes[N].StrokeColor := AStroke;
  FNodes[N].FillAlpha := 230; FNodes[N].LabelText := ALabel;
  FNodes[N].Tag := ATag; FNodes[N].Selected := False;
  Invalidate();
  Result := Int32(N);
end;

function TCanvas2DScene.AddLine(AX1, AY1, AX2, AY2: Float32; AStroke: TColor;
  AWidth: Float32 = 2.0): Int32;
var
  N: Int;
begin
  N := Length(FNodes);
  SetLength(FNodes, N + 1);
  FNodes[N].Id := Int32(N);
  FNodes[N].Kind := snLine;
  FNodes[N].X := AX1; FNodes[N].Y := AY1; FNodes[N].W := AX2; FNodes[N].H := AY2;
  FNodes[N].Radius := 0.0; FNodes[N].StrokeWidth := AWidth;
  FNodes[N].FillColor := AStroke; FNodes[N].StrokeColor := AStroke;
  FNodes[N].FillAlpha := 255; FNodes[N].LabelText := '';
  FNodes[N].Tag := 0; FNodes[N].Selected := False;
  Invalidate();
  Result := Int32(N);
end;

function TCanvas2DScene.AddText(AX, AY, AW, AH: Float32; const AText: string; AColor: TColor): Int32;
var
  N: Int;
begin
  N := Length(FNodes);
  SetLength(FNodes, N + 1);
  FNodes[N].Id := Int32(N);
  FNodes[N].Kind := snText;
  FNodes[N].X := AX; FNodes[N].Y := AY; FNodes[N].W := AW; FNodes[N].H := AH;
  FNodes[N].Radius := 0.0; FNodes[N].StrokeWidth := 1.0;
  FNodes[N].FillColor := AColor; FNodes[N].StrokeColor := AColor;
  FNodes[N].FillAlpha := 255; FNodes[N].LabelText := AText;
  FNodes[N].Tag := 0; FNodes[N].Selected := False;
  Invalidate();
  Result := Int32(N);
end;

function TCanvas2DScene.HitTest(AScreenX, AScreenY: Int32): Int32;
var
  Wx, Wy: Float32;
  I: Int;
  Nd: TSceneNode;
begin
  Wx := (Float32(AScreenX) - FPanX) / FZoom;
  Wy := (Float32(AScreenY) - FPanY) / FZoom;
  for I := Length(FNodes) - 1 downto 0 do
  begin
    Nd := FNodes[I];
    if (Nd.Kind = snLine) or (Nd.Kind = snText) then Continue;
    if (Wx >= Nd.X) and (Wx <= Nd.X + Nd.W) and (Wy >= Nd.Y) and (Wy <= Nd.Y + Nd.H) then
      Exit(Int32(I));
  end;
  Result := -1;
end;

procedure TCanvas2DScene.SelectNode(AIndex: Int32);
var
  I: Int;
begin
  FSelectedIndex := AIndex;
  for I := 0 to Length(FNodes) - 1 do
    FNodes[I].Selected := (Int32(I) = AIndex);
  Invalidate();
end;

procedure TCanvas2DScene.ZoomBy(AFactor: Float32);
begin
  Zoom := FZoom * AFactor;
end;

procedure TCanvas2DScene.ResetView;
begin
  FPanX := 0.0;
  FPanY := 0.0;
  FZoom := 1.0;
  Invalidate();
end;

procedure TCanvas2DScene.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    FDragging := True;
    FDragMoved := False;
    FDragStartX := AX;
    FDragStartY := AY;
    FDragStartPanX := FPanX;
    FDragStartPanY := FPanY;
  end;
end;

procedure TCanvas2DScene.DoMouseMove(AX, AY: Int32);
var
  Dx, Dy: Int32;
begin
  inherited DoMouseMove(AX, AY);
  if FDragging then
  begin
    Dx := AX - FDragStartX;
    Dy := AY - FDragStartY;
    if (Abs(Dx) > 3) or (Abs(Dy) > 3) then
    begin
      FDragMoved := True;
      FPanX := FDragStartPanX + Float32(Dx);
      FPanY := FDragStartPanY + Float32(Dy);
      Invalidate();
    end;
  end;
end;

procedure TCanvas2DScene.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Hit: Int32;
  Ev: TSceneNodeEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    FDragging := False;
    if not FDragMoved then
    begin
      Hit := HitTest(AX, AY);
      SelectNode(Hit);
      Ev := FOnNodeClick;
      if Assigned(Ev) then Ev(Self, Hit);
    end;
  end;
end;

procedure TCanvas2DScene.DoMouseWheel(ADelta, AX, AY: Int32);
var
  Factor, OldZoom, NewZoom, Wx, Wy: Float32;
begin
  inherited DoMouseWheel(ADelta, AX, AY);
  if ADelta = 0 then Exit;
  OldZoom := FZoom;
  if ADelta > 0 then Factor := 1.12 else Factor := 1.0 / 1.12;
  NewZoom := OldZoom * Factor;
  if NewZoom < 0.25 then NewZoom := 0.25;
  if NewZoom > 4.0 then NewZoom := 4.0;
  if Abs(NewZoom - OldZoom) > 0.0001 then
  begin
    Wx := (Float32(AX) - FPanX) / OldZoom;
    Wy := (Float32(AY) - FPanY) / OldZoom;
    FZoom := NewZoom;
    FPanX := Float32(AX) - Wx * FZoom;
    FPanY := Float32(AY) - Wy * FZoom;
    Invalidate();
  end;
end;

procedure TCanvas2DScene.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Pad, FL, FT, FR, FB, Gx, Gy, Step: Float32;
  I: Int;
  Nd: TSceneNode;
  StrokeClr: TD2DColor;
  Sw: Float32;
  Mat: TD2DMatrix3x2;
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
      if FShowGrid then
      begin
        Step := 24.0 * FZoom;
        if Step < 8.0 then Step := 8.0;
        Gx := FPanX - Float32(Trunc(FPanX / Step)) * Step;
        if Gx < FL then Gx := Gx + Step;
        while Gx < FR do
        begin
          D.DrawLine(Gx, FT, Gx, FB, UiColorToD2D(Th.Border, 65), 1.0);
          Gx := Gx + Step;
        end;
        Gy := FPanY - Float32(Trunc(FPanY / Step)) * Step;
        if Gy < FT then Gy := Gy + Step;
        while Gy < FB do
        begin
          D.DrawLine(FL, Gy, FR, Gy, UiColorToD2D(Th.Border, 65), 1.0);
          Gy := Gy + Step;
        end;
      end;

      Mat.M11 := FZoom; Mat.M12 := 0.0;
      Mat.M21 := 0.0;   Mat.M22 := FZoom;
      Mat.DX := FPanX;  Mat.DY := FPanY;
      D.SetTransform(Mat);

      for I := 0 to Length(FNodes) - 1 do
      begin
        Nd := FNodes[I];
        if Nd.Selected then
        begin
          StrokeClr := UiColorToD2D(Th.FocusRing, 255);
          Sw := Nd.StrokeWidth + 1.5;
        end
        else
        begin
          StrokeClr := UiColorToD2D(Nd.StrokeColor, 255);
          Sw := Nd.StrokeWidth;
        end;

        case Nd.Kind of
          snRect:
            begin
              D.FillRect(Nd.X, Nd.Y, Nd.X + Nd.W, Nd.Y + Nd.H, UiColorToD2D(Nd.FillColor, Nd.FillAlpha));
              D.DrawRect(Nd.X, Nd.Y, Nd.X + Nd.W, Nd.Y + Nd.H, StrokeClr, Sw);
              if Nd.LabelText <> '' then
                D.DrawText(Nd.LabelText, Nd.X + 4.0, Nd.Y + 4.0, Nd.X + Nd.W - 4.0, Nd.Y + Nd.H - 4.0,
                  UiColorToD2D(Th.TextOnAccent, 255), Th.FontName, 10.0, True, False, dtaCenter, dvaMiddle, True);
            end;
          snRoundRect:
            begin
              D.FillRoundRect(Nd.X, Nd.Y, Nd.X + Nd.W, Nd.Y + Nd.H, Nd.Radius, Nd.Radius,
                UiColorToD2D(Nd.FillColor, Nd.FillAlpha));
              D.DrawRoundRect(Nd.X, Nd.Y, Nd.X + Nd.W, Nd.Y + Nd.H, Nd.Radius, Nd.Radius, StrokeClr, Sw);
              if Nd.LabelText <> '' then
                D.DrawText(Nd.LabelText, Nd.X + 4.0, Nd.Y + 4.0, Nd.X + Nd.W - 4.0, Nd.Y + Nd.H - 4.0,
                  UiColorToD2D(Th.TextOnAccent, 255), Th.FontName, 10.0, True, False, dtaCenter, dvaMiddle, True);
            end;
          snEllipse:
            begin
              D.FillEllipse(Nd.X + Nd.W * 0.5, Nd.Y + Nd.H * 0.5, Nd.W * 0.5, Nd.H * 0.5,
                UiColorToD2D(Nd.FillColor, Nd.FillAlpha));
              D.DrawEllipse(Nd.X + Nd.W * 0.5, Nd.Y + Nd.H * 0.5, Nd.W * 0.5, Nd.H * 0.5, StrokeClr, Sw);
              if Nd.LabelText <> '' then
                D.DrawText(Nd.LabelText, Nd.X, Nd.Y, Nd.X + Nd.W, Nd.Y + Nd.H,
                  UiColorToD2D(Th.TextOnAccent, 255), Th.FontName, 9.5, True, False, dtaCenter, dvaMiddle, True);
            end;
          snLine:
            D.DrawLine(Nd.X, Nd.Y, Nd.W, Nd.H, StrokeClr, Sw);
          snText:
            D.DrawText(Nd.LabelText, Nd.X, Nd.Y, Nd.X + Nd.W, Nd.Y + Nd.H,
              UiColorToD2D(Nd.FillColor, 255), Th.FontName, 10.5, True);
        end;
      end;
    finally
      D.ResetTransform();
      Ui2DEndCardFrame(D, Th, FL, FT, FR, FB, FBorderColor, FCornerRadius, FShowBorder);
    end;
  finally
    D.EndPaint();
  end;
end;

end.
