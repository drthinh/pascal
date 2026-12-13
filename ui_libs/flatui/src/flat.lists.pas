{
  FlatUI Lists & Data Views — Direct2D Theme-Aware DataGrid, ListBox & TreeView
  Components: TFlatDataGrid (TFlatTable), TFlatListBox, TFlatTreeView
}
unit flat.lists;

interface

uses
  SysUtils,
  Data.Sqlite,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.d2d,
  ui.theme,
  flat.controls,
  flat.nav;

type
  TFlatColKind = (fckText, fckNumber, fckBadge, fckProgress);

  TFlatRowSelectEvent = procedure(Sender: TObject; ARow: Int32) of object;
  TFlatCellClickEvent = procedure(Sender: TObject; ARow, ACol: Int32) of object;
  TFlatSortEvent      = procedure(Sender: TObject; ACol: Int32; AAscending: Boolean) of object;

  TFlatGridColumn = record
    Title: string;
    Width: Int32;
    Kind: TFlatColKind;
    Align: TD2DTextAlign;
  end;

  TFlatGridCell = record
    Text: string;
    HasBadge: Boolean;
    BadgeVariant: TFlatVariant;
  end;

  TFlatGridRow = record
    Cells: array of TFlatGridCell;
    Tag: Int64;
  end;

  TFlatDataGrid = class(TD2DPaintBox)
  private
    FCols: array of TFlatGridColumn;
    FRows: array of TFlatGridRow;
    FViewMap: array of Int32;
    FFilterText: string;
    FSelectedRow: Int32;
    FSelectedCol: Int32;
    FHoverVisRow: Int32;
    FSortColumn: Int32;
    FSortAscending: Boolean;
    FZebraStripes: Boolean;
    FHeaderHeight: Int32;
    FRowHeight: Int32;
    FScrollY: Int32;
    FScrollDragging: Boolean;
    FScrollHot: Boolean;
    FScrollDragStartY: Int32;
    FScrollDragStartPos: Int32;
    FEmptyText: string;
    FAutoFitColumns: Boolean;
    FColX: array of Float32;
    FColWs: array of Float32;
    FOnSelectRow: TFlatRowSelectEvent;
    FOnCellClick: TFlatCellClickEvent;
    FOnSort: TFlatSortEvent;
    procedure RebuildViewMap;
    procedure ClampScroll;
    procedure EnsureVisRowVisible(AVisRow: Int32);
    procedure ComputeColumnLayout(W: Float32);
    procedure SetFilterText(const AValue: string);
    procedure SetSelectedRow(AValue: Int32);
    procedure SetZebraStripes(AValue: Boolean);
    procedure SetHeaderHeight(AValue: Int32);
    procedure SetRowHeight(AValue: Int32);
    procedure SetEmptyText(const AValue: string);
    procedure SetAutoFitColumns(AValue: Boolean);
    function HitColAtX(AX: Int32): Int32;
    function FindVisIndexOfRow(ABackRow: Int32): Int32;
    function CompareRows(ARowA, ARowB, ACol: Int32): Int32;
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseWheel(ADelta: Int32; AX, AY: Int32); override;
    procedure HandleCaptureChanged; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function CanHandleMouseWheel(): Boolean; override;
    function AddColumn(const ATitle: string; AWidth: Int32 = 140;
      AKind: TFlatColKind = fckText; AAlign: TD2DTextAlign = dtaLeft): Int32;
    procedure ClearColumns;
    function ColumnCount(): Int32;
    function AddRow(const ACells: array of string; ATag: Int64 = 0): Int32;
    procedure ClearRows;
    function RowCount(): Int32;
    function VisibleRowCount(): Int32;
    function GetVisibleRow(AVisIdx: Int32): Int32;
    function GetCell(ARow, ACol: Int32): string;
    procedure SetCell(ARow, ACol: Int32; const AVal: string);
    procedure SetCellBadge(ARow, ACol: Int32; const AText: string; AVariant: TFlatVariant = fvPrimary);
    procedure SetRowTag(ARow: Int32; ATag: Int64);
    function GetRowTag(ARow: Int32): Int64;
    procedure SortByColumn(ACol: Int32; AAscending: Boolean);
    function LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;

    property FilterText: string read FFilterText write SetFilterText;
    property SelectedRow: Int32 read FSelectedRow write SetSelectedRow;
    property SelectedCol: Int32 read FSelectedCol write FSelectedCol;
    property SortColumn: Int32 read FSortColumn;
    property SortAscending: Boolean read FSortAscending;
    property ZebraStripes: Boolean read FZebraStripes write SetZebraStripes;
    property HeaderHeight: Int32 read FHeaderHeight write SetHeaderHeight;
    property RowHeight: Int32 read FRowHeight write SetRowHeight;
    property ScrollY: Int32 read FScrollY;
    property EmptyText: string read FEmptyText write SetEmptyText;
    property AutoFitColumns: Boolean read FAutoFitColumns write SetAutoFitColumns;
    property OnSelectRow: TFlatRowSelectEvent read FOnSelectRow write FOnSelectRow;
    property OnCellClick: TFlatCellClickEvent read FOnCellClick write FOnCellClick;
    property OnSort: TFlatSortEvent read FOnSort write FOnSort;
  end;

  TFlatTable = TFlatDataGrid;

  TFlatListItemRec = record
    Title: string;
    Subtitle: string;
    Icon: TFlatIcon;
    Badge: string;
    BadgeVariant: TFlatVariant;
    Selected: Boolean;
    Tag: Int64;
  end;

  TFlatListBox = class(TD2DPaintBox)
  private
    FItems: array of TFlatListItemRec;
    FSelectedIndex: Int32;
    FHoverIndex: Int32;
    FMultiSelect: Boolean;
    FItemHeight: Int32;
    FScrollY: Int32;
    FScrollDragging: Boolean;
    FScrollHot: Boolean;
    FScrollDragStartY: Int32;
    FScrollDragStartPos: Int32;
    FEmptyText: string;
    FOnSelect: TFlatNavSelectEvent;
    procedure ClampScroll;
    procedure EnsureItemVisible(AIndex: Int32);
    procedure SetSelectedIndex(AValue: Int32);
    procedure SetMultiSelect(AValue: Boolean);
    procedure SetItemHeight(AValue: Int32);
    procedure SetEmptyText(const AValue: string);
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseWheel(ADelta: Int32; AX, AY: Int32); override;
    procedure HandleCaptureChanged; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function CanHandleMouseWheel(): Boolean; override;
    function AddItem(const ATitle: string; const ASubtitle: string = '';
      AIcon: TFlatIcon = fiNone; const ABadge: string = '';
      ABadgeVariant: TFlatVariant = fvPrimary; ATag: Int64 = 0): Int32;
    procedure Clear;
    function ItemCount(): Int32;
    function GetTitle(AIndex: Int32): string;
    function GetSubtitle(AIndex: Int32): string;
    function IsSelected(AIndex: Int32): Boolean;
    procedure SetSelected(AIndex: Int32; AVal: Boolean);
    function SelectedCount(): Int32;

    property SelectedIndex: Int32 read FSelectedIndex write SetSelectedIndex;
    property MultiSelect: Boolean read FMultiSelect write SetMultiSelect;
    property ItemHeight: Int32 read FItemHeight write SetItemHeight;
    property ScrollY: Int32 read FScrollY;
    property EmptyText: string read FEmptyText write SetEmptyText;
    property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;

  TFlatTreeNodeRec = record
    Id: Int32;
    ParentId: Int32;
    Caption: string;
    Icon: TFlatIcon;
    Expanded: Boolean;
    Badge: string;
    Tag: Int64;
  end;

  TFlatTreeVisRec = record
    NodeIdx: Int32;
    Depth: Int32;
    HasChildren: Boolean;
  end;

  TFlatTreeView = class(TD2DPaintBox)
  private
    FNodes: array of TFlatTreeNodeRec;
    FVisible: array of TFlatTreeVisRec;
    FSelectedId: Int32;
    FHoverVisIdx: Int32;
    FIndentSize: Int32;
    FRowHeight: Int32;
    FScrollY: Int32;
    FScrollDragging: Boolean;
    FScrollHot: Boolean;
    FScrollDragStartY: Int32;
    FScrollDragStartPos: Int32;
    FOnSelect: TFlatNavSelectEvent;
    procedure RebuildVisible;
    procedure ClampScroll;
    procedure EnsureVisVisible(AVisIdx: Int32);
    function NodeHasChildren(ANodeId: Int32): Boolean;
    function FindVisIndex(ANodeId: Int32): Int32;
    procedure SetSelectedId(AValue: Int32);
    procedure SetIndentSize(AValue: Int32);
    procedure SetRowHeight(AValue: Int32);
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseWheel(ADelta: Int32; AX, AY: Int32); override;
    procedure HandleCaptureChanged; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function CanHandleMouseWheel(): Boolean; override;
    function AddNode(AParentId: Int32; const ACaption: string;
      AIcon: TFlatIcon = fiFolder; const ABadge: string = ''; ATag: Int64 = 0): Int32;
    procedure Clear;
    function NodeCount(): Int32;
    function VisibleCount(): Int32;
    function GetNodeCaption(ANodeId: Int32): string;
    function GetNodeTag(ANodeId: Int32): Int64;
    function IsExpanded(ANodeId: Int32): Boolean;
    procedure SetExpanded(ANodeId: Int32; AExpanded: Boolean);
    procedure ToggleExpand(ANodeId: Int32);
    procedure ExpandAll;
    procedure CollapseAll;

    property SelectedId: Int32 read FSelectedId write SetSelectedId;
    property IndentSize: Int32 read FIndentSize write SetIndentSize;
    property RowHeight: Int32 read FRowHeight write SetRowHeight;
    property ScrollY: Int32 read FScrollY;
    property OnSelect: TFlatNavSelectEvent read FOnSelect write FOnSelect;
  end;

implementation

const
  LOCAL_VK_RETURN = $0D;
  LOCAL_VK_PRIOR  = $21;
  LOCAL_VK_NEXT   = $22;
  LOCAL_VK_END    = $23;
  LOCAL_VK_HOME   = $24;
  LOCAL_VK_LEFT   = $25;
  LOCAL_VK_UP     = $26;
  LOCAL_VK_RIGHT  = $27;
  LOCAL_VK_DOWN   = $28;
  LOCAL_VK_SPACE  = $20;

