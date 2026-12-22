{
  GUI ExtCtrls - Object Pascal Extended Controls:
  TPanel, TPaintBox, TTimer, TSplitter, TRadioGroup, TCheckListBox,
  TBevel, TShape, TLabeledEdit, TScrollBox, TImage
}
unit gui.extctrls;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls;

type
  TBevelShape = (bsBox, bsFrame, bsTopLine, bsBottomLine, bsLeftLine, bsRightLine);
  TShapeType = (stRectangle, stSquare, stRoundRect, stRoundSquare, stEllipse, stCircle);
  TLabelPosition = (lpAbove, lpLeft);

  TPanel = class (TWinControl)
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TStackOrientation = (soVertical, soHorizontal);

  TStackPanel = class (TPanel)
  private
    FOrientation: TStackOrientation;
    FSpacing: Int32;
    FPadLeft: Int32;
    FPadTop: Int32;
    FPadRight: Int32;
    FPadBottom: Int32;
    FStretchCrossAxis: Boolean;
    procedure SetOrientation(AValue: TStackOrientation);
    procedure SetSpacing(AValue: Int32);
    procedure SetPadLeft(AValue: Int32);
    procedure SetPadTop(AValue: Int32);
    procedure SetPadRight(AValue: Int32);
    procedure SetPadBottom(AValue: Int32);
    procedure SetStretchCrossAxis(AValue: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Realign; override;
    property Orientation: TStackOrientation read FOrientation write SetOrientation;
    property Spacing: Int32 read FSpacing write SetSpacing;
    property PadLeft: Int32 read FPadLeft write SetPadLeft;
    property PadTop: Int32 read FPadTop write SetPadTop;
    property PadRight: Int32 read FPadRight write SetPadRight;
    property PadBottom: Int32 read FPadBottom write SetPadBottom;
    property StretchCrossAxis: Boolean read FStretchCrossAxis write SetStretchCrossAxis;
  end;

  TFlowPanel = class (TPanel)
  private
    FGapX: Int32;
    FGapY: Int32;
    FPadding: Int32;
    FWrap: Boolean;
    procedure SetGapX(AValue: Int32);
    procedure SetGapY(AValue: Int32);
    procedure SetPadding(AValue: Int32);
    procedure SetWrap(AValue: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Realign; override;
    property GapX: Int32 read FGapX write SetGapX;
    property GapY: Int32 read FGapY write SetGapY;
    property Padding: Int32 read FPadding write SetPadding;
    property Wrap: Boolean read FWrap write SetWrap;
  end;

  TGridPanel = class (TPanel)
  private
    FColumns: Int32;
    FRows: Int32;
    FGapX: Int32;
    FGapY: Int32;
    FPadding: Int32;
    procedure SetColumns(AValue: Int32);
    procedure SetRows(AValue: Int32);
    procedure SetGapX(AValue: Int32);
    procedure SetGapY(AValue: Int32);
    procedure SetPadding(AValue: Int32);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Realign; override;
    property Columns: Int32 read FColumns write SetColumns;
    property Rows: Int32 read FRows write SetRows;
    property GapX: Int32 read FGapX write SetGapX;
    property GapY: Int32 read FGapY write SetGapY;
    property Padding: Int32 read FPadding write SetPadding;
  end;

  TCardPanel = class (TPanel)
  private
    FCards: array of TPanel;
    FActiveCardIndex: Int32;
    FOnCardChange: TNotifyEvent;
    procedure SetActiveCardIndex(AValue: Int32);
    procedure SyncCardVisibility;
  public
    constructor Create(AOwner: TComponent); override;
    function AddCard(const AName: string = ''): TPanel;
    function CardCount(): Int32;
    function GetCard(AIndex: Int32): TPanel;
    procedure NextCard;
    procedure PrevCard;
    property ActiveCardIndex: Int32 read FActiveCardIndex write SetActiveCardIndex;
    property OnCardChange: TNotifyEvent read FOnCardChange write FOnCardChange;
  end;

  TCollapsiblePanel = class;

  TCollapsibleHeader = class (TPanel)
  private
    [Weak] FOwnerPanel: TCollapsiblePanel;
  protected
    procedure DoPaint; override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
  public
    constructor CreateWithOwner(AOwner: TComponent; APanel: TCollapsiblePanel);
  end;

  TCollapsiblePanel = class (TPanel)
  private
    FHeader: TCollapsibleHeader;
    FBody: TPanel;
    FExpanded: Boolean;
    FHeaderHeight: Int32;
    FExpandedHeight: Int32;
    FHeaderColor: TColor;
    FHeaderTextColor: TColor;
    FOnToggle: TNotifyEvent;
    procedure SetExpanded(AValue: Boolean);
    procedure SetHeaderHeight(AValue: Int32);
    procedure SetExpandedHeight(AValue: Int32);
    procedure SetHeaderColor(AValue: TColor);
    procedure SetHeaderTextColor(AValue: TColor);
  protected
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Toggle;
    property Header: TCollapsibleHeader read FHeader;
    property Body: TPanel read FBody;
    property Expanded: Boolean read FExpanded write SetExpanded;
    property HeaderHeight: Int32 read FHeaderHeight write SetHeaderHeight;
    property ExpandedHeight: Int32 read FExpandedHeight write SetExpandedHeight;
    property HeaderColor: TColor read FHeaderColor write SetHeaderColor;
    property HeaderTextColor: TColor read FHeaderTextColor write SetHeaderTextColor;
    property OnToggle: TNotifyEvent read FOnToggle write FOnToggle;
  end;

  TPaintBox = class (TWinControl)
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TTimer = class (TComponent)
  private
    FInterval: UInt32;
    FEnabled: Boolean;
    FInTick: Boolean;
    FTimerHandleId: UInt64;
    FOnTimer: TNotifyEvent;
    procedure SetEnabled(AValue: Boolean);
    procedure SetInterval(AValue: UInt32);
    procedure UpdateTimer;
    procedure FireTimer;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Interval: UInt32 read FInterval write SetInterval;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property OnTimer: TNotifyEvent read FOnTimer write FOnTimer;
  end;

  TSplitter = class (TWinControl)
  private
    FDragging: Boolean;
    FDragStart: Int32;
    FStartSize: Int32;
    [Weak] FTargetCtrl: TControl;
    function FindTargetControl(): TControl;
  protected
    procedure SetAlign(AValue: TAlign); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TRadioGroup = class (TWinControl)
  private
    FItems: array of string;
    FButtons: array of TRadioButton;
    FItemIndex: Int32;
    FColumns: Int32;
    procedure RelayoutRadios;
    procedure HandleRadioClick(Sender: TObject);
    procedure SetItemIndex(AValue: Int32);
    procedure SetColumns(AValue: Int32);
  protected
    procedure SetCaption(const AValue: string); override;
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Int32); override;
    procedure Realign; override;
    function AddItem(const AText: string): Int32;
    procedure Clear;
    function ItemCount(): Int32;
    function GetItem(AIndex: Int32): string;
    property ItemIndex: Int32 read FItemIndex write SetItemIndex;
    property Columns: Int32 read FColumns write SetColumns;
  end;

  TCheckListBox = class (TWinControl)
  private
    FInternalSync: Boolean;
    FOnClickCheck: TNotifyEvent;
    function GetItemCount(): Int32;
    function GetItemIndex(): Int32;
    procedure SetItemIndex(AValue: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    function AddItem(const AText: string; AChecked: Boolean = False): Int32;
    procedure Clear;
    function GetItem(AIndex: Int32): string;
    function GetChecked(AIndex: Int32): Boolean;
    procedure SetChecked(AIndex: Int32; AValue: Boolean);
    property ItemCount: Int32 read GetItemCount;
    property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    property OnClickCheck: TNotifyEvent read FOnClickCheck write FOnClickCheck;
  end;

  TBevel = class (TWinControl)
  private
    FShape: TBevelShape;
    procedure SetShape(AValue: TBevelShape);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    property Shape: TBevelShape read FShape write SetShape;
  end;

  TShape = class (TWinControl)
  private
    FShape: TShapeType;
    FBrush: TBrush;
    FPen: TPen;
    procedure SetShape(AValue: TShapeType);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Shape: TShapeType read FShape write SetShape;
    property Brush: TBrush read FBrush;
    property Pen: TPen read FPen;
  end;

  TLabeledEdit = class (TWinControl)
  private
    FLabel: TLabel;
    FEdit: TEdit;
    FLabelPosition: TLabelPosition;
    FLabelSpacing: Int32;
    FOnChange: TNotifyEvent;
    procedure LayoutInner;
    procedure HandleEditChange(Sender: TObject);
    procedure SetLabelPosition(AValue: TLabelPosition);
    procedure SetLabelSpacing(AValue: Int32);
    function GetReadOnly(): Boolean;
    procedure SetReadOnly(AValue: Boolean);
  protected
    procedure SetCaption(const AValue: string); override;
    function GetCaption(): string; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Int32); override;
    procedure Realign; override;
    property EditLabel: TLabel read FLabel;
    property Edit: TEdit read FEdit;
    property LabelPosition: TLabelPosition read FLabelPosition write SetLabelPosition;
    property LabelSpacing: Int32 read FLabelSpacing write SetLabelSpacing;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TScrollBox = class (TWinControl)
  private
    FHorzPos: Int32;
    FVertPos: Int32;
    FHorzRange: Int32;
    FVertRange: Int32;
    procedure SyncScrollBars;
    procedure ShiftChildren(ADx, ADy: Int32);
    procedure SetHorzPos(AValue: Int32);
    procedure SetVertPos(AValue: Int32);
    procedure SetHorzRange(AValue: Int32);
    procedure SetVertRange(AValue: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleHScrollCode(ACode, AThumbPos: Int32); override;
    procedure HandleVScrollCode(ACode, AThumbPos: Int32); override;
    procedure DoMouseWheel(ADelta, AX, AY: Int32); override;
    procedure DoResize; override;
  public
    constructor Create(AOwner: TComponent); override;
    function CanHandleMouseWheel(): Boolean; override;
    property HorzPosition: Int32 read FHorzPos write SetHorzPos;
    property VertPosition: Int32 read FVertPos write SetVertPos;
    property HorzRange: Int32 read FHorzRange write SetHorzRange;
    property VertRange: Int32 read FVertRange write SetVertRange;
  end;

  TImage = class (TWinControl)
  private
    FBitmap: Pointer;
    FPicture: TBitmap;
    FImgW: Int32;
    FImgH: Int32;
    FStretch: Boolean;
    FCenter: Boolean;
    FProportional: Boolean;
    procedure ClearBitmap;
    procedure SetStretch(AValue: Boolean);
    procedure SetCenter(AValue: Boolean);
    procedure SetProportional(AValue: Boolean);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function LoadFromFile(const AFileName: string): Boolean;
    procedure Clear;
    property PictureWidth: Int32 read FImgW;
    property PictureHeight: Int32 read FImgH;
    property Bitmap: TBitmap read FPicture;
    property Stretch: Boolean read FStretch write SetStretch;
    property Center: Boolean read FCenter write SetCenter;
    property Proportional: Boolean read FProportional write SetProportional;
  end;

  TColorBox = class (TComboBox)
  private
    FColors: array of TColor;
    FColorNames: array of string;
    FSelectedColor: TColor;
    FAllowCustomColor: Boolean;
    FCustomIndex: Int32;
    FLastValidIndex: Int32;
    FCustomColors: array[0..15] of UInt32;
    procedure InitStandardColors;
    procedure EnsureCustomEntry;
    procedure SetAllowCustomColor(AValue: Boolean);
    function GetSelected(): TColor;
    procedure SetSelected(AValue: TColor);
    function GetColorCount(): Int32;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    function HandleDrawItem(ADis: PDrawItemStruct): Boolean; override;
    procedure ChangeScale(ANewDpi: UInt32); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddColor(const AName: string; AColor: TColor): Int32;
    function GetColorAt(AIndex: Int32): TColor;
    function SelectCustomColor(): Boolean;
    property Selected: TColor read GetSelected write SetSelected;
    property ColorCount: Int32 read GetColorCount;
    property AllowCustomColor: Boolean read FAllowCustomColor write SetAllowCustomColor;
  end;

implementation

var
  GTimers: array of Pointer; { Non-owning: TTimer.Destroy unregisters itself; strong ref would cause Runtime error 204 during teardown }

procedure TimerCallback(AHwnd: Pointer; AMsg: UInt32;
  AIdEvent: UInt64; ADwTime: UInt32); cdecl;
var
  I: Int;
  T: TTimer;
begin
  for I := 0 to Length(GTimers) - 1 do
    if GTimers[I] <> nil then
  begin
    T := TTimer(GTimers[I]);
    if T.FTimerHandleId = AIdEvent then
    begin
      T.FireTimer();
      Exit;
    end;
  end;
end;

procedure RegisterTimer(ATimer: TTimer);
var
  I, N: Int;
begin
  for I := 0 to Length(GTimers) - 1 do
    if GTimers[I] = Pointer(ATimer) then Exit;
  N := Length(GTimers);
  SetLength(GTimers, N + 1);
  GTimers[N] := Pointer(ATimer);
end;

procedure UnregisterTimer(ATimer: TTimer);
var
  I, J, N: Int;
begin
  N := Length(GTimers);
  for I := 0 to N - 1 do
    if GTimers[I] = Pointer(ATimer) then
  begin
    for J := I to N - 2 do
      GTimers[J] := GTimers[J + 1];
    GTimers[N - 1] := nil;
    SetLength(GTimers, N - 1);
    Exit;
  end;
end;

{ TPanel }

constructor TPanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 185;
  Height := 41;
end;

{ TPaintBox }

constructor TPaintBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 160;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := clWindow;
end;

{ TTimer }

constructor TTimer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FInterval := 1000;
  FEnabled := False;
  FInTick := False;
  FTimerHandleId := 0;
  RegisterTimer(Self);
end;

destructor TTimer.Destroy;
begin
  FEnabled := False;
  UpdateTimer();
  UnregisterTimer(Self);
  inherited Destroy();
end;

procedure TTimer.FireTimer;
var
  Ev: TNotifyEvent;
begin
  if FInTick or (not FEnabled) then Exit;
  FInTick := True;
  try
    Ev := FOnTimer;
    if Assigned(Ev) then Ev(Self);
  finally
    FInTick := False;
  end;
end;

procedure TTimer.UpdateTimer;
begin
  if FTimerHandleId <> 0 then
  begin
    KillTimer(nil, FTimerHandleId);
    FTimerHandleId := 0;
  end;
  if FEnabled and (FInterval > 0) then
    FTimerHandleId := SetTimer(nil, 0, FInterval, Pointer(@TimerCallback));
end;

procedure TTimer.SetEnabled(AValue: Boolean);
begin
  if (FEnabled <> AValue) or (AValue and (FTimerHandleId = 0)) then
  begin
    FEnabled := AValue;
    UpdateTimer();
  end;
end;

procedure TTimer.SetInterval(AValue: UInt32);
begin
  if (FInterval <> AValue) or (FEnabled and (FTimerHandleId = 0)) then
  begin
    FInterval := AValue;
    UpdateTimer();
  end;
end;

{ TSplitter }

constructor TSplitter.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 5;
  Height := 5;
  Align := alLeft;
  CursorId := IDC_SIZEWE;
  Color := RGB(224, 226, 230);
  FDragging := False;
end;

procedure TSplitter.SetAlign(AValue: TAlign);
begin
  inherited SetAlign(AValue);
  if (AValue = alTop) or (AValue = alBottom) then
    CursorId := IDC_SIZENS
  else
    CursorId := IDC_SIZEWE;
end;

function TSplitter.FindTargetControl(): TControl;
var
  I, MyIdx: Int;
  C: TControl;
begin
  if Parent = nil then Exit(nil);
  MyIdx := -1;
  for I := 0 to Parent.ControlCount() - 1 do
    if Parent.GetControl(I) = Self then
  begin
    MyIdx := I;
    Break;
  end;

  { Prefer the nearest preceding visible non-splitter sibling with matching Align }
  if MyIdx > 0 then
  begin
    for I := MyIdx - 1 downto 0 do
    begin
      C := Parent.GetControl(I);
      if C.Visible and (not (C is TSplitter)) and (C.Align = Align) then
        Exit(C);
    end;
  end;

  for I := MyIdx + 1 to Parent.ControlCount() - 1 do
  begin
    C := Parent.GetControl(I);
    if (C <> Self) and C.Visible and (not (C is TSplitter)) and (C.Align = Align) then
      Exit(C);
  end;
  Result := nil;
end;

procedure TSplitter.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  PT: TPoint;
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  FTargetCtrl := FindTargetControl();
  if FTargetCtrl = nil then Exit;
  GetCursorPos(@PT);
  FDragging := True;
  if (Align = alTop) or (Align = alBottom) then
  begin
    FDragStart := PT.Y;
    FStartSize := FTargetCtrl.Height;
  end
  else
  begin
    FDragStart := PT.X;
    FStartSize := FTargetCtrl.Width;
  end;
  SetCapture(Handle);
end;

procedure TSplitter.DoMouseMove(AX, AY: Int32);
var
  PT: TPoint;
  Delta, NewSz, MaxSz: Int32;
begin
  inherited DoMouseMove(AX, AY);
  if (not FDragging) or (FTargetCtrl = nil) then Exit;
  GetCursorPos(@PT);
  if (Align = alTop) or (Align = alBottom) then
  begin
    Delta := UnscaleValue(PT.Y - FDragStart);
    if Align = alBottom then Delta := -Delta;
    NewSz := FStartSize + Delta;
    if Self.Parent <> nil then MaxSz := Self.Parent.ClientHeight - 140 else MaxSz := 600;
    if MaxSz < 60 then MaxSz := 60;
    if NewSz < 60 then NewSz := 60;
    if NewSz > MaxSz then NewSz := MaxSz;
    FTargetCtrl.Height := NewSz;
  end
  else
  begin
    Delta := UnscaleValue(PT.X - FDragStart);
    if Align = alRight then Delta := -Delta;
    NewSz := FStartSize + Delta;
    if Self.Parent <> nil then MaxSz := Self.Parent.ClientWidth - 180 else MaxSz := 600;
    if MaxSz < 60 then MaxSz := 60;
    if NewSz < 60 then NewSz := 60;
    if NewSz > MaxSz then NewSz := MaxSz;
    FTargetCtrl.Width := NewSz;
  end;
  if Self.Parent <> nil then
  begin
    Self.Parent.Realign();
    Self.Parent.Update();
  end;
end;

procedure TSplitter.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  if FDragging then
  begin
    FDragging := False;
    FTargetCtrl := nil;
    ReleaseCapture();
  end;
  inherited DoMouseUp(AButton, AX, AY);
end;

procedure TSplitter.DoPaint;
begin
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, ClientWidth, ClientHeight);
end;

{ TRadioGroup }

constructor TRadioGroup.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 120;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := clBtnFace;
  FItemIndex := -1;
  FColumns := 1;
end;

destructor TRadioGroup.Destroy;
begin
  SetLength(FButtons, 0);
  SetLength(FItems, 0);
  inherited Destroy();
end;

procedure TRadioGroup.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TRadioGroup.SetBounds(ALeft, ATop, AWidth, AHeight: Int32);
begin
  inherited SetBounds(ALeft, ATop, AWidth, AHeight);
  RelayoutRadios();
end;

procedure TRadioGroup.Realign;
begin
  inherited Realign();
  RelayoutRadios();
end;

procedure TRadioGroup.HandleRadioClick(Sender: TObject);
var
  I: Int;
begin
  for I := 0 to Length(FButtons) - 1 do
  begin
    if FButtons[I] = Sender then
    begin
      FItemIndex := Int32(I);
      Click();
      Exit;
    end;
  end;
end;

procedure TRadioGroup.RelayoutRadios;
var
  Cols, N, I, ColIdx, RowIdx, Rows, ColW, RowH, X0, Y0: Int32;
begin
  N := Int32(Length(FButtons));
  if N = 0 then Exit;
  Cols := FColumns;
  if Cols < 1 then Cols := 1;
  Rows := (N + Cols - 1) div Cols;
  if Rows < 1 then Rows := 1;
  ColW := (ClientWidth - 20) div Cols;
  if ColW < 40 then ColW := 40;
  RowH := (ClientHeight - 26) div Rows;
  if RowH < 20 then RowH := 20;
  if RowH > 26 then RowH := 26;
  for I := 0 to N - 1 do
  begin
    ColIdx := I mod Cols;
    RowIdx := I div Cols;
    X0 := 10 + ColIdx * ColW;
    Y0 := 20 + RowIdx * RowH;
    FButtons[I].SetBounds(X0, Y0, ColW - 4, RowH - 2);
  end;
end;

function TRadioGroup.AddItem(const AText: string): Int32;
var
  N: Int;
  Rb: TRadioButton;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N] := AText;
  Rb := TRadioButton.Create(Self);
  Rb.Parent := Self;
  Rb.Caption := AText;
  Rb.GroupStart := (N = 0);
  Rb.OnClick := @Self.HandleRadioClick;
  SetLength(FButtons, N + 1);
  FButtons[N] := Rb;
  RelayoutRadios();
  Result := Int32(N);
