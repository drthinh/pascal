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

  TStringGrid = class(TWinControl)
  private
    FColCount: Int32;
    FRowCount: Int32;
    FFixedCols: Int32;
    FFixedRows: Int32;
    FDefaultColWidth: Int32;
    FDefaultRowHeight: Int32;
    FCol: Int32;
    FRow: Int32;
    FColWidths: array of Int32;
    FRows: array of array of string;
    FOnSelectCell: TGridSelectCellEvent;
    procedure ResizeStorage;
    procedure SetColCount(AValue: Int32);
    procedure SetRowCount(AValue: Int32);
    procedure SetDefaultColWidth(AValue: Int32);
    procedure SetDefaultRowHeight(AValue: Int32);
    procedure SetCol(AValue: Int32);
    procedure SetRow(AValue: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetCell(ACol, ARow: Int32): string;
    procedure SetCell(ACol, ARow: Int32; const AValue: string);
    function GetColWidth(ACol: Int32): Int32;
    procedure SetColWidth(ACol, AWidth: Int32);
    procedure MoveSel(ACol, ARow: Int32);
    property ColCount: Int32 read FColCount write SetColCount;
    property RowCount: Int32 read FRowCount write SetRowCount;
    property FixedCols: Int32 read FFixedCols write FFixedCols;
    property FixedRows: Int32 read FFixedRows write FFixedRows;
    property DefaultColWidth: Int32 read FDefaultColWidth write SetDefaultColWidth;
    property DefaultRowHeight: Int32 read FDefaultRowHeight write SetDefaultRowHeight;
    property Col: Int32 read FCol write SetCol;
    property Row: Int32 read FRow write SetRow;
    property OnSelectCell: TGridSelectCellEvent read FOnSelectCell write FOnSelectCell;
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

{ TStringGrid }

constructor TStringGrid.Create(AOwner: TComponent);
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
  ResizeStorage();
end;

destructor TStringGrid.Destroy;
begin
  SetLength(FRows, 0);
  SetLength(FColWidths, 0);
  inherited Destroy();
end;

procedure TStringGrid.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowPanel';
  AExStyle := WS_EX_CONTROLPARENT or WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN or WS_TABSTOP;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TStringGrid.ResizeStorage;
var
  R, OldC, C: Int;
begin
  if FColCount < 1 then FColCount := 1;
  if FRowCount < 1 then FRowCount := 1;
  OldC := Length(FColWidths);
  SetLength(FColWidths, FColCount);
  for C := OldC to FColCount - 1 do
    FColWidths[C] := FDefaultColWidth;
  SetLength(FRows, FRowCount);
  for R := 0 to FRowCount - 1 do
    SetLength(FRows[R], FColCount);
  if FCol >= FColCount then FCol := FColCount - 1;
  if FRow >= FRowCount then FRow := FRowCount - 1;
  Invalidate();
end;

procedure TStringGrid.SetColCount(AValue: Int32);
begin
  FColCount := AValue;
  ResizeStorage();
end;

procedure TStringGrid.SetRowCount(AValue: Int32);
begin
  FRowCount := AValue;
  ResizeStorage();
end;

procedure TStringGrid.SetDefaultColWidth(AValue: Int32);
var
  I: Int;
begin
  if AValue < 16 then AValue := 16;
  FDefaultColWidth := AValue;
  for I := 0 to Length(FColWidths) - 1 do
    FColWidths[I] := AValue;
  Invalidate();
end;

procedure TStringGrid.SetDefaultRowHeight(AValue: Int32);
begin
  if AValue < 14 then AValue := 14;
  FDefaultRowHeight := AValue;
  Invalidate();
end;

function TStringGrid.GetCell(ACol, ARow: Int32): string;
begin
  if (ARow < 0) or (ARow >= FRowCount) or (ACol < 0) or (ACol >= FColCount) then Exit('');
  Result := FRows[ARow][ACol];
end;

procedure TStringGrid.SetCell(ACol, ARow: Int32; const AValue: string);
begin
  if (ARow < 0) or (ARow >= FRowCount) or (ACol < 0) or (ACol >= FColCount) then Exit;
  FRows[ARow][ACol] := AValue;
  Invalidate();
end;

function TStringGrid.GetColWidth(ACol: Int32): Int32;
begin
  if (ACol < 0) or (Int(ACol) >= Length(FColWidths)) then Exit(FDefaultColWidth);
  Result := FColWidths[ACol];
end;

procedure TStringGrid.SetColWidth(ACol, AWidth: Int32);
begin
  if (ACol < 0) or (Int(ACol) >= Length(FColWidths)) then Exit;
  if AWidth < 16 then AWidth := 16;
  FColWidths[ACol] := AWidth;
  Invalidate();
end;

procedure TStringGrid.MoveSel(ACol, ARow: Int32);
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
    Invalidate();
  end;
end;

procedure TStringGrid.SetCol(AValue: Int32);
begin
  MoveSel(AValue, FRow);
end;

procedure TStringGrid.SetRow(AValue: Int32);
begin
  MoveSel(FCol, AValue);
end;

procedure TStringGrid.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  C, R, CurX, HitC, HitR, CW: Int32;
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  SetFocus();
  HitR := AY div FDefaultRowHeight;
  HitC := -1;
  CurX := 0;
  for C := 0 to FColCount - 1 do
  begin
    CW := GetColWidth(C);
    if (AX >= CurX) and (AX < CurX + CW) then
    begin
      HitC := C;
      Break;
    end;
    CurX := CurX + CW;
  end;
  R := HitR;
  if (HitC >= FFixedCols) and (HitC < FColCount) and (R >= FFixedRows) and (R < FRowCount) then
    MoveSel(HitC, R);
end;

procedure TStringGrid.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    37: MoveSel(FCol - 1, FRow);
    38: MoveSel(FCol, FRow - 1);
    39: MoveSel(FCol + 1, FRow);
    40: MoveSel(FCol, FRow + 1);
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TStringGrid.DoPaint;
var
  CW, CH, R, C, X0, Y0, W, H: Int32;
  IsFixed, IsActive: Boolean;
  Txt: string;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  Self.Canvas.Font.Assign(Font);

  Y0 := 0;
  H := FDefaultRowHeight;
  for R := 0 to FRowCount - 1 do
  begin
    if Y0 >= CH then Break;
    X0 := 0;
    for C := 0 to FColCount - 1 do
    begin
      if X0 >= CW then Break;
      W := GetColWidth(C);
      IsFixed := (R < FFixedRows) or (C < FFixedCols);
      IsActive := (R = FRow) and (C = FCol);

      if IsFixed then
        Self.Canvas.Brush.Color := RGB(240, 242, 246)
      else if IsActive then
        Self.Canvas.Brush.Color := RGB(220, 236, 252)
      else
        Self.Canvas.Brush.Color := clWindow;

      Self.Canvas.Pen.Color := RGB(212, 216, 224);
      Self.Canvas.Pen.Width := 1;
      Self.Canvas.Rectangle(X0, Y0, X0 + W + 1, Y0 + H + 1);

      Txt := FRows[R][C];
      if Length(Txt) > 0 then
      begin
        if IsFixed then Self.Canvas.Font.Color := RGB(45, 52, 64)
        else Self.Canvas.Font.Color := Font.Color;
        Self.Canvas.TextRect(X0 + 6, Y0 + 2, X0 + W - 4, Y0 + H - 2,
          Txt, DT_LEFT or DT_VCENTER or DT_SINGLELINE);
      end;

      if IsActive then
      begin
        Self.Canvas.Pen.Color := RGB(0, 120, 215);
        Self.Canvas.Pen.Width := 2;
        Self.Canvas.MoveTo(X0 + 1, Y0 + 1);
        Self.Canvas.LineTo(X0 + W - 1, Y0 + 1);
        Self.Canvas.LineTo(X0 + W - 1, Y0 + H - 1);
        Self.Canvas.LineTo(X0 + 1, Y0 + H - 1);
        Self.Canvas.LineTo(X0 + 1, Y0 + 1);
      end;

      X0 := X0 + W;
    end;
    Y0 := Y0 + H;
  end;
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