function ParseFloatSafe(const AStr: string; out AVal: Float64): Boolean;
var
  S: string;
  I, N: Int;
  Neg, SeenDot, SeenDigit: Boolean;
  IntPart, FracPart, FracDiv: Float64;
  Ch: UInt8;
begin
  S := Trim(AStr);
  N := Length(S);
  if N = 0 then begin AVal := 0.0; Exit(False); end;
  I := 0;
  Neg := False;
  if S[0] = Ord('-') then begin Neg := True; Inc(I); end
  else if S[0] = Ord('+') then Inc(I);

  SeenDot := False;
  SeenDigit := False;
  IntPart := 0.0;
  FracPart := 0.0;
  FracDiv := 1.0;

  while I < N do
  begin
    Ch := S[I];
    if (Ch >= Ord('0')) and (Ch <= Ord('9')) then
    begin
      SeenDigit := True;
      if not SeenDot then
        IntPart := IntPart * 10.0 + Float64(Ch - Ord('0'))
      else
      begin
        FracDiv := FracDiv * 10.0;
        FracPart := FracPart + Float64(Ch - Ord('0')) / FracDiv;
      end;
    end
    else if (Ch = Ord('.')) and (not SeenDot) then
      SeenDot := True
    else if (Ch = Ord('%')) or (Ch = Ord(',')) or (Ch = Ord(' ')) then
    begin
      { Ignore trailing '%' or thousands separators }
    end
    else
    begin
      AVal := 0.0;
      Exit(False);
    end;
    Inc(I);
  end;

  if not SeenDigit then begin AVal := 0.0; Exit(False); end;
  AVal := IntPart + FracPart;
  if Neg then AVal := -AVal;
  Result := True;
end;

type
  TFlatScrollHit = (fshNone, fshThumb, fshTrackAbove, fshTrackBelow);

  TFlatScrollGeom = record
    Visible: Boolean;
    TrackX1, TrackX2, TrackTop, TrackBottom: Float32;
    ThumbY1, ThumbY2, ThumbH, TrackH, MaxScroll: Float32;
  end;

function WheelScrollDelta(ADelta, AStepPerNotch: Int32): Int32;
begin
  Result := (ADelta * AStepPerNotch) div 120;
  if (Result = 0) and (ADelta <> 0) then
  begin
    if ADelta > 0 then Result := 12
    else Result := -12;
  end;
end;

function CalcSlimScrollbar(AW, ATop, ABottom: Float32;
  AScrollY, AContentH, AViewH: Int32): TFlatScrollGeom;
var
  EffScroll: Float32;
begin
  Result.Visible := False;
  Result.TrackX1 := AW - 15.0;
  Result.TrackX2 := AW - 1.0;
  Result.TrackTop := ATop;
  Result.TrackBottom := ABottom;
  Result.TrackH := ABottom - ATop;
  Result.ThumbY1 := ATop;
  Result.ThumbY2 := ATop;
  Result.ThumbH := 0.0;
  Result.MaxScroll := 0.0;
  if (AContentH <= AViewH) or (AViewH <= 0) or (Result.TrackH <= 16.0) then Exit;
  Result.Visible := True;
  Result.ThumbH := (Float32(AViewH) / Float32(AContentH)) * Result.TrackH;
  if Result.ThumbH < 28.0 then Result.ThumbH := 28.0;
  if Result.ThumbH > Result.TrackH then Result.ThumbH := Result.TrackH;
  Result.MaxScroll := Float32(AContentH - AViewH);
  EffScroll := Float32(AScrollY);
  if EffScroll < 0.0 then EffScroll := 0.0;
  if EffScroll > Result.MaxScroll then EffScroll := Result.MaxScroll;
  if (Result.MaxScroll <= 0.0) or (Result.TrackH <= Result.ThumbH) then
    Result.ThumbY1 := ATop
  else
    Result.ThumbY1 := ATop + (EffScroll / Result.MaxScroll) * (Result.TrackH - Result.ThumbH);
  Result.ThumbY2 := Result.ThumbY1 + Result.ThumbH;
end;

function HitSlimScrollbar(const AG: TFlatScrollGeom; AX, AY: Int32): TFlatScrollHit;
var
  Fx, Fy: Float32;
begin
  Result := fshNone;
  if not AG.Visible then Exit;
  Fx := Float32(AX);
  Fy := Float32(AY);
  if (Fx < AG.TrackX1) or (Fx > AG.TrackX2) then Exit;
  if (Fy < AG.TrackTop) or (Fy > AG.TrackBottom) then Exit;
  if (Fy >= AG.ThumbY1 - 2.0) and (Fy <= AG.ThumbY2 + 2.0) then
    Result := fshThumb
  else if Fy < AG.ThumbY1 then
    Result := fshTrackAbove
  else
    Result := fshTrackBelow;
end;

function DragSlimScrollbarPos(const AG: TFlatScrollGeom;
  AStartPos, AStartY, ACurY: Int32): Int32;
var
  Travel, NewPos: Float32;
begin
  if (not AG.Visible) or (AG.MaxScroll <= 0.0) then Exit(0);
  Travel := AG.TrackH - AG.ThumbH;
  if Travel <= 1.0 then Exit(AStartPos);
  NewPos := Float32(AStartPos) + (Float32(ACurY - AStartY) / Travel) * AG.MaxScroll;
  if NewPos < 0.0 then NewPos := 0.0;
  if NewPos > AG.MaxScroll then NewPos := AG.MaxScroll;
  Result := Round(NewPos);
end;

function JumpSlimScrollbarPos(const AG: TFlatScrollGeom; AY: Int32): Int32;
var
  Travel, Ratio, NewPos: Float32;
begin
  if (not AG.Visible) or (AG.MaxScroll <= 0.0) then Exit(0);
  Travel := AG.TrackH - AG.ThumbH;
  if Travel <= 1.0 then Exit(0);
  Ratio := (Float32(AY) - AG.TrackTop - AG.ThumbH * 0.5) / Travel;
  if Ratio < 0.0 then Ratio := 0.0;
  if Ratio > 1.0 then Ratio := 1.0;
  NewPos := Ratio * AG.MaxScroll;
  Result := Round(NewPos);
end;

procedure DrawSlimScrollbar(D: TD2DCanvas; const AG: TFlatScrollGeom;
  AHot, ADragging: Boolean; const AT: TUiTheme);
var
  ThumbClr, TrackClr: TColor;
  ThumbAlpha: UInt8;
begin
  if not AG.Visible then Exit;
  if AHot or ADragging then
  begin
    TrackClr := UiBlendColor(AT.Surface, AT.Border, 0.55);
    D.FillRoundRect(AG.TrackX1 + 2.0, AG.TrackTop, AG.TrackX2 - 1.0, AG.TrackBottom,
      5.5, 5.5, UiColorToD2D(TrackClr, 140));
    if ADragging then
    begin
      ThumbClr := AT.Primary;
      ThumbAlpha := 240;
    end
    else
    begin
      ThumbClr := AT.TextSecondary;
      ThumbAlpha := 225;
    end;
    D.FillRoundRect(AG.TrackX1 + 3.0, AG.ThumbY1 + 1.0, AG.TrackX2 - 2.0, AG.ThumbY2 - 1.0,
      4.5, 4.5, UiColorToD2D(ThumbClr, ThumbAlpha));
  end
  else
  begin
    ThumbClr := UiBlendColor(AT.Border, AT.TextSecondary, 0.55);
    D.FillRoundRect(AG.TrackX2 - 8.0, AG.ThumbY1 + 2.0, AG.TrackX2 - 1.0, AG.ThumbY2 - 2.0,
      3.5, 3.5, UiColorToD2D(ThumbClr, 220));
  end;
end;

{ TFlatDataGrid }

constructor TFlatDataGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Width := 560;
  Self.Height := 300;
  Self.Cursor := crArrow;
  TabStop := True;
  AccessibleRole := arGrid;
  SetLength(FCols, 0);
  SetLength(FRows, 0);
  SetLength(FViewMap, 0);
  FFilterText := '';
  FSelectedRow := -1;
  FSelectedCol := 0;
  FHoverVisRow := -1;
  FSortColumn := -1;
  FSortAscending := True;
  FZebraStripes := True;
  FHeaderHeight := 34;
  FRowHeight := 32;
  FScrollY := 0;
  FScrollDragging := False;
  FScrollHot := False;
  FScrollDragStartY := 0;
  FScrollDragStartPos := 0;
  FEmptyText := 'No rows to display';
  FAutoFitColumns := True;
  SetLength(FColX, 0);
  SetLength(FColWs, 0);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatDataGrid.Destroy;
begin
  FOnSelectRow := nil;
  FOnCellClick := nil;
  FOnSort := nil;
  SetLength(FCols, 0);
  SetLength(FRows, 0);
  SetLength(FViewMap, 0);
  SetLength(FColX, 0);
  SetLength(FColWs, 0);
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatDataGrid.RebuildViewMap;
var
  I, J, N: Int;
  LowFilter, LowCell: string;
  Match: Boolean;
begin
  LowFilter := LowerCase(Trim(FFilterText));
  if LowFilter = '' then
  begin
    SetLength(FViewMap, Length(FRows));
    for I := 0 to Length(FRows) - 1 do
      FViewMap[I] := Int32(I);
    ClampScroll();
    Exit;
  end;

  SetLength(FViewMap, 0);
  for I := 0 to Length(FRows) - 1 do
  begin
    Match := False;
    for J := 0 to Length(FRows[I].Cells) - 1 do
    begin
      LowCell := LowerCase(FRows[I].Cells[J].Text);
      if Pos(LowFilter, LowCell) >= 0 then
      begin
        Match := True;
        Break;
      end;
    end;
    if Match then
    begin
      N := Length(FViewMap);
      SetLength(FViewMap, N + 1);
      FViewMap[N] := Int32(I);
    end;
  end;
  ClampScroll();
end;

procedure TFlatDataGrid.ClampScroll;
var
  BodyH, ContentH, MaxS: Int32;
begin
  BodyH := Self.ClientHeight - FHeaderHeight - 4;
  if BodyH < 10 then BodyH := 10;
  ContentH := Int32(Length(FViewMap)) * FRowHeight;
  MaxS := ContentH - BodyH;
  if MaxS < 0 then MaxS := 0;
  if FScrollY < 0 then FScrollY := 0;
  if FScrollY > MaxS then FScrollY := MaxS;
end;

procedure TFlatDataGrid.EnsureVisRowVisible(AVisRow: Int32);
var
  BodyH, RowTop, RowBot: Int32;