end;

procedure TRadioGroup.Clear;
var
  I: Int;
begin
  for I := 0 to Length(FButtons) - 1 do
    FButtons[I].Free();
  SetLength(FButtons, 0);
  SetLength(FItems, 0);
  FItemIndex := -1;
end;

function TRadioGroup.ItemCount(): Int32;
begin
  Result := Int32(Length(FItems));
end;

function TRadioGroup.GetItem(AIndex: Int32): string;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FItems)) then Exit('');
  Result := FItems[AIndex];
end;

procedure TRadioGroup.SetItemIndex(AValue: Int32);
var
  I: Int;
begin
  FItemIndex := AValue;
  for I := 0 to Length(FButtons) - 1 do
    FButtons[I].Checked := (Int32(I) = AValue);
end;

procedure TRadioGroup.SetColumns(AValue: Int32);
begin
  if AValue < 1 then AValue := 1;
  FColumns := AValue;
  RelayoutRadios();
end;

procedure TRadioGroup.DoPaint;
var
  CW, CH, TxtW: Int32;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  Self.Canvas.Pen.Color := RGB(196, 200, 208);
  Self.Canvas.Pen.Width := 1;
  Self.Canvas.RoundRect(0, 7, CW, CH, 4, 4);
  if Length(Caption) > 0 then
  begin
    TxtW := Length(Caption) * 7 + 8;
    if TxtW > CW - 16 then TxtW := CW - 16;
    Self.Canvas.Brush.Color := Color;
    Self.Canvas.FillRect(8, 0, 8 + TxtW, 16);
    Self.Canvas.Font.Assign(Font);
    Self.Canvas.TextOut(11, 0, Caption);
  end;
