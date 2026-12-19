{
  CoreUI Declarative Layout Engine — Resolution & DPI Independent Containers
  Containers: TUiStackLayout, TUiFlexLayout, TUiGridLayout (weights + spans),
              TUiWrapLayout, TUiDockLayout, TUiFormLayout, TUiSplitLayout, TUiScrollLayout
}
unit ui.layout;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  ui.theme;

type
  TUiOrientation = (uoHorizontal, uoVertical);
  TUiAlignItem = (uaStart, uaCenter, uaEnd, uaStretch);
  TUiJustify = (ujStart, ujCenter, ujEnd, ujSpaceBetween);
  TUiDockSide = (udTop, udBottom, udLeft, udRight, udCenter);

  TUiEdges = record
    Left: Int32;
    Top: Int32;
    Right: Int32;
    Bottom: Int32;
  end;

  { Abstract/Base Declarative Layout Container with batch update support }
  TUiLayoutContainer = class(TPanel)
  private
    FUpdateCount: Int32;
    FPendingRealign: Boolean;
  protected
    procedure RequestRealign;
    function CheckRealignAllowed(): Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    procedure BeginUpdate;
    procedure EndUpdate;
    function IsUpdating(): Boolean;
  end;

  TLayoutContainer = TUiLayoutContainer;

  { 1. Stack Layout }
  TUiStackLayout = class(TUiLayoutContainer)
  private
    FOrientation: TUiOrientation;
    FGap: Int32;
    FPadLeft: Int32;
    FPadTop: Int32;
    FPadRight: Int32;
    FPadBottom: Int32;
    FStretchCrossAxis: Boolean;
    FCrossAlign: TUiAlignItem;
    procedure SetOrientation(AValue: TUiOrientation);
    procedure SetGap(AValue: Int32);
    procedure SetStretchCrossAxis(AValue: Boolean);
    procedure SetCrossAlign(AValue: TUiAlignItem);
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetPadding(AAll: Int32);
    procedure SetMargins(ALeft, ATop, ARight, ABottom: Int32);
    procedure SetEdges(const AEdges: TUiEdges);
    procedure Realign; override;
    property Orientation: TUiOrientation read FOrientation write SetOrientation;
    property Gap: Int32 read FGap write SetGap;
    property PadLeft: Int32 read FPadLeft write FPadLeft;
    property PadTop: Int32 read FPadTop write FPadTop;
    property PadRight: Int32 read FPadRight write FPadRight;
    property PadBottom: Int32 read FPadBottom write FPadBottom;
    property StretchCrossAxis: Boolean read FStretchCrossAxis write SetStretchCrossAxis;
    property CrossAlign: TUiAlignItem read FCrossAlign write SetCrossAlign;
  end;

  { 2. CSS Flexbox-Style Layout }
  TFlexSlot = class
  public
    [Weak] Ctrl: TControl;
    Flex: Float32;
    FixedSize: Int32;
    IsSpacer: Boolean;
  end;

  TUiFlexLayout = class(TUiLayoutContainer)
  private
    FDirection: TUiOrientation;
    FGap: Int32;
    FEdges: TUiEdges;
    FCrossAlign: TUiAlignItem;
    FJustify: TUiJustify;
    FSlots: array of TFlexSlot;
    procedure SetDirection(AValue: TUiOrientation);
    procedure SetGap(AValue: Int32);
    procedure SetCrossAlign(AValue: TUiAlignItem);
    procedure SetJustify(AValue: TUiJustify);
    procedure SetEdgesProp(const AValue: TUiEdges);
    function FindSlot(ACtrl: TControl): Int;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure AddFixed(ACtrl: TControl; ASize: Int32);
    procedure AddFlex(ACtrl: TControl; AWeight: Float32 = 1.0);
    procedure AddSpacer(AFlexWeight: Float32 = 1.0);
    procedure SetItemFlex(ACtrl: TControl; AWeight: Float32; AFixedSize: Int32 = -1);
    procedure SetPadding(AAll: Int32);
    procedure Realign; override;
    property Direction: TUiOrientation read FDirection write SetDirection;
    property Gap: Int32 read FGap write SetGap;
    property Padding: TUiEdges read FEdges write SetEdgesProp;
    property CrossAlign: TUiAlignItem read FCrossAlign write SetCrossAlign;
    property Justify: TUiJustify read FJustify write SetJustify;
  end;

  { 3. Grid Layout (Backward-compatible + Column/Row specs & ColSpan/RowSpan) }
  TGridPlacement = class
  public
    [Weak] Ctrl: TControl;
    Col: Int32;
    Row: Int32;
    ColSpan: Int32;
    RowSpan: Int32;
  end;

  TUiGridLayout = class(TUiLayoutContainer)
  private
    FColumns: Int32;
    FRowHeight: Int32;
    FGapX: Int32;
    FGapY: Int32;
    FPadding: Int32;
    FColSpecs: array of Float32;
    FRowSpecs: array of Float32;
    FPlacements: array of TGridPlacement;
    procedure SetColumns(AValue: Int32);
    procedure SetRowHeight(AValue: Int32);
    procedure SetGapX(AValue: Int32);
    procedure SetGapY(AValue: Int32);
    procedure SetPadding(AValue: Int32);
    function FindPlacement(ACtrl: TControl): Int;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetColumnSpecs(const ASpecs: array of Float32);
    procedure SetRowSpecs(const ASpecs: array of Float32);
    procedure PlaceCell(ACtrl: TControl; ACol, ARow: Int32; AColSpan: Int32 = 1; ARowSpan: Int32 = 1);
    procedure Realign; override;
    property Columns: Int32 read FColumns write SetColumns;
    property RowHeight: Int32 read FRowHeight write SetRowHeight;
    property GapX: Int32 read FGapX write SetGapX;
    property GapY: Int32 read FGapY write SetGapY;
    property Padding: Int32 read FPadding write SetPadding;
  end;

  { 4. Wrap / Flow Layout }
  TUiWrapLayout = class(TUiLayoutContainer)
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

  { 5. Dock Layout }
  TDockItem = class
  public
    [Weak] Ctrl: TControl;
    Side: TUiDockSide;
    DesiredSize: Int32;
    LastAssignedSize: Int32;
  end;

  TUiDockLayout = class(TUiLayoutContainer)
  private
    FGap: Int32;
    FEdges: TUiEdges;
    FDocks: array of TDockItem;
    procedure AddDockEntry(ACtrl: TControl; ASide: TUiDockSide);
    procedure SetGap(AValue: Int32);
    procedure SetEdgesProp(const AValue: TUiEdges);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure DockTop(ACtrl: TControl; AHeight: Int32 = -1);
    procedure DockBottom(ACtrl: TControl; AHeight: Int32 = -1);
    procedure DockLeft(ACtrl: TControl; AWidth: Int32 = -1);
    procedure DockRight(ACtrl: TControl; AWidth: Int32 = -1);
    procedure DockCenter(ACtrl: TControl);
    procedure SetPadding(AAll: Int32);
    procedure Realign; override;
    property Gap: Int32 read FGap write SetGap;
    property Padding: TUiEdges read FEdges write SetEdgesProp;
  end;

  { 6. Two-Column Form Layout }
  TFormRowEntry = class
  public
    [Weak] Lbl: TLabel;
    [Weak] Editor: TControl;
    RowHeight: Int32;
  end;

  TUiFormLayout = class(TUiLayoutContainer)
  private
    FLabelWidth: Int32;
    FRowGap: Int32;
    FColGap: Int32;
    FEdges: TUiEdges;
    FRows: array of TFormRowEntry;
    procedure SetLabelWidth(AValue: Int32);
    procedure SetRowGap(AValue: Int32);
    procedure SetColGap(AValue: Int32);
    procedure SetPaddingEdges(const AValue: TUiEdges);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddRow(const ALabelText: string; AEditor: TControl; ARowHeight: Int32 = 30): TLabel;
    procedure ClearRows;
    function RequiredHeight(): Int32;
    procedure SetPadding(AAll: Int32);
    procedure Realign; override;
    property LabelWidth: Int32 read FLabelWidth write SetLabelWidth;
    property RowGap: Int32 read FRowGap write SetRowGap;
    property ColGap: Int32 read FColGap write SetColGap;
    property Padding: TUiEdges read FEdges write SetPaddingEdges;
  end;

  { 7. Proportional Split Layout }
  TUiSplitLayout = class;

  TUiSplitBar = class(TWinControl)
  private
    [Weak] FOwnerSplit: TUiSplitLayout;
    FDragging: Boolean;
    FDragStart: Int32;
    FStartPx: Int32;
  protected
    procedure DoPaint; override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
  public
    constructor CreateWithOwner(AOwner: TComponent; ASplit: TUiSplitLayout);
  end;

  TUiSplitLayout = class(TUiLayoutContainer)
  private
    FOrientation: TUiOrientation;
    FRatio: Float32;
    FSplitterWidth: Int32;
    FMinPane1: Int32;
    FMinPane2: Int32;
    FPane1: TPanel;
    FPane2: TPanel;
    FBar: TUiSplitBar;
    procedure SetOrientation(AValue: TUiOrientation);
    procedure SetRatio(AValue: Float32);
    procedure SetSplitterWidth(AValue: Int32);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Realign; override;
    property Orientation: TUiOrientation read FOrientation write SetOrientation;
    property Ratio: Float32 read FRatio write SetRatio;
    property SplitterWidth: Int32 read FSplitterWidth write SetSplitterWidth;
    property MinPane1: Int32 read FMinPane1 write FMinPane1;
    property MinPane2: Int32 read FMinPane2 write FMinPane2;
    property Pane1: TPanel read FPane1;
    property Pane2: TPanel read FPane2;
  end;

  { 8. Scrollable Vertical Layout Container }
  TUiScrollLayout = class(TScrollBox)
  private
    FContent: TUiStackLayout;
    FInRealign: Boolean;
    procedure SetGap(AValue: Int32);
    function GetGap(): Int32;
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetPadding(AAll: Int32);
    procedure Realign; override;
    property Content: TUiStackLayout read FContent;
    property Gap: Int32 read GetGap write SetGap;
  end;

