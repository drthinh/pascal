{
  GUI Grids - Object Pascal TStringGrid (HiDPI Double-Buffered GDI Grid)
}
unit gui.grids;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls;

type
  TGridSelectCellEvent = procedure(Sender: TObject; ACol, ARow: Int32;
    var CanSelect: Boolean) of object;
  TGridDrawState = (gdSelected, gdFocused, gdFixed);
  TGridDrawStates = set of TGridDrawState;
  TDrawCellEvent = procedure(Sender: TObject; ACol, ARow: Int32;
    ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates) of object;

  TDrawGrid = class(TWinControl)
  private
    FColCount: Int32;
    FRowCount: Int32;
    FFixedCols: Int32;
    FFixedRows: Int32;
    FDefaultColWidth: Int32;
    FDefaultRowHeight: Int32;
    FCol: Int32;
    FRow: Int32;
    FTopRow: Int32;
    FLeftCol: Int32;
    FDefaultDrawing: Boolean;
    FColWidths: array of Int32;
    FRowHeights: array of Int32;
    FOnSelectCell: TGridSelectCellEvent;
    FOnDrawCell: TDrawCellEvent;
    procedure SetColCount(AValue: Int32);
    procedure SetRowCount(AValue: Int32);
    procedure SetFixedCols(AValue: Int32);
    procedure SetFixedRows(AValue: Int32);
    procedure SetDefaultColWidth(AValue: Int32);
    procedure SetDefaultRowHeight(AValue: Int32);
    procedure SetCol(AValue: Int32);
    procedure SetRow(AValue: Int32);
    procedure SetTopRow(AValue: Int32);
    procedure SetLeftCol(AValue: Int32);
    procedure SetDefaultDrawing(AValue: Boolean);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure ResizeStorage; virtual;
    procedure DrawCell(ACol, ARow: Int32; ALeft, ATop, ARight, ABottom: Int32;
      AState: TGridDrawStates); virtual;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseWheel(ADelta, AX, AY: Int32); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetColWidth(ACol: Int32): Int32;
    procedure SetColWidth(ACol, AWidth: Int32);
    function GetRowHeight(ARow: Int32): Int32;
    procedure SetRowHeight(ARow, AHeight: Int32);
    function CellRect(ACol, ARow: Int32; out AL, AT, AR, AB: Int32): Boolean;
    procedure MouseToCell(AX, AY: Int32; out ACol, ARow: Int32);
    procedure MoveSel(ACol, ARow: Int32);
    property ColCount: Int32 read FColCount write SetColCount;
    property RowCount: Int32 read FRowCount write SetRowCount;
    property FixedCols: Int32 read FFixedCols write SetFixedCols;
    property FixedRows: Int32 read FFixedRows write SetFixedRows;
    property DefaultColWidth: Int32 read FDefaultColWidth write SetDefaultColWidth;
    property DefaultRowHeight: Int32 read FDefaultRowHeight write SetDefaultRowHeight;
    property Col: Int32 read FCol write SetCol;
    property Row: Int32 read FRow write SetRow;
    property TopRow: Int32 read FTopRow write SetTopRow;
    property LeftCol: Int32 read FLeftCol write SetLeftCol;
    property DefaultDrawing: Boolean read FDefaultDrawing write SetDefaultDrawing;
    property OnSelectCell: TGridSelectCellEvent read FOnSelectCell write FOnSelectCell;
    property OnDrawCell: TDrawCellEvent read FOnDrawCell write FOnDrawCell;
  end;

  TStringGrid = class(TDrawGrid)
  private
    FRows: array of array of string;
  protected
    procedure ResizeStorage; override;
    procedure DrawCell(ACol, ARow: Int32; ALeft, ATop, ARight, ABottom: Int32;
      AState: TGridDrawStates); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetCell(ACol, ARow: Int32): string;
    procedure SetCell(ACol, ARow: Int32; const AValue: string);
  end;

  TValueListEditor = class(TStringGrid)
  private
    FKeyTitle: string;
    FValueTitle: string;
    procedure SetKeyTitle(const AValue: string);
    procedure SetValueTitle(const AValue: string);
  public
    constructor Create(AOwner: TComponent); override;
    function KeyCount(): Int32;
    function InsertRow(const AKey, AValue: string): Int32;
    function FindRow(const AKey: string): Int32;
    function GetKey(AIndex: Int32): string;
    function GetValue(const AKey: string): string;
    procedure SetValue(const AKey, AValue: string);
    procedure DeleteRow(ARow: Int32);
    property KeyTitle: string read FKeyTitle write SetKeyTitle;
    property ValueTitle: string read FValueTitle write SetValueTitle;
  end;

