{
  Blaise Windows x64 SDK - ui2d.diagram
  Clean-room 2D node-and-connector diagram model with grid auto-layout,
  bounding-box computation, hit-testing, and rendering via TUi2dCanvas.
}
unit ui2d.diagram;

interface

uses
  SysUtils, gui.graphics, gui.d2d, ui2d.math, ui2d.canvas;

type
  TDiagramNode = record
    Id: Int32;
    Title: string;
    X: Float32;
    Y: Float32;
    W: Float32;
    H: Float32;
    FillColor: TD2DColor;
    BorderColor: TD2DColor;
    TextColor: TD2DColor;
    Selected: Boolean;
  end;

  TDiagramEdge = record
    FromIndex: Int32;
    ToIndex: Int32;
    LabelText: string;
    Color: TD2DColor;
  end;

  TDiagram2D = class
  private
    FNodes: array of TDiagramNode;
    FEdges: array of TDiagramEdge;
    FNextId: Int32;
    function GetNodeCount(): Int32;
    function GetEdgeCount(): Int32;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Clear;
    function AddNode(const ATitle: string; AX, AY: Float32;
      AW: Float32 = 140.0; AH: Float32 = 52.0): Int32;
    function AddEdge(AFromIndex, AToIndex: Int32;
      const ALabelText: string = ''): Int32;
    function NodeAt(AIndex: Int32): TDiagramNode;
    function EdgeAt(AIndex: Int32): TDiagramEdge;
    function HitTestNode(const APt: TVec2): Int32;
    procedure AutoLayoutGrid(ACols: Int32; AXGap: Float32 = 40.0;
      AYGap: Float32 = 44.0; AStartX: Float32 = 24.0; AStartY: Float32 = 24.0);
    function ComputeBounds(): TRect2D;
    procedure RenderTo(ACanvas: TUi2dCanvas);

    property NodeCount: Int32 read GetNodeCount;
    property EdgeCount: Int32 read GetEdgeCount;
  end;

implementation

constructor TDiagram2D.Create;
begin
  inherited Create();
  SetLength(FNodes, 0);
  SetLength(FEdges, 0);
  FNextId := 1;
end;

destructor TDiagram2D.Destroy;
begin
  SetLength(FNodes, 0);
  SetLength(FEdges, 0);
  inherited Destroy();
end;

function TDiagram2D.GetNodeCount(): Int32;
begin
  Result := Int32(Length(FNodes));
end;

function TDiagram2D.GetEdgeCount(): Int32;
begin
  Result := Int32(Length(FEdges));
end;

procedure TDiagram2D.Clear;
begin
  SetLength(FNodes, 0);
  SetLength(FEdges, 0);
  FNextId := 1;
end;

function TDiagram2D.AddNode(const ATitle: string; AX, AY: Float32; AW: Float32;
  AH: Float32): Int32;
var
  Idx: Int;
begin
  Idx := Length(FNodes);
  SetLength(FNodes, Idx + 1);
  FNodes[Idx].Id := FNextId;
  Inc(FNextId);
  FNodes[Idx].Title := ATitle;
  FNodes[Idx].X := AX;
  FNodes[Idx].Y := AY;
  FNodes[Idx].W := AW;
  FNodes[Idx].H := AH;
  FNodes[Idx].FillColor := D2DRGBA(246, 249, 253, 255);
  FNodes[Idx].BorderColor := D2DRGBA(48, 108, 194, 255);
  FNodes[Idx].TextColor := D2DRGBA(22, 34, 52, 255);
  FNodes[Idx].Selected := False;
  Result := Int32(Idx);
end;

function TDiagram2D.AddEdge(AFromIndex, AToIndex: Int32;
  const ALabelText: string): Int32;
var
  Idx: Int;
begin
  if (AFromIndex < 0) or (AFromIndex >= Int32(Length(FNodes))) or
    (AToIndex < 0) or (AToIndex >= Int32(Length(FNodes))) then
    Exit(-1);
  Idx := Length(FEdges);
  SetLength(FEdges, Idx + 1);
  FEdges[Idx].FromIndex := AFromIndex;
  FEdges[Idx].ToIndex := AToIndex;
  FEdges[Idx].LabelText := ALabelText;
  FEdges[Idx].Color := D2DRGBA(96, 114, 138, 255);
  Result := Int32(Idx);
end;

function TDiagram2D.NodeAt(AIndex: Int32): TDiagramNode;
begin
  Result := FNodes[AIndex];