function UiEdges(AAll: Int32): TUiEdges;
function UiEdgesHV(AHorz, AVert: Int32): TUiEdges;
function UiEdgesLTRB(ALeft, ATop, ARight, ABottom: Int32): TUiEdges;

implementation

function UiEdges(AAll: Int32): TUiEdges;
begin
  Result.Left := AAll; Result.Top := AAll;
  Result.Right := AAll; Result.Bottom := AAll;
end;

function UiEdgesHV(AHorz, AVert: Int32): TUiEdges;
begin
  Result.Left := AHorz; Result.Right := AHorz;
  Result.Top := AVert; Result.Bottom := AVert;
end;

function UiEdgesLTRB(ALeft, ATop, ARight, ABottom: Int32): TUiEdges;
begin
  Result.Left := ALeft; Result.Top := ATop;
  Result.Right := ARight; Result.Bottom := ABottom;
end;

{ TUiLayoutContainer }

constructor TUiLayoutContainer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FUpdateCount := 0;
  FPendingRealign := False;
end;

procedure TUiLayoutContainer.BeginUpdate;
begin
  Inc(FUpdateCount);
end;

procedure TUiLayoutContainer.EndUpdate;
begin
  if FUpdateCount > 0 then Dec(FUpdateCount);
  if (FUpdateCount = 0) and FPendingRealign then
  begin
    FPendingRealign := False;
    Realign();
    Invalidate();
  end;
end;

function TUiLayoutContainer.IsUpdating(): Boolean;
begin
  Result := FUpdateCount > 0;
end;

procedure TUiLayoutContainer.RequestRealign;
begin
  if FUpdateCount > 0 then
    FPendingRealign := True
  else
    Realign();
end;

function TUiLayoutContainer.CheckRealignAllowed(): Boolean;
begin
  if FUpdateCount > 0 then
  begin
    FPendingRealign := True;
    Exit(False);
  end;
  FPendingRealign := False;
  Result := True;
end;

function LayoutPlaceChild(var AHDwp: Pointer; ACtrl: TControl; AL, AT, AW, AH: Int32): Boolean;
begin
  if AW < 1 then AW := 1;
  if AH < 1 then AH := 1;
  if ACtrl is TWinControl then
    Result := TWinControl(ACtrl).SetBoundsDeferred(AHDwp, AL, AT, AW, AH)
  else
  begin
    ACtrl.SetBounds(AL, AT, AW, AH);
    Result := False;
  end;
end;

procedure ComputeTrackSizes(ATotalSize, AGap, ACount: Int32;
  const ASpecs: array of Float32; out ASizes: array of Int32);
var
  I: Int32;
  Avail, FixedSum, Rem, Used: Int32;
  TotalWeight, Sp: Float32;
begin
  if ACount <= 0 then Exit;
  Avail := ATotalSize - AGap * (ACount - 1);
  if Avail < ACount then Avail := ACount;
  FixedSum := 0;
  TotalWeight := 0.0;

  for I := 0 to ACount - 1 do
  begin
    if I < Int32(Length(ASpecs)) then Sp := ASpecs[I] else Sp := 1.0;
    if Sp < 0.0 then
    begin
      ASizes[I] := Trunc(-Sp);
      if ASizes[I] < 1 then ASizes[I] := 1;
      FixedSum := FixedSum + ASizes[I];
    end
    else
    begin
      ASizes[I] := -1;
      if Sp <= 0.0 then Sp := 1.0;
      TotalWeight := TotalWeight + Sp;
    end;
  end;

  Rem := Avail - FixedSum;
  if Rem < 0 then Rem := 0;
  Used := 0;
  for I := 0 to ACount - 1 do
    if ASizes[I] < 0 then
    begin
      if I < Int32(Length(ASpecs)) then Sp := ASpecs[I] else Sp := 1.0;
      if Sp <= 0.0 then Sp := 1.0;
      if TotalWeight > 0.0 then
        ASizes[I] := Trunc((Float32(Rem) * Sp) / TotalWeight)
      else
        ASizes[I] := 0;
      if ASizes[I] < 1 then ASizes[I] := 1;
      Used := Used + ASizes[I];
    end;
  if Rem > Used then
    for I := ACount - 1 downto 0 do
      if (I >= Int32(Length(ASpecs))) or (ASpecs[I] >= 0.0) then
      begin
        ASizes[I] := ASizes[I] + (Rem - Used);
        Break;
      end;