end;

{ TCheckListBox }

constructor TCheckListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 140;
  FInternalSync := False;
end;

procedure TCheckListBox.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysListView32';
  AExStyle := WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or LVS_LIST or LVS_SINGLESEL or LVS_SHOWSELALWAYS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TCheckListBox.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SendMessageW(HandleNeeded(), LVM_SETEXTENDEDLISTVIEWSTYLE, 0,
    Int64(LVS_EX_CHECKBOXES or LVS_EX_DOUBLEBUFFER or LVS_EX_FULLROWSELECT));
end;

function TCheckListBox.AddItem(const AText: string; AChecked: Boolean = False): Int32;
var
  Lvi: TLVItemW;
  W: TWideBuf;
begin
  W := Utf8ToWide(AText);
  Lvi.Mask := LVIF_TEXT;
  Lvi.IItem := GetItemCount();
  Lvi.ISubItem := 0;
  Lvi.State := 0;
  Lvi.StateMask := 0;
  Lvi.Pad0 := 0;
  Lvi.PszText := WidePtr(W);
  Lvi.CchTextMax := Length(W);
  Lvi.IImage := 0;
  Lvi.LParam := 0;
  Lvi.IIndent := 0;
  Lvi.IGroupId := 0;
  Lvi.CColumns := 0;
  Lvi.Pad1 := 0;
  Lvi.PuColumns := nil;
  Lvi.PiColFmt := nil;
  Lvi.IGroup := 0;
  Lvi.Pad2 := 0;
  FInternalSync := True;
  Result := Int32(SendMessageW(HandleNeeded(), LVM_INSERTITEMW, 0, Int64(@Lvi)));
  if AChecked and (Result >= 0) then
    SetChecked(Result, True);
  FInternalSync := False;
end;

procedure TCheckListBox.Clear;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), LVM_DELETEALLITEMS, 0, 0);
end;

function TCheckListBox.GetItemCount(): Int32;
begin
  if HandleNeeded() = nil then Exit(0);
  Result := Int32(SendMessageW(HandleNeeded(), LVM_GETITEMCOUNT, 0, 0));
end;

function TCheckListBox.GetItem(AIndex: Int32): string;
var
  Lvi: TLVItemW;
  Buf: TWideBuf;