begin
  if AVisRow < 0 then Exit;
  BodyH := Self.ClientHeight - FHeaderHeight - 4;
  if BodyH <= 0 then Exit;
  RowTop := AVisRow * FRowHeight;
  RowBot := RowTop + FRowHeight;
  if RowTop < FScrollY then
    FScrollY := RowTop
  else if RowBot > FScrollY + BodyH then
    FScrollY := RowBot - BodyH;
  ClampScroll();
end;

function TFlatDataGrid.FindVisIndexOfRow(ABackRow: Int32): Int32;
var
  I: Int;
begin
  for I := 0 to Length(FViewMap) - 1 do
    if FViewMap[I] = ABackRow then Exit(Int32(I));
  Result := -1;
end;

procedure TFlatDataGrid.SetFilterText(const AValue: string);
begin
  if FFilterText <> AValue then
  begin
    FFilterText := AValue;
    FScrollY := 0;
    RebuildViewMap();
    Self.Invalidate();
  end;
end;

procedure TFlatDataGrid.SetSelectedRow(AValue: Int32);
var
  Ev: TFlatRowSelectEvent;
begin
  if (AValue < -1) or (AValue >= Int32(Length(FRows))) then Exit;
  if FSelectedRow <> AValue then
  begin
    FSelectedRow := AValue;
    EnsureVisRowVisible(FindVisIndexOfRow(FSelectedRow));
    Self.Invalidate();
    Ev := FOnSelectRow;
    if Assigned(Ev) then Ev(Self, FSelectedRow);
  end;
end;

procedure TFlatDataGrid.SetZebraStripes(AValue: Boolean);
begin
  if FZebraStripes <> AValue then
  begin
    FZebraStripes := AValue;
    Self.Invalidate();
  end;
end;

procedure TFlatDataGrid.SetHeaderHeight(AValue: Int32);
begin
  if AValue < 24 then AValue := 24;
  FHeaderHeight := AValue;
  ClampScroll();
  Self.Invalidate();
end;

procedure TFlatDataGrid.SetRowHeight(AValue: Int32);
begin
  if AValue < 22 then AValue := 22;
  FRowHeight := AValue;
  ClampScroll();
  Self.Invalidate();
end;

procedure TFlatDataGrid.SetEmptyText(const AValue: string);
begin
  FEmptyText := AValue;
  Self.Invalidate();
end;

procedure TFlatDataGrid.SetAutoFitColumns(AValue: Boolean);
begin
  if FAutoFitColumns <> AValue then
  begin
    FAutoFitColumns := AValue;
    Self.Invalidate();
  end;
end;

procedure TFlatDataGrid.DoResize;
begin
  ClampScroll();
  inherited DoResize();
end;

procedure TFlatDataGrid.ComputeColumnLayout(W: Float32);
var
  C, N: Int;
  AvailW, SumW, Scale, XPos, ColW: Float32;
begin
  N := Length(FCols);
  SetLength(FColX, N);
  SetLength(FColWs, N);
  if N <= 0 then Exit;

  AvailW := W - 22.0;
  if AvailW < Float32(N) * 44.0 then AvailW := Float32(N) * 44.0;
  SumW := 0.0;
  for C := 0 to N - 1 do
    SumW := SumW + Float32(FCols[C].Width);

  if FAutoFitColumns and (SumW > AvailW) and (SumW > 0.0) then
    Scale := AvailW / SumW
  else
    Scale := 1.0;

  XPos := 10.0;
  for C := 0 to N - 1 do
  begin
    FColX[C] := XPos;
    ColW := Float32(FCols[C].Width) * Scale;
    if ColW < 40.0 then ColW := 40.0;
    if C = N - 1 then
    begin
      if (W - 14.0) - XPos > ColW then ColW := (W - 14.0) - XPos;
      if FAutoFitColumns and (XPos + ColW > W - 12.0) and ((W - 12.0) - XPos >= 36.0) then
        ColW := (W - 12.0) - XPos;
    end;
    FColWs[C] := ColW;
    XPos := XPos + ColW;
  end;
end;

function TFlatDataGrid.AddColumn(const ATitle: string; AWidth: Int32;
  AKind: TFlatColKind; AAlign: TD2DTextAlign): Int32;
var
  N: Int;
begin
  if AWidth < 40 then AWidth := 40;
  N := Length(FCols);
  SetLength(FCols, N + 1);
  FCols[N].Title := ATitle;
  FCols[N].Width := AWidth;
  FCols[N].Kind := AKind;
  FCols[N].Align := AAlign;
  Self.Invalidate();
  Result := Int32(N);
end;

procedure TFlatDataGrid.ClearColumns;
begin
  SetLength(FCols, 0);
  FSortColumn := -1;
  Self.Invalidate();
end;

function TFlatDataGrid.ColumnCount(): Int32;
begin
  Result := Int32(Length(FCols));
end;

function TFlatDataGrid.AddRow(const ACells: array of string; ATag: Int64): Int32;
var
  R, C, ColCnt: Int;
begin
  R := Length(FRows);
  SetLength(FRows, R + 1);
  FRows[R].Tag := ATag;
  ColCnt := Length(FCols);
  if Length(ACells) > ColCnt then ColCnt := Length(ACells);
  SetLength(FRows[R].Cells, ColCnt);
  for C := 0 to ColCnt - 1 do
  begin
    if C < Length(ACells) then FRows[R].Cells[C].Text := ACells[C]
    else FRows[R].Cells[C].Text := '';
    FRows[R].Cells[C].HasBadge := False;
    FRows[R].Cells[C].BadgeVariant := fvPrimary;
  end;
  RebuildViewMap();
  Self.Invalidate();
  Result := Int32(R);
end;

procedure TFlatDataGrid.ClearRows;
begin
  SetLength(FRows, 0);
  SetLength(FViewMap, 0);
  FSelectedRow := -1;
  FHoverVisRow := -1;
  FScrollY := 0;
  Self.Invalidate();
end;

function TFlatDataGrid.RowCount(): Int32;
begin
  Result := Int32(Length(FRows));
end;

function TFlatDataGrid.VisibleRowCount(): Int32;
begin
  Result := Int32(Length(FViewMap));
end;

function TFlatDataGrid.GetVisibleRow(AVisIdx: Int32): Int32;
begin
  if (AVisIdx < 0) or (AVisIdx >= Int32(Length(FViewMap))) then Exit(-1);
  Result := FViewMap[AVisIdx];
end;

function TFlatDataGrid.GetCell(ARow, ACol: Int32): string;
begin
  if (ARow < 0) or (ARow >= Int32(Length(FRows))) then Exit('');
  if (ACol < 0) or (ACol >= Int32(Length(FRows[ARow].Cells))) then Exit('');
  Result := FRows[ARow].Cells[ACol].Text;
end;

procedure TFlatDataGrid.SetCell(ARow, ACol: Int32; const AVal: string);
var
  OldLen, I: Int;
begin
  if (ARow < 0) or (ARow >= Int32(Length(FRows))) or (ACol < 0) then Exit;
  OldLen := Length(FRows[ARow].Cells);
  if ACol >= OldLen then
  begin
    SetLength(FRows[ARow].Cells, ACol + 1);
    for I := OldLen to ACol do
    begin
      FRows[ARow].Cells[I].Text := '';
      FRows[ARow].Cells[I].HasBadge := False;
      FRows[ARow].Cells[I].BadgeVariant := fvPrimary;
    end;
  end;
  FRows[ARow].Cells[ACol].Text := AVal;
  RebuildViewMap();
  Self.Invalidate();
end;

procedure TFlatDataGrid.SetCellBadge(ARow, ACol: Int32; const AText: string; AVariant: TFlatVariant);
begin
  SetCell(ARow, ACol, AText);
  if (ARow >= 0) and (ARow < Int32(Length(FRows))) and (ACol >= 0) and (ACol < Int32(Length(FRows[ARow].Cells))) then
  begin
    FRows[ARow].Cells[ACol].HasBadge := True;
    FRows[ARow].Cells[ACol].BadgeVariant := AVariant;
    Self.Invalidate();
  end;
end;

procedure TFlatDataGrid.SetRowTag(ARow: Int32; ATag: Int64);
begin
  if (ARow >= 0) and (ARow < Int32(Length(FRows))) then
    FRows[ARow].Tag := ATag;
end;

function TFlatDataGrid.GetRowTag(ARow: Int32): Int64;
begin
  if (ARow < 0) or (ARow >= Int32(Length(FRows))) then Exit(0);
  Result := FRows[ARow].Tag;
end;

function TFlatDataGrid.CompareRows(ARowA, ARowB, ACol: Int32): Int32;
var
  TA, TB, LA, LB: string;
  NA, NB: Float64;
  OkA, OkB: Boolean;
  Kind: TFlatColKind;
begin
  TA := GetCell(ARowA, ACol);
  TB := GetCell(ARowB, ACol);
  Kind := fckText;
  if (ACol >= 0) and (ACol < Int32(Length(FCols))) then Kind := FCols[ACol].Kind;

  if (Kind = fckNumber) or (Kind = fckProgress) then
  begin
    OkA := ParseFloatSafe(TA, NA);
    OkB := ParseFloatSafe(TB, NB);
    if OkA and OkB then
    begin
      if NA < NB then Exit(-1);
      if NA > NB then Exit(1);
      Exit(0);
    end;
  end;

  LA := LowerCase(TA);
  LB := LowerCase(TB);
  if LA < LB then Result := -1
  else if LA > LB then Result := 1
  else Result := 0;
end;

procedure TFlatDataGrid.SortByColumn(ACol: Int32; AAscending: Boolean);
var
  I, J, N, Cmp: Int32;
  KeyRow, SelectedRef: TFlatGridRow;
  HadSel: Boolean;
  SelTag: Int64;
  SelKey: string;