end;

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
  FCrossAlign := uaStretch;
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
  if FStretchCrossAxis <> AValue then
  begin
    FStretchCrossAxis := AValue;
    if AValue then FCrossAlign := uaStretch else FCrossAlign := uaStart;
    Realign();
  end;
end;

procedure TUiStackLayout.SetCrossAlign(AValue: TUiAlignItem);
begin
  if FCrossAlign <> AValue then
  begin
    FCrossAlign := AValue;
    FStretchCrossAxis := (AValue = uaStretch);
    Realign();
  end;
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

procedure TUiStackLayout.SetEdges(const AEdges: TUiEdges);
begin
  SetMargins(AEdges.Left, AEdges.Top, AEdges.Right, AEdges.Bottom);
end;

procedure TUiStackLayout.Realign;
var
  I, N, PosCur, AvailCross, CW, CH, XPos, YPos: Int32;
  C: TControl;
  HDwp: Pointer;
  Resized: array of Boolean;
begin
  if not CheckRealignAllowed() then Exit;
  if Handle = nil then Exit;
  N := ControlCount();
  SetLength(Resized, N);
  for I := 0 to N - 1 do Resized[I] := False;
  if N > 1 then HDwp := BeginDeferWindowPos(N) else HDwp := nil;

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
      if FStretchCrossAxis or (FCrossAlign = uaStretch) then
      begin
        XPos := FPadLeft;
        CW := AvailCross;
      end
      else
      begin
        if CW > AvailCross then CW := AvailCross;
        if FCrossAlign = uaCenter then
          XPos := FPadLeft + (AvailCross - CW) div 2
        else if FCrossAlign = uaEnd then
          XPos := FPadLeft + AvailCross - CW
        else
          XPos := FPadLeft;
      end;
      Resized[I] := LayoutPlaceChild(HDwp, C, XPos, PosCur, CW, CH);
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
      if FStretchCrossAxis or (FCrossAlign = uaStretch) then
      begin
        YPos := FPadTop;
        CH := AvailCross;
      end
      else
      begin
        if CH > AvailCross then CH := AvailCross;
        if FCrossAlign = uaCenter then
          YPos := FPadTop + (AvailCross - CH) div 2
        else if FCrossAlign = uaEnd then
          YPos := FPadTop + AvailCross - CH
        else
          YPos := FPadTop;
      end;
      Resized[I] := LayoutPlaceChild(HDwp, C, PosCur, YPos, CW, CH);
      PosCur := PosCur + CW + FGap;
    end;
  end;

  if HDwp <> nil then EndDeferWindowPos(HDwp);
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C <> nil) and C.Visible and (C is TWinControl) and (not Resized[I]) then
      TWinControl(C).Realign();
  end;
end;

{ TUiFlexLayout }

constructor TUiFlexLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 360;
  Height := 48;
  FDirection := uoHorizontal;
  FGap := 8;
  FEdges := UiEdges(0);
  FCrossAlign := uaCenter;
  FJustify := ujStart;
  SetLength(FSlots, 0);
end;

destructor TUiFlexLayout.Destroy;
begin
  SetLength(FSlots, 0);
  inherited Destroy();
end;

function TUiFlexLayout.FindSlot(ACtrl: TControl): Int;
var
  I: Int;
begin
  for I := 0 to Length(FSlots) - 1 do
    if FSlots[I].Ctrl = ACtrl then Exit(I);
  Result := -1;
end;

procedure TUiFlexLayout.AddFixed(ACtrl: TControl; ASize: Int32);
var
  N, Idx: Int;
  Sl: TFlexSlot;
  EffFixed: Int32;
begin
  if ACtrl = nil then Exit;
  if ACtrl.Parent <> Self then ACtrl.Parent := Self;
  if ASize >= 0 then EffFixed := ASize
  else if FDirection = uoHorizontal then EffFixed := ACtrl.Width
  else EffFixed := ACtrl.Height;
  Idx := FindSlot(ACtrl);
  if Idx >= 0 then
  begin
    FSlots[Idx].Flex := 0.0;
    FSlots[Idx].FixedSize := EffFixed;
    FSlots[Idx].IsSpacer := False;
    Realign();
    Exit;
  end;
  Sl := TFlexSlot.Create();
  Sl.Ctrl := ACtrl;
  Sl.Flex := 0.0;
  Sl.FixedSize := EffFixed;
  Sl.IsSpacer := False;
  N := Length(FSlots);
  SetLength(FSlots, N + 1);
  FSlots[N] := Sl;
  Realign();
end;

procedure TUiFlexLayout.AddFlex(ACtrl: TControl; AWeight: Float32 = 1.0);
var
  N, Idx: Int;
  Sl: TFlexSlot;
begin
  if ACtrl = nil then Exit;
  if ACtrl.Parent <> Self then ACtrl.Parent := Self;
  if AWeight <= 0.0 then AWeight := 1.0;
  Idx := FindSlot(ACtrl);
  if Idx >= 0 then
  begin
    FSlots[Idx].Flex := AWeight;
    FSlots[Idx].FixedSize := -1;
    FSlots[Idx].IsSpacer := False;
    Realign();
    Exit;
  end;
  Sl := TFlexSlot.Create();
  Sl.Ctrl := ACtrl;
  Sl.Flex := AWeight;
  Sl.FixedSize := -1;
  Sl.IsSpacer := False;
  N := Length(FSlots);
  SetLength(FSlots, N + 1);
  FSlots[N] := Sl;
  Realign();
end;

procedure TUiFlexLayout.AddSpacer(AFlexWeight: Float32 = 1.0);
var
  N: Int;
  Sl: TFlexSlot;
begin
  if AFlexWeight <= 0.0 then AFlexWeight := 1.0;
  Sl := TFlexSlot.Create();
  Sl.Ctrl := nil;
  Sl.Flex := AFlexWeight;
  Sl.FixedSize := -1;
  Sl.IsSpacer := True;
  N := Length(FSlots);
  SetLength(FSlots, N + 1);
  FSlots[N] := Sl;
  Realign();
end;

procedure TUiFlexLayout.SetItemFlex(ACtrl: TControl; AWeight: Float32; AFixedSize: Int32 = -1);
var
  Idx: Int;
begin
  Idx := FindSlot(ACtrl);
  if Idx < 0 then
  begin
    if AWeight > 0.0 then AddFlex(ACtrl, AWeight)
    else AddFixed(ACtrl, AFixedSize);
    Exit;
  end;
  FSlots[Idx].Flex := AWeight;
  FSlots[Idx].FixedSize := AFixedSize;
  Realign();
end;

procedure TUiFlexLayout.SetDirection(AValue: TUiOrientation);
begin
  if FDirection <> AValue then begin FDirection := AValue; Realign(); end;