begin
  if HandleNeeded() = nil then Exit('');
  SetLength(Buf, 512);
  Lvi.Mask := LVIF_TEXT;
  Lvi.IItem := AIndex;
  Lvi.ISubItem := 0;
  Lvi.State := 0;
  Lvi.StateMask := 0;
  Lvi.Pad0 := 0;
  Lvi.PszText := @Buf[0];
  Lvi.CchTextMax := 512;
  Lvi.IImage := 0;
  Lvi.LParam := 0;
  Lvi.IIndent := 0;
  Lvi.IGroupId := 0;
  Lvi.CColumns := 0;
  Lvi.Pad1 := 0;
  Lvi.PuColumns := nil;
  Lvi.PiColFmt := nil;
  Lvi.IGroup := 0;
  Lvi.Pad2 := 0;
  SendMessageW(HandleNeeded(), LVM_GETITEMTEXTW, UInt64(AIndex), Int64(@Lvi));
  Result := WideToUtf8(@Buf[0], -1);
end;

function TCheckListBox.GetChecked(AIndex: Int32): Boolean;
var
  St: UInt32;
begin
  if HandleNeeded() = nil then Exit(False);
  St := UInt32(SendMessageW(HandleNeeded(), LVM_GETITEMSTATE, UInt64(AIndex), Int64(LVIS_STATEIMAGEMASK)));
  Result := ((St shr 12) and 3) = 2;
end;

procedure TCheckListBox.SetChecked(AIndex: Int32; AValue: Boolean);
var
  Lvi: TLVItemW;
begin
  if HandleNeeded() = nil then Exit;
  FInternalSync := True;
  Lvi.Mask := LVIF_STATE;
  Lvi.IItem := AIndex;
  Lvi.ISubItem := 0;
  if AValue then Lvi.State := UInt32(2 shl 12)
  else Lvi.State := UInt32(1 shl 12);
  Lvi.StateMask := LVIS_STATEIMAGEMASK;
  Lvi.Pad0 := 0;
  Lvi.PszText := nil;
  Lvi.CchTextMax := 0;
  Lvi.IImage := 0;
  Lvi.LParam := 0;
  Lvi.IIndent := 0;
  Lvi.IGroupId := 0;
  Lvi.CColumns := 0;
  Lvi.Pad1 := 0;
  Lvi.PuColumns := nil;
  Lvi.PiColFmt := nil;
  Lvi.IGroup := 0;
  Lvi.Pad2 := 0;
  SendMessageW(HandleNeeded(), LVM_SETITEMSTATE, UInt64(AIndex), Int64(@Lvi));
  FInternalSync := False;
end;

function TCheckListBox.GetItemIndex(): Int32;
begin
  if HandleNeeded() = nil then Exit(-1);
  Result := Int32(SendMessageW(HandleNeeded(), LVM_GETNEXTITEM, UInt64($FFFFFFFF), Int64(LVNI_SELECTED)));
end;

procedure TCheckListBox.SetItemIndex(AValue: Int32);
var
  Lvi: TLVItemW;
begin
  if HandleNeeded() = nil then Exit;
  Lvi.Mask := LVIF_STATE;
  Lvi.IItem := AValue;
  Lvi.ISubItem := 0;
  Lvi.State := LVIS_SELECTED or LVIS_FOCUSED;
  Lvi.StateMask := LVIS_SELECTED or LVIS_FOCUSED;
  Lvi.Pad0 := 0;
  Lvi.PszText := nil;
  Lvi.CchTextMax := 0;
  Lvi.IImage := 0;
  Lvi.LParam := 0;
  Lvi.IIndent := 0;
  Lvi.IGroupId := 0;
  Lvi.CColumns := 0;
  Lvi.Pad1 := 0;
  Lvi.PuColumns := nil;
  Lvi.PiColFmt := nil;
  Lvi.IGroup := 0;
  Lvi.Pad2 := 0;
  SendMessageW(HandleNeeded(), LVM_SETITEMSTATE, UInt64(AValue), Int64(@Lvi));
end;

procedure TCheckListBox.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
begin
  if FInternalSync then Exit;
  if (ANm <> nil) and (ANm^.Code = LVN_ITEMCHANGED) then
  begin
    Ev := FOnClickCheck;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TBevel }

constructor TBevel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 48;
  DoubleBuffered := True;
  CustomPaint := True;
  FShape := bsBox;
end;

procedure TBevel.SetShape(AValue: TBevelShape);
begin
  if FShape <> AValue then
  begin
    FShape := AValue;
    Invalidate();
  end;
end;

procedure TBevel.DoPaint;
var
  CW, CH: Int32;
  ShadowCol, HiCol: TColor;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  ShadowCol := RGB(164, 168, 174);
  HiCol := clWhite;
  Self.Canvas.Pen.Width := 1;
  case FShape of
    bsBox:
      begin
        Self.Canvas.Pen.Color := ShadowCol;
        Self.Canvas.MoveTo(0, CH - 1);
        Self.Canvas.LineTo(0, 0);
        Self.Canvas.LineTo(CW - 1, 0);
        Self.Canvas.Pen.Color := HiCol;
        Self.Canvas.MoveTo(CW - 1, 1);
        Self.Canvas.LineTo(CW - 1, CH - 1);
        Self.Canvas.LineTo(0, CH - 1);
      end;
    bsFrame:
      begin
        Self.Canvas.Pen.Color := ShadowCol;
        Self.Canvas.Rectangle(0, 0, CW - 1, CH - 1);
        Self.Canvas.Pen.Color := HiCol;
        Self.Canvas.Rectangle(1, 1, CW, CH);
      end;
    bsTopLine:
      begin
        Self.Canvas.Pen.Color := ShadowCol;
        Self.Canvas.MoveTo(0, 0);
        Self.Canvas.LineTo(CW, 0);
        Self.Canvas.Pen.Color := HiCol;
        Self.Canvas.MoveTo(0, 1);
        Self.Canvas.LineTo(CW, 1);
      end;
    bsBottomLine:
      begin
        Self.Canvas.Pen.Color := ShadowCol;
        Self.Canvas.MoveTo(0, CH - 2);
        Self.Canvas.LineTo(CW, CH - 2);
        Self.Canvas.Pen.Color := HiCol;
        Self.Canvas.MoveTo(0, CH - 1);
        Self.Canvas.LineTo(CW, CH - 1);
      end;
    bsLeftLine:
      begin
        Self.Canvas.Pen.Color := ShadowCol;
        Self.Canvas.MoveTo(0, 0);
        Self.Canvas.LineTo(0, CH);
        Self.Canvas.Pen.Color := HiCol;
        Self.Canvas.MoveTo(1, 0);
        Self.Canvas.LineTo(1, CH);
      end;
    bsRightLine:
      begin
        Self.Canvas.Pen.Color := ShadowCol;
        Self.Canvas.MoveTo(CW - 2, 0);
        Self.Canvas.LineTo(CW - 2, CH);
        Self.Canvas.Pen.Color := HiCol;
        Self.Canvas.MoveTo(CW - 1, 0);
        Self.Canvas.LineTo(CW - 1, CH);
      end;
  end;
end;

{ TShape }

constructor TShape.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 65;
  Height := 65;
  DoubleBuffered := True;
  CustomPaint := True;
  FShape := stRectangle;
  FBrush := TBrush.Create();
  FBrush.Color := clWhite;
  FPen := TPen.Create();
  FPen.Color := clBlack;
  FPen.Width := 1;
end;

destructor TShape.Destroy;
begin
  FPen.Free();
  FBrush.Free();
  inherited Destroy();
end;

procedure TShape.SetShape(AValue: TShapeType);
begin
  if FShape <> AValue then
  begin
    FShape := AValue;
    Invalidate();
  end;
end;

procedure TShape.DoPaint;
var
  CW, CH, S, X, Y, W, H: Int32;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  X := 1;
  Y := 1;
  W := CW - 2;
  H := CH - 2;
  if W < 4 then W := 4;
  if H < 4 then H := 4;
  if (FShape = stSquare) or (FShape = stRoundSquare) or (FShape = stCircle) then
  begin
    if W < H then S := W else S := H;
    X := (CW - S) div 2;
    Y := (CH - S) div 2;
    W := S;
    H := S;
  end;
  Self.Canvas.Brush.Color := FBrush.Color;
  Self.Canvas.Pen.Color := FPen.Color;
  Self.Canvas.Pen.Width := FPen.Width;
  Self.Canvas.Pen.Style := FPen.Style;
  if (FShape = stEllipse) or (FShape = stCircle) then
    Self.Canvas.Ellipse(X, Y, X + W, Y + H)
  else if (FShape = stRoundRect) or (FShape = stRoundSquare) then
    Self.Canvas.RoundRect(X, Y, X + W, Y + H, W div 4, H div 4)
  else
    Self.Canvas.Rectangle(X, Y, X + W, Y + H);
end;

{ TLabeledEdit }

