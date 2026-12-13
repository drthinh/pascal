{
  CoreUI Layout Containers — Stack, Responsive Grid & Flow Wrap Layouts
}
unit ui.layout;

interface

uses
  gui.win32,
  gui.classes,
  gui.controls,
  gui.extctrls;

type
  TUiOrientation = (uoHorizontal, uoVertical);

  TUiStackLayout = class(TPanel)
  private
    FOrientation: TUiOrientation;
    FGap: Int32;
    FPadLeft: Int32;
    FPadTop: Int32;
    FPadRight: Int32;
    FPadBottom: Int32;
    FStretchCrossAxis: Boolean;
    procedure SetOrientation(AValue: TUiOrientation);
    procedure SetGap(AValue: Int32);
    procedure SetStretchCrossAxis(AValue: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetPadding(AAll: Int32);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Int32);
    procedure Realign; override;
    property Orientation: TUiOrientation read FOrientation write SetOrientation;
    property Gap: Int32 read FGap write SetGap;
    property PadLeft: Int32 read FPadLeft write FPadLeft;
    property PadTop: Int32 read FPadTop write FPadTop;
    property PadRight: Int32 read FPadRight write FPadRight;
    property PadBottom: Int32 read FPadBottom write FPadBottom;
    property StretchCrossAxis: Boolean read FStretchCrossAxis write SetStretchCrossAxis;
  end;

  TUiGridLayout = class(TPanel)
  private
    FColumns: Int32;
    FRowHeight: Int32;
    FGapX: Int32;
    FGapY: Int32;
    FPadding: Int32;
    procedure SetColumns(AValue: Int32);
    procedure SetRowHeight(AValue: Int32);
    procedure SetGapX(AValue: Int32);
    procedure SetGapY(AValue: Int32);
    procedure SetPadding(AValue: Int32);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Realign; override;
    property Columns: Int32 read FColumns write SetColumns;
    property RowHeight: Int32 read FRowHeight write SetRowHeight;
    property GapX: Int32 read FGapX write SetGapX;
    property GapY: Int32 read FGapY write SetGapY;
    property Padding: Int32 read FPadding write SetPadding;
  end;

  TUiWrapLayout = class(TPanel)
  private
    FGapX: Int32;
    FGapY: Int32;
    FPadding: Int32;
    procedure SetGapX(AValue: Int32);
    procedure SetGapY(AValue: Int32);
    procedure SetPadding(AValue: Int32);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Realign; override;
    property GapX: Int32 read FGapX write SetGapX;
    property GapY: Int32 read FGapY write SetGapY;
    property Padding: Int32 read FPadding write SetPadding;
  end;

implementation

{ TUiStackLayout }

constructor TUiStackLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 200;
  FOrientation := uoVertical;
  FGap := 8;
  FPadLeft := 8;
  FPadTop := 8;
  FPadRight := 8;
  FPadBottom := 8;
  FStretchCrossAxis := True;
end;

procedure TUiStackLayout.SetOrientation(AValue: TUiOrientation);
begin
  if FOrientation <> AValue then begin FOrientation := AValue; Realign(); end;
end;

procedure TUiStackLayout.SetGap(AValue: Int32);
begin
  if FGap <> AValue then begin FGap := AValue; Realign(); end;
end;

procedure TUiStackLayout.SetStretchCrossAxis(AValue: Boolean);
begin
  if FStretchCrossAxis <> AValue then begin FStretchCrossAxis := AValue; Realign(); end;
end;

procedure TUiStackLayout.SetPadding(AAll: Int32);
begin
  SetMargins(AAll, AAll, AAll, AAll);
end;

procedure TUiStackLayout.SetMargins(ALeft, ATop, ARight, ABottom: Int32);
begin
  FPadLeft := ALeft;
  FPadTop := ATop;
  FPadRight := ARight;
  FPadBottom := ABottom;
  Realign();
end;

procedure TUiStackLayout.Realign;
var
  I, N, PosCur, AvailCross, CW, CH: Int32;
  C: TControl;
begin
  if Handle = nil then Exit;
  N := ControlCount();
  if FOrientation = uoVertical then
  begin
    PosCur := FPadTop;
    AvailCross := ClientWidth - FPadLeft - FPadRight;
    if AvailCross < 10 then AvailCross := 10;
    for I := 0 to N - 1 do
    begin
      C := GetControl(I);
      if (C = nil) or (not C.Visible) then Continue;
      CW := C.Width;
      CH := C.Height;
      if FStretchCrossAxis then CW := AvailCross;
      C.SetBounds(FPadLeft, PosCur, CW, CH);
      if C is TWinControl then TWinControl(C).Realign();
      PosCur := PosCur + CH + FGap;
    end;
  end
  else
  begin
    PosCur := FPadLeft;
    AvailCross := ClientHeight - FPadTop - FPadBottom;
    if AvailCross < 10 then AvailCross := 10;
    for I := 0 to N - 1 do
    begin
      C := GetControl(I);
      if (C = nil) or (not C.Visible) then Continue;
      CW := C.Width;
      CH := C.Height;
      if FStretchCrossAxis then CH := AvailCross;
      C.SetBounds(PosCur, FPadTop, CW, CH);
      if C is TWinControl then TWinControl(C).Realign();
      PosCur := PosCur + CW + FGap;
    end;
  end;