end;

procedure TUiFlexLayout.SetGap(AValue: Int32);
begin
  if FGap <> AValue then begin FGap := AValue; Realign(); end;
end;

procedure TUiFlexLayout.SetCrossAlign(AValue: TUiAlignItem);
begin
  if FCrossAlign <> AValue then begin FCrossAlign := AValue; Realign(); end;
end;

procedure TUiFlexLayout.SetJustify(AValue: TUiJustify);
begin
  if FJustify <> AValue then begin FJustify := AValue; Realign(); end;
end;

procedure TUiFlexLayout.SetEdgesProp(const AValue: TUiEdges);
begin
  FEdges := AValue;
  Realign();
end;

procedure TUiFlexLayout.SetPadding(AAll: Int32);
begin
  FEdges := UiEdges(AAll);
  Realign();
end;

procedure TUiFlexLayout.Realign;
var
  VisSlots: array of Int;
  Sizes: array of Int32;
  Resized: array of Boolean;
  I, K, N, AvailMain, AvailCross, FixedSum, Rem, TargetFixed, PosCur, ExtraGap, CW, CH, X, Y: Int32;
  TotalFlex: Float32;
  Sl: TFlexSlot;
  C: TControl;
  HDwp: Pointer;
begin
  if not CheckRealignAllowed() then Exit;
  if Handle = nil then Exit;

  { Auto-include children added directly via Parent := FlexLayout }
  for I := 0 to ControlCount() - 1 do
  begin
    C := GetControl(I);
    if (C <> nil) and (FindSlot(C) < 0) then
    begin
      Sl := TFlexSlot.Create();
      Sl.Ctrl := C;
      Sl.Flex := 0.0;
      if FDirection = uoHorizontal then Sl.FixedSize := C.Width
      else Sl.FixedSize := C.Height;
      Sl.IsSpacer := False;
      N := Length(FSlots);
      SetLength(FSlots, N + 1);
      FSlots[N] := Sl;
    end;
  end;

  SetLength(VisSlots, 0);
  for I := 0 to Length(FSlots) - 1 do
    if FSlots[I].IsSpacer or ((FSlots[I].Ctrl <> nil) and FSlots[I].Ctrl.Visible) then
    begin
      N := Length(VisSlots);
      SetLength(VisSlots, N + 1);
      VisSlots[N] := Int32(I);
    end;

  N := Int32(Length(VisSlots));
  if N <= 0 then Exit;

  if FDirection = uoHorizontal then
  begin
    AvailMain := ClientWidth - FEdges.Left - FEdges.Right;
    AvailCross := ClientHeight - FEdges.Top - FEdges.Bottom;
  end
  else
  begin
    AvailMain := ClientHeight - FEdges.Top - FEdges.Bottom;
    AvailCross := ClientWidth - FEdges.Left - FEdges.Right;
  end;
  if AvailMain < 1 then AvailMain := 1;
  if AvailCross < 1 then AvailCross := 1;

  SetLength(Sizes, N);
  SetLength(Resized, N);
  for K := 0 to N - 1 do Resized[K] := False;
  FixedSum := 0;
  TotalFlex := 0.0;
  for K := 0 to N - 1 do
  begin
    Sl := FSlots[VisSlots[K]];
    if Sl.Flex > 0.0 then
    begin
      TotalFlex := TotalFlex + Sl.Flex;
      Sizes[K] := -1;
    end
    else
    begin
      if Sl.FixedSize >= 0 then Sizes[K] := Sl.FixedSize
      else if FDirection = uoHorizontal then Sizes[K] := Sl.Ctrl.Width
      else Sizes[K] := Sl.Ctrl.Height;
      FixedSum := FixedSum + Sizes[K];
    end;
  end;

  { Scale fixed slots down proportionally when total fixed width exceeds container }
  TargetFixed := AvailMain - FGap * (N - 1);
  if TargetFixed < N * 12 then TargetFixed := N * 12;
  if (FixedSum > 0) and (FixedSum > TargetFixed) then
  begin
    for K := 0 to N - 1 do
      if Sizes[K] > 0 then
      begin
        Sizes[K] := (Sizes[K] * TargetFixed) div FixedSum;
        if Sizes[K] < 16 then Sizes[K] := 16;
      end;
    FixedSum := TargetFixed;
  end;

  Rem := AvailMain - FixedSum - FGap * (N - 1);
  if Rem < 0 then Rem := 0;
  if TotalFlex > 0.0 then
  begin
    for K := 0 to N - 1 do
      if Sizes[K] < 0 then
      begin
        Sizes[K] := Trunc((Float32(Rem) * FSlots[VisSlots[K]].Flex) / TotalFlex);
        if Sizes[K] < 12 then Sizes[K] := 12;
      end;
    ExtraGap := 0;
    if FDirection = uoHorizontal then PosCur := FEdges.Left else PosCur := FEdges.Top;
  end
  else
  begin
    ExtraGap := 0;
    if FDirection = uoHorizontal then PosCur := FEdges.Left else PosCur := FEdges.Top;
    case FJustify of
      ujCenter: PosCur := PosCur + (Rem div 2);
      ujEnd: PosCur := PosCur + Rem;
      ujSpaceBetween:
        if N > 1 then ExtraGap := Rem div (N - 1);
    end;
  end;

  if N > 1 then HDwp := BeginDeferWindowPos(N) else HDwp := nil;
  for K := 0 to N - 1 do
  begin
    Sl := FSlots[VisSlots[K]];
    if (not Sl.IsSpacer) and (Sl.Ctrl <> nil) then
    begin
      if FDirection = uoHorizontal then
      begin
        CW := Sizes[K];
        if FCrossAlign = uaStretch then CH := AvailCross
        else
        begin
          CH := Sl.Ctrl.Height;
          if CH > AvailCross then CH := AvailCross;
        end;
        X := PosCur;
        case FCrossAlign of
          uaCenter: Y := FEdges.Top + (AvailCross - CH) div 2;
          uaEnd:    Y := FEdges.Top + AvailCross - CH;
        else
          Y := FEdges.Top;
        end;
      end
      else
      begin
        CH := Sizes[K];
        if FCrossAlign = uaStretch then CW := AvailCross
        else
        begin
          CW := Sl.Ctrl.Width;
          if CW > AvailCross then CW := AvailCross;
        end;
        Y := PosCur;
        case FCrossAlign of
          uaCenter: X := FEdges.Left + (AvailCross - CW) div 2;
          uaEnd:    X := FEdges.Left + AvailCross - CW;
        else
          X := FEdges.Left;
        end;
      end;
      Resized[K] := LayoutPlaceChild(HDwp, Sl.Ctrl, X, Y, CW, CH);
    end;
    PosCur := PosCur + Sizes[K] + FGap + ExtraGap;
  end;
  if HDwp <> nil then EndDeferWindowPos(HDwp);
  for K := 0 to N - 1 do
  begin
    Sl := FSlots[VisSlots[K]];
    if (not Sl.IsSpacer) and (Sl.Ctrl <> nil) and (Sl.Ctrl is TWinControl) and (not Resized[K]) then
      TWinControl(Sl.Ctrl).Realign();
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
  SetLength(FColSpecs, 0);
  SetLength(FRowSpecs, 0);
  SetLength(FPlacements, 0);