constructor TLabeledEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 44;
  FLabelPosition := lpAbove;
  FLabelSpacing := 3;
  FLabel := TLabel.Create(Self);
  FLabel.Parent := Self;
  FLabel.Caption := 'Label';
  FEdit := TEdit.Create(Self);
  FEdit.Parent := Self;
  FEdit.OnChange := @Self.HandleEditChange;
  LayoutInner();
end;

procedure TLabeledEdit.HandleEditChange(Sender: TObject);
var
  Ev: TNotifyEvent;
begin
  Ev := FOnChange;
  if Assigned(Ev) then Ev(Self);
end;

procedure TLabeledEdit.LayoutInner;
var
  CW, CH, LW, LH: Int32;
begin
  if (FLabel = nil) or (FEdit = nil) then Exit;
  CW := Width;
  CH := Height;
  if FLabelPosition = lpAbove then
  begin
    LH := 18;
    FLabel.SetBounds(0, 0, CW, LH);
    FEdit.SetBounds(0, LH + FLabelSpacing, CW, CH - (LH + FLabelSpacing));
  end
  else
  begin
    LW := CW div 3;
    if LW < 48 then LW := 48;
    FLabel.SetBounds(0, 4, LW, CH - 4);
    FEdit.SetBounds(LW + FLabelSpacing, 0, CW - LW - FLabelSpacing, CH);
  end;
end;

procedure TLabeledEdit.SetLabelPosition(AValue: TLabelPosition);
begin
  FLabelPosition := AValue;
  LayoutInner();
end;

procedure TLabeledEdit.SetLabelSpacing(AValue: Int32);
begin
  FLabelSpacing := AValue;
  LayoutInner();
end;

procedure TLabeledEdit.SetCaption(const AValue: string);
begin
  if FEdit <> nil then FEdit.Text := AValue;
end;

function TLabeledEdit.GetCaption(): string;
begin
  if FEdit <> nil then Result := FEdit.Text
  else Result := '';
end;

function TLabeledEdit.GetReadOnly(): Boolean;
begin
  if FEdit <> nil then Result := FEdit.ReadOnly
  else Result := False;
end;

procedure TLabeledEdit.SetReadOnly(AValue: Boolean);
begin
  if FEdit <> nil then FEdit.ReadOnly := AValue;
end;

procedure TLabeledEdit.SetBounds(ALeft, ATop, AWidth, AHeight: Int32);
begin
  inherited SetBounds(ALeft, ATop, AWidth, AHeight);
  LayoutInner();
end;

procedure TLabeledEdit.Realign;
begin
  inherited Realign();
  LayoutInner();
end;

{ TScrollBox }

constructor TScrollBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 240;
  Height := 160;
  FHorzPos := 0;
  FVertPos := 0;
  FHorzRange := 400;
  FVertRange := 400;
end;

procedure TScrollBox.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowPanel';
  AExStyle := WS_EX_CONTROLPARENT or WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN or WS_HSCROLL or WS_VSCROLL;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TScrollBox.SyncScrollBars;
var
  Si: TScrollInfo;
begin
  if HandleNeeded() = nil then Exit;
  Si.CbSize := SizeOf(TScrollInfo);
  Si.FMask := SIF_RANGE or SIF_PAGE or SIF_POS;
  Si.NMin := 0;
  Si.NMax := FHorzRange;
  Si.NPage := UInt32(ClientWidth);
  Si.NPos := FHorzPos;
  Si.NTrackPos := FHorzPos;
  SetScrollInfo(HandleNeeded(), SB_HORZ, @Si, 1);

  Si.NMax := FVertRange;
  Si.NPage := UInt32(ClientHeight);
  Si.NPos := FVertPos;
  Si.NTrackPos := FVertPos;
  SetScrollInfo(HandleNeeded(), SB_VERT, @Si, 1);
end;

procedure TScrollBox.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SyncScrollBars();
end;

procedure TScrollBox.ShiftChildren(ADx, ADy: Int32);
var
  I: Int;
  C: TControl;
begin
  if (ADx = 0) and (ADy = 0) then Exit;
  for I := 0 to ControlCount() - 1 do
  begin
    C := GetControl(I);
    C.SetBounds(C.Left + ADx, C.Top + ADy, C.Width, C.Height);
  end;
  Invalidate();
end;

procedure TScrollBox.SetHorzPos(AValue: Int32);
var
  MaxP, OldP: Int32;
begin
  MaxP := FHorzRange - ClientWidth;
  if MaxP < 0 then MaxP := 0;
  if AValue < 0 then AValue := 0;
  if AValue > MaxP then AValue := MaxP;
  OldP := FHorzPos;
  FHorzPos := AValue;
  ShiftChildren(OldP - FHorzPos, 0);
  SyncScrollBars();
end;

procedure TScrollBox.SetVertPos(AValue: Int32);
var
  MaxP, OldP: Int32;
begin
  MaxP := FVertRange - ClientHeight;
  if MaxP < 0 then MaxP := 0;
  if AValue < 0 then AValue := 0;
  if AValue > MaxP then AValue := MaxP;
  OldP := FVertPos;
  FVertPos := AValue;
  ShiftChildren(0, OldP - FVertPos);
  SyncScrollBars();
end;

procedure TScrollBox.SetHorzRange(AValue: Int32);
begin
  FHorzRange := AValue;
  SyncScrollBars();
end;

procedure TScrollBox.SetVertRange(AValue: Int32);
begin
  FVertRange := AValue;
  SyncScrollBars();
end;

procedure TScrollBox.HandleHScrollCode(ACode, AThumbPos: Int32);
var
  NP: Int32;
begin
  NP := FHorzPos;
  case ACode of
    SB_LINEUP: NP := FHorzPos - 16;
    SB_LINEDOWN: NP := FHorzPos + 16;
    SB_PAGEUP: NP := FHorzPos - 64;
    SB_PAGEDOWN: NP := FHorzPos + 64;
    SB_THUMBPOSITION, SB_THUMBTRACK: NP := AThumbPos;
  end;
  SetHorzPos(NP);
end;

procedure TScrollBox.HandleVScrollCode(ACode, AThumbPos: Int32);
var
  NP: Int32;
begin
  NP := FVertPos;
  case ACode of
    SB_LINEUP: NP := FVertPos - 16;
    SB_LINEDOWN: NP := FVertPos + 16;
    SB_PAGEUP: NP := FVertPos - 64;
    SB_PAGEDOWN: NP := FVertPos + 64;
    SB_THUMBPOSITION, SB_THUMBTRACK: NP := AThumbPos;
  end;
  SetVertPos(NP);
end;

function TScrollBox.CanHandleMouseWheel(): Boolean;
begin
  Result := (FVertRange > ClientHeight) or (FHorzRange > ClientWidth) or
    inherited CanHandleMouseWheel();
end;

procedure TScrollBox.DoResize;
begin
  SetVertPos(FVertPos);
  SetHorzPos(FHorzPos);
  SyncScrollBars();
  inherited DoResize();
end;

procedure TScrollBox.DoMouseWheel(ADelta, AX, AY: Int32);
var
  Step: Int32;
begin
  inherited DoMouseWheel(ADelta, AX, AY);
  if FVertRange > ClientHeight then
  begin
    Step := (ADelta * 48) div 120;
    if (Step = 0) and (ADelta <> 0) then
    begin
      if ADelta > 0 then Step := 16 else Step := -16;
    end;
    SetVertPos(FVertPos - Step);
  end;
end;

{ TImage }

constructor TImage.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 120;
  DoubleBuffered := True;
  CustomPaint := True;
  FBitmap := nil;
  FPicture := TBitmap.Create();
  FImgW := 0;
  FImgH := 0;
  FStretch := False;
  FCenter := True;
  FProportional := False;
end;

destructor TImage.Destroy;
begin
  ClearBitmap();
  FPicture.Free();
  inherited Destroy();
end;

procedure TImage.ClearBitmap;
begin
  if FBitmap <> nil then
  begin
    DeleteObject(FBitmap);
    FBitmap := nil;
  end;
  if FPicture <> nil then
    FPicture.SetSize(0, 0);
  FImgW := 0;
  FImgH := 0;
end;

procedure TImage.Clear;
begin
  ClearBitmap();
  Invalidate();
end;

function TImage.LoadFromFile(const AFileName: string): Boolean;
var
  W: TWideBuf;
  HBmp: Pointer;
  Br: TBitmapRec;