begin
  if (ACol < 0) or (ACol >= Int32(Length(FCols))) then Exit;
  FSortColumn := ACol;
  FSortAscending := AAscending;
  N := Int32(Length(FRows));
  if N <= 1 then begin Self.Invalidate(); Exit; end;

  HadSel := (FSelectedRow >= 0) and (FSelectedRow < N);
  SelTag := 0;
  SelKey := '';
  if HadSel then
  begin
    SelectedRef := FRows[FSelectedRow];
    SelTag := SelectedRef.Tag;
    if Length(SelectedRef.Cells) > 0 then SelKey := SelectedRef.Cells[0].Text;
  end;

  for I := 1 to N - 1 do
  begin
    KeyRow := FRows[I];
    J := I - 1;
    while J >= 0 do
    begin
      { Compare FRows[J] against KeyRow inline }
      FRows[J + 1] := FRows[J]; { Keep slot safe? Wait: compare before shifting }
      Break;
    end;
    { Clean insertion loop comparing cells directly }
    J := I - 1;
    while J >= 0 do
    begin
      FRows[J + 1] := KeyRow;
      Cmp := CompareRows(J, J + 1, ACol);
      if not AAscending then Cmp := -Cmp;
      if Cmp > 0 then
      begin
        FRows[J + 1] := FRows[J];
        FRows[J] := KeyRow;
        Dec(J);
      end
      else
      begin
        FRows[J + 1] := KeyRow;
        Break;
      end;
    end;
  end;

  if HadSel then
  begin
    for I := 0 to N - 1 do
    begin
      if (FRows[I].Tag = SelTag) and
         ((Length(FRows[I].Cells) = 0) or (FRows[I].Cells[0].Text = SelKey)) then
      begin
        FSelectedRow := I;
        Break;
      end;
    end;
  end;

  RebuildViewMap();
  Self.Invalidate();
end;

function TFlatDataGrid.LoadFromSqlite(ADb: TSqliteDb; const ASql: string): Int32;
var
  Stmt: TSqliteStmt;
  I, ColCnt: Int32;
  RowVals: array of string;
begin
  ClearRows();
  ClearColumns();
  if (ADb = nil) or (not ADb.IsOpen()) or (Trim(ASql) = '') then Exit(0);

  Stmt := ADb.Prepare(ASql);
  try
    ColCnt := Stmt.ColumnCount();
    for I := 0 to ColCnt - 1 do
      AddColumn(Stmt.ColumnName(I), 130, fckText, dtaLeft);
    SetLength(RowVals, ColCnt);
    while Stmt.Step() do
    begin
      for I := 0 to ColCnt - 1 do
      begin
        if Stmt.ColumnIsNull(I) then RowVals[I] := ''
        else RowVals[I] := Stmt.ColumnText(I);
      end;
      AddRow(RowVals, Int64(RowCount()));
    end;
  finally
    Stmt.FinalizeStmt();
    Stmt.Free();
  end;
  Result := RowCount();
end;

function TFlatDataGrid.HitColAtX(AX: Int32): Int32;
var
  C: Int;
begin
  ComputeColumnLayout(Float32(Self.ClientWidth));
  for C := 0 to Length(FColX) - 1 do
    if (Float32(AX) >= FColX[C]) and (Float32(AX) < FColX[C] + FColWs[C]) then
      Exit(Int32(C));
  Result := -1;
end;

procedure TFlatDataGrid.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Y1, Y2, Pct, BarW, RowRight: Float32;
  I, VIdx, BRow, C: Int;
  HeaderBg, RowBg, Fg, AccentClr, BorderClr: TColor;
  CellTxt: string;
  FV: Float64;
  BodyH, ContentH: Int32;
  Geom: TFlatScrollGeom;
begin
  if Self.Handle = nil then Exit;
  GetClientRect(Self.Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := Self.D2D;
  if (D = nil) or (not D.BeginPaint(Self.Handle, Self.EffectiveDpi(), PW, PH)) then
  begin
    Self.Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  W := Float32(Self.ClientWidth); if W < 20.0 then W := Float32(PW);
  H := Float32(Self.ClientHeight); if H < 20.0 then H := Float32(PH);
  try
    D.Clear(UiColorToD2D(UiResolveParentBg(Self), 255));
    if (W < 20.0) or (H < 20.0) then Exit;

    BorderClr := Th.Border;
    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, 8.0, 8.0, UiColorToD2D(Th.Surface, 255));

    ComputeColumnLayout(W);

    { Sticky Header }
    HeaderBg := UiBlendColor(Th.Surface, Th.SurfaceAlt, 0.70);
    D.FillRoundRect(2.0, 2.0, W - 2.0, Float32(FHeaderHeight), 7.0, 7.0, UiColorToD2D(HeaderBg, 255));
    D.FillRect(2.0, Float32(FHeaderHeight) - 8.0, W - 2.0, Float32(FHeaderHeight), UiColorToD2D(HeaderBg, 255));
    D.DrawLine(2.0, Float32(FHeaderHeight), W - 2.0, Float32(FHeaderHeight), UiColorToD2D(Th.Border, 255), 1.0);

    D.PushClip(2.0, 2.0, W - 2.0, Float32(FHeaderHeight));
    for C := 0 to Length(FCols) - 1 do
    begin
      D.PushClip(FColX[C] + 2.0, 2.0, FColX[C] + FColWs[C] - 2.0, Float32(FHeaderHeight));
      D.DrawText(FCols[C].Title, FColX[C] + 4.0, 2.0, FColX[C] + FColWs[C] - 18.0, Float32(FHeaderHeight),
        UiColorToD2D(Th.TextSecondary, 255), Th.FontName, Float32(Th.FontSize - 1), True, False,
        FCols[C].Align, dvaMiddle, False);
      if C = FSortColumn then
      begin
        if FSortAscending then
          DrawFlatIcon(D, fiChevronUp, FColX[C] + FColWs[C] - 16.0, (Float32(FHeaderHeight) - 12.0) * 0.5, 12.0,
            UiColorToD2D(Th.Primary, 255))
        else
          DrawFlatIcon(D, fiChevronDown, FColX[C] + FColWs[C] - 16.0, (Float32(FHeaderHeight) - 12.0) * 0.5, 12.0,
            UiColorToD2D(Th.Primary, 255));
      end;
      D.PopClip();
    end;
    D.PopClip();

    { Clipped Body Rows }
    BodyH := Self.ClientHeight - FHeaderHeight - 4;
    ContentH := Int32(Length(FViewMap)) * FRowHeight;
    Geom := CalcSlimScrollbar(W, Float32(FHeaderHeight) + 2.0, H - 2.0, FScrollY, ContentH, BodyH);
    if Geom.Visible then RowRight := W - 15.0 else RowRight := W - 10.0;

    D.PushClip(2.0, Float32(FHeaderHeight) + 1.0, W - 2.0, H - 2.0);
    if Length(FViewMap) = 0 then
    begin
      D.DrawText(FEmptyText, 12.0, Float32(FHeaderHeight) + 8.0, W - 12.0, H - 8.0,
        UiColorToD2D(Th.TextSecondary, 255), Th.FontName, Float32(Th.FontSize), False, False,
        dtaCenter, dvaMiddle, False);
    end
    else
    begin
      for VIdx := 0 to Length(FViewMap) - 1 do
      begin
        Y1 := Float32(FHeaderHeight + 2) + Float32(VIdx * FRowHeight - FScrollY);
        Y2 := Y1 + Float32(FRowHeight);
        if (Y2 < Float32(FHeaderHeight)) or (Y1 > H) then Continue;

        BRow := FViewMap[VIdx];
        if BRow = FSelectedRow then
          RowBg := UiBlendColor(Th.Surface, Th.Primary, 0.14)
        else if VIdx = FHoverVisRow then
          RowBg := UiBlendColor(Th.Surface, Th.SurfaceAlt, 0.85)
        else if FZebraStripes and ((VIdx and 1) = 1) then
          RowBg := UiBlendColor(Th.Surface, Th.Background, 0.45)
        else
          RowBg := Th.Surface;

        D.FillRect(2.0, Y1, RowRight, Y2, UiColorToD2D(RowBg, 255));
        if BRow = FSelectedRow then
          D.FillRect(2.0, Y1 + 3.0, 5.5, Y2 - 3.0, UiColorToD2D(Th.Primary, 255));
        D.DrawLine(6.0, Y2, RowRight, Y2, UiColorToD2D(UiBlendColor(Th.Surface, Th.Border, 0.45), 255), 1.0);

        for C := 0 to Length(FCols) - 1 do
        begin
          if (FColWs[C] <= 2.0) or (FColX[C] > W - 10.0) or (FColX[C] + FColWs[C] < 2.0) then Continue;
          if C < Length(FRows[BRow].Cells) then
            CellTxt := FRows[BRow].Cells[C].Text
          else
            CellTxt := '';

          D.PushClip(FColX[C], Y1, FColX[C] + FColWs[C], Y2);
          if (C < Length(FRows[BRow].Cells)) and (FRows[BRow].Cells[C].HasBadge or (FCols[C].Kind = fckBadge)) then
          begin
            if FRows[BRow].Cells[C].HasBadge then
              AccentClr := FlatVariantAccent(FRows[BRow].Cells[C].BadgeVariant, Th)
            else
              AccentClr := Th.Primary;
            if FColWs[C] > 18.0 then
            begin
              D.FillRoundRect(FColX[C] + 4.0, Y1 + 5.0, FColX[C] + FColWs[C] - 10.0, Y2 - 5.0, 10.0, 10.0,
                UiColorToD2D(UiBlendColor(Th.Surface, AccentClr, 0.18), 255));
              D.DrawText(CellTxt, FColX[C] + 6.0, Y1, FColX[C] + FColWs[C] - 12.0, Y2,
                UiColorToD2D(AccentClr, 255), Th.FontName, Float32(Th.FontSize - 1), True, False,
                dtaCenter, dvaMiddle, False);
            end;
          end
          else if FCols[C].Kind = fckProgress then
          begin
            if not ParseFloatSafe(CellTxt, FV) then FV := 0.0;
            if FV < 0.0 then FV := 0.0;
            if FV > 100.0 then FV := 100.0;
            Pct := Float32(FV / 100.0);
            BarW := FColWs[C] - 50.0;
            if BarW > 18.0 then
            begin
              D.FillRoundRect(FColX[C] + 4.0, Y1 + Float32(FRowHeight) * 0.5 - 4.0,
                FColX[C] + 4.0 + BarW, Y1 + Float32(FRowHeight) * 0.5 + 4.0, 4.0, 4.0,
                UiColorToD2D(UiBlendColor(Th.Surface, Th.Border, 0.70), 255));
              if Pct > 0.01 then
                D.FillRoundRect(FColX[C] + 4.0, Y1 + Float32(FRowHeight) * 0.5 - 4.0,
                  FColX[C] + 4.0 + BarW * Pct, Y1 + Float32(FRowHeight) * 0.5 + 4.0, 4.0, 4.0,
                  UiColorToD2D(Th.Primary, 255));
              D.DrawText(IntToStr(Round(FV)) + '%', FColX[C] + 8.0 + BarW, Y1, FColX[C] + FColWs[C] - 4.0, Y2,
                UiColorToD2D(Th.TextSecondary, 255), Th.FontName, Float32(Th.FontSize - 1), False, False,
                dtaRight, dvaMiddle, False);
            end
            else
              D.DrawText(IntToStr(Round(FV)) + '%', FColX[C] + 2.0, Y1, FColX[C] + FColWs[C] - 4.0, Y2,
                UiColorToD2D(Th.TextSecondary, 255), Th.FontName, Float32(Th.FontSize - 1), False, False,
                dtaCenter, dvaMiddle, False);
          end
          else
          begin
            Fg := Th.TextPrimary;
            if FColWs[C] > 14.0 then
              D.DrawText(CellTxt, FColX[C] + 4.0, Y1, FColX[C] + FColWs[C] - 8.0, Y2,
                UiColorToD2D(Fg, 255), Th.FontName, Float32(Th.FontSize), (BRow = FSelectedRow), False,
                FCols[C].Align, dvaMiddle, False);
          end;
          D.PopClip();
        end;
      end;
    end;

    DrawSlimScrollbar(D, Geom, FScrollHot, FScrollDragging, Th);
    D.PopClip();

    if Focused then
      D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, 8.0, 8.0, UiColorToD2D(Th.Primary, 255), 1.8)
    else
      D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, 8.0, 8.0, UiColorToD2D(BorderClr, 255), 1.0);
  finally
    D.EndPaint();
  end;