end;

destructor TUiGridLayout.Destroy;
begin
  SetLength(FPlacements, 0);
  SetLength(FColSpecs, 0);
  SetLength(FRowSpecs, 0);
  inherited Destroy();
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

procedure TUiGridLayout.SetColumnSpecs(const ASpecs: array of Float32);
var
  I: Int;
begin
  SetLength(FColSpecs, Length(ASpecs));
  for I := 0 to Length(ASpecs) - 1 do
    FColSpecs[I] := ASpecs[I];
  if Length(ASpecs) > 0 then
    FColumns := Int32(Length(ASpecs));
  Realign();
end;

procedure TUiGridLayout.SetRowSpecs(const ASpecs: array of Float32);
var
  I: Int;
begin
  SetLength(FRowSpecs, Length(ASpecs));
  for I := 0 to Length(ASpecs) - 1 do
    FRowSpecs[I] := ASpecs[I];
  Realign();
end;

function TUiGridLayout.FindPlacement(ACtrl: TControl): Int;
var
  I: Int;
begin
  for I := 0 to Length(FPlacements) - 1 do
    if FPlacements[I].Ctrl = ACtrl then Exit(I);
  Result := -1;
end;

procedure TUiGridLayout.PlaceCell(ACtrl: TControl; ACol, ARow: Int32;
  AColSpan: Int32 = 1; ARowSpan: Int32 = 1);
var
  Idx, N: Int;
begin
  if ACtrl = nil then Exit;
  if ACtrl.Parent <> Self then ACtrl.Parent := Self;
  if ACol < 0 then ACol := 0;
  if ARow < 0 then ARow := 0;
  if AColSpan < 1 then AColSpan := 1;
  if ARowSpan < 1 then ARowSpan := 1;
  Idx := FindPlacement(ACtrl);
  if Idx < 0 then
  begin
    N := Length(FPlacements);
    SetLength(FPlacements, N + 1);
    FPlacements[N] := TGridPlacement.Create();
    Idx := N;
  end;
  FPlacements[Idx].Ctrl := ACtrl;
  FPlacements[Idx].Col := ACol;
  FPlacements[Idx].Row := ARow;
  FPlacements[Idx].ColSpan := AColSpan;
  FPlacements[Idx].RowSpan := ARowSpan;
  Realign();
end;

procedure TUiGridLayout.Realign;
var
  I, N, VisCount, EffCols, EffRows, AutoIdx, PlIdx, R, Col, CS, RS, SpanIdx: Int32;
  ColW, RowH, ColX, RowY: array of Int32;
  Resized: array of Boolean;
  X, Y, CW, CH: Int32;
  C: TControl;
  HDwp: Pointer;
begin
  if not CheckRealignAllowed() then Exit;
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
  if Length(FColSpecs) > EffCols then EffCols := Int32(Length(FColSpecs));
  if EffCols < 1 then EffCols := 1;

  EffRows := (VisCount + EffCols - 1) div EffCols;
  for I := 0 to Length(FPlacements) - 1 do
    if (FPlacements[I].Ctrl <> nil) and FPlacements[I].Ctrl.Visible then
      if FPlacements[I].Row + FPlacements[I].RowSpan > EffRows then
        EffRows := FPlacements[I].Row + FPlacements[I].RowSpan;
  if Length(FRowSpecs) > EffRows then EffRows := Int32(Length(FRowSpecs));
  if EffRows < 1 then EffRows := 1;

  SetLength(ColW, EffCols);
  SetLength(ColX, EffCols);
  ComputeTrackSizes(ClientWidth - FPadding * 2, FGapX, EffCols, FColSpecs, ColW);
  X := FPadding;
  for I := 0 to EffCols - 1 do
  begin
    ColX[I] := X;
    X := X + ColW[I] + FGapX;
  end;

  SetLength(RowH, EffRows);
  SetLength(RowY, EffRows);
  if (FRowHeight > 0) and (Length(FRowSpecs) = 0) then
  begin
    for I := 0 to EffRows - 1 do RowH[I] := FRowHeight;
  end
  else
    ComputeTrackSizes(ClientHeight - FPadding * 2, FGapY, EffRows, FRowSpecs, RowH);
  Y := FPadding;
  for I := 0 to EffRows - 1 do
  begin
    RowY[I] := Y;
    Y := Y + RowH[I] + FGapY;
  end;

  SetLength(Resized, N);
  for I := 0 to N - 1 do Resized[I] := False;
  if N > 1 then HDwp := BeginDeferWindowPos(N) else HDwp := nil;

  AutoIdx := 0;
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C = nil) or (not C.Visible) then Continue;
    PlIdx := FindPlacement(C);
    if PlIdx >= 0 then
    begin
      Col := FPlacements[PlIdx].Col;
      R := FPlacements[PlIdx].Row;
      CS := FPlacements[PlIdx].ColSpan;
      RS := FPlacements[PlIdx].RowSpan;
    end
    else
    begin
      R := AutoIdx div EffCols;
      Col := AutoIdx mod EffCols;
      CS := 1;
      RS := 1;
      Inc(AutoIdx);
    end;
    if Col >= EffCols then Col := EffCols - 1;
    if R >= EffRows then R := EffRows - 1;
    if Col + CS > EffCols then CS := EffCols - Col;
    if R + RS > EffRows then RS := EffRows - R;

    CW := 0;
    for SpanIdx := 0 to CS - 1 do
    begin
      CW := CW + ColW[Col + SpanIdx];
      if SpanIdx > 0 then CW := CW + FGapX;
    end;
    CH := 0;
    for SpanIdx := 0 to RS - 1 do
    begin
      CH := CH + RowH[R + SpanIdx];
      if SpanIdx > 0 then CH := CH + FGapY;
    end;
    Resized[I] := LayoutPlaceChild(HDwp, C, ColX[Col], RowY[R], CW, CH);
  end;

  if HDwp <> nil then EndDeferWindowPos(HDwp);
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C <> nil) and C.Visible and (C is TWinControl) and (not Resized[I]) then
      TWinControl(C).Realign();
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
  I, N, X, Y, MaxX, AvailW, RowH, CW, CH: Int32;
  C: TControl;
  HDwp: Pointer;
  Resized: array of Boolean;
begin
  if not CheckRealignAllowed() then Exit;
  if Handle = nil then Exit;
  N := ControlCount();
  MaxX := ClientWidth - FPadding;
  AvailW := ClientWidth - FPadding * 2;
  if AvailW < 16 then AvailW := 16;
  X := FPadding;
  Y := FPadding;
  RowH := 0;
  SetLength(Resized, N);
  for I := 0 to N - 1 do Resized[I] := False;
  if N > 1 then HDwp := BeginDeferWindowPos(N) else HDwp := nil;

  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C = nil) or (not C.Visible) then Continue;
    CW := C.Width;
    if CW > AvailW then CW := AvailW;
    CH := C.Height;
    if (X > FPadding) and (X + CW > MaxX) then
    begin
      X := FPadding;
      Y := Y + RowH + FGapY;
      RowH := 0;
    end;
    Resized[I] := LayoutPlaceChild(HDwp, C, X, Y, CW, CH);
    X := X + CW + FGapX;
    if CH > RowH then RowH := CH;
  end;

  if HDwp <> nil then EndDeferWindowPos(HDwp);
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C <> nil) and C.Visible and (C is TWinControl) and (not Resized[I]) then
      TWinControl(C).Realign();
  end;