implementation

{ TDrawGrid }

constructor TDrawGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 380;
  Height := 200;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := clWindow;
  FColCount := 4;
  FRowCount := 5;
  FFixedCols := 1;
  FFixedRows := 1;
  FDefaultColWidth := 84;
  FDefaultRowHeight := 24;
  FCol := 1;
  FRow := 1;
  FTopRow := 1;
  FLeftCol := 1;
  FDefaultDrawing := True;
  ResizeStorage();
end;

destructor TDrawGrid.Destroy;
begin
  SetLength(FColWidths, 0);
  SetLength(FRowHeights, 0);
  inherited Destroy();
end;

procedure TDrawGrid.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowPanel';
  AExStyle := WS_EX_CONTROLPARENT or WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN or WS_TABSTOP;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TDrawGrid.ResizeStorage;
var
  OldC, OldR, C, R: Int;
begin
  if FColCount < 1 then FColCount := 1;
  if FRowCount < 1 then FRowCount := 1;
  if FFixedCols < 0 then FFixedCols := 0;
  if FFixedRows < 0 then FFixedRows := 0;
  if FFixedCols >= FColCount then FFixedCols := FColCount - 1;
  if FFixedRows >= FRowCount then FFixedRows := FRowCount - 1;

  OldC := Length(FColWidths);
  SetLength(FColWidths, FColCount);
  for C := OldC to FColCount - 1 do
    FColWidths[C] := FDefaultColWidth;

  OldR := Length(FRowHeights);
  SetLength(FRowHeights, FRowCount);
  for R := OldR to FRowCount - 1 do
    FRowHeights[R] := FDefaultRowHeight;

  if FLeftCol < FFixedCols then FLeftCol := FFixedCols;
  if FTopRow < FFixedRows then FTopRow := FFixedRows;
  if FLeftCol >= FColCount then FLeftCol := FColCount - 1;
  if FTopRow >= FRowCount then FTopRow := FRowCount - 1;
  if FCol < FFixedCols then FCol := FFixedCols;
  if FRow < FFixedRows then FRow := FFixedRows;
  if FCol >= FColCount then FCol := FColCount - 1;
  if FRow >= FRowCount then FRow := FRowCount - 1;
  Invalidate();
end;

procedure TDrawGrid.SetColCount(AValue: Int32);
begin
  FColCount := AValue;
  ResizeStorage();
end;

procedure TDrawGrid.SetRowCount(AValue: Int32);
begin
  FRowCount := AValue;
  ResizeStorage();
end;