end;

procedure TFlatDataGrid.HandleCaptureChanged;
begin
  if FScrollDragging then
  begin
    FScrollDragging := False;
    Self.Invalidate();
  end;
end;

function TFlatDataGrid.CanHandleMouseWheel(): Boolean;
begin
  Result := True;
end;

procedure TFlatDataGrid.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  Geom: TFlatScrollGeom;
  Hit: TFlatScrollHit;
begin
  inherited DoMouseDown(AButton, AX, AY);
  Self.SetFocus();
  if AButton <> mbLeft then Exit;
  Geom := CalcSlimScrollbar(Float32(Self.ClientWidth), Float32(FHeaderHeight) + 2.0,
    Float32(Self.ClientHeight) - 2.0, FScrollY, Int32(Length(FViewMap)) * FRowHeight,
    Self.ClientHeight - FHeaderHeight - 4);
  Hit := HitSlimScrollbar(Geom, AX, AY);
  if Hit = fshThumb then
  begin
    FScrollDragging := True;
    FScrollDragStartY := AY;
    FScrollDragStartPos := FScrollY;
    SetCapture(Self.Handle);
    Self.Invalidate();
  end
  else if (Hit = fshTrackAbove) or (Hit = fshTrackBelow) then
  begin
    FScrollY := JumpSlimScrollbarPos(Geom, AY);
    ClampScroll();
    FScrollDragging := True;
    FScrollDragStartY := AY;
    FScrollDragStartPos := FScrollY;
    SetCapture(Self.Handle);
    Self.Invalidate();
  end;
end;

procedure TFlatDataGrid.DoMouseMove(AX, AY: Int32);
var
  VIdx: Int32;
  Geom: TFlatScrollGeom;
  HotNow: Boolean;
begin
  inherited DoMouseMove(AX, AY);
  Geom := CalcSlimScrollbar(Float32(Self.ClientWidth), Float32(FHeaderHeight) + 2.0,
    Float32(Self.ClientHeight) - 2.0, FScrollY, Int32(Length(FViewMap)) * FRowHeight,
    Self.ClientHeight - FHeaderHeight - 4);
  if FScrollDragging then
  begin
    FScrollY := DragSlimScrollbarPos(Geom, FScrollDragStartPos, FScrollDragStartY, AY);
    ClampScroll();
    Self.Invalidate();
    Exit;
  end;

  HotNow := HitSlimScrollbar(Geom, AX, AY) <> fshNone;
  if HotNow <> FScrollHot then
  begin
    FScrollHot := HotNow;
    if HotNow then FHoverVisRow := -1;
    Self.Invalidate();
    if HotNow then Exit;
  end
  else if HotNow then
    Exit;

  if AY > FHeaderHeight then
  begin
    VIdx := (AY - FHeaderHeight - 2 + FScrollY) div FRowHeight;
    if (VIdx < 0) or (VIdx >= Int32(Length(FViewMap))) then VIdx := -1;
  end
  else
    VIdx := -1;
  if VIdx <> FHoverVisRow then
  begin
    FHoverVisRow := VIdx;
    Self.Invalidate();
  end;
end;

procedure TFlatDataGrid.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  ColIdx, VIdx, BRow: Int32;
  EvSort: TFlatSortEvent;
  EvSel: TFlatRowSelectEvent;
  EvCell: TFlatCellClickEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and FScrollDragging then
  begin
    FScrollDragging := False;
    ReleaseCapture();
    Self.Invalidate();
    Exit;
  end;
  if AButton <> mbLeft then Exit;
  Self.SetFocus();

  ColIdx := HitColAtX(AX);
  if AY <= FHeaderHeight then
  begin
    if ColIdx >= 0 then
    begin
      if FSortColumn = ColIdx then FSortAscending := not FSortAscending
      else FSortAscending := True;
      SortByColumn(ColIdx, FSortAscending);
      EvSort := FOnSort;
      if Assigned(EvSort) then EvSort(Self, FSortColumn, FSortAscending);
    end;
    Exit;
  end;

  VIdx := (AY - FHeaderHeight - 2 + FScrollY) div FRowHeight;
  if (VIdx >= 0) and (VIdx < Int32(Length(FViewMap))) then
  begin
    BRow := FViewMap[VIdx];
    FSelectedRow := BRow;
    if ColIdx >= 0 then FSelectedCol := ColIdx;
    EnsureVisRowVisible(VIdx);
    Self.Invalidate();
    EvSel := FOnSelectRow;
    if Assigned(EvSel) then EvSel(Self, FSelectedRow);
    EvCell := FOnCellClick;
    if Assigned(EvCell) then EvCell(Self, FSelectedRow, FSelectedCol);
  end;
end;

procedure TFlatDataGrid.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if (FHoverVisRow <> -1) or ((not FScrollDragging) and FScrollHot) then
  begin
    FHoverVisRow := -1;
    if not FScrollDragging then FScrollHot := False;
    Self.Invalidate();
  end;
end;

procedure TFlatDataGrid.DoMouseWheel(ADelta: Int32; AX, AY: Int32);
begin
  inherited DoMouseWheel(ADelta, AX, AY);
  FScrollY := FScrollY - WheelScrollDelta(ADelta, FRowHeight * 2);
  ClampScroll();
  Self.Invalidate();
end;

procedure TFlatDataGrid.HandleKeyDown(AVKey: UInt16);
var
  VIdx, NewVIdx, PageRows: Int32;
  Ev: TFlatRowSelectEvent;
begin
  inherited HandleKeyDown(AVKey);
  if Length(FViewMap) = 0 then Exit;
  VIdx := FindVisIndexOfRow(FSelectedRow);
  if VIdx < 0 then VIdx := 0;
  PageRows := (Self.ClientHeight - FHeaderHeight) div FRowHeight;
  if PageRows < 1 then PageRows := 1;

  NewVIdx := VIdx;
  case AVKey of
    LOCAL_VK_UP:    if NewVIdx > 0 then Dec(NewVIdx);
    LOCAL_VK_DOWN:  if NewVIdx < Int32(Length(FViewMap)) - 1 then Inc(NewVIdx);
    LOCAL_VK_HOME:  NewVIdx := 0;
    LOCAL_VK_END:   NewVIdx := Int32(Length(FViewMap)) - 1;
    LOCAL_VK_PRIOR: begin NewVIdx := NewVIdx - PageRows; if NewVIdx < 0 then NewVIdx := 0; end;
    LOCAL_VK_NEXT:  begin NewVIdx := NewVIdx + PageRows; if NewVIdx >= Int32(Length(FViewMap)) then NewVIdx := Int32(Length(FViewMap)) - 1; end;
  else
    Exit;
  end;

  if FSelectedRow <> FViewMap[NewVIdx] then
  begin
    FSelectedRow := FViewMap[NewVIdx];
    EnsureVisRowVisible(NewVIdx);
    Self.Invalidate();
    Ev := FOnSelectRow;
    if Assigned(Ev) then Ev(Self, FSelectedRow);
  end;
end;

{ TFlatListBox }

constructor TFlatListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Width := 280;
  Self.Height := 260;
  Self.Cursor := crHandPoint;
  TabStop := True;
  AccessibleRole := arList;
  SetLength(FItems, 0);
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FMultiSelect := False;
  FItemHeight := 52;
  FScrollY := 0;
  FScrollDragging := False;
  FScrollHot := False;
  FScrollDragStartY := 0;
  FScrollDragStartPos := 0;
  FEmptyText := 'List is empty';
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatListBox.Destroy;
begin
  FOnSelect := nil;
  SetLength(FItems, 0);
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatListBox.ClampScroll;
var
  MaxS: Int32;
begin
  MaxS := Int32(Length(FItems)) * FItemHeight - (Self.ClientHeight - 8);
  if MaxS < 0 then MaxS := 0;
  if FScrollY < 0 then FScrollY := 0;
  if FScrollY > MaxS then FScrollY := MaxS;
end;

procedure TFlatListBox.DoResize;
begin
  ClampScroll();
  inherited DoResize();
end;

procedure TFlatListBox.EnsureItemVisible(AIndex: Int32);
var
  ViewH, TopY, BotY: Int32;
begin
  if AIndex < 0 then Exit;
  ViewH := Self.ClientHeight - 8;
  if ViewH <= 0 then Exit;
  TopY := AIndex * FItemHeight;
  BotY := TopY + FItemHeight;
  if TopY < FScrollY then FScrollY := TopY
  else if BotY > FScrollY + ViewH then FScrollY := BotY - ViewH;
  ClampScroll();
end;

function TFlatListBox.AddItem(const ATitle: string; const ASubtitle: string;
  AIcon: TFlatIcon; const ABadge: string; ABadgeVariant: TFlatVariant; ATag: Int64): Int32;
var
  N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N].Title := ATitle;
  FItems[N].Subtitle := ASubtitle;
  FItems[N].Icon := AIcon;
  FItems[N].Badge := ABadge;
  FItems[N].BadgeVariant := ABadgeVariant;
  FItems[N].Selected := False;
  FItems[N].Tag := ATag;
  if FSelectedIndex < 0 then
  begin
    FSelectedIndex := 0;
    FItems[0].Selected := True;
  end;
  Self.Invalidate();
  Result := Int32(N);