begin
  ClearBitmap();
  if FPicture.LoadFromFile(AFileName) and (FPicture.Width > 0) and (FPicture.Height > 0) then
  begin
    FImgW := FPicture.Width;
    FImgH := FPicture.Height;
    Invalidate();
    Exit(True);
  end;
  W := Utf8ToWide(AFileName);
  HBmp := LoadImageW(nil, WidePtr(W), IMAGE_BITMAP, 0, 0, LR_LOADFROMFILE);
  if HBmp = nil then Exit(False);
  FBitmap := HBmp;
  if GetObjectW(FBitmap, SizeOf(TBitmapRec), @Br) <> 0 then
  begin
    FImgW := Br.BmWidth;
    FImgH := Br.BmHeight;
  end;
  Invalidate();
  Result := True;
end;

procedure TImage.SetStretch(AValue: Boolean);
begin
  FStretch := AValue;
  Invalidate();
end;

procedure TImage.SetCenter(AValue: Boolean);
begin
  FCenter := AValue;
  Invalidate();
end;

procedure TImage.SetProportional(AValue: Boolean);
begin
  FProportional := AValue;
  Invalidate();
end;

procedure TImage.DoPaint;
var
  CW, CH, PhysW, PhysH, DX, DY, DW, DH: Int32;
  MemDC, OldObj: Pointer;
  UsePicture: Boolean;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  UsePicture := (FPicture <> nil) and (FPicture.MemDc <> nil) and (FImgW > 0) and (FImgH > 0);
  if (UsePicture or (FBitmap <> nil)) and (FImgW > 0) and (FImgH > 0) then
  begin
    OldObj := nil;
    if UsePicture then
      MemDC := FPicture.MemDc
    else
    begin
      MemDC := CreateCompatibleDC(Self.Canvas.Handle);
      if MemDC <> nil then
        OldObj := SelectObject(MemDC, FBitmap);
    end;
    if MemDC <> nil then
    begin
      PhysW := MulDiv(CW, Int32(EffectiveDpi()), 96);
      PhysH := MulDiv(CH, Int32(EffectiveDpi()), 96);
      if FStretch then
      begin
        DX := 0;
        DY := 0;
        DW := PhysW;
        DH := PhysH;
        if FProportional and (PhysW > 0) and (PhysH > 0) then
        begin
          if (Int64(PhysW) * Int64(FImgH)) > (Int64(FImgW) * Int64(PhysH)) then
          begin
            DH := PhysH;
            DW := Int32((Int64(FImgW) * Int64(PhysH)) div Int64(FImgH));
          end
          else
          begin
            DW := PhysW;
            DH := Int32((Int64(FImgH) * Int64(PhysW)) div Int64(FImgW));
          end;
          if FCenter then
          begin
            DX := (PhysW - DW) div 2;
            DY := (PhysH - DH) div 2;
          end;
        end;
        SetStretchBltMode(Self.Canvas.Handle, HALFTONE);
        StretchBlt(Self.Canvas.Handle, DX, DY, DW, DH, MemDC, 0, 0, FImgW, FImgH, SRCCOPY);
      end
      else
      begin
        DW := FImgW;
        DH := FImgH;
        if FCenter then
        begin
          DX := (PhysW - DW) div 2;
          DY := (PhysH - DH) div 2;
        end
        else
        begin
          DX := 0;
          DY := 0;
        end;
        BitBlt(Self.Canvas.Handle, DX, DY, DW, DH, MemDC, 0, 0, SRCCOPY);
      end;
      if not UsePicture then
      begin
        SelectObject(MemDC, OldObj);
        DeleteDC(MemDC);
      end;
    end;
  end;
  inherited DoPaint();
end;

{ TStackPanel }

constructor TStackPanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 240;
  Height := 120;
  FOrientation := soVertical;
  FSpacing := 8;
  FPadLeft := 8;
  FPadTop := 8;
  FPadRight := 8;
  FPadBottom := 8;
  FStretchCrossAxis := True;
end;

procedure TStackPanel.SetOrientation(AValue: TStackOrientation);
begin
  if FOrientation <> AValue then begin FOrientation := AValue; Realign(); end;
end;

procedure TStackPanel.SetSpacing(AValue: Int32);
begin
  if FSpacing <> AValue then begin FSpacing := AValue; Realign(); end;
end;

procedure TStackPanel.SetPadLeft(AValue: Int32);
begin
  if FPadLeft <> AValue then begin FPadLeft := AValue; Realign(); end;
end;

procedure TStackPanel.SetPadTop(AValue: Int32);
begin
  if FPadTop <> AValue then begin FPadTop := AValue; Realign(); end;
end;

procedure TStackPanel.SetPadRight(AValue: Int32);
begin
  if FPadRight <> AValue then begin FPadRight := AValue; Realign(); end;
end;

procedure TStackPanel.SetPadBottom(AValue: Int32);
begin
  if FPadBottom <> AValue then begin FPadBottom := AValue; Realign(); end;
end;

procedure TStackPanel.SetStretchCrossAxis(AValue: Boolean);
begin
  if FStretchCrossAxis <> AValue then begin FStretchCrossAxis := AValue; Realign(); end;
end;

procedure TStackPanel.Realign;
var
  I, N, X, Y, AvailW, AvailH, ChildW, ChildH: Int32;
  C: TControl;
begin
  if Handle = nil then Exit;
  N := ControlCount();
  if N <= 0 then Exit;
  AvailW := ClientWidth - FPadLeft - FPadRight;
  AvailH := ClientHeight - FPadTop - FPadBottom;
  if AvailW < 0 then AvailW := 0;
  if AvailH < 0 then AvailH := 0;
  X := FPadLeft;
  Y := FPadTop;
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C = nil) or (not C.Visible) then Continue;
    ChildW := C.Width;
    ChildH := C.Height;
    if FOrientation = soVertical then
    begin
      if FStretchCrossAxis then ChildW := AvailW;
      C.SetBounds(X, Y, ChildW, ChildH);
      if C is TWinControl then TWinControl(C).Realign();
      Y := Y + ChildH + FSpacing;
    end
    else
    begin
      if FStretchCrossAxis then ChildH := AvailH;
      C.SetBounds(X, Y, ChildW, ChildH);
      if C is TWinControl then TWinControl(C).Realign();
      X := X + ChildW + FSpacing;
    end;
  end;
end;

{ TFlowPanel }

constructor TFlowPanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 160;
  FGapX := 8;
  FGapY := 8;
  FPadding := 8;
  FWrap := True;
end;

procedure TFlowPanel.SetGapX(AValue: Int32);
begin
  if FGapX <> AValue then begin FGapX := AValue; Realign(); end;
end;

procedure TFlowPanel.SetGapY(AValue: Int32);
begin
  if FGapY <> AValue then begin FGapY := AValue; Realign(); end;
end;

procedure TFlowPanel.SetPadding(AValue: Int32);
begin
  if FPadding <> AValue then begin FPadding := AValue; Realign(); end;
end;

procedure TFlowPanel.SetWrap(AValue: Boolean);
begin
  if FWrap <> AValue then begin FWrap := AValue; Realign(); end;
end;

procedure TFlowPanel.Realign;
var
  I, N, X, Y, RowH, MaxX, CW, CH: Int32;
  C: TControl;
begin
  if Handle = nil then Exit;
  N := ControlCount();
  if N <= 0 then Exit;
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
    if FWrap and (X > FPadding) and (X + CW > MaxX) then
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

{ TGridPanel }

constructor TGridPanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 160;
  FColumns := 2;
  FRows := 0;
  FGapX := 8;
  FGapY := 8;
  FPadding := 8;
end;

procedure TGridPanel.SetColumns(AValue: Int32);
begin
  if AValue < 1 then AValue := 1;
  if FColumns <> AValue then begin FColumns := AValue; Realign(); end;
end;