end;

{ TUiDockLayout }

constructor TUiDockLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 640;
  Height := 480;
  FGap := 0;
  FEdges := UiEdges(0);
  SetLength(FDocks, 0);
end;

destructor TUiDockLayout.Destroy;
begin
  SetLength(FDocks, 0);
  inherited Destroy();
end;

procedure TUiDockLayout.AddDockEntry(ACtrl: TControl; ASide: TUiDockSide);
var
  I, N, InitSz: Int32;
begin
  if ACtrl = nil then Exit;
  if ACtrl.Parent <> Self then ACtrl.Parent := Self;
  case ASide of
    udTop, udBottom: InitSz := ACtrl.Height;
    udLeft, udRight: InitSz := ACtrl.Width;
  else
    InitSz := 0;
  end;
  for I := 0 to Length(FDocks) - 1 do
    if FDocks[I].Ctrl = ACtrl then
    begin
      FDocks[I].Side := ASide;
      FDocks[I].DesiredSize := InitSz;
      FDocks[I].LastAssignedSize := -1;
      Realign();
      Exit;
    end;
  N := Length(FDocks);
  SetLength(FDocks, N + 1);
  FDocks[N] := TDockItem.Create();
  FDocks[N].Ctrl := ACtrl;
  FDocks[N].Side := ASide;
  FDocks[N].DesiredSize := InitSz;
  FDocks[N].LastAssignedSize := -1;
  Realign();
end;

procedure TUiDockLayout.DockTop(ACtrl: TControl; AHeight: Int32 = -1);
begin
  if (ACtrl <> nil) and (AHeight > 0) then ACtrl.Height := AHeight;
  AddDockEntry(ACtrl, udTop);
end;

procedure TUiDockLayout.DockBottom(ACtrl: TControl; AHeight: Int32 = -1);
begin
  if (ACtrl <> nil) and (AHeight > 0) then ACtrl.Height := AHeight;
  AddDockEntry(ACtrl, udBottom);
end;

procedure TUiDockLayout.DockLeft(ACtrl: TControl; AWidth: Int32 = -1);
begin
  if (ACtrl <> nil) and (AWidth > 0) then ACtrl.Width := AWidth;
  AddDockEntry(ACtrl, udLeft);
end;

procedure TUiDockLayout.DockRight(ACtrl: TControl; AWidth: Int32 = -1);
begin
  if (ACtrl <> nil) and (AWidth > 0) then ACtrl.Width := AWidth;
  AddDockEntry(ACtrl, udRight);
end;

procedure TUiDockLayout.DockCenter(ACtrl: TControl);
begin
  AddDockEntry(ACtrl, udCenter);
end;

procedure TUiDockLayout.SetGap(AValue: Int32);
begin
  if FGap <> AValue then begin FGap := AValue; Realign(); end;
end;

procedure TUiDockLayout.SetEdgesProp(const AValue: TUiEdges);
begin
  FEdges := AValue;
  Realign();
end;

procedure TUiDockLayout.SetPadding(AAll: Int32);
begin
  FEdges := UiEdges(AAll);
  Realign();
end;

procedure TUiDockLayout.Realign;
var
  L, T, R, B, CW, CH, CurSz, AvailW, AvailH, SumV, SumH, CountV, CountH: Int32;
  MinCenterW, MinCenterH, MaxV, MaxH: Int32;
  HasCenter: Boolean;
  I: Int;
  C: TControl;
  HDwp: Pointer;
  Resized: array of Boolean;
  BaseSz: array of Int32;
begin
  if not CheckRealignAllowed() then Exit;
  if Handle = nil then Exit;
  L := FEdges.Left;
  T := FEdges.Top;
  R := ClientWidth - FEdges.Right;
  B := ClientHeight - FEdges.Bottom;
  if R < L then R := L;
  if B < T then B := T;

  HasCenter := False;
  SumV := 0;
  SumH := 0;
  CountV := 0;
  CountH := 0;
  SetLength(BaseSz, Length(FDocks));
  for I := 0 to Length(FDocks) - 1 do
  begin
    BaseSz[I] := 0;
    C := FDocks[I].Ctrl;
    if (C = nil) or (not C.Visible) then Continue;
    case FDocks[I].Side of
      udCenter: HasCenter := True;
      udTop, udBottom:
        begin
          CurSz := C.Height;
          if (FDocks[I].LastAssignedSize >= 0) and (CurSz = FDocks[I].LastAssignedSize) then
            CurSz := FDocks[I].DesiredSize
          else
            FDocks[I].DesiredSize := CurSz;
          if CurSz < 0 then CurSz := 0;
          BaseSz[I] := CurSz;
          Inc(SumV, CurSz);
          Inc(CountV);
        end;
      udLeft, udRight:
        begin
          CurSz := C.Width;
          if (FDocks[I].LastAssignedSize >= 0) and (CurSz = FDocks[I].LastAssignedSize) then
            CurSz := FDocks[I].DesiredSize
          else
            FDocks[I].DesiredSize := CurSz;
          if CurSz < 0 then CurSz := 0;
          BaseSz[I] := CurSz;
          Inc(SumH, CurSz);
          Inc(CountH);
        end;
    end;
  end;

  AvailH := B - T;
  AvailW := R - L;
  MinCenterH := 120;
  if AvailH < 180 then MinCenterH := (AvailH * 45) div 100;
  MinCenterW := 160;
  if AvailW < 240 then MinCenterW := (AvailW * 45) div 100;
  MaxV := AvailH - MinCenterH - CountV * FGap;
  if MaxV < 0 then MaxV := 0;
  MaxH := AvailW - MinCenterW - CountH * FGap;
  if MaxH < 0 then MaxH := 0;

  SetLength(Resized, Length(FDocks));
  for I := 0 to Length(FDocks) - 1 do Resized[I] := False;
  if Length(FDocks) > 1 then HDwp := BeginDeferWindowPos(Int32(Length(FDocks))) else HDwp := nil;

  for I := 0 to Length(FDocks) - 1 do
  begin
    C := FDocks[I].Ctrl;
    if (C = nil) or (not C.Visible) then Continue;
    if FDocks[I].Side = udCenter then Continue;
    case FDocks[I].Side of
      udTop:
        begin
          CH := BaseSz[I];
          if HasCenter and (SumV > MaxV) and (SumV > 0) then
            CH := (CH * MaxV) div SumV;
          if CH > B - T then CH := B - T;
          if CH < 0 then CH := 0;
          FDocks[I].LastAssignedSize := CH;
          Resized[I] := LayoutPlaceChild(HDwp, C, L, T, R - L, CH);
          T := T + CH + FGap;
        end;
      udBottom:
        begin
          CH := BaseSz[I];
          if HasCenter and (SumV > MaxV) and (SumV > 0) then
            CH := (CH * MaxV) div SumV;
          if CH > B - T then CH := B - T;
          if CH < 0 then CH := 0;
          FDocks[I].LastAssignedSize := CH;
          Resized[I] := LayoutPlaceChild(HDwp, C, L, B - CH, R - L, CH);
          B := B - CH - FGap;
        end;
      udLeft:
        begin
          CW := BaseSz[I];
          if HasCenter and (SumH > MaxH) and (SumH > 0) then
            CW := (CW * MaxH) div SumH;
          if CW > R - L then CW := R - L;
          if CW < 0 then CW := 0;
          FDocks[I].LastAssignedSize := CW;
          Resized[I] := LayoutPlaceChild(HDwp, C, L, T, CW, B - T);
          L := L + CW + FGap;
        end;
      udRight:
        begin
          CW := BaseSz[I];
          if HasCenter and (SumH > MaxH) and (SumH > 0) then
            CW := (CW * MaxH) div SumH;
          if CW > R - L then CW := R - L;
          if CW < 0 then CW := 0;
          FDocks[I].LastAssignedSize := CW;
          Resized[I] := LayoutPlaceChild(HDwp, C, R - CW, T, CW, B - T);
          R := R - CW - FGap;
        end;
    end;
    if R < L then R := L;
    if B < T then B := T;
  end;

  for I := 0 to Length(FDocks) - 1 do
  begin
    C := FDocks[I].Ctrl;
    if (C <> nil) and C.Visible and (FDocks[I].Side = udCenter) then
      Resized[I] := LayoutPlaceChild(HDwp, C, L, T, R - L, B - T);
  end;

  if HDwp <> nil then EndDeferWindowPos(HDwp);
  for I := 0 to Length(FDocks) - 1 do
  begin
    C := FDocks[I].Ctrl;
    if (C <> nil) and C.Visible and (C is TWinControl) and (not Resized[I]) then
      TWinControl(C).Realign();
  end;