end;

procedure TFlatListBox.Clear;
begin
  SetLength(FItems, 0);
  FSelectedIndex := -1;
  FHoverIndex := -1;
  FScrollY := 0;
  Self.Invalidate();
end;

function TFlatListBox.ItemCount(): Int32; begin Result := Int32(Length(FItems)); end;

function TFlatListBox.GetTitle(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit('');
  Result := FItems[AIndex].Title;
end;

function TFlatListBox.GetSubtitle(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit('');
  Result := FItems[AIndex].Subtitle;
end;

function TFlatListBox.IsSelected(AIndex: Int32): Boolean;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit(False);
  Result := FItems[AIndex].Selected;
end;

procedure TFlatListBox.SetSelected(AIndex: Int32; AVal: Boolean);
var
  I: Int;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FItems))) then Exit;
  if (not FMultiSelect) and AVal then
  begin
    for I := 0 to Length(FItems) - 1 do
      FItems[I].Selected := False;
  end;
  FItems[AIndex].Selected := AVal;
  if AVal then FSelectedIndex := AIndex;
  Self.Invalidate();
end;

function TFlatListBox.SelectedCount(): Int32;
var
  I, Cnt: Int;
begin
  Cnt := 0;
  for I := 0 to Length(FItems) - 1 do
    if FItems[I].Selected then Inc(Cnt);
  Result := Int32(Cnt);
end;

procedure TFlatListBox.SetSelectedIndex(AValue: Int32);
var
  I: Int;
  Ev: TFlatNavSelectEvent;
begin
  if Length(FItems) = 0 then begin FSelectedIndex := -1; Exit; end;
  if AValue < 0 then AValue := 0;
  if AValue >= Int32(Length(FItems)) then AValue := Int32(Length(FItems)) - 1;
  FSelectedIndex := AValue;
  if not FMultiSelect then
  begin
    for I := 0 to Length(FItems) - 1 do
      FItems[I].Selected := (Int32(I) = AValue);
  end
  else
    FItems[AValue].Selected := True;
  EnsureItemVisible(AValue);
  Self.Invalidate();
  Ev := FOnSelect;
  if Assigned(Ev) then Ev(Self, FSelectedIndex, FItems[FSelectedIndex].Title);
end;

procedure TFlatListBox.SetMultiSelect(AValue: Boolean);
begin
  FMultiSelect := AValue;
  Self.Invalidate();
end;

procedure TFlatListBox.SetItemHeight(AValue: Int32);
begin
  if AValue < 30 then AValue := 30;
  FItemHeight := AValue;
  ClampScroll();
  Self.Invalidate();
end;

procedure TFlatListBox.SetEmptyText(const AValue: string);
begin
  FEmptyText := AValue;
  Self.Invalidate();
end;

procedure TFlatListBox.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Y1, Y2, TextL, TextR, BadgeW: Float32;
  I: Int;
  RowBg, BadgeClr: TColor;
  Geom: TFlatScrollGeom;
begin
  if Self.Handle = nil then Exit;
  GetClientRect(Self.Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := Self.D2D;
  if (D = nil) or (not D.BeginPaint(Self.Handle, Self.EffectiveDpi(), PW, PH)) then
  begin
    Self.Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  W := Float32(Self.ClientWidth); if W < 20.0 then W := Float32(PW);
  H := Float32(Self.ClientHeight); if H < 20.0 then H := Float32(PH);
  try
    D.Clear(UiColorToD2D(UiResolveParentBg(Self), 255));
    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, 8.0, 8.0, UiColorToD2D(Th.Surface, 255));

    D.PushClip(2.0, 2.0, W - 2.0, H - 2.0);
    if Length(FItems) = 0 then
    begin
      D.DrawText(FEmptyText, 12.0, 8.0, W - 12.0, H - 8.0,
        UiColorToD2D(Th.TextSecondary, 255), Th.FontName, Float32(Th.FontSize), False, False, dtaCenter, dvaMiddle, False);
    end
    else
    begin
      for I := 0 to Length(FItems) - 1 do
      begin
        Y1 := 4.0 + Float32(I * FItemHeight - FScrollY);
        Y2 := Y1 + Float32(FItemHeight);
        if (Y2 < 0.0) or (Y1 > H) then Continue;

        if FItems[I].Selected then
          RowBg := UiBlendColor(Th.Surface, Th.Primary, 0.14)
        else if Int32(I) = FHoverIndex then
          RowBg := UiBlendColor(Th.Surface, Th.SurfaceAlt, 0.85)
        else
          RowBg := Th.Surface;

        D.FillRoundRect(6.0, Y1 + 2.0, W - 12.0, Y2 - 2.0, 6.0, 6.0, UiColorToD2D(RowBg, 255));
        if FItems[I].Selected then
          D.FillRoundRect(6.0, Y1 + 8.0, 9.5, Y2 - 8.0, 2.0, 2.0, UiColorToD2D(Th.Primary, 255));

        TextL := 16.0;
        if FItems[I].Icon <> fiNone then
        begin
          DrawFlatIcon(D, FItems[I].Icon, 16.0, Y1 + (Float32(FItemHeight) - 16.0) * 0.5, 16.0,
            UiColorToD2D(Th.Primary, 255));
          TextL := 40.0;
        end;

        TextR := W - 18.0;
        if FItems[I].Badge <> '' then
        begin
          BadgeW := Float32(Length(FItems[I].Badge)) * 7.5 + 16.0;
          if BadgeW < 42.0 then BadgeW := 42.0;
          if BadgeW > 110.0 then BadgeW := 110.0;
          if (TextR - TextL) >= (BadgeW + 40.0) then
          begin
            BadgeClr := FlatVariantAccent(FItems[I].BadgeVariant, Th);
            D.FillRoundRect(W - 18.0 - BadgeW, Y1 + Float32(FItemHeight) * 0.5 - 10.0,
              W - 18.0, Y1 + Float32(FItemHeight) * 0.5 + 10.0, 10.0, 10.0,
              UiColorToD2D(UiBlendColor(Th.Surface, BadgeClr, 0.18), 255));
            D.DrawText(FItems[I].Badge, W - 18.0 - BadgeW, Y1, W - 18.0, Y2,
              UiColorToD2D(BadgeClr, 255), Th.FontName, Float32(Th.FontSize - 1), True, False, dtaCenter, dvaMiddle, False);
            TextR := W - 26.0 - BadgeW;
          end;
        end;

        if TextR > TextL + 4.0 then
        begin
          D.PushClip(TextL, Y1, TextR, Y2);
          if FItems[I].Subtitle <> '' then
          begin
            D.DrawText(FItems[I].Title, TextL, Y1 + 5.0, TextR, Y1 + Float32(FItemHeight) * 0.52,
              UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize), True, False, dtaLeft, dvaBottom, False);
            D.DrawText(FItems[I].Subtitle, TextL, Y1 + Float32(FItemHeight) * 0.54, TextR, Y2 - 4.0,
              UiColorToD2D(Th.TextSecondary, 255), Th.FontName, Float32(Th.FontSize - 1), False, False, dtaLeft, dvaTop, False);
          end
          else
          begin
            D.DrawText(FItems[I].Title, TextL, Y1, TextR, Y2,
              UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize), FItems[I].Selected, False, dtaLeft, dvaMiddle, False);
          end;
          D.PopClip();
        end;
      end;
    end;

    Geom := CalcSlimScrollbar(W, 4.0, H - 4.0, FScrollY, Int32(Length(FItems)) * FItemHeight, Self.ClientHeight - 8);
    DrawSlimScrollbar(D, Geom, FScrollHot, FScrollDragging, Th);
    D.PopClip();

    if Focused then
      D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, 8.0, 8.0, UiColorToD2D(Th.Primary, 255), 1.8)
    else
      D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, 8.0, 8.0, UiColorToD2D(Th.Border, 255), 1.0);
  finally
    D.EndPaint();
  end;
end;

procedure TFlatListBox.HandleCaptureChanged;
begin
  if FScrollDragging then
  begin
    FScrollDragging := False;
    Self.Invalidate();
  end;
end;

function TFlatListBox.CanHandleMouseWheel(): Boolean;
begin
  Result := True;
end;

procedure TFlatListBox.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  Geom: TFlatScrollGeom;
  Hit: TFlatScrollHit;
begin
  inherited DoMouseDown(AButton, AX, AY);
  Self.SetFocus();
  if AButton <> mbLeft then Exit;
  Geom := CalcSlimScrollbar(Float32(Self.ClientWidth), 4.0, Float32(Self.ClientHeight) - 4.0,
    FScrollY, Int32(Length(FItems)) * FItemHeight, Self.ClientHeight - 8);
  Hit := HitSlimScrollbar(Geom, AX, AY);
  if Hit = fshThumb then
  begin
    FScrollDragging := True;
    FScrollDragStartY := AY;
    FScrollDragStartPos := FScrollY;
    SetCapture(Self.Handle);
    Self.Invalidate();
  end
  else if (Hit = fshTrackAbove) or (Hit = fshTrackBelow) then
  begin
    FScrollY := JumpSlimScrollbarPos(Geom, AY);
    ClampScroll();
    FScrollDragging := True;
    FScrollDragStartY := AY;
    FScrollDragStartPos := FScrollY;
    SetCapture(Self.Handle);
    Self.Invalidate();
  end;
end;

procedure TFlatListBox.DoMouseMove(AX, AY: Int32);
var
  Idx: Int32;
  Geom: TFlatScrollGeom;
  HotNow: Boolean;
begin
  inherited DoMouseMove(AX, AY);
  Geom := CalcSlimScrollbar(Float32(Self.ClientWidth), 4.0, Float32(Self.ClientHeight) - 4.0,
    FScrollY, Int32(Length(FItems)) * FItemHeight, Self.ClientHeight - 8);
  if FScrollDragging then
  begin
    FScrollY := DragSlimScrollbarPos(Geom, FScrollDragStartPos, FScrollDragStartY, AY);
    ClampScroll();
    Self.Invalidate();
    Exit;
  end;

  HotNow := HitSlimScrollbar(Geom, AX, AY) <> fshNone;
  if HotNow <> FScrollHot then
  begin
    FScrollHot := HotNow;
    if HotNow then FHoverIndex := -1;
    Self.Invalidate();
    if HotNow then Exit;
  end
  else if HotNow then
    Exit;

  Idx := (AY - 4 + FScrollY) div FItemHeight;
  if (Idx < 0) or (Idx >= Int32(Length(FItems))) then Idx := -1;
  if Idx <> FHoverIndex then
  begin
    FHoverIndex := Idx;
    Self.Invalidate();
  end;