procedure TGridPanel.SetRows(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  if FRows <> AValue then begin FRows := AValue; Realign(); end;
end;

procedure TGridPanel.SetGapX(AValue: Int32);
begin
  if FGapX <> AValue then begin FGapX := AValue; Realign(); end;
end;

procedure TGridPanel.SetGapY(AValue: Int32);
begin
  if FGapY <> AValue then begin FGapY := AValue; Realign(); end;
end;

procedure TGridPanel.SetPadding(AValue: Int32);
begin
  if FPadding <> AValue then begin FPadding := AValue; Realign(); end;
end;

procedure TGridPanel.Realign;
var
  I, N, VisCount, EffCols, EffRows, CellW, CellH, AvailW, AvailH: Int32;
  Idx, RowIdx, ColIdx, X, Y: Int32;
  C: TControl;
begin
  if Handle = nil then Exit;
  N := ControlCount();
  if N <= 0 then Exit;
  VisCount := 0;
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C <> nil) and C.Visible then Inc(VisCount);
  end;
  if VisCount <= 0 then Exit;
  EffCols := FColumns;
  if EffCols < 1 then EffCols := 1;
  EffRows := FRows;
  if EffRows <= 0 then
    EffRows := (VisCount + EffCols - 1) div EffCols;
  if EffRows < 1 then EffRows := 1;
  AvailW := ClientWidth - FPadding * 2 - FGapX * (EffCols - 1);
  AvailH := ClientHeight - FPadding * 2 - FGapY * (EffRows - 1);
  if AvailW < EffCols then AvailW := EffCols;
  if AvailH < EffRows then AvailH := EffRows;
  CellW := AvailW div EffCols;
  CellH := AvailH div EffRows;
  Idx := 0;
  for I := 0 to N - 1 do
  begin
    C := GetControl(I);
    if (C = nil) or (not C.Visible) then Continue;
    RowIdx := Idx div EffCols;
    ColIdx := Idx mod EffCols;
    X := FPadding + ColIdx * (CellW + FGapX);
    Y := FPadding + RowIdx * (CellH + FGapY);
    C.SetBounds(X, Y, CellW, CellH);
    if C is TWinControl then TWinControl(C).Realign();
    Inc(Idx);
  end;
end;

{ TCardPanel }

constructor TCardPanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 240;
  FActiveCardIndex := -1;
  SetLength(FCards, 0);
end;

procedure TCardPanel.SyncCardVisibility;
var
  I: Int;
begin
  for I := 0 to Length(FCards) - 1 do
    if FCards[I] <> nil then
  begin
    if Int32(I) = FActiveCardIndex then
    begin
      FCards[I].Align := alClient;
      FCards[I].Visible := True;
      FCards[I].Realign();
      FCards[I].Invalidate();
    end
    else
      FCards[I].Visible := False;
  end;
  Realign();
end;

procedure TCardPanel.SetActiveCardIndex(AValue: Int32);
var
  N: Int32;
  Ev: TNotifyEvent;
begin
  N := Int32(Length(FCards));
  if N <= 0 then
  begin
    FActiveCardIndex := -1;
    Exit;
  end;
  if AValue < 0 then AValue := 0;
  if AValue >= N then AValue := N - 1;
  if FActiveCardIndex <> AValue then
  begin
    FActiveCardIndex := AValue;
    SyncCardVisibility();
    Ev := FOnCardChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

function TCardPanel.AddCard(const AName: string = ''): TPanel;
var
  N: Int;
  Card: TPanel;
begin
  N := Length(FCards);
  Card := TPanel.Create(Self);
  Card.Parent := Self;
  Card.Align := alClient;
  if AName <> '' then
    Card.Caption := AName;
  SetLength(FCards, N + 1);
  FCards[N] := Card;
  if FActiveCardIndex < 0 then
    FActiveCardIndex := 0;
  SyncCardVisibility();
  Result := Card;
end;

function TCardPanel.CardCount(): Int32;
begin
  Result := Int32(Length(FCards));
end;

function TCardPanel.GetCard(AIndex: Int32): TPanel;
begin
  if (AIndex < 0) or (AIndex >= Int32(Length(FCards))) then Exit(nil);
  Result := FCards[AIndex];
end;

procedure TCardPanel.NextCard;
begin
  if Length(FCards) > 0 then
    ActiveCardIndex := (FActiveCardIndex + 1) mod Int32(Length(FCards));
end;

procedure TCardPanel.PrevCard;
var
  N: Int32;
begin
  N := Int32(Length(FCards));
  if N > 0 then
    ActiveCardIndex := (FActiveCardIndex - 1 + N) mod N;
end;

{ TCollapsibleHeader }

constructor TCollapsibleHeader.CreateWithOwner(AOwner: TComponent; APanel: TCollapsiblePanel);
begin
  inherited Create(AOwner);
  FOwnerPanel := APanel;
  CustomPaint := True;
  DoubleBuffered := True;
  Cursor := crHandPoint;
end;

procedure TCollapsibleHeader.DoPaint;
var
  C: TCanvas;
  W, H: Int32;
  Bg, Fg: TColor;
  Sym, Txt: string;
begin
  C := Canvas;
  W := ClientWidth;
  H := ClientHeight;
  if (W <= 0) or (H <= 0) then Exit;
  if FOwnerPanel <> nil then
  begin
    Bg := FOwnerPanel.HeaderColor;
    Fg := FOwnerPanel.HeaderTextColor;
    if FOwnerPanel.Expanded then Sym := 'v  ' else Sym := '>  ';
    Txt := Sym + FOwnerPanel.Caption;
  end
  else
  begin
    Bg := RGB(236, 240, 246);
    Fg := RGB(30, 41, 59);
    Txt := Caption;
  end;
  C.Brush.Color := Bg;
  C.Pen.Color := RGB(203, 213, 225);
  C.FillRect(0, 0, W, H);
  C.MoveTo(0, H - 1);
  C.LineTo(W, H - 1);
  C.Font.Name := Font.Name;
  C.Font.Size := Font.Size;
  C.Font.Bold := True;
  C.Font.Color := Fg;
  C.TextOut(10, (H - 16) div 2, Txt);
end;

procedure TCollapsibleHeader.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and (FOwnerPanel <> nil) and (AX >= 0) and (AX < ClientWidth) and
    (AY >= 0) and (AY < ClientHeight) then
    FOwnerPanel.Toggle();
end;

{ TCollapsiblePanel }

constructor TCollapsiblePanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  FHeaderHeight := 28;
  FExpandedHeight := 160;
  FExpanded := True;
  FHeaderColor := RGB(238, 242, 247);
  FHeaderTextColor := RGB(30, 41, 59);
  Height := FExpandedHeight;

  FHeader := TCollapsibleHeader.CreateWithOwner(Self, Self);
  FHeader.Parent := Self;
  FHeader.Align := alTop;
  FHeader.Height := FHeaderHeight;

  FBody := TPanel.Create(Self);
  FBody.Parent := Self;
  FBody.Align := alClient;
end;

destructor TCollapsiblePanel.Destroy;
begin
  FOnToggle := nil;
  if FHeader <> nil then FHeader.FOwnerPanel := nil;
  inherited Destroy();
end;

procedure TCollapsiblePanel.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  if FHeader <> nil then FHeader.Invalidate();
end;

procedure TCollapsiblePanel.SetExpanded(AValue: Boolean);
var
  Ev: TNotifyEvent;
begin
  if FExpanded = AValue then Exit;
  FExpanded := AValue;
  if FBody <> nil then FBody.Visible := FExpanded;
  if FExpanded then
    Height := FExpandedHeight
  else
    Height := FHeaderHeight;
  if FHeader <> nil then FHeader.Invalidate();
  if Self.Parent <> nil then Self.Parent.Realign() else Realign();
  Ev := FOnToggle;
  if Assigned(Ev) then Ev(Self);
end;

procedure TCollapsiblePanel.SetHeaderHeight(AValue: Int32);
begin
  if AValue < 20 then AValue := 20;
  FHeaderHeight := AValue;
  if FHeader <> nil then FHeader.Height := FHeaderHeight;
  if not FExpanded then Height := FHeaderHeight;
  Realign();
end;

procedure TCollapsiblePanel.SetExpandedHeight(AValue: Int32);
begin
  if AValue < FHeaderHeight + 16 then AValue := FHeaderHeight + 16;
  FExpandedHeight := AValue;
  if FExpanded then Height := FExpandedHeight;
  if Self.Parent <> nil then Self.Parent.Realign() else Realign();
end;

procedure TCollapsiblePanel.SetHeaderColor(AValue: TColor);
begin
  FHeaderColor := AValue;
  if FHeader <> nil then FHeader.Invalidate();
end;

procedure TCollapsiblePanel.SetHeaderTextColor(AValue: TColor);
begin
  FHeaderTextColor := AValue;
  if FHeader <> nil then FHeader.Invalidate();
end;

procedure TCollapsiblePanel.Toggle;
begin
  Expanded := not FExpanded;
end;

{ TColorBox }

constructor TColorBox.Create(AOwner: TComponent);
var
  I: Int32;
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 24;
  FSelectedColor := clBlack;
  FAllowCustomColor := False;
  FCustomIndex := -1;
  FLastValidIndex := 0;
  for I := 0 to 15 do FCustomColors[I] := $00FFFFFF;
  AccessibleRole := arComboBox;
  InitStandardColors();
end;

destructor TColorBox.Destroy;
begin
  SetLength(FColors, 0);
  SetLength(FColorNames, 0);
  inherited Destroy();
end;