end;

function TDiagram2D.EdgeAt(AIndex: Int32): TDiagramEdge;
begin
  Result := FEdges[AIndex];
end;

function TDiagram2D.HitTestNode(const APt: TVec2): Int32;
var
  I: Int;
  R: TRect2D;
begin
  for I := Length(FNodes) - 1 downto 0 do
  begin
    R := Rect2D(FNodes[I].X, FNodes[I].Y, FNodes[I].W, FNodes[I].H);
    if Rect2DContains(R, APt) then
      Exit(Int32(I));
  end;
  Result := -1;
end;

procedure TDiagram2D.AutoLayoutGrid(ACols: Int32; AXGap: Float32;
  AYGap: Float32; AStartX: Float32; AStartY: Float32);
var
  I: Int;
  Col: Int;
  Row: Int;
  MaxW: Float32;
  MaxH: Float32;
begin
  if (ACols <= 0) or (Length(FNodes) = 0) then
    Exit;
  MaxW := 100.0;
  MaxH := 44.0;
  for I := 0 to Length(FNodes) - 1 do
  begin
    if FNodes[I].W > MaxW then
      MaxW := FNodes[I].W;
    if FNodes[I].H > MaxH then
      MaxH := FNodes[I].H;
  end;
  for I := 0 to Length(FNodes) - 1 do
  begin
    Col := I mod Int(ACols);
    Row := I div Int(ACols);
    FNodes[I].X := AStartX + (Float32(Col) * (MaxW + AXGap));
    FNodes[I].Y := AStartY + (Float32(Row) * (MaxH + AYGap));
  end;
end;

function TDiagram2D.ComputeBounds(): TRect2D;
var
  I: Int;
  R: TRect2D;
begin
  if Length(FNodes) = 0 then
    Exit(Rect2D(0.0, 0.0, 0.0, 0.0));
  Result := Rect2D(FNodes[0].X, FNodes[0].Y, FNodes[0].W, FNodes[0].H);
  for I := 1 to Length(FNodes) - 1 do
  begin
    R := Rect2D(FNodes[I].X, FNodes[I].Y, FNodes[I].W, FNodes[I].H);
    Result := Rect2DUnion(Result, R);
  end;
end;

procedure TDiagram2D.RenderTo(ACanvas: TUi2dCanvas);
var
  I: Int;
  E: TDiagramEdge;
  NF: TDiagramNode;
  NT: TDiagramNode;
  PFrom: TVec2;
  PTo: TVec2;
  Mid: TVec2;
  BdrW: Float32;
begin
  if (ACanvas = nil) or (ACanvas.D2D = nil) then
    Exit;

  for I := 0 to Length(FEdges) - 1 do
  begin
    E := FEdges[I];
    NF := FNodes[E.FromIndex];
    NT := FNodes[E.ToIndex];
    PFrom := Vec2(NF.X + NF.W, NF.Y + (NF.H * 0.5));
    PTo := Vec2(NT.X, NT.Y + (NT.H * 0.5));
    ACanvas.DrawArrow(PFrom, PTo, E.Color, 1.5, 8.0);
    if E.LabelText <> '' then
    begin
      Mid := Vec2Lerp(PFrom, PTo, 0.5);
      ACanvas.D2D.DrawText(E.LabelText, Mid.X - 40.0, Mid.Y - 18.0,
        Mid.X + 40.0, Mid.Y, E.Color, 'Segoe UI', 8.5, False, False,
        dtaCenter, dvaBottom, False);
    end;
  end;

  for I := 0 to Length(FNodes) - 1 do
  begin
    NF := FNodes[I];
    BdrW := 1.4;
    if NF.Selected then
      BdrW := 2.4;
    ACanvas.D2D.FillRoundRect(NF.X, NF.Y, NF.X + NF.W, NF.Y + NF.H, 8.0, 8.0,
      NF.FillColor);
    ACanvas.D2D.DrawRoundRect(NF.X, NF.Y, NF.X + NF.W, NF.Y + NF.H, 8.0, 8.0,
      NF.BorderColor, BdrW);
    ACanvas.D2D.DrawText(NF.Title, NF.X + 8.0, NF.Y + 4.0,
      NF.X + NF.W - 8.0, NF.Y + NF.H - 4.0, NF.TextColor, 'Segoe UI',
      9.5, True, False, dtaCenter, dvaMiddle, True);
  end;
end;

end.