end;

procedure TFlatListBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Idx: Int32;
  Ev: TFlatNavSelectEvent;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and FScrollDragging then
  begin
    FScrollDragging := False;
    ReleaseCapture();
    Self.Invalidate();
    Exit;
  end;
  if AButton <> mbLeft then Exit;
  Self.SetFocus();
  Idx := (AY - 4 + FScrollY) div FItemHeight;
  if (Idx < 0) or (Idx >= Int32(Length(FItems))) then Exit;
  if FMultiSelect then
  begin
    FItems[Idx].Selected := not FItems[Idx].Selected;
    FSelectedIndex := Idx;
    EnsureItemVisible(Idx);
    Self.Invalidate();
    Ev := FOnSelect;
    if Assigned(Ev) then Ev(Self, FSelectedIndex, FItems[Idx].Title);
  end
  else
    SetSelectedIndex(Idx);
end;

procedure TFlatListBox.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if (FHoverIndex <> -1) or ((not FScrollDragging) and FScrollHot) then
  begin
    FHoverIndex := -1;
    if not FScrollDragging then FScrollHot := False;
    Self.Invalidate();
  end;
end;

procedure TFlatListBox.DoMouseWheel(ADelta: Int32; AX, AY: Int32);
begin
  inherited DoMouseWheel(ADelta, AX, AY);
  FScrollY := FScrollY - WheelScrollDelta(ADelta, FItemHeight);
  ClampScroll();
  Self.Invalidate();
end;

procedure TFlatListBox.HandleKeyDown(AVKey: UInt16);
var
  Idx: Int32;
  Ev: TFlatNavSelectEvent;
begin
  inherited HandleKeyDown(AVKey);
  if Length(FItems) = 0 then Exit;
  Idx := FSelectedIndex;
  if Idx < 0 then Idx := 0;
  case AVKey of
    LOCAL_VK_UP:   if Idx > 0 then SetSelectedIndex(Idx - 1);
    LOCAL_VK_DOWN: if Idx < Int32(Length(FItems)) - 1 then SetSelectedIndex(Idx + 1);
    LOCAL_VK_HOME: SetSelectedIndex(0);
    LOCAL_VK_END:  SetSelectedIndex(Int32(Length(FItems)) - 1);
    LOCAL_VK_SPACE:
      if FMultiSelect then
      begin
        FItems[Idx].Selected := not FItems[Idx].Selected;
        Self.Invalidate();
        Ev := FOnSelect;
        if Assigned(Ev) then Ev(Self, Idx, FItems[Idx].Title);
      end;
  end;
end;

{ TFlatTreeView }

constructor TFlatTreeView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Self.Width := 260;
  Self.Height := 300;
  Self.Cursor := crHandPoint;
  TabStop := True;
  AccessibleRole := arTree;
  SetLength(FNodes, 0);
  SetLength(FVisible, 0);
  FSelectedId := -1;
  FHoverVisIdx := -1;
  FIndentSize := 18;
  FRowHeight := 30;
  FScrollY := 0;
  FScrollDragging := False;
  FScrollHot := False;
  FScrollDragStartY := 0;
  FScrollDragStartPos := 0;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatTreeView.Destroy;
begin
  FOnSelect := nil;
  SetLength(FNodes, 0);
  SetLength(FVisible, 0);
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

function TFlatTreeView.NodeHasChildren(ANodeId: Int32): Boolean;
var
  I: Int;
begin
  for I := 0 to Length(FNodes) - 1 do
    if FNodes[I].ParentId = ANodeId then Exit(True);
  Result := False;
end;

procedure TFlatTreeView.RebuildVisible;

  procedure AppendSubtree(AParentId: Int32; ADepth: Int32);
  var
    I, N: Int;
    HasCh: Boolean;
  begin
    for I := 0 to Length(FNodes) - 1 do
    begin
      if FNodes[I].ParentId = AParentId then
      begin
        HasCh := NodeHasChildren(FNodes[I].Id);
        N := Length(FVisible);
        SetLength(FVisible, N + 1);
        FVisible[N].NodeIdx := Int32(I);
        FVisible[N].Depth := ADepth;
        FVisible[N].HasChildren := HasCh;
        if HasCh and FNodes[I].Expanded then
          AppendSubtree(FNodes[I].Id, ADepth + 1);
      end;
    end;
  end;

begin
  SetLength(FVisible, 0);
  AppendSubtree(-1, 0);
  ClampScroll();
end;

procedure TFlatTreeView.ClampScroll;
var
  MaxS: Int32;
begin
  MaxS := Int32(Length(FVisible)) * FRowHeight - (Self.ClientHeight - 8);
  if MaxS < 0 then MaxS := 0;
  if FScrollY < 0 then FScrollY := 0;
  if FScrollY > MaxS then FScrollY := MaxS;
end;

procedure TFlatTreeView.DoResize;
begin
  ClampScroll();
  inherited DoResize();
end;

function TFlatTreeView.FindVisIndex(ANodeId: Int32): Int32;
var
  I: Int;
begin
  for I := 0 to Length(FVisible) - 1 do
    if FNodes[FVisible[I].NodeIdx].Id = ANodeId then Exit(Int32(I));
  Result := -1;
end;

procedure TFlatTreeView.EnsureVisVisible(AVisIdx: Int32);
var
  ViewH, TopY, BotY: Int32;
begin
  if AVisIdx < 0 then Exit;
  ViewH := Self.ClientHeight - 8;
  if ViewH <= 0 then Exit;
  TopY := AVisIdx * FRowHeight;
  BotY := TopY + FRowHeight;
  if TopY < FScrollY then FScrollY := TopY
  else if BotY > FScrollY + ViewH then FScrollY := BotY - ViewH;
  ClampScroll();
end;

function TFlatTreeView.AddNode(AParentId: Int32; const ACaption: string;
  AIcon: TFlatIcon; const ABadge: string; ATag: Int64): Int32;
var
  N: Int;
begin
  N := Length(FNodes);
  SetLength(FNodes, N + 1);
  FNodes[N].Id := Int32(N);
  FNodes[N].ParentId := AParentId;
  FNodes[N].Caption := ACaption;
  FNodes[N].Icon := AIcon;
  FNodes[N].Expanded := True;
  FNodes[N].Badge := ABadge;
  FNodes[N].Tag := ATag;
  if FSelectedId < 0 then FSelectedId := FNodes[N].Id;
  RebuildVisible();
  Self.Invalidate();
  Result := FNodes[N].Id;
end;

procedure TFlatTreeView.Clear;
begin
  SetLength(FNodes, 0);
  SetLength(FVisible, 0);
  FSelectedId := -1;
  FHoverVisIdx := -1;
  FScrollY := 0;
  Self.Invalidate();
end;

function TFlatTreeView.NodeCount(): Int32; begin Result := Int32(Length(FNodes)); end;
function TFlatTreeView.VisibleCount(): Int32; begin Result := Int32(Length(FVisible)); end;

function TFlatTreeView.GetNodeCaption(ANodeId: Int32): string;
begin
  if (ANodeId < 0) or (ANodeId >= Int32(Length(FNodes))) then Exit('');
  Result := FNodes[ANodeId].Caption;
end;

function TFlatTreeView.GetNodeTag(ANodeId: Int32): Int64;
begin
  if (ANodeId < 0) or (ANodeId >= Int32(Length(FNodes))) then Exit(0);
  Result := FNodes[ANodeId].Tag;
end;

function TFlatTreeView.IsExpanded(ANodeId: Int32): Boolean;
begin
  if (ANodeId < 0) or (ANodeId >= Int32(Length(FNodes))) then Exit(False);
  Result := FNodes[ANodeId].Expanded;
end;

procedure TFlatTreeView.SetExpanded(ANodeId: Int32; AExpanded: Boolean);
begin
  if (ANodeId < 0) or (ANodeId >= Int32(Length(FNodes))) then Exit;
  if FNodes[ANodeId].Expanded <> AExpanded then
  begin
    FNodes[ANodeId].Expanded := AExpanded;
    RebuildVisible();
    Self.Invalidate();
  end;
end;

procedure TFlatTreeView.ToggleExpand(ANodeId: Int32);
begin
  if (ANodeId < 0) or (ANodeId >= Int32(Length(FNodes))) then Exit;
  SetExpanded(ANodeId, not FNodes[ANodeId].Expanded);
end;

procedure TFlatTreeView.ExpandAll;
var
  I: Int;
begin
  for I := 0 to Length(FNodes) - 1 do FNodes[I].Expanded := True;
  RebuildVisible();
  Self.Invalidate();
end;

procedure TFlatTreeView.CollapseAll;
var
  I: Int;
begin
  for I := 0 to Length(FNodes) - 1 do FNodes[I].Expanded := False;
  RebuildVisible();
  Self.Invalidate();
end;

procedure TFlatTreeView.SetSelectedId(AValue: Int32);
var
  Ev: TFlatNavSelectEvent;
  VIdx: Int32;
begin
  if (AValue < 0) or (AValue >= Int32(Length(FNodes))) then Exit;
  if FSelectedId <> AValue then
  begin
    FSelectedId := AValue;
    VIdx := FindVisIndex(AValue);
    if VIdx >= 0 then EnsureVisVisible(VIdx);
    Self.Invalidate();
    Ev := FOnSelect;
    if Assigned(Ev) then Ev(Self, FSelectedId, FNodes[FSelectedId].Caption);
  end;
end;

procedure TFlatTreeView.SetIndentSize(AValue: Int32);
begin
  if AValue < 10 then AValue := 10;
  FIndentSize := AValue;
  Self.Invalidate();
end;

procedure TFlatTreeView.SetRowHeight(AValue: Int32);
begin
  if AValue < 22 then AValue := 22;
  FRowHeight := AValue;
  ClampScroll();
  Self.Invalidate();
end;

procedure TFlatTreeView.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Y1, Y2, XStart, TextR, BadgeW: Float32;
  I, NodeI: Int;
  RowBg: TColor;
  Geom: TFlatScrollGeom;