end;

{ TUiFormLayout }

constructor TUiFormLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 420;
  Height := 240;
  FLabelWidth := 130;
  FRowGap := 10;
  FColGap := 12;
  FEdges := UiEdges(12);
  SetLength(FRows, 0);
end;

destructor TUiFormLayout.Destroy;
begin
  SetLength(FRows, 0);
  inherited Destroy();
end;

procedure TUiFormLayout.SetLabelWidth(AValue: Int32);
begin
  if AValue < 40 then AValue := 40;
  FLabelWidth := AValue;
  Realign();
end;

procedure TUiFormLayout.SetRowGap(AValue: Int32);
begin
  FRowGap := AValue;
  Realign();
end;

procedure TUiFormLayout.SetColGap(AValue: Int32);
begin
  FColGap := AValue;
  Realign();
end;

procedure TUiFormLayout.SetPadding(AAll: Int32);
begin
  FEdges := UiEdges(AAll);
  Realign();
end;

procedure TUiFormLayout.SetPaddingEdges(const AValue: TUiEdges);
begin
  FEdges := AValue;
  Realign();
end;

function TUiFormLayout.AddRow(const ALabelText: string; AEditor: TControl; ARowHeight: Int32 = 30): TLabel;
var
  N: Int;
  L: TLabel;
begin
  L := TLabel.Create(Self);
  L.Parent := Self;
  L.Caption := ALabelText;
  if AEditor <> nil then AEditor.Parent := Self;
  N := Length(FRows);
  SetLength(FRows, N + 1);
  FRows[N] := TFormRowEntry.Create();
  FRows[N].Lbl := L;
  FRows[N].Editor := AEditor;
  FRows[N].RowHeight := ARowHeight;
  Realign();
  Result := L;
end;

procedure TUiFormLayout.ClearRows;
begin
  SetLength(FRows, 0);
end;

function TUiFormLayout.RequiredHeight(): Int32;
var
  I: Int;
begin
  Result := FEdges.Top + FEdges.Bottom;
  for I := 0 to Length(FRows) - 1 do
  begin
    Result := Result + FRows[I].RowHeight;
    if I > 0 then Result := Result + FRowGap;
  end;
end;

procedure TUiFormLayout.Realign;
var
  I, Y, EffLabelW, InnerW, EdX, EdW, RH: Int32;
  HDwp: Pointer;
  Resized: array of Boolean;
begin
  if not CheckRealignAllowed() then Exit;
  if Handle = nil then Exit;
  Y := FEdges.Top;
  InnerW := ClientWidth - FEdges.Left - FEdges.Right - FColGap;
  EffLabelW := FLabelWidth;
  if InnerW < EffLabelW + 70 then
  begin
    EffLabelW := (InnerW * 38) div 100;
    if EffLabelW < 48 then EffLabelW := 48;
  end;
  EdX := FEdges.Left + EffLabelW + FColGap;
  EdW := ClientWidth - EdX - FEdges.Right;
  if EdW < 40 then EdW := 40;

  SetLength(Resized, Length(FRows));
  for I := 0 to Length(FRows) - 1 do Resized[I] := False;
  if Length(FRows) > 0 then HDwp := BeginDeferWindowPos(Int32(Length(FRows) * 2)) else HDwp := nil;

  for I := 0 to Length(FRows) - 1 do
  begin
    RH := FRows[I].RowHeight;
    if FRows[I].Lbl <> nil then
      LayoutPlaceChild(HDwp, FRows[I].Lbl, FEdges.Left, Y + (RH - 20) div 2, EffLabelW, 20);
    if FRows[I].Editor <> nil then
      Resized[I] := LayoutPlaceChild(HDwp, FRows[I].Editor, EdX, Y, EdW, RH);
    Y := Y + RH + FRowGap;
  end;

  if HDwp <> nil then EndDeferWindowPos(HDwp);
  for I := 0 to Length(FRows) - 1 do
    if (FRows[I].Editor <> nil) and (FRows[I].Editor is TWinControl) and (not Resized[I]) then
      TWinControl(FRows[I].Editor).Realign();
end;

{ TUiSplitBar & TUiSplitLayout }

constructor TUiSplitBar.CreateWithOwner(AOwner: TComponent; ASplit: TUiSplitLayout);
begin
  inherited Create(AOwner);
  FOwnerSplit := ASplit;
  CustomPaint := True;
  DoubleBuffered := True;
  FDragging := False;
end;

procedure TUiSplitBar.DoPaint;
var
  C: TCanvas;
  Th: TUiTheme;
  W, H: Int32;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  Th := UiCurrentTheme();
  C.Brush.Color := Th.SurfaceAlt;
  C.FillRect(0, 0, W, H);
  C.Brush.Color := Th.Border;
  if (FOwnerSplit <> nil) and (FOwnerSplit.Orientation = uoHorizontal) then
    C.FillRect((W - 2) div 2, H div 2 - 14, (W + 2) div 2, H div 2 + 14)
  else
    C.FillRect(W div 2 - 14, (H - 2) div 2, W div 2 + 14, (H + 2) div 2);