procedure TColorBox.InitStandardColors;
begin
  AddColor('Black', clBlack);
  AddColor('Maroon', clMaroon);
  AddColor('Green', clGreen);
  AddColor('Olive', clOlive);
  AddColor('Navy', clNavy);
  AddColor('Purple', clPurple);
  AddColor('Teal', clTeal);
  AddColor('Gray', clGray);
  AddColor('Silver', clSilver);
  AddColor('Red', clRed);
  AddColor('Lime', clLime);
  AddColor('Yellow', clYellow);
  AddColor('Blue', clBlue);
  AddColor('Fuchsia', clFuchsia);
  AddColor('Aqua', clAqua);
  AddColor('White', clWhite);
  ItemIndex := 0;
end;

procedure TColorBox.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'COMBOBOX';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_VSCROLL or
    CBS_DROPDOWNLIST or CBS_OWNERDRAWFIXED or CBS_HASSTRINGS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TColorBox.AfterCreateHandle;
var
  I, SelIdx: Int;
begin
  inherited AfterCreateHandle();
  Self.Items.Clear();
  SelIdx := 0;
  for I := 0 to Length(FColorNames) - 1 do
  begin
    Self.Items.Add(FColorNames[I]);
    if FColors[I] = FSelectedColor then SelIdx := I;
  end;
  SendMessageW(Handle, $0153 {CB_SETITEMHEIGHT} , UInt64(-1), ScaleValue(18));
  SendMessageW(Handle, $0153 {CB_SETITEMHEIGHT} , 0, ScaleValue(20));
  if Length(FColors) > 0 then
    ItemIndex := SelIdx;
end;

procedure TColorBox.ChangeScale(ANewDpi: UInt32);
begin
  inherited ChangeScale(ANewDpi);
  if Handle <> nil then
  begin
    SendMessageW(Handle, $0153 {CB_SETITEMHEIGHT} , UInt64(-1), ScaleValue(18));
    SendMessageW(Handle, $0153 {CB_SETITEMHEIGHT} , 0, ScaleValue(20));
  end;
end;

function TColorBox.AddColor(const AName: string; AColor: TColor): Int32;
var
  N: Int;
begin
  N := Length(FColors);
  SetLength(FColors, N + 1);
  SetLength(FColorNames, N + 1);
  FColors[N] := AColor;
  FColorNames[N] := AName;
  if Handle <> nil then
    Self.Items.Add(AName);
  Result := Int32(N);
end;

function TColorBox.GetColorCount(): Int32;
begin
  Result := Int32(Length(FColors));
end;

function TColorBox.GetColorAt(AIndex: Int32): TColor;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FColors)) then Exit(clBlack);
  Result := FColors[AIndex];
end;

function TColorBox.GetSelected(): TColor;
var
  Idx: Int32;
begin
  Idx := ItemIndex;
  if (Idx >= 0) and (Int(Idx) < Length(FColors)) then
    Exit(FColors[Idx]);
  Result := FSelectedColor;
end;

procedure TColorBox.EnsureCustomEntry;
begin
  if (not FAllowCustomColor) or (FCustomIndex >= 0) then Exit;
  FCustomIndex := AddColor('Custom...', FSelectedColor);
end;

procedure TColorBox.SetAllowCustomColor(AValue: Boolean);
begin
  if FAllowCustomColor <> AValue then
  begin
    FAllowCustomColor := AValue;
    if FAllowCustomColor then EnsureCustomEntry();
  end;
end;

function TColorBox.SelectCustomColor(): Boolean;
var
  CC: TChooseColorW;
  OwnerH: Pointer;
  Ev: TNotifyEvent;
begin
  OwnerH := nil;
  if Parent <> nil then OwnerH := Parent.HandleNeeded();
  if OwnerH = nil then OwnerH := GetMainFormHwnd();
  CC.LStructSize := SizeOf(TChooseColorW);
  CC.Pad0 := 0;
  CC.HwndOwner := OwnerH;
  CC.HInstance := nil;
  CC.RgbResult := UInt32(FSelectedColor);
  CC.Pad1 := 0;
  CC.LpCustColors := @FCustomColors[0];
  CC.Flags := CC_RGBINIT or CC_FULLOPEN;
  CC.Pad2 := 0;
  CC.LCustData := 0;
  CC.LpfnHook := nil;
  CC.LpTemplateName := nil;
  if ChooseColorW(@CC) <> 0 then
  begin
    SetSelected(TColor(CC.RgbResult));
    FLastValidIndex := ItemIndex;
    Ev := OnChange;
    if Assigned(Ev) then Ev(Self);
    Exit(True);
  end;
  Result := False;
end;

procedure TColorBox.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Idx: Int32;
begin
  if ANotifyCode = CBN_SELCHANGE then
  begin
    Idx := ItemIndex;
    if FAllowCustomColor and (FCustomIndex >= 0) and (Idx = FCustomIndex) then
    begin
      if not SelectCustomColor() then
        ItemIndex := FLastValidIndex;
      Exit;
    end;
    if (Idx >= 0) and (Int(Idx) < Length(FColors)) then
    begin
      FLastValidIndex := Idx;
      FSelectedColor := FColors[Idx];
    end;
  end;
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
end;

procedure TColorBox.SetSelected(AValue: TColor);
var
  I, Idx, InsertAt: Int;
begin
  FSelectedColor := AValue;
  for I := 0 to Length(FColors) - 1 do
  begin
    if Int32(I) = FCustomIndex then Continue;
    if FColors[I] = AValue then
    begin
      ItemIndex := Int32(I);
      FLastValidIndex := Int32(I);
      Exit;
    end;
  end;
  if FCustomIndex >= 0 then
  begin
    InsertAt := FCustomIndex;
    FColors[InsertAt] := AValue;
    ItemIndex := Int32(InsertAt);
    FLastValidIndex := Int32(InsertAt);
    Invalidate();
    Exit;
  end;
  Idx := AddColor('Custom', AValue);
  ItemIndex := Int32(Idx);
  FLastValidIndex := Int32(Idx);
end;

function TColorBox.HandleDrawItem(ADis: PDrawItemStruct): Boolean;
var
  Hdc, BgBr, SwBr, OldBr, OldPen, BorderPen, FontH, OldFont: Pointer;
  RC, TxtRc: TRect;
  Idx: Int;
  IsSel: Boolean;
  SwSize, Pad: Int32;
  WTxt: TWideBuf;
begin
  if ADis = nil then Exit(False);
  Hdc := ADis^.HDC;
  RC := ADis^.RcItem;
  IsSel := (ADis^.ItemState and ODS_SELECTED) <> 0;
  if IsSel then
    BgBr := CreateSolidBrush(RGB(0, 120, 215))
  else
    BgBr := CreateSolidBrush(clWindow);
  gui.win32.FillRect(Hdc, @RC, BgBr);
  DeleteObject(BgBr);

  Idx := Int(Int32(ADis^.ItemID));
  if (Idx >= 0) and (Idx < Length(FColors)) then
  begin
    Pad := ScaleValue(3);
    SwSize := (RC.Bottom - RC.Top) - Pad * 2;
    if SwSize < 8 then SwSize := 8;

    SwBr := CreateSolidBrush(FColors[Idx]);
    BorderPen := CreatePen(0, 1, RGB(64, 72, 84));
    OldBr := SelectObject(Hdc, SwBr);
    OldPen := SelectObject(Hdc, BorderPen);
    gui.win32.Rectangle(Hdc, RC.Left + Pad, RC.Top + Pad,
      RC.Left + Pad + SwSize + 4, RC.Top + Pad + SwSize);
    SelectObject(Hdc, OldPen);
    SelectObject(Hdc, OldBr);
    DeleteObject(BorderPen);
    DeleteObject(SwBr);

    FontH := Self.Font.CreateHandleForDpi(EffectiveDpi());
    if FontH <> nil then OldFont := SelectObject(Hdc, FontH)
    else OldFont := nil;
    SetBkMode(Hdc, 1 {TRANSPARENT} );
    if IsSel then SetTextColor(Hdc, clWhite)
    else SetTextColor(Hdc, clBlack);

    TxtRc.Left := RC.Left + Pad * 2 + SwSize + 6;
    TxtRc.Top := RC.Top;
    TxtRc.Right := RC.Right - Pad;
    TxtRc.Bottom := RC.Bottom;
    WTxt := Utf8ToWide(FColorNames[Idx]);
    DrawTextW(Hdc, WidePtr(WTxt), -1, @TxtRc, DT_LEFT or DT_VCENTER or DT_SINGLELINE);
    if OldFont <> nil then SelectObject(Hdc, OldFont);
  end;
  Result := True;
end;

end.