procedure TDrawGrid.SetFixedCols(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  FFixedCols := AValue;
  ResizeStorage();
end;

procedure TDrawGrid.SetFixedRows(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  FFixedRows := AValue;
  ResizeStorage();
end;

procedure TDrawGrid.SetDefaultColWidth(AValue: Int32);
var
  I: Int;
begin
  if AValue < 16 then AValue := 16;
  FDefaultColWidth := AValue;
  for I := 0 to Length(FColWidths) - 1 do
    FColWidths[I] := AValue;
  Invalidate();
end;

procedure TDrawGrid.SetDefaultRowHeight(AValue: Int32);
var
  I: Int;
begin
  if AValue < 14 then AValue := 14;
  FDefaultRowHeight := AValue;
  for I := 0 to Length(FRowHeights) - 1 do
    FRowHeights[I] := AValue;
  Invalidate();
end;

procedure TDrawGrid.SetTopRow(AValue: Int32);
begin
  if AValue < FFixedRows then AValue := FFixedRows;
  if AValue >= FRowCount then AValue := FRowCount - 1;
  if FTopRow <> AValue then
  begin
    FTopRow := AValue;
    Invalidate();
  end;
end;

procedure TDrawGrid.SetLeftCol(AValue: Int32);
begin
  if AValue < FFixedCols then AValue := FFixedCols;
  if AValue >= FColCount then AValue := FColCount - 1;
  if FLeftCol <> AValue then
  begin
    FLeftCol := AValue;
    Invalidate();
  end;
end;

procedure TDrawGrid.SetDefaultDrawing(AValue: Boolean);
begin
  FDefaultDrawing := AValue;
  Invalidate();
end;

function TDrawGrid.GetColWidth(ACol: Int32): Int32;
begin
  if (ACol < 0) or (Int(ACol) >= Length(FColWidths)) then Exit(FDefaultColWidth);
  Result := FColWidths[ACol];
end;

procedure TDrawGrid.SetColWidth(ACol, AWidth: Int32);
begin
  if (ACol < 0) or (Int(ACol) >= Length(FColWidths)) then Exit;
  if AWidth < 16 then AWidth := 16;
  FColWidths[ACol] := AWidth;
  Invalidate();
end;

function TDrawGrid.GetRowHeight(ARow: Int32): Int32;
begin
  if (ARow < 0) or (Int(ARow) >= Length(FRowHeights)) then Exit(FDefaultRowHeight);
  Result := FRowHeights[ARow];
end;

procedure TDrawGrid.SetRowHeight(ARow, AHeight: Int32);
begin
  if (ARow < 0) or (Int(ARow) >= Length(FRowHeights)) then Exit;
  if AHeight < 14 then AHeight := 14;
  FRowHeights[ARow] := AHeight;
  Invalidate();
end;

function TDrawGrid.CellRect(ACol, ARow: Int32; out AL, AT, AR, AB: Int32): Boolean;
var
  I, X0, Y0, W, H: Int32;
begin
  AL := 0; AT := 0; AR := 0; AB := 0;
  if (ACol < 0) or (ACol >= FColCount) or (ARow < 0) or (ARow >= FRowCount) then Exit(False);
  if (ACol >= FFixedCols) and (ACol < FLeftCol) then Exit(False);
  if (ARow >= FFixedRows) and (ARow < FTopRow) then Exit(False);

  X0 := 0;
  if ACol < FFixedCols then
  begin
    for I := 0 to ACol - 1 do X0 := X0 + GetColWidth(I);
  end
  else
  begin
    for I := 0 to FFixedCols - 1 do X0 := X0 + GetColWidth(I);
    for I := FLeftCol to ACol - 1 do X0 := X0 + GetColWidth(I);
  end;

  Y0 := 0;
  if ARow < FFixedRows then
  begin
    for I := 0 to ARow - 1 do Y0 := Y0 + GetRowHeight(I);
  end
  else
  begin
    for I := 0 to FFixedRows - 1 do Y0 := Y0 + GetRowHeight(I);
    for I := FTopRow to ARow - 1 do Y0 := Y0 + GetRowHeight(I);
  end;

  W := GetColWidth(ACol);
  H := GetRowHeight(ARow);
  AL := X0; AT := Y0; AR := X0 + W; AB := Y0 + H;
  Result := True;
end;

procedure TDrawGrid.MouseToCell(AX, AY: Int32; out ACol, ARow: Int32);
var
  C, R, CurX, CurY, CW, RH: Int32;
begin
  ACol := -1;
  ARow := -1;
  CurX := 0;
  for C := 0 to FFixedCols - 1 do
  begin
    CW := GetColWidth(C);
    if (AX >= CurX) and (AX < CurX + CW) then begin ACol := C; Break; end;
    CurX := CurX + CW;
  end;
  if ACol < 0 then
  begin
    for C := FLeftCol to FColCount - 1 do
    begin
      CW := GetColWidth(C);
      if (AX >= CurX) and (AX < CurX + CW) then begin ACol := C; Break; end;
      CurX := CurX + CW;
    end;
  end;

  CurY := 0;
  for R := 0 to FFixedRows - 1 do
  begin
    RH := GetRowHeight(R);
    if (AY >= CurY) and (AY < CurY + RH) then begin ARow := R; Break; end;
    CurY := CurY + RH;
  end;
  if ARow < 0 then
  begin
    for R := FTopRow to FRowCount - 1 do
    begin
      RH := GetRowHeight(R);
      if (AY >= CurY) and (AY < CurY + RH) then begin ARow := R; Break; end;
      CurY := CurY + RH;
    end;
  end;
end;

procedure TDrawGrid.MoveSel(ACol, ARow: Int32);
var
  CanSel: Boolean;
  Ev: TGridSelectCellEvent;
begin
  if ACol < FFixedCols then ACol := FFixedCols;
  if ARow < FFixedRows then ARow := FFixedRows;
  if ACol >= FColCount then ACol := FColCount - 1;
  if ARow >= FRowCount then ARow := FRowCount - 1;
  if (ACol = FCol) and (ARow = FRow) then Exit;
  CanSel := True;
  Ev := FOnSelectCell;
  if Assigned(Ev) then Ev(Self, ACol, ARow, CanSel);
  if CanSel then
  begin
    FCol := ACol;
    FRow := ARow;
    if FCol < FLeftCol then FLeftCol := FCol;
    if FRow < FTopRow then FTopRow := FRow;
    Invalidate();
  end;
end;

procedure TDrawGrid.SetCol(AValue: Int32);
begin
  MoveSel(AValue, FRow);
end;

procedure TDrawGrid.SetRow(AValue: Int32);
begin
  MoveSel(FCol, AValue);
end;

procedure TDrawGrid.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  HitC, HitR: Int32;
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  SetFocus();
  MouseToCell(AX, AY, HitC, HitR);
  if (HitC >= FFixedCols) and (HitC < FColCount) and (HitR >= FFixedRows) and (HitR < FRowCount) then
    MoveSel(HitC, HitR);
end;

procedure TDrawGrid.DoMouseWheel(ADelta, AX, AY: Int32);
var
  NextTop: Int32;
begin
  if ADelta > 0 then NextTop := FTopRow - 1
  else NextTop := FTopRow + 1;
  SetTopRow(NextTop);
  inherited DoMouseWheel(ADelta, AX, AY);
end;

procedure TDrawGrid.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    37: MoveSel(FCol - 1, FRow);
    38: MoveSel(FCol, FRow - 1);
    39: MoveSel(FCol + 1, FRow);
    40: MoveSel(FCol, FRow + 1);
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TDrawGrid.DrawCell(ACol, ARow: Int32; ALeft, ATop, ARight, ABottom: Int32;
  AState: TGridDrawStates);
var
  Ev: TDrawCellEvent;
begin
  if FDefaultDrawing then
  begin
    if gdFixed in AState then
      Self.Canvas.Brush.Color := RGB(240, 242, 246)
    else if gdSelected in AState then
      Self.Canvas.Brush.Color := RGB(220, 236, 252)
    else
      Self.Canvas.Brush.Color := clWindow;

    Self.Canvas.Pen.Color := RGB(212, 216, 224);
    Self.Canvas.Pen.Width := 1;
    Self.Canvas.Rectangle(ALeft, ATop, ARight + 1, ABottom + 1);

    if gdSelected in AState then
    begin
      Self.Canvas.Pen.Color := RGB(0, 120, 215);
      Self.Canvas.Pen.Width := 2;
      Self.Canvas.MoveTo(ALeft + 1, ATop + 1);
      Self.Canvas.LineTo(ARight - 1, ATop + 1);
      Self.Canvas.LineTo(ARight - 1, ABottom - 1);
      Self.Canvas.LineTo(ALeft + 1, ABottom - 1);
      Self.Canvas.LineTo(ALeft + 1, ATop + 1);
    end;
  end;
  Ev := FOnDrawCell;
  if Assigned(Ev) then
    Ev(Self, ACol, ARow, ALeft, ATop, ARight, ABottom, AState);
end;

procedure TDrawGrid.DoPaint;
var
  CW, CH, R, C, X0, Y0, W, H, PassR, PassC: Int32;
  St: TGridDrawStates;
  IsFixed, IsActive: Boolean;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  Self.Canvas.Font.Assign(Font);

  Y0 := 0;
  for PassR := 0 to 1 do
  begin
    if PassR = 0 then R := 0 else R := FTopRow;
    while ((PassR = 0) and (R < FFixedRows)) or ((PassR = 1) and (R < FRowCount)) do
    begin
      if Y0 >= CH then Break;
      H := GetRowHeight(R);
      X0 := 0;
      for PassC := 0 to 1 do
      begin
        if PassC = 0 then C := 0 else C := FLeftCol;
        while ((PassC = 0) and (C < FFixedCols)) or ((PassC = 1) and (C < FColCount)) do
        begin
          if X0 >= CW then Break;
          W := GetColWidth(C);
          IsFixed := (R < FFixedRows) or (C < FFixedCols);
          IsActive := (R = FRow) and (C = FCol);
          St := [];
          if IsFixed then Include(St, gdFixed);
          if IsActive then
          begin
            Include(St, gdSelected);
            Include(St, gdFocused);
          end;
          DrawCell(C, R, X0, Y0, X0 + W, Y0 + H, St);
          X0 := X0 + W;
          Inc(C);
        end;
      end;
      Y0 := Y0 + H;
      Inc(R);
    end;
  end;
end;

{ TStringGrid }

constructor TStringGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ResizeStorage();
end;

destructor TStringGrid.Destroy;
begin
  SetLength(FRows, 0);
  inherited Destroy();
end;

procedure TStringGrid.ResizeStorage;
var
  R: Int;
begin
  inherited ResizeStorage();
  SetLength(FRows, RowCount);
  for R := 0 to RowCount - 1 do
    SetLength(FRows[R], ColCount);
end;

function TStringGrid.GetCell(ACol, ARow: Int32): string;
begin
  if (ARow < 0) or (ARow >= RowCount) or (ACol < 0) or (ACol >= ColCount) then Exit('');
  Result := FRows[ARow][ACol];
end;

procedure TStringGrid.SetCell(ACol, ARow: Int32; const AValue: string);
begin
  if (ARow < 0) or (ARow >= RowCount) or (ACol < 0) or (ACol >= ColCount) then Exit;
  FRows[ARow][ACol] := AValue;
  Invalidate();
end;

procedure TStringGrid.DrawCell(ACol, ARow: Int32; ALeft, ATop, ARight, ABottom: Int32;
  AState: TGridDrawStates);
var
  Txt: string;
  Ev: TDrawCellEvent;
begin
  if DefaultDrawing then
  begin
    if gdFixed in AState then
      Self.Canvas.Brush.Color := RGB(240, 242, 246)
    else if gdSelected in AState then
      Self.Canvas.Brush.Color := RGB(220, 236, 252)
    else
      Self.Canvas.Brush.Color := clWindow;

    Self.Canvas.Pen.Color := RGB(212, 216, 224);
    Self.Canvas.Pen.Width := 1;
    Self.Canvas.Rectangle(ALeft, ATop, ARight + 1, ABottom + 1);

    if (ARow >= 0) and (ARow < Length(FRows)) and (ACol >= 0) and (ACol < Length(FRows[ARow])) then
    begin
      Txt := FRows[ARow][ACol];
      if Length(Txt) > 0 then
      begin
        if gdFixed in AState then Self.Canvas.Font.Color := RGB(45, 52, 64)
        else Self.Canvas.Font.Color := Font.Color;
        Self.Canvas.TextRect(ALeft + 6, ATop + 2, ARight - 4, ABottom - 2,
          Txt, DT_LEFT or DT_VCENTER or DT_SINGLELINE);
      end;
    end;

    if gdSelected in AState then
    begin
      Self.Canvas.Pen.Color := RGB(0, 120, 215);
      Self.Canvas.Pen.Width := 2;
      Self.Canvas.MoveTo(ALeft + 1, ATop + 1);
      Self.Canvas.LineTo(ARight - 1, ATop + 1);
      Self.Canvas.LineTo(ARight - 1, ABottom - 1);
      Self.Canvas.LineTo(ALeft + 1, ABottom - 1);
      Self.Canvas.LineTo(ALeft + 1, ATop + 1);
    end;
  end;
  Ev := OnDrawCell;
  if Assigned(Ev) then
    Ev(Self, ACol, ARow, ALeft, ATop, ARight, ABottom, AState);
end;

{ TValueListEditor }

constructor TValueListEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FKeyTitle := 'Key';
  FValueTitle := 'Value';
  ColCount := 2;
  RowCount := 1;
  FixedCols := 0;
  FixedRows := 1;
  SetColWidth(0, 140);
  SetColWidth(1, 210);
  SetCell(0, 0, FKeyTitle);
  SetCell(1, 0, FValueTitle);
end;

procedure TValueListEditor.SetKeyTitle(const AValue: string);
begin
  FKeyTitle := AValue;
  SetCell(0, 0, AValue);
end;

procedure TValueListEditor.SetValueTitle(const AValue: string);
begin
  FValueTitle := AValue;
  SetCell(1, 0, AValue);
end;

function TValueListEditor.KeyCount(): Int32;
begin
  if RowCount <= 1 then Result := 0 else Result := RowCount - 1;
end;

function TValueListEditor.FindRow(const AKey: string): Int32;
var
  R: Int32;
begin
  for R := 1 to RowCount - 1 do
    if GetCell(0, R) = AKey then Exit(R);
  Result := -1;
end;

function TValueListEditor.InsertRow(const AKey, AValue: string): Int32;
var
  Idx: Int32;
begin
  Idx := FindRow(AKey);
  if Idx >= 1 then
  begin
    SetCell(1, Idx, AValue);
    Exit(Idx);
  end;
  Idx := RowCount;
  RowCount := Idx + 1;
  SetCell(0, Idx, AKey);
  SetCell(1, Idx, AValue);
  Result := Idx;
end;

function TValueListEditor.GetKey(AIndex: Int32): string;
var
  R: Int32;
begin
  R := AIndex + 1;
  if (R < 1) or (R >= RowCount) then Exit('');
  Result := GetCell(0, R);
end;

function TValueListEditor.GetValue(const AKey: string): string;
var
  R: Int32;
begin
  R := FindRow(AKey);
  if R < 1 then Exit('');
  Result := GetCell(1, R);
end;

procedure TValueListEditor.SetValue(const AKey, AValue: string);
begin
  InsertRow(AKey, AValue);
end;

procedure TValueListEditor.DeleteRow(ARow: Int32);
var
  R: Int32;
begin
  if (ARow < 1) or (ARow >= RowCount) then Exit;
  for R := ARow to RowCount - 2 do
  begin
    SetCell(0, R, GetCell(0, R + 1));
    SetCell(1, R, GetCell(1, R + 1));
  end;
  RowCount := RowCount - 1;
end;

end.