end;

procedure TUiSplitBar.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if (AButton = mbLeft) and (FOwnerSplit <> nil) then
  begin
    FDragging := True;
    SetCapture(HandleNeeded());
    if FOwnerSplit.Orientation = uoHorizontal then
    begin
      FDragStart := AX + Left;
      FStartPx := FOwnerSplit.Pane1.Width;
    end
    else
    begin
      FDragStart := AY + Top;
      FStartPx := FOwnerSplit.Pane1.Height;
    end;
  end;
end;

procedure TUiSplitBar.DoMouseMove(AX, AY: Int32);
var
  Delta, Total: Int32;
begin
  inherited DoMouseMove(AX, AY);
  if FDragging and (FOwnerSplit <> nil) then
  begin
    if FOwnerSplit.Orientation = uoHorizontal then
    begin
      Delta := (AX + Left) - FDragStart;
      Total := FOwnerSplit.ClientWidth - FOwnerSplit.SplitterWidth;
    end
    else
    begin
      Delta := (AY + Top) - FDragStart;
      Total := FOwnerSplit.ClientHeight - FOwnerSplit.SplitterWidth;
    end;
    if Total > 10 then
      FOwnerSplit.Ratio := Float32(FStartPx + Delta) / Float32(Total);
  end;
end;

procedure TUiSplitBar.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if FDragging then
  begin
    FDragging := False;
    ReleaseCapture();
  end;
end;

constructor TUiSplitLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 600;
  Height := 400;
  FOrientation := uoHorizontal;
  FRatio := 0.35;
  FSplitterWidth := 6;
  FMinPane1 := 80;
  FMinPane2 := 80;

  FPane1 := TPanel.Create(Self);
  FPane1.Parent := Self;
  FBar := TUiSplitBar.CreateWithOwner(Self, Self);
  FBar.Parent := Self;
  FBar.Cursor := crSizeWE;
  FPane2 := TPanel.Create(Self);
  FPane2.Parent := Self;
end;

destructor TUiSplitLayout.Destroy;
begin
  if FBar <> nil then FBar.FOwnerSplit := nil;
  inherited Destroy();
end;

procedure TUiSplitLayout.SetOrientation(AValue: TUiOrientation);
begin
  if FOrientation <> AValue then
  begin
    FOrientation := AValue;
    if FOrientation = uoHorizontal then FBar.Cursor := crSizeWE
    else FBar.Cursor := crSizeNS;
    Realign();
  end;
end;

procedure TUiSplitLayout.SetRatio(AValue: Float32);
begin
  if AValue < 0.05 then AValue := 0.05;
  if AValue > 0.95 then AValue := 0.95;
  FRatio := AValue;
  Realign();
end;

procedure TUiSplitLayout.SetSplitterWidth(AValue: Int32);
begin
  if AValue < 4 then AValue := 4;
  FSplitterWidth := AValue;
  Realign();
end;

procedure TUiSplitLayout.Realign;
var
  Avail, P1, P2, Min1, Min2: Int32;
  HDwp: Pointer;
  R1, R2: Boolean;
begin
  if not CheckRealignAllowed() then Exit;
  if Handle = nil then Exit;
  if FOrientation = uoHorizontal then
    Avail := ClientWidth - FSplitterWidth
  else
    Avail := ClientHeight - FSplitterWidth;
  if Avail < 48 then Avail := 48;

  P1 := Trunc(Float32(Avail) * FRatio);
  if Avail >= FMinPane1 + FMinPane2 then
  begin
    if P1 < FMinPane1 then P1 := FMinPane1;
    if Avail - P1 < FMinPane2 then P1 := Avail - FMinPane2;
  end
  else
  begin
    Min1 := 24;
    Min2 := 24;
    if P1 < Min1 then P1 := Min1;
    if Avail - P1 < Min2 then P1 := Avail - Min2;
  end;
  if P1 < 24 then P1 := 24;
  P2 := Avail - P1;
  if P2 < 24 then P2 := 24;

  HDwp := BeginDeferWindowPos(3);
  if FOrientation = uoHorizontal then
  begin
    R1 := LayoutPlaceChild(HDwp, FPane1, 0, 0, P1, ClientHeight);
    LayoutPlaceChild(HDwp, FBar, P1, 0, FSplitterWidth, ClientHeight);
    R2 := LayoutPlaceChild(HDwp, FPane2, P1 + FSplitterWidth, 0, P2, ClientHeight);
  end
  else
  begin
    R1 := LayoutPlaceChild(HDwp, FPane1, 0, 0, ClientWidth, P1);
    LayoutPlaceChild(HDwp, FBar, 0, P1, ClientWidth, FSplitterWidth);
    R2 := LayoutPlaceChild(HDwp, FPane2, 0, P1 + FSplitterWidth, ClientWidth, P2);
  end;
  if HDwp <> nil then EndDeferWindowPos(HDwp);
  if not R1 then FPane1.Realign();
  if not R2 then FPane2.Realign();
end;

{ TUiScrollLayout }

constructor TUiScrollLayout.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 420;
  Height := 360;
  HorzRange := 0;
  FContent := TUiStackLayout.Create(Self);
  FContent.Parent := Self;
  FContent.Orientation := uoVertical;
  FContent.Gap := 10;
  FContent.SetPadding(12);
end;

procedure TUiScrollLayout.SetGap(AValue: Int32);
begin
  if FContent <> nil then FContent.Gap := AValue;
  Realign();
end;

function TUiScrollLayout.GetGap(): Int32;
begin
  if FContent <> nil then Result := FContent.Gap else Result := 0;
end;

procedure TUiScrollLayout.SetPadding(AAll: Int32);
begin
  if FContent <> nil then FContent.SetPadding(AAll);
  Realign();
end;

procedure TUiScrollLayout.Realign;
var
  I, VisCnt, NeedH, CW: Int32;
  C: TControl;
  Resized: Boolean;
  HDwp: Pointer;
begin
  if FInRealign or (Handle = nil) or (FContent = nil) then Exit;
  FInRealign := True;
  try
    NeedH := FContent.PadTop + FContent.PadBottom;
    VisCnt := 0;
    for I := 0 to FContent.ControlCount() - 1 do
    begin
      C := FContent.GetControl(I);
      if (C <> nil) and C.Visible then
      begin
        NeedH := NeedH + C.Height;
        if VisCnt > 0 then NeedH := NeedH + FContent.Gap;
        Inc(VisCnt);
      end;
    end;
    if NeedH < ClientHeight then NeedH := ClientHeight;
    { Update VertRange first so scrollbar appearance updates ClientWidth before sizing FContent }
    if VertRange <> NeedH then VertRange := NeedH;
    if VertPosition > NeedH - ClientHeight then VertPosition := NeedH - ClientHeight;
    CW := ClientWidth;
    if CW < 40 then CW := 40;
    HDwp := nil;
    Resized := LayoutPlaceChild(HDwp, FContent, 0, -VertPosition, CW, NeedH);
    if not Resized then FContent.Realign();
  finally
    FInRealign := False;
  end;
end;

end.