begin
  if Self.Handle = nil then Exit;
  GetClientRect(Self.Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := Self.D2D;
  if (D = nil) or (not D.BeginPaint(Self.Handle, Self.EffectiveDpi(), PW, PH)) then
  begin
    Self.Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  W := Float32(Self.ClientWidth); if W < 20.0 then W := Float32(PW);
  H := Float32(Self.ClientHeight); if H < 20.0 then H := Float32(PH);
  try
    D.Clear(UiColorToD2D(UiResolveParentBg(Self), 255));
    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, 8.0, 8.0, UiColorToD2D(Th.Surface, 255));

    D.PushClip(2.0, 2.0, W - 2.0, H - 2.0);
    for I := 0 to Length(FVisible) - 1 do
    begin
      Y1 := 4.0 + Float32(I * FRowHeight - FScrollY);
      Y2 := Y1 + Float32(FRowHeight);
      if (Y2 < 0.0) or (Y1 > H) then Continue;

      NodeI := FVisible[I].NodeIdx;
      if FNodes[NodeI].Id = FSelectedId then
        RowBg := UiBlendColor(Th.Surface, Th.Primary, 0.14)
      else if Int32(I) = FHoverVisIdx then
        RowBg := UiBlendColor(Th.Surface, Th.SurfaceAlt, 0.85)
      else
        RowBg := Th.Surface;

      D.FillRoundRect(4.0, Y1 + 1.0, W - 10.0, Y2 - 1.0, 5.0, 5.0, UiColorToD2D(RowBg, 255));
      if FNodes[NodeI].Id = FSelectedId then
        D.FillRoundRect(4.0, Y1 + 5.0, 7.5, Y2 - 5.0, 2.0, 2.0, UiColorToD2D(Th.Primary, 255));

      XStart := 12.0 + Float32(FVisible[I].Depth * FIndentSize);
      if FVisible[I].HasChildren then
      begin
        if FNodes[NodeI].Expanded then
          DrawFlatIcon(D, fiChevronDown, XStart, Y1 + (Float32(FRowHeight) - 12.0) * 0.5, 12.0,
            UiColorToD2D(Th.TextSecondary, 255))
        else
          DrawFlatIcon(D, fiChevronRight, XStart, Y1 + (Float32(FRowHeight) - 12.0) * 0.5, 12.0,
            UiColorToD2D(Th.TextSecondary, 255));
      end;
      XStart := XStart + 16.0;

      if FNodes[NodeI].Icon <> fiNone then
      begin
        DrawFlatIcon(D, FNodes[NodeI].Icon, XStart, Y1 + (Float32(FRowHeight) - 14.0) * 0.5, 14.0,
          UiColorToD2D(Th.Primary, 255));
        XStart := XStart + 20.0;
      end;

      TextR := W - 14.0;
      if FNodes[NodeI].Badge <> '' then
      begin
        BadgeW := Float32(Length(FNodes[NodeI].Badge)) * 7.0 + 14.0;
        if BadgeW < 28.0 then BadgeW := 28.0;
        if (TextR - XStart) >= (BadgeW + 32.0) then
        begin
          D.FillRoundRect(W - 14.0 - BadgeW, Y1 + Float32(FRowHeight) * 0.5 - 9.0,
            W - 14.0, Y1 + Float32(FRowHeight) * 0.5 + 9.0, 9.0, 9.0,
            UiColorToD2D(UiBlendColor(Th.Surface, Th.Primary, 0.16), 255));
          D.DrawText(FNodes[NodeI].Badge, W - 14.0 - BadgeW, Y1, W - 14.0, Y2,
            UiColorToD2D(Th.Primary, 255), Th.FontName, Float32(Th.FontSize - 1), True, False, dtaCenter, dvaMiddle, False);
          TextR := W - 20.0 - BadgeW;
        end;
      end;

      if TextR > XStart + 4.0 then
      begin
        D.PushClip(XStart, Y1, TextR, Y2);
        D.DrawText(FNodes[NodeI].Caption, XStart, Y1, TextR, Y2,
          UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize),
          (FNodes[NodeI].Id = FSelectedId), False, dtaLeft, dvaMiddle, False);
        D.PopClip();
      end;
    end;

    Geom := CalcSlimScrollbar(W, 4.0, H - 4.0, FScrollY, Int32(Length(FVisible)) * FRowHeight, Self.ClientHeight - 8);
    DrawSlimScrollbar(D, Geom, FScrollHot, FScrollDragging, Th);
    D.PopClip();

    if Focused then
      D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, 8.0, 8.0, UiColorToD2D(Th.Primary, 255), 1.8)
    else
      D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, 8.0, 8.0, UiColorToD2D(Th.Border, 255), 1.0);
  finally
    D.EndPaint();
  end;
end;

procedure TFlatTreeView.HandleCaptureChanged;
begin
  if FScrollDragging then
  begin
    FScrollDragging := False;
    Self.Invalidate();
  end;
end;

function TFlatTreeView.CanHandleMouseWheel(): Boolean;
begin
  Result := True;
end;

procedure TFlatTreeView.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  Geom: TFlatScrollGeom;
  Hit: TFlatScrollHit;
begin
  inherited DoMouseDown(AButton, AX, AY);
  Self.SetFocus();
  if AButton <> mbLeft then Exit;
  Geom := CalcSlimScrollbar(Float32(Self.ClientWidth), 4.0, Float32(Self.ClientHeight) - 4.0,
    FScrollY, Int32(Length(FVisible)) * FRowHeight, Self.ClientHeight - 8);
  Hit := HitSlimScrollbar(Geom, AX, AY);
  if Hit = fshThumb then
  begin
    FScrollDragging := True;
    FScrollDragStartY := AY;
    FScrollDragStartPos := FScrollY;
    SetCapture(Self.Handle);
    Self.Invalidate();
  end
  else if (Hit = fshTrackAbove) or (Hit = fshTrackBelow) then
  begin
    FScrollY := JumpSlimScrollbarPos(Geom, AY);
    ClampScroll();
    FScrollDragging := True;
    FScrollDragStartY := AY;
    FScrollDragStartPos := FScrollY;
    SetCapture(Self.Handle);
    Self.Invalidate();
  end;
end;

procedure TFlatTreeView.DoMouseMove(AX, AY: Int32);
var
  VIdx: Int32;
  Geom: TFlatScrollGeom;
  HotNow: Boolean;
begin
  inherited DoMouseMove(AX, AY);
  Geom := CalcSlimScrollbar(Float32(Self.ClientWidth), 4.0, Float32(Self.ClientHeight) - 4.0,
    FScrollY, Int32(Length(FVisible)) * FRowHeight, Self.ClientHeight - 8);
  if FScrollDragging then
  begin
    FScrollY := DragSlimScrollbarPos(Geom, FScrollDragStartPos, FScrollDragStartY, AY);
    ClampScroll();
    Self.Invalidate();
    Exit;
  end;

  HotNow := HitSlimScrollbar(Geom, AX, AY) <> fshNone;
  if HotNow <> FScrollHot then
  begin
    FScrollHot := HotNow;
    if HotNow then FHoverVisIdx := -1;
    Self.Invalidate();
    if HotNow then Exit;
  end
  else if HotNow then
    Exit;

  VIdx := (AY - 4 + FScrollY) div FRowHeight;
  if (VIdx < 0) or (VIdx >= Int32(Length(FVisible))) then VIdx := -1;
  if VIdx <> FHoverVisIdx then
  begin
    FHoverVisIdx := VIdx;
    Self.Invalidate();
  end;
end;

procedure TFlatTreeView.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  VIdx, NodeI, ChevX: Int32;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and FScrollDragging then
  begin
    FScrollDragging := False;
    ReleaseCapture();
    Self.Invalidate();
    Exit;
  end;
  if AButton <> mbLeft then Exit;
  Self.SetFocus();
  VIdx := (AY - 4 + FScrollY) div FRowHeight;
  if (VIdx < 0) or (VIdx >= Int32(Length(FVisible))) then Exit;
  NodeI := FVisible[VIdx].NodeIdx;
  ChevX := 12 + FVisible[VIdx].Depth * FIndentSize;
  if FVisible[VIdx].HasChildren and (AX >= ChevX - 4) and (AX <= ChevX + 16) then
    ToggleExpand(FNodes[NodeI].Id)
  else
    SetSelectedId(FNodes[NodeI].Id);
end;

procedure TFlatTreeView.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if (FHoverVisIdx <> -1) or ((not FScrollDragging) and FScrollHot) then
  begin
    FHoverVisIdx := -1;
    if not FScrollDragging then FScrollHot := False;
    Self.Invalidate();
  end;
end;

procedure TFlatTreeView.DoMouseWheel(ADelta: Int32; AX, AY: Int32);
begin
  inherited DoMouseWheel(ADelta, AX, AY);
  FScrollY := FScrollY - WheelScrollDelta(ADelta, FRowHeight);
  ClampScroll();
  Self.Invalidate();
end;

procedure TFlatTreeView.HandleKeyDown(AVKey: UInt16);
var
  VIdx, NodeI: Int32;
begin
  inherited HandleKeyDown(AVKey);
  if Length(FVisible) = 0 then Exit;
  VIdx := FindVisIndex(FSelectedId);
  if VIdx < 0 then VIdx := 0;
  NodeI := FVisible[VIdx].NodeIdx;

  case AVKey of
    LOCAL_VK_UP:    if VIdx > 0 then SetSelectedId(FNodes[FVisible[VIdx - 1].NodeIdx].Id);
    LOCAL_VK_DOWN:  if VIdx < Int32(Length(FVisible)) - 1 then SetSelectedId(FNodes[FVisible[VIdx + 1].NodeIdx].Id);
    LOCAL_VK_HOME:  SetSelectedId(FNodes[FVisible[0].NodeIdx].Id);
    LOCAL_VK_END:   SetSelectedId(FNodes[FVisible[Length(FVisible) - 1].NodeIdx].Id);
    LOCAL_VK_RIGHT:
      if FVisible[VIdx].HasChildren and (not FNodes[NodeI].Expanded) then
        SetExpanded(FNodes[NodeI].Id, True);
    LOCAL_VK_LEFT:
      if FVisible[VIdx].HasChildren and FNodes[NodeI].Expanded then
        SetExpanded(FNodes[NodeI].Id, False)
      else if FNodes[NodeI].ParentId >= 0 then
        SetSelectedId(FNodes[NodeI].ParentId);
    LOCAL_VK_SPACE, LOCAL_VK_RETURN:
      if FVisible[VIdx].HasChildren then
        ToggleExpand(FNodes[NodeI].Id);
  end;
end;

end.