end;

{ TUiGridLayout }

constructor TUiGridLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 220;
  FColumns := 2;
  FRowHeight := 0;
  FGapX := 12;
  FGapY := 12;
  FPadding := 12;
end;

procedure TUiGridLayout.SetColumns(AValue: Int32);
begin
  if AValue < 1 then AValue := 1;
  if FColumns <> AValue then begin FColumns := AValue; Realign(); end;
end;

procedure TUiGridLayout.SetRowHeight(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  if FRowHeight <> AValue then begin FRowHeight := AValue; Realign(); end;
end;

procedure TUiGridLayout.SetGapX(AValue: Int32);
begin
  if FGapX <> AValue then begin FGapX := AValue; Realign(); end;
end;

procedure TUiGridLayout.SetGapY(AValue: Int32);
begin
  if FGapY <> AValue then begin FGapY := AValue; Realign(); end;
end;

procedure TUiGridLayout.SetPadding(AValue: Int32);
begin
  if FPadding <> AValue then begin FPadding := AValue; Realign(); end;
end;

procedure TUiGridLayout.Realign;
var
  I, N, VisCount, EffCols, EffRows, AvailW, AvailH, CellW, CellH, Idx, R, Col, X, Y: Int32;
  C: TControl;
begin
  if Handle = nil then Exit;
  N := ControlCount();
  VisCount := 0;
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C <> nil) and C.Visible then Inc(VisCount);
  end;
  if VisCount <= 0 then Exit;
  EffCols := FColumns;
  if EffCols < 1 then EffCols := 1;
  EffRows := (VisCount + EffCols - 1) div EffCols;
  if EffRows < 1 then EffRows := 1;
  AvailW := ClientWidth - FPadding * 2 - FGapX * (EffCols - 1);
  if AvailW < EffCols then AvailW := EffCols;
  CellW := AvailW div EffCols;
  if FRowHeight > 0 then
    CellH := FRowHeight
  else
  begin
    AvailH := ClientHeight - FPadding * 2 - FGapY * (EffRows - 1);
    if AvailH < EffRows then AvailH := EffRows;
    CellH := AvailH div EffRows;
  end;
  Idx := 0;
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C = nil) or (not C.Visible) then Continue;
    R := Idx div EffCols;
    Col := Idx mod EffCols;
    X := FPadding + Col * (CellW + FGapX);
    Y := FPadding + R * (CellH + FGapY);
    C.SetBounds(X, Y, CellW, CellH);
    if C is TWinControl then TWinControl(C).Realign();
    Inc(Idx);
  end;
end;

{ TUiWrapLayout }

constructor TUiWrapLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 180;
  FGapX := 8;
  FGapY := 8;
  FPadding := 8;
end;

procedure TUiWrapLayout.SetGapX(AValue: Int32);
begin
  if FGapX <> AValue then begin FGapX := AValue; Realign(); end;
end;

procedure TUiWrapLayout.SetGapY(AValue: Int32);
begin
  if FGapY <> AValue then begin FGapY := AValue; Realign(); end;
end;

procedure TUiWrapLayout.SetPadding(AValue: Int32);
begin
  if FPadding <> AValue then begin FPadding := AValue; Realign(); end;
end;

procedure TUiWrapLayout.Realign;
var
  I, N, X, Y, MaxX, RowH, CW, CH: Int32;
  C: TControl;
begin
  if Handle = nil then Exit;
  N := ControlCount();
  MaxX := ClientWidth - FPadding;
  X := FPadding;
  Y := FPadding;
  RowH := 0;
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C = nil) or (not C.Visible) then Continue;
    CW := C.Width;
    CH := C.Height;
    if (X > FPadding) and (X + CW > MaxX) then
    begin
      X := FPadding;
      Y := Y + RowH + FGapY;
      RowH := 0;
    end;
    C.SetBounds(X, Y, CW, CH);
    if C is TWinControl then TWinControl(C).Realign();
    X := X + CW + FGapX;
    if CH > RowH then RowH := CH;
  end;
end;

end.
