{
  GUI ComCtrls - Object Pascal Common Controls 6.0 Components:
  TPageControl, TTabSheet, TListView, TTreeView, TProgressBar, TTrackBar,
  TStatusBar, TToolBar, TToolButton, TUpDown, TSpinEdit, TDateTimePicker,
  TMonthCalendar, TRichEdit, THotKey, TLinkLabel
}
unit gui.comctrls;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.buttons,
  gui.actnlist;

type
  TToolButtonStyle = (tbsButton, tbsCheck, tbsSeparator);
  TDateTimeKind = (dtkDate, dtkTime);
  TLvColumnClickEvent = procedure(Sender: TObject; AColIndex: Int32) of object;
  TLvDataEvent = procedure(Sender: TObject; ARow, ACol: Int32;
    var AText: string; var AImageIdx: Int32) of object;
  TLvCustomDrawEvent = procedure(Sender: TObject; ARow, ACol: Int32;
    var ATextColor, ABackColor: TColor; var AChanged: Boolean) of object;

  TPageControl = class;
  TImageList = class;

  TTabSheet = class(TWinControl)
  private
    [Weak] FPageControl: TPageControl;
    FTabIndex: Int32;
    procedure SetPageControl(AValue: TPageControl);
  protected
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    property PageControl: TPageControl read FPageControl write SetPageControl;
    property TabIndex: Int32 read FTabIndex;
  end;

  TPageControl = class(TWinControl)
  private
    FPages: array of TTabSheet;
    FActivePageIndex: Int32;
    FOnChange: TNotifyEvent;
    procedure SyncPageBounds;
    procedure ActivatePage(ASel: Int32);
    function GetActivePage(): TTabSheet;
    procedure SetActivePage(AValue: TTabSheet);
    procedure SetActivePageIndex(AValue: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddPage(const ACaption: string): TTabSheet;
    procedure InsertPage(ASheet: TTabSheet);
    procedure RemovePage(AIndex: Int32);
    function PageCount(): Int32;
    function GetPage(AIndex: Int32): TTabSheet;
    procedure Realign; override;
    property ActivePage: TTabSheet read GetActivePage write SetActivePage;
    property ActivePageIndex: Int32 read FActivePageIndex write SetActivePageIndex;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TListView = class(TWinControl)
  private
    FGridLines: Boolean;
    FRowSelect: Boolean;
    FCheckboxes: Boolean;
    FOwnerData: Boolean;
    FVirtualCount: Int32;
    [Weak] FSmallImages: TImageList;
    FOnSelectItem: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnColumnClick: TLvColumnClickEvent;
    FOnData: TLvDataEvent;
    FOnCustomDraw: TLvCustomDrawEvent;
    function GetItemCount(): Int32;
    procedure SetVirtualCountProp(AValue: Int32);
    procedure SetOwnerData(AValue: Boolean);
    function GetSelectedIndex(): Int32;
    procedure SetSelectedIndex(ARow: Int32);
    procedure SetSmallImages(AValue: TImageList);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
    function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure BeginUpdate;
    procedure EndUpdate;
    procedure AddColumn(AColIdx: Int32; const ACaption: string; AWidth: Int32);
    procedure SetColumnCaption(AColIdx: Int32; const ACaption: string);
    function AddRow(const AFirstColText: string): Int32;
    function AddRowImage(const AFirstColText: string; AImageIdx: Int32): Int32;
    procedure SetSubItem(ARow, ACol: Int32; const AText: string);
    function GetSubItem(ARow, ACol: Int32): string;
    procedure DeleteRow(ARow: Int32);
    procedure EnsureVisible(ARow: Int32);
    function GetTopIndex(): Int32;
    function GetItemChecked(AIndex: Int32): Boolean;
    procedure SetItemChecked(AIndex: Int32; AValue: Boolean);
    procedure SetVirtualCount(ACount: Int32; ANoInvalidate: Boolean = True);
    procedure SetSortColumn(ACol: Int32; AAscending: Boolean);
    procedure SortByColumn(ACol: Int32; AAscending: Boolean; ANumeric: Boolean = False);
    procedure Clear;
    property ItemCount: Int32 read GetItemCount;
    property OwnerData: Boolean read FOwnerData write SetOwnerData;
    property VirtualCount: Int32 read FVirtualCount write SetVirtualCountProp;
    property SelectedIndex: Int32 read GetSelectedIndex write SetSelectedIndex;
    property GridLines: Boolean read FGridLines write FGridLines;
    property RowSelect: Boolean read FRowSelect write FRowSelect;
    property Checkboxes: Boolean read FCheckboxes write FCheckboxes;
    property SmallImages: TImageList read FSmallImages write SetSmallImages;
    property OnSelectItem: TNotifyEvent read FOnSelectItem write FOnSelectItem;
    property OnDblClick: TNotifyEvent read FOnDblClick write FOnDblClick;
    property OnColumnClick: TLvColumnClickEvent read FOnColumnClick write FOnColumnClick;
    property OnData: TLvDataEvent read FOnData write FOnData;
    property OnCustomDraw: TLvCustomDrawEvent read FOnCustomDraw write FOnCustomDraw;
  end;

  TTreeView = class(TWinControl)
  private
    [Weak] FImages: TImageList;
    FOnChange: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    function GetSelected(): Pointer;
    procedure SetSelected(ANode: Pointer);
    procedure SetImages(AValue: TImageList);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    function AddChild(AParentNode: Pointer; const AText: string): Pointer;
    function AddChildImage(AParentNode: Pointer; const AText: string; AImageIdx: Int32): Pointer;
    procedure Expand(ANode: Pointer);
    procedure Clear;
    function GetNodeText(ANode: Pointer): string;
    property Selected: Pointer read GetSelected write SetSelected;
    property Images: TImageList read FImages write SetImages;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnDblClick: TNotifyEvent read FOnDblClick write FOnDblClick;
  end;

  TProgressBar = class(TWinControl)
  private
    FMin: Int32;
    FMax: Int32;
    FPosition: Int32;
    FMarquee: Boolean;
    FMarqueeSpeed: Int32;
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    procedure SetPosition(AValue: Int32);
    procedure SetMarquee(AValue: Boolean);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    property Min: Int32 read FMin write SetMin;
    property Max: Int32 read FMax write SetMax;
    property Position: Int32 read FPosition write SetPosition;
    property Marquee: Boolean read FMarquee write SetMarquee;
    property MarqueeSpeed: Int32 read FMarqueeSpeed write FMarqueeSpeed;
  end;

  TTrackBar = class(TWinControl)
  private
    FMin: Int32;
    FMax: Int32;
    FPosition: Int32;
    FOnChange: TNotifyEvent;
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    function GetPosition(): Int32;
    procedure SetPosition(AValue: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleHScroll; override;
  public
    constructor Create(AOwner: TComponent); override;
    property Min: Int32 read FMin write SetMin;
    property Max: Int32 read FMax write SetMax;
    property Position: Int32 read GetPosition write SetPosition;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TStatusBar = class(TWinControl)
  private
    FSimpleText: string;
    FPanelWidths: array of Int32;
    FPanelTexts: array of string;
    procedure SetSimpleText(const AValue: string);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Realign; override;
    procedure SetPanels(const ALogicalWidths: array of Int32);
    procedure SetPanelText(APanelIdx: Int32; const AText: string);
    property SimpleText: string read FSimpleText write SetSimpleText;
  end;

  TToolButton = class(TSpeedButton)
  private
    FStyle: TToolButtonStyle;
    [Weak] FAction: TAction;
    procedure SetStyle(AValue: TToolButtonStyle);
    procedure SetAction(AValue: TAction);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
    property Style: TToolButtonStyle read FStyle write SetStyle;
    property Action: TAction read FAction write SetAction;
  end;

  TToolBar = class(TWinControl)
  private
    FButtonWidth: Int32;
    FButtonHeight: Int32;
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Realign; override;
    function AddButton(const ACaption: string; AOnClick: TNotifyEvent = nil;
      AAction: TAction = nil): TToolButton;
    function AddSeparator(): TToolButton;
    property ButtonWidth: Int32 read FButtonWidth write FButtonWidth;
    property ButtonHeight: Int32 read FButtonHeight write FButtonHeight;
  end;

  TUpDown = class(TWinControl)
  private
    FMin: Int32;
    FMax: Int32;
    FPosition: Int32;
    [Weak] FAssociate: TWinControl;
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    function GetPosition(): Int32;
    procedure SetPosition(AValue: Int32);
    procedure SetAssociate(AValue: TWinControl);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    property Min: Int32 read FMin write SetMin;
    property Max: Int32 read FMax write SetMax;
    property Position: Int32 read GetPosition write SetPosition;
    property Associate: TWinControl read FAssociate write SetAssociate;
  end;

  TSpinEdit = class(TWinControl)
  private
    FEdit: TEdit;
    FUpDown: TUpDown;
    FMin: Int32;
    FMax: Int32;
    FValue: Int32;
    FOnChange: TNotifyEvent;
    procedure LayoutInner;
    procedure HandleEditChange(Sender: TObject);
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    function GetValue(): Int32;
    procedure SetValue(AValue: Int32);
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Int32); override;
    procedure Realign; override;
    property MinValue: Int32 read FMin write SetMin;
    property MaxValue: Int32 read FMax write SetMax;
    property Value: Int32 read GetValue write SetValue;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TDateTimePicker = class(TWinControl)
  private
    FKind: TDateTimeKind;
    FYear: UInt16;
    FMonth: UInt16;
    FDay: UInt16;
    FHour: UInt16;
    FMinute: UInt16;
    FSecond: UInt16;
    FOnChange: TNotifyEvent;
    procedure SyncToHandle;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetDate(AYear, AMouth, ADay: UInt16);
    procedure GetDate(var AYear, AMonth, ADay: UInt16);
    function GetDateText(): string;
    property Kind: TDateTimeKind read FKind write FKind;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TMonthCalendar = class(TWinControl)
  private
    FYear: UInt16;
    FMonth: UInt16;
    FDay: UInt16;
    FOnChange: TNotifyEvent;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetDate(AYear, AMonth, ADay: UInt16);
    procedure GetDate(var AYear, AMonth, ADay: UInt16);
    function GetDateText(): string;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TRichEdit = class(TWinControl)
  private
    FReadOnly: Boolean;
    FOnChange: TNotifyEvent;
    procedure SetReadOnly(AValue: Boolean);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Clear;
    procedure Append(const ALine: string);
    procedure SetSelection(AStart, AEnd: Int32);
    procedure SelectAll;
    procedure SetSelFormat(ABold, AItalic: Boolean; AColor: TColor;
      const AFace: string = ''; APointSize: Int32 = 0);
    property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  THotKey = class(TWinControl)
  private
    FPendingKey: UInt16;
    function GetHotKey(): UInt16;
    procedure SetHotKey(AValue: UInt16);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    property HotKey: UInt16 read GetHotKey write SetHotKey;
  end;

  TLinkLabel = class(TWinControl)
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TImageList = class(TComponent)
  private
    FHandle: Pointer;
    FWidth: Int32;
    FHeight: Int32;
    procedure EnsureHandle;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddIcon(AHIcon: Pointer): Int32;
    procedure Clear;
    function Count(): Int32;
    function Draw(ACanvas: TCanvas; AX, AY, AIndex: Int32): Boolean;
    property Handle: Pointer read FHandle;
    property Width: Int32 read FWidth write FWidth;
    property Height: Int32 read FHeight write FHeight;
  end;

  TTabControl = class;

  TTabControlItems = class(TStringItems)
  private
    [Weak] FOwnerCtrl: TTabControl;
  public
    constructor Create(ACtrl: TTabControl);
    function Add(const S: string): Int32; override;
    procedure Clear; override;
  end;

  TTabControl = class(TWinControl)
  private
    FTabs: TTabControlItems;
    FTabIndex: Int32;
    FOnChange: TNotifyEvent;
    function GetTabIndex(): Int32;
    procedure SetTabIndex(AValue: Int32);
    procedure InsertWinTab(const ACaption: string);
    procedure SyncTabs;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddTab(const ACaption: string): Int32;
    property Tabs: TTabControlItems read FTabs;
    property TabIndex: Int32 read GetTabIndex write SetTabIndex;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  THeaderControl = class(TWinControl)
  private
    FCaptions: array of string;
    FWidths: array of Int32;
    FOnSectionClick: TNotifyEvent;
    procedure InsertWinSection(const ACaption: string; AWidth: Int32; AIndex: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    function AddSection(const AText: string; AWidth: Int32 = 120): Int32;
    function SectionCount(): Int32;
    function GetSectionText(AIndex: Int32): string;
    property OnSectionClick: TNotifyEvent read FOnSectionClick write FOnSectionClick;
  end;

  TToolTip = class(TComponent)
  private
    FHandle: Pointer;
    FBalloon: Boolean;
    FTitle: string;
    FTitleIcon: Int32;
    FMaxWidth: Int32;
    FDelayMs: Int32;
    procedure EnsureTooltipHandle;
    procedure RecreateTooltipHandle;
    procedure ApplySettings;
    procedure SetBalloon(AValue: Boolean);
    procedure SetMaxWidth(AValue: Int32);
    procedure SetDelayMs(AValue: Int32);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Attach(AControl: TWinControl; const AText: string);
    procedure Detach(AControl: TWinControl);
    procedure UpdateText(AControl: TWinControl; const AText: string);
    procedure SetTitle(const ATitle: string; AIcon: Int32 = 1);
    property Handle: Pointer read FHandle;
    property Balloon: Boolean read FBalloon write SetBalloon;
    property Title: string read FTitle;
    property MaxWidth: Int32 read FMaxWidth write SetMaxWidth;
    property DelayMs: Int32 read FDelayMs write SetDelayMs;
  end;

  TIPAddressEdit = class(TWinControl)
  private
    FAddress: UInt32;
    FOnChange: TNotifyEvent;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure SetAddressBytes(B1, B2, B3, B4: UInt8);
    function GetAddressBytes(out B1, B2, B3, B4: UInt8): Boolean;
    function GetAddressStr(): string;
    procedure Clear;
    function IsBlank(): Boolean;
    property Address: UInt32 read FAddress;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TComboBoxEx = class(TWinControl)
  private
    FImages: TImageList;
    FItemIndex: Int32;
    FPendingText: array of string;
    FPendingImg: array of Int32;
    FOnChange: TNotifyEvent;
    function GetItemIndex(): Int32;
    procedure SetItemIndex(AValue: Int32);
    procedure SetImages(AValue: TImageList);
    procedure InsertNativeItem(const AText: string; AImgIdx: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    function AddItem(const AText: string; AImageIndex: Int32 = -1): Int32;
    procedure Clear;
    function ItemCount(): Int32;
    property Images: TImageList read FImages write SetImages;
    property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TReBar = class(TWinControl)
  private
    FBandTitles: array of string;
    FBandCtrls: array of TWinControl;
    FBandWidths: array of Int32;
    procedure InsertNativeBand(const ATitle: string; ACtrl: TWinControl; AWidth: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    function AddBand(ACtrl: TWinControl; const ATitle: string = ''; AWidth: Int32 = 160): Int32;
    function BandCount(): Int32;
  end;

  TPager = class(TWinControl)
  private
    FChildCtrl: TWinControl;
    FHorizontal: Boolean;
    procedure SetChildCtrl(AValue: TWinControl);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure RecalcSize;
    property ChildControl: TWinControl read FChildCtrl write SetChildCtrl;
    property Horizontal: Boolean read FHorizontal write FHorizontal;
  end;

implementation

{ TTabSheet }

constructor TTabSheet.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTabIndex := -1;
end;

procedure TTabSheet.SetCaption(const AValue: string);
var
  TI: TTCItemW;
  W: TWideBuf;
begin
  inherited SetCaption(AValue);
  if (FPageControl <> nil) and (FTabIndex >= 0) and (FPageControl.HandleNeeded() <> nil) then
  begin
    W := Utf8ToWide(AValue);
    TI.Mask := TCIF_TEXT;
    TI.DwState := 0;
    TI.DwStateMask := 0;
    TI.Pad0 := 0;
    TI.PszText := WidePtr(W);
    TI.CchTextMax := Length(W);
    TI.IImage := -1;
    TI.LParam := 0;
    SendMessageW(FPageControl.HandleNeeded(), TCM_SETITEMW, UInt64(FTabIndex), Int64(@TI));
  end;
end;

procedure TTabSheet.SetPageControl(AValue: TPageControl);
begin
  if FPageControl = AValue then Exit;
  FPageControl := AValue;
  if AValue <> nil then
    AValue.InsertPage(Self);
end;

{ TPageControl }

constructor TPageControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 240;
  FActivePageIndex := 0;
end;

destructor TPageControl.Destroy;
begin
  SetLength(FPages, 0);
  inherited Destroy();
end;

procedure TPageControl.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysTabControl32';
  AExStyle := WS_EX_CONTROLPARENT;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_CLIPSIBLINGS or WS_CLIPCHILDREN or TCS_TABS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TPageControl.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SyncPageBounds();
end;

function TPageControl.AddPage(const ACaption: string): TTabSheet;
begin
  Result := TTabSheet.Create(Self);
  Result.Caption := ACaption;
  Result.PageControl := Self;
end;

procedure TPageControl.InsertPage(ASheet: TTabSheet);
var
  N: Int;
  TI: TTCItemW;
  W: TWideBuf;
  Idx: Int32;
begin
  if ASheet = nil then Exit;
  N := Length(FPages);
  SetLength(FPages, N + 1);
  FPages[N] := ASheet;
  ASheet.FTabIndex := Int32(N);
  ASheet.Parent := Self;

  W := Utf8ToWide(ASheet.Caption);
  TI.Mask := TCIF_TEXT;
  TI.DwState := 0;
  TI.DwStateMask := 0;
  TI.Pad0 := 0;
  TI.PszText := WidePtr(W);
  TI.CchTextMax := Length(W);
  TI.IImage := -1;
  TI.LParam := 0;
  Idx := Int32(SendMessageW(HandleNeeded(), TCM_INSERTITEMW, UInt64(N), Int64(@TI)));
  ASheet.FTabIndex := Idx;
  ASheet.Visible := (Idx = FActivePageIndex);
  SyncPageBounds();
end;

procedure TPageControl.RemovePage(AIndex: Int32);
var
  I, N, NextSel: Int32;
  Sheet: TTabSheet;
begin
  N := Int32(Length(FPages));
  if (AIndex < 0) or (AIndex >= N) then Exit;
  Sheet := FPages[AIndex];
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TCM_DELETEITEM, UInt64(AIndex), 0);
  for I := AIndex to N - 2 do
  begin
    FPages[I] := FPages[I + 1];
    FPages[I].FTabIndex := I;
  end;
  SetLength(FPages, N - 1);
  if Sheet <> nil then
  begin
    Sheet.FPageControl := nil;
    Sheet.Parent := nil;
    Sheet.Free();
  end;
  N := Int32(Length(FPages));
  if N = 0 then
    FActivePageIndex := -1
  else
  begin
    NextSel := AIndex;
    if NextSel >= N then NextSel := N - 1;
    SetActivePageIndex(NextSel);
  end;
end;

function TPageControl.PageCount(): Int32;
begin
  Result := Int32(Length(FPages));
end;

function TPageControl.GetPage(AIndex: Int32): TTabSheet;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FPages)) then Exit(nil);
  Result := FPages[AIndex];
end;

function TPageControl.GetActivePage(): TTabSheet;
begin
  Result := GetPage(FActivePageIndex);
end;

procedure TPageControl.SetActivePage(AValue: TTabSheet);
begin
  if AValue <> nil then
    SetActivePageIndex(AValue.FTabIndex);
end;

procedure TPageControl.ActivatePage(ASel: Int32);
var
  I, J: Int;
  Sheet: TTabSheet;
  Child: TControl;
begin
  if (ASel < 0) or (Int(ASel) >= Length(FPages)) then Exit;
  FActivePageIndex := ASel;
  for I := 0 to Length(FPages) - 1 do
    FPages[I].Visible := (Int32(I) = ASel);
  SyncPageBounds();
  Sheet := FPages[ASel];
  if Sheet.HandleNeeded() <> nil then
  begin
    Sheet.BringToFront();
    InvalidateRect(Sheet.HandleNeeded(), nil, 1);
    for J := 0 to Sheet.ControlCount() - 1 do
    begin
      Child := Sheet.GetControl(J);
      if Child is TWinControl then
        TWinControl(Child).Invalidate();
    end;
  end;
end;

procedure TPageControl.SetActivePageIndex(AValue: Int32);
begin
  if (AValue < 0) or (Int(AValue) >= Length(FPages)) then Exit;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TCM_SETCURSEL, UInt64(AValue), 0);
  ActivatePage(AValue);
end;

procedure TPageControl.SyncPageBounds;
var
  H: Pointer;
  RC: TRect;
  I, L, T, W, Hgt: Int32;
begin
  H := HandleNeeded();
  if H = nil then Exit;
  GetClientRect(H, @RC);
  SendMessageW(H, TCM_ADJUSTRECT, 0, Int64(@RC));
  L := UnscaleValue(RC.Left) + 2;
  T := UnscaleValue(RC.Top) + 2;
  W := UnscaleValue(RC.Right - RC.Left) - 4;
  Hgt := UnscaleValue(RC.Bottom - RC.Top) - 4;
  if W < 8 then W := 8;
  if Hgt < 8 then Hgt := 8;
  for I := 0 to Length(FPages) - 1 do
  begin
    FPages[I].SetBounds(L, T, W, Hgt);
    FPages[I].Realign();
  end;
end;

procedure TPageControl.Realign;
begin
  inherited Realign();
  SyncPageBounds();
end;

procedure TPageControl.HandleNotify(ANm: PNMHdr);
var
  Sel: Int32;
  Ev: TNotifyEvent;
begin
  if (ANm <> nil) and (ANm^.Code = TCN_SELCHANGE) then
  begin
    Sel := Int32(SendMessageW(HandleNeeded(), TCM_GETCURSEL, 0, 0));
    ActivatePage(Sel);
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TListView }

constructor TListView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 300;
  Height := 200;
  DoubleBuffered := True;
  FGridLines := True;
  FRowSelect := True;
  FCheckboxes := False;
  FOwnerData := False;
  FVirtualCount := 0;
  FSmallImages := nil;
end;

procedure TListView.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysListView32';
  AExStyle := WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or LVS_REPORT or LVS_SINGLESEL or LVS_SHOWSELALWAYS;
  if FOwnerData then AStyle := AStyle or LVS_OWNERDATA;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TListView.AfterCreateHandle;
var
  ExStyle: UInt32;
begin
  inherited AfterCreateHandle();
  ExStyle := 0;
  if DoubleBuffered then ExStyle := ExStyle or LVS_EX_DOUBLEBUFFER;
  if FGridLines then ExStyle := ExStyle or LVS_EX_GRIDLINES;
  if FRowSelect then ExStyle := ExStyle or LVS_EX_FULLROWSELECT;
  if FCheckboxes then ExStyle := ExStyle or LVS_EX_CHECKBOXES;
  SendMessageW(HandleNeeded(), LVM_SETEXTENDEDLISTVIEWSTYLE, 0, Int64(ExStyle));
  if FSmallImages <> nil then
  begin
    FSmallImages.EnsureHandle();
    SendMessageW(HandleNeeded(), LVM_SETIMAGELIST, LVSIL_SMALL, Int64(FSmallImages.Handle));
  end;
  if FOwnerData and (FVirtualCount > 0) then
    SendMessageW(HandleNeeded(), LVM_SETITEMCOUNT, UInt64(FVirtualCount),
      Int64(LVSICF_NOINVALIDATEALL or LVSICF_NOSCROLL));
end;

procedure TListView.SetSmallImages(AValue: TImageList);
begin
  FSmallImages := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue <> nil then
    begin
      AValue.EnsureHandle();
      SendMessageW(HandleNeeded(), LVM_SETIMAGELIST, LVSIL_SMALL, Int64(AValue.Handle));
    end
    else
      SendMessageW(HandleNeeded(), LVM_SETIMAGELIST, LVSIL_SMALL, 0);
  end;
end;

procedure TListView.BeginUpdate;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), WM_SETREDRAW, 0, 0);
end;

procedure TListView.EndUpdate;
begin
  if HandleNeeded() <> nil then
  begin
    SendMessageW(HandleNeeded(), WM_SETREDRAW, 1, 0);
    Invalidate();
  end;
end;

procedure TListView.AddColumn(AColIdx: Int32; const ACaption: string; AWidth: Int32);
var
  Lvc: TLVColumnW;
  W: TWideBuf;
begin
  W := Utf8ToWide(ACaption);
  Lvc.Mask := LVCF_FMT or LVCF_WIDTH or LVCF_TEXT or LVCF_SUBITEM;
  Lvc.Fmt := LVCFMT_LEFT;
  Lvc.Cx := ScaleValue(AWidth);
  Lvc.Pad0 := 0;
  Lvc.PszText := WidePtr(W);
  Lvc.CchTextMax := Length(W);
  Lvc.ISubItem := AColIdx;
  Lvc.IImage := 0;
  Lvc.IOrder := 0;
  Lvc.CxMin := 0;
  Lvc.CxDefault := 0;
  Lvc.CxIdeal := 0;
  Lvc.Pad1 := 0;
  SendMessageW(HandleNeeded(), LVM_INSERTCOLUMNW, UInt64(AColIdx), Int64(@Lvc));
end;

procedure TListView.SetColumnCaption(AColIdx: Int32; const ACaption: string);
var
  Lvc: TLVColumnW;
  W: TWideBuf;
begin
  if HandleNeeded() = nil then Exit;
  W := Utf8ToWide(ACaption);
  Lvc.Mask := LVCF_TEXT;
  Lvc.Fmt := 0;
  Lvc.Cx := 0;
  Lvc.Pad0 := 0;
  Lvc.PszText := WidePtr(W);
  Lvc.CchTextMax := Length(W);
  Lvc.ISubItem := AColIdx;
  Lvc.IImage := 0;
  Lvc.IOrder := 0;
  Lvc.CxMin := 0;
  Lvc.CxDefault := 0;
  Lvc.CxIdeal := 0;
  Lvc.Pad1 := 0;
  SendMessageW(HandleNeeded(), LVM_SETCOLUMNW, UInt64(AColIdx), Int64(@Lvc));
end;

procedure TListView.DeleteRow(ARow: Int32);
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), LVM_DELETEITEM, UInt64(ARow), 0);
end;

procedure TListView.EnsureVisible(ARow: Int32);
begin
  if (HandleNeeded() <> nil) and (ARow >= 0) then
    SendMessageW(HandleNeeded(), LVM_ENSUREVISIBLE, UInt64(ARow), 0);
end;

function TListView.GetTopIndex(): Int32;
begin
  if HandleNeeded() = nil then Exit(0);
  Result := Int32(SendMessageW(HandleNeeded(), LVM_GETTOPINDEX, 0, 0));
end;

function TListView.AddRow(const AFirstColText: string): Int32;
begin
  Result := AddRowImage(AFirstColText, 0);
end;

function TListView.AddRowImage(const AFirstColText: string; AImageIdx: Int32): Int32;
var
  Lvi: TLVItemW;
  W: TWideBuf;
begin
  W := Utf8ToWide(AFirstColText);
  if FSmallImages <> nil then Lvi.Mask := LVIF_TEXT or LVIF_IMAGE
  else Lvi.Mask := LVIF_TEXT;
  Lvi.IItem := GetItemCount();
  Lvi.ISubItem := 0;
  Lvi.State := 0;
  Lvi.StateMask := 0;
  Lvi.Pad0 := 0;
  Lvi.PszText := WidePtr(W);
  Lvi.CchTextMax := Length(W);
  Lvi.IImage := AImageIdx;
  Lvi.LParam := 0;
  Lvi.IIndent := 0;
  Lvi.IGroupId := 0;
  Lvi.CColumns := 0;
  Lvi.Pad1 := 0;
  Lvi.PuColumns := nil;
  Lvi.PiColFmt := nil;
  Lvi.IGroup := 0;
  Lvi.Pad2 := 0;
  Result := Int32(SendMessageW(HandleNeeded(), LVM_INSERTITEMW, 0, Int64(@Lvi)));
end;

procedure TListView.SetSubItem(ARow, ACol: Int32; const AText: string);
var
  Lvi: TLVItemW;
  W: TWideBuf;
begin
  W := Utf8ToWide(AText);
  Lvi.Mask := LVIF_TEXT;
  Lvi.IItem := ARow;
  Lvi.ISubItem := ACol;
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
  SendMessageW(HandleNeeded(), LVM_SETITEMTEXTW, UInt64(ARow), Int64(@Lvi));
end;

function TListView.GetSubItem(ARow, ACol: Int32): string;
var
  Lvi: TLVItemW;
  Buf: TWideBuf;
  Len: Int32;
begin
  SetLength(Buf, 512);
  Buf[0] := 0;
  Lvi.Mask := LVIF_TEXT;
  Lvi.IItem := ARow;
  Lvi.ISubItem := ACol;
  Lvi.State := 0;
  Lvi.StateMask := 0;
  Lvi.Pad0 := 0;
  Lvi.PszText := @Buf[0];
  Lvi.CchTextMax := 511;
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
  Len := Int32(SendMessageW(HandleNeeded(), LVM_GETITEMTEXTW, UInt64(ARow), Int64(@Lvi)));
  Result := WideToUtf8(@Buf[0], Len);
end;

procedure TListView.Clear;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), LVM_DELETEALLITEMS, 0, 0);
end;

function TListView.GetItemChecked(AIndex: Int32): Boolean;
var
  St: UInt32;
begin
  if HandleNeeded() = nil then Exit(False);
  St := UInt32(SendMessageW(HandleNeeded(), LVM_GETITEMSTATE, UInt64(AIndex), Int64(LVIS_STATEIMAGEMASK)));
  Result := ((St shr 12) and 3) = 2;
end;

procedure TListView.SetItemChecked(AIndex: Int32; AValue: Boolean);
var
  Lvi: TLVItemW;
begin
  if HandleNeeded() = nil then Exit;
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
end;

function TListView.GetItemCount(): Int32;
begin
  if Handle <> nil then
    Exit(Int32(SendMessageW(Handle, LVM_GETITEMCOUNT, 0, 0)));
  if FOwnerData then
    Exit(FVirtualCount);
  Result := 0;
end;

procedure TListView.SetVirtualCount(ACount: Int32; ANoInvalidate: Boolean);
var
  Flags: Int64;
begin
  if ACount < 0 then ACount := 0;
  FVirtualCount := ACount;
  if (not FOwnerData) or (HandleNeeded() = nil) then Exit;
  Flags := 0;
  if ANoInvalidate then
    Flags := Int64(LVSICF_NOINVALIDATEALL or LVSICF_NOSCROLL);
  SendMessageW(HandleNeeded(), LVM_SETITEMCOUNT, UInt64(ACount), Flags);
end;

procedure TListView.SetVirtualCountProp(AValue: Int32);
begin
  SetVirtualCount(AValue, True);
end;

procedure TListView.SetOwnerData(AValue: Boolean);
var
  OldH: Pointer;
begin
  if FOwnerData = AValue then Exit;
  FOwnerData := AValue;
  OldH := Handle;
  if OldH <> nil then
  begin
    HandleDestroy();
    DestroyWindow(OldH);
    HandleNeeded();
  end;
end;

function TListView.GetSelectedIndex(): Int32;
begin
  if HandleNeeded() = nil then Exit(-1);
  Result := Int32(SendMessageW(HandleNeeded(), LVM_GETNEXTITEM,
    UInt64($FFFFFFFFFFFFFFFF), Int64(LVNI_SELECTED)));
end;

procedure TListView.SetSelectedIndex(ARow: Int32);
var
  Lvi: TLVItemW;
begin
  Lvi.Mask := LVIF_STATE;
  Lvi.IItem := ARow;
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
  SendMessageW(HandleNeeded(), LVM_SETITEMSTATE, UInt64(ARow), Int64(@Lvi));
end;

procedure TListView.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
  ColEv: TLvColumnClickEvent;
  DataEv: TLvDataEvent;
  Disp: PNMLVDispInfoW;
  CellText: string;
  ImgIdx, MaxCh, K: Int32;
  W: TWideBuf;
  Dst: PChar;
begin
  if ANm = nil then Exit;
  if ANm^.Code = LVN_GETDISPINFOW then
  begin
    Disp := PNMLVDispInfoW(ANm);
    DataEv := FOnData;
    if Assigned(DataEv) then
    begin
      CellText := '';
      ImgIdx := -1;
      DataEv(Self, Disp^.Item.IItem, Disp^.Item.ISubItem, CellText, ImgIdx);
      if ((Disp^.Item.Mask and LVIF_TEXT) <> 0) and
         (Disp^.Item.PszText <> nil) and (Disp^.Item.CchTextMax > 0) then
      begin
        W := Utf8ToWide(CellText);
        Dst := PChar(Disp^.Item.PszText);
        MaxCh := Disp^.Item.CchTextMax - 1;
        K := 0;
        while (K < MaxCh) and (K < Length(W)) and (W[K] <> 0) do
        begin
          Dst[K * 2] := W[K] and $FF;
          Dst[K * 2 + 1] := (W[K] shr 8) and $FF;
          Inc(K);
        end;
        Dst[K * 2] := 0;
        Dst[K * 2 + 1] := 0;
      end;
      if ((Disp^.Item.Mask and LVIF_IMAGE) <> 0) and (ImgIdx >= 0) then
        Disp^.Item.IImage := ImgIdx;
    end;
  end
  else if ANm^.Code = LVN_ITEMCHANGED then
  begin
    Ev := FOnSelectItem;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANm^.Code = LVN_COLUMNCLICK then
  begin
    ColEv := FOnColumnClick;
    if Assigned(ColEv) then
      ColEv(Self, PNMListView(ANm)^.ISubItem);
  end
  else if ANm^.Code = NM_DBLCLK then
  begin
    Ev := FOnDblClick;
    if Assigned(Ev) then Ev(Self);
  end;
end;

function TListView.HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64;
var
  Ev: TLvCustomDrawEvent;
  Cd: PNMLVCustomDraw;
  TxtCol, BgCol: TColor;
  Changed: Boolean;
begin
  AHandled := False;
  Result := 0;
  if (ANm = nil) or (ANm^.Code <> NM_CUSTOMDRAW) then Exit;
  Ev := FOnCustomDraw;
  if not Assigned(Ev) then Exit;

  Cd := PNMLVCustomDraw(ANm);
  AHandled := True;
  if Cd^.DwDrawStage = CDDS_PREPAINT then
    Exit(CDRF_NOTIFYITEMDRAW);
  if Cd^.DwDrawStage = CDDS_ITEMPREPAINT then
    Exit(CDRF_NOTIFYSUBITEMDRAW);
  if (Cd^.DwDrawStage = (CDDS_ITEMPREPAINT or CDDS_SUBITEM)) then
  begin
    TxtCol := TColor(Cd^.ClrText);
    BgCol := TColor(Cd^.ClrTextBk);
    Changed := False;
    Ev(Self, Int32(Cd^.DwItemSpec), Cd^.ISubItem, TxtCol, BgCol, Changed);
    if Changed then
    begin
      Cd^.ClrText := UInt32(TxtCol);
      Cd^.ClrTextBk := UInt32(BgCol);
      Exit(CDRF_NEWFONT);
    end;
    Exit(CDRF_DODEFAULT);
  end;
  Result := CDRF_DODEFAULT;
end;

procedure TListView.SetSortColumn(ACol: Int32; AAscending: Boolean);
var
  HHdr: Pointer;
  ColCount, I: Int32;
  Hdi: THdItemW;
begin
  if HandleNeeded() = nil then Exit;
  HHdr := Pointer(SendMessageW(HandleNeeded(), LVM_GETHEADER, 0, 0));
  if HHdr = nil then Exit;
  ColCount := Int32(SendMessageW(HHdr, HDM_GETITEMCOUNT, 0, 0));
  for I := 0 to ColCount - 1 do
  begin
    FillByte(Hdi, SizeOf(Hdi), 0);
    Hdi.Mask := HDI_FORMAT;
    if SendMessageW(HHdr, HDM_GETITEMW, UInt64(I), Int64(@Hdi)) <> 0 then
    begin
      Hdi.Fmt := Hdi.Fmt and (not (HDF_SORTUP or HDF_SORTDOWN));
      if I = ACol then
      begin
        if AAscending then
          Hdi.Fmt := Hdi.Fmt or HDF_SORTUP
        else
          Hdi.Fmt := Hdi.Fmt or HDF_SORTDOWN;
      end;
      Hdi.Mask := HDI_FORMAT;
      SendMessageW(HHdr, HDM_SETITEMW, UInt64(I), Int64(@Hdi));
    end;
  end;
end;

procedure TListView.SortByColumn(ACol: Int32; AAscending: Boolean; ANumeric: Boolean);
var
  HHdr: Pointer;
  RowCnt, ColCnt, R, C, I, J, MinPos, TmpIdx: Int32;
  Rows: array of array of string;
  Order: array of Int32;
  SelKey: string;
  PrevSel: Int32;

  function ParseNumKey(const S: string): Float64;
  var
    K, N: Int;
    Neg: Boolean;
    IntPart, FracDiv: Float64;
    SeenDot: Boolean;
    Ch: UInt8;
  begin
    K := 0; N := Length(S);
    while (K < N) and (Byte(S[K]) <= 32) do Inc(K);
    Neg := False;
    if (K < N) and (S[K] = '-') then begin Neg := True; Inc(K); end
    else if (K < N) and (S[K] = '+') then Inc(K);
    IntPart := 0.0;
    FracDiv := 1.0;
    SeenDot := False;
    while K < N do
    begin
      Ch := Byte(S[K]);
      if (Ch >= Ord('0')) and (Ch <= Ord('9')) then
      begin
        if SeenDot then
        begin
          FracDiv := FracDiv * 10.0;
          IntPart := IntPart + Float64(Ch - Ord('0')) / FracDiv;
        end
        else
          IntPart := IntPart * 10.0 + Float64(Ch - Ord('0'));
      end
      else if (Ch = Ord('.')) and (not SeenDot) then
        SeenDot := True
      else if Ch <> Ord(',') then
        Break;
      Inc(K);
    end;
    if Neg then Result := -IntPart else Result := IntPart;
  end;

  function CmpRows(RA, RB: Int32): Int32;
  var
    SA, SB: string;
    VA, VB: Float64;
  begin
    SA := Rows[RA][ACol];
    SB := Rows[RB][ACol];
    if ANumeric then
    begin
      VA := ParseNumKey(SA);
      VB := ParseNumKey(SB);
      if VA < VB then Result := -1
      else if VA > VB then Result := 1
      else Result := 0;
    end
    else
    begin
      if SA < SB then Result := -1
      else if SA > SB then Result := 1
      else Result := 0;
    end;
    if not AAscending then Result := -Result;
  end;
begin
  SetSortColumn(ACol, AAscending);
  if FOwnerData then Exit;
  RowCnt := GetItemCount();
  if RowCnt <= 1 then Exit;
  HHdr := Pointer(SendMessageW(HandleNeeded(), LVM_GETHEADER, 0, 0));
  if HHdr <> nil then ColCnt := Int32(SendMessageW(HHdr, HDM_GETITEMCOUNT, 0, 0))
  else ColCnt := 1;
  if ColCnt < 1 then ColCnt := 1;
  if (ACol < 0) or (ACol >= ColCnt) then Exit;

  PrevSel := GetSelectedIndex();
  SelKey := '';
  if (PrevSel >= 0) and (PrevSel < RowCnt) then SelKey := GetSubItem(PrevSel, 0);

  SetLength(Rows, RowCnt);
  SetLength(Order, RowCnt);
  for R := 0 to RowCnt - 1 do
  begin
    SetLength(Rows[R], ColCnt);
    for C := 0 to ColCnt - 1 do
      Rows[R][C] := GetSubItem(R, C);
    Order[R] := R;
  end;

  for I := 0 to RowCnt - 2 do
  begin
    MinPos := I;
    for J := I + 1 to RowCnt - 1 do
      if CmpRows(Order[J], Order[MinPos]) < 0 then
        MinPos := J;
    if MinPos <> I then
    begin
      TmpIdx := Order[I];
      Order[I] := Order[MinPos];
      Order[MinPos] := TmpIdx;
    end;
  end;

  BeginUpdate();
  try
    for R := 0 to RowCnt - 1 do
    begin
      TmpIdx := Order[R];
      for C := 0 to ColCnt - 1 do
        SetSubItem(R, C, Rows[TmpIdx][C]);
      if (PrevSel >= 0) and (Rows[TmpIdx][0] = SelKey) then
        SetSelectedIndex(R);
    end;
  finally
    EndUpdate();
  end;
end;

{ TTreeView }

constructor TTreeView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 220;
  Height := 240;
  FImages := nil;
end;

procedure TTreeView.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysTreeView32';
  AExStyle := WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or TVS_HASBUTTONS or
            TVS_HASLINES or TVS_LINESATROOT or TVS_SHOWSELALWAYS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TTreeView.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FImages <> nil then
  begin
    FImages.EnsureHandle();
    SendMessageW(HandleNeeded(), TVM_SETIMAGELIST, TVSIL_NORMAL, Int64(FImages.Handle));
  end;
end;

procedure TTreeView.SetImages(AValue: TImageList);
begin
  FImages := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue <> nil then
    begin
      AValue.EnsureHandle();
      SendMessageW(HandleNeeded(), TVM_SETIMAGELIST, TVSIL_NORMAL, Int64(AValue.Handle));
    end
    else
      SendMessageW(HandleNeeded(), TVM_SETIMAGELIST, TVSIL_NORMAL, 0);
  end;
end;

function TTreeView.AddChild(AParentNode: Pointer; const AText: string): Pointer;
begin
  Result := AddChildImage(AParentNode, AText, 0);
end;

function TTreeView.AddChildImage(AParentNode: Pointer; const AText: string; AImageIdx: Int32): Pointer;
var
  Tvi: TTVInsertStructW;
  W: TWideBuf;
begin
  W := Utf8ToWide(AText);
  if AParentNode = nil then
    Tvi.HParent := Pointer(TVI_ROOT_VAL)
  else
    Tvi.HParent := AParentNode;
  Tvi.HInsertAfter := Pointer(TVI_LAST_VAL);
  if FImages <> nil then Tvi.Item.Mask := TVIF_TEXT or TVIF_IMAGE or TVIF_SELECTEDIMAGE
  else Tvi.Item.Mask := TVIF_TEXT;
  Tvi.Item.Pad0 := 0;
  Tvi.Item.HItem := nil;
  Tvi.Item.State := 0;
  Tvi.Item.StateMask := 0;
  Tvi.Item.PszText := WidePtr(W);
  Tvi.Item.CchTextMax := Length(W);
  Tvi.Item.IImage := AImageIdx;
  Tvi.Item.ISelectedImage := AImageIdx;
  Tvi.Item.CChildren := 0;
  Tvi.Item.LParam := 0;
  Result := Pointer(SendMessageW(HandleNeeded(), TVM_INSERTITEMW, 0, Int64(@Tvi)));
end;

procedure TTreeView.Expand(ANode: Pointer);
begin
  if ANode <> nil then
    SendMessageW(HandleNeeded(), TVM_EXPAND, UInt64(TVE_EXPAND), Int64(ANode));
end;

procedure TTreeView.Clear;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TVM_DELETEITEM, 0, Int64(TVI_ROOT_VAL));
end;

function TTreeView.GetSelected(): Pointer;
begin
  if HandleNeeded() = nil then Exit(nil);
  Result := Pointer(SendMessageW(HandleNeeded(), TVM_GETNEXTITEM, UInt64(TVGN_CARET), 0));
end;

procedure TTreeView.SetSelected(ANode: Pointer);
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TVM_SELECTITEM, UInt64(TVGN_CARET), Int64(ANode));
end;

function TTreeView.GetNodeText(ANode: Pointer): string;
var
  Tvi: TTVItemW;
  Buf: TWideBuf;
begin
  if ANode = nil then Exit('');
  SetLength(Buf, 512);
  Buf[0] := 0;
  Tvi.Mask := TVIF_TEXT or TVIF_HANDLE;
  Tvi.Pad0 := 0;
  Tvi.HItem := ANode;
  Tvi.State := 0;
  Tvi.StateMask := 0;
  Tvi.PszText := @Buf[0];
  Tvi.CchTextMax := 511;
  Tvi.IImage := 0;
  Tvi.ISelectedImage := 0;
  Tvi.CChildren := 0;
  Tvi.LParam := 0;
  if SendMessageW(HandleNeeded(), TVM_GETITEMW, 0, Int64(@Tvi)) <> 0 then
    Result := WideToUtf8(@Buf[0], -1)
  else
    Result := '';
end;

procedure TTreeView.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
begin
  if ANm = nil then Exit;
  if ANm^.Code = TVN_SELCHANGEDW then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANm^.Code = NM_DBLCLK then
  begin
    Ev := FOnDblClick;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TProgressBar }

constructor TProgressBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 18;
  FMin := 0;
  FMax := 100;
  FPosition := 0;
  FMarquee := False;
  FMarqueeSpeed := 30;
end;

procedure TProgressBar.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'msctls_progress32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE;
  if FMarquee then AStyle := AStyle or PBS_MARQUEE;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TProgressBar.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SendMessageW(HandleNeeded(), PBM_SETRANGE32, UInt64(FMin), Int64(FMax));
  SendMessageW(HandleNeeded(), PBM_SETPOS, UInt64(FPosition), 0);
  if FMarquee then
    SendMessageW(HandleNeeded(), PBM_SETMARQUEE, 1, Int64(FMarqueeSpeed));
end;

procedure TProgressBar.SetMarquee(AValue: Boolean);
var
  St: Int64;
  OnFlag: UInt64;
begin
  FMarquee := AValue;
  if HandleNeeded() <> nil then
  begin
    St := GetWindowLongPtrW(HandleNeeded(), GWL_STYLE);
    if AValue then St := St or Int64(PBS_MARQUEE) else St := St and (not Int64(PBS_MARQUEE));
    SetWindowLongPtrW(HandleNeeded(), GWL_STYLE, St);
    if AValue then OnFlag := 1 else OnFlag := 0;
    SendMessageW(HandleNeeded(), PBM_SETMARQUEE, OnFlag, Int64(FMarqueeSpeed));
  end;
end;

procedure TProgressBar.SetMin(AValue: Int32);
begin
  FMin := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), PBM_SETRANGE32, UInt64(FMin), Int64(FMax));
end;

procedure TProgressBar.SetMax(AValue: Int32);
begin
  FMax := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), PBM_SETRANGE32, UInt64(FMin), Int64(FMax));
end;

procedure TProgressBar.SetPosition(AValue: Int32);
begin
  FPosition := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), PBM_SETPOS, UInt64(FPosition), 0);
end;

{ TTrackBar }

constructor TTrackBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 150;
  Height := 30;
  FMin := 0;
  FMax := 100;
  FPosition := 0;
end;

procedure TTrackBar.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'msctls_trackbar32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or TBS_HORZ or TBS_AUTOTICKS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TTrackBar.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SendMessageW(HandleNeeded(), TBM_SETRANGEMIN, 0, Int64(FMin));
  SendMessageW(HandleNeeded(), TBM_SETRANGEMAX, 1, Int64(FMax));
  SendMessageW(HandleNeeded(), TBM_SETPOS, 1, Int64(FPosition));
end;

procedure TTrackBar.SetMin(AValue: Int32);
begin
  FMin := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TBM_SETRANGEMIN, 1, Int64(FMin));
end;

procedure TTrackBar.SetMax(AValue: Int32);
begin
  FMax := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TBM_SETRANGEMAX, 1, Int64(FMax));
end;

function TTrackBar.GetPosition(): Int32;
begin
  if HandleNeeded() <> nil then
    FPosition := Int32(SendMessageW(HandleNeeded(), TBM_GETPOS, 0, 0));
  Result := FPosition;
end;

procedure TTrackBar.SetPosition(AValue: Int32);
begin
  FPosition := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TBM_SETPOS, 1, Int64(FPosition));
end;

procedure TTrackBar.HandleHScroll;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnChange;
  if Assigned(Ev) then Ev(Self);
end;

{ TStatusBar }

constructor TStatusBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Height := 22;
  Align := alBottom;
end;

procedure TStatusBar.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'msctls_statusbar32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or SBARS_SIZEGRIP;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TStatusBar.AfterCreateHandle;
var
  I: Int;
begin
  inherited AfterCreateHandle();
  if Length(FPanelWidths) > 0 then
    SetPanels(FPanelWidths);
  for I := 0 to Length(FPanelTexts) - 1 do
    if FPanelTexts[I] <> '' then
      SetPanelText(Int32(I), FPanelTexts[I]);
  if (FSimpleText <> '') and (Length(FPanelTexts) = 0) then
    SetPanelText(0, FSimpleText);
end;

procedure TStatusBar.SetSimpleText(const AValue: string);
begin
  FSimpleText := AValue;
  SetPanelText(0, AValue);
end;

procedure TStatusBar.Realign;
begin
  inherited Realign();
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), WM_SIZE, 0, 0);
end;

procedure TStatusBar.SetPanels(const ALogicalWidths: array of Int32);
var
  Parts: array of Int32;
  I: Int;
begin
  if Length(ALogicalWidths) = 0 then Exit;
  SetLength(FPanelWidths, Length(ALogicalWidths));
  for I := 0 to Length(ALogicalWidths) - 1 do
    FPanelWidths[I] := ALogicalWidths[I];
  if HandleNeeded() = nil then Exit;
  SetLength(Parts, Length(ALogicalWidths));
  for I := 0 to Length(ALogicalWidths) - 1 do
  begin
    if ALogicalWidths[I] < 0 then
      Parts[I] := -1
    else
      Parts[I] := ScaleValue(ALogicalWidths[I]);
  end;
  SendMessageW(HandleNeeded(), SB_SETPARTS, UInt64(Length(Parts)), Int64(@Parts[0]));
end;

procedure TStatusBar.SetPanelText(APanelIdx: Int32; const AText: string);
var
  W: TWideBuf;
  OldLen, I: Int;
begin
  if APanelIdx >= 0 then
  begin
    if Int(APanelIdx) >= Length(FPanelTexts) then
    begin
      OldLen := Length(FPanelTexts);
      SetLength(FPanelTexts, Int(APanelIdx) + 1);
      for I := OldLen to Length(FPanelTexts) - 1 do FPanelTexts[I] := '';
    end;
    FPanelTexts[APanelIdx] := AText;
  end;
  if HandleNeeded() = nil then Exit;
  W := Utf8ToWide(AText);
  SendMessageW(HandleNeeded(), SB_SETTEXTW, UInt64(APanelIdx), Int64(WidePtr(W)));
end;

var
  GRichEditLoaded: Boolean;

procedure EnsureRichEditLoaded();
var
  WLib: TWideBuf;
begin
  if GRichEditLoaded then Exit;
  GRichEditLoaded := True;
  WLib := Utf8ToWide('Msftedit.dll');
  LoadLibraryW(WidePtr(WLib));
end;

function TwoDigitStr(V: UInt16): string;
begin
  if V < 10 then Result := '0' + IntToStrTiny(V)
  else Result := IntToStrTiny(V);
end;

{ TToolButton }

constructor TToolButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 74;
  Height := 26;
  Flat := True;
  FStyle := tbsButton;
  FAction := nil;
end;

procedure TToolButton.SetStyle(AValue: TToolButtonStyle);
begin
  FStyle := AValue;
  if AValue = tbsSeparator then Width := 10;
  Invalidate();
end;

procedure TToolButton.SetAction(AValue: TAction);
begin
  FAction := AValue;
  if AValue <> nil then
  begin
    Caption := AValue.Caption;
    Hint := AValue.Hint;
    Enabled := AValue.Enabled;
    Down := AValue.Checked;
  end;
end;

procedure TToolButton.Click;
begin
  if FStyle = tbsSeparator then Exit;
  if FStyle = tbsCheck then Down := not Down;
  if FAction <> nil then
    FAction.Execute()
  else
    inherited Click();
end;

procedure TToolButton.DoPaint;
var
  CX, CH: Int32;
begin
  if FStyle = tbsSeparator then
  begin
    CH := ClientHeight;
    CX := ClientWidth div 2;
    Self.Canvas.Brush.Color := Color;
    Self.Canvas.FillRect(0, 0, ClientWidth, CH);
    Self.Canvas.Pen.Width := 1;
    Self.Canvas.Pen.Color := RGB(196, 200, 208);
    Self.Canvas.MoveTo(CX, 4);
    Self.Canvas.LineTo(CX, CH - 4);
    Self.Canvas.Pen.Color := clWhite;
    Self.Canvas.MoveTo(CX + 1, 4);
    Self.Canvas.LineTo(CX + 1, CH - 4);
  end
  else
    inherited DoPaint();
end;

{ TToolBar }

constructor TToolBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 400;
  Height := 34;
  Align := alTop;
  DoubleBuffered := True;
  CustomPaint := True;
  Color := RGB(246, 247, 250);
  FButtonWidth := 76;
  FButtonHeight := 26;
end;

procedure TToolBar.Realign;
var
  I, CurX, TopY, BW: Int32;
  C: TControl;
begin
  inherited Realign();
  CurX := 6;
  TopY := (ClientHeight - FButtonHeight) div 2;
  if TopY < 2 then TopY := 2;
  for I := 0 to ControlCount() - 1 do
  begin
    C := GetControl(I);
    if C is TToolButton then
    begin
      if TToolButton(C).Style = tbsSeparator then
        BW := 10
      else
      begin
        BW := C.Width;
        if BW < FButtonWidth then BW := FButtonWidth;
      end;
      C.SetBounds(CurX, TopY, BW, FButtonHeight);
      CurX := CurX + BW + 4;
    end;
  end;
end;

function TToolBar.AddButton(const ACaption: string; AOnClick: TNotifyEvent = nil;
  AAction: TAction = nil): TToolButton;
begin
  Result := TToolButton.Create(Self);
  Result.Parent := Self;
  Result.Color := Color;
  Result.Caption := ACaption;
  if Length(ACaption) * 8 + 20 > FButtonWidth then
    Result.Width := Length(ACaption) * 8 + 20;
  if Assigned(AOnClick) then Result.OnClick := AOnClick;
  if AAction <> nil then Result.Action := AAction;
  Realign();
end;

function TToolBar.AddSeparator(): TToolButton;
begin
  Result := TToolButton.Create(Self);
  Result.Parent := Self;
  Result.Color := Color;
  Result.Style := tbsSeparator;
  Realign();
end;

procedure TToolBar.DoPaint;
var
  CW, CH: Int32;
begin
  CW := ClientWidth;
  CH := ClientHeight;
  Self.Canvas.Brush.Color := Color;
  Self.Canvas.FillRect(0, 0, CW, CH);
  Self.Canvas.Pen.Width := 1;
  Self.Canvas.Pen.Color := RGB(214, 218, 224);
  Self.Canvas.MoveTo(0, CH - 1);
  Self.Canvas.LineTo(CW, CH - 1);
end;

{ TUpDown }

constructor TUpDown.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 18;
  Height := 24;
  FMin := 0;
  FMax := 100;
  FPosition := 0;
  FAssociate := nil;
end;

procedure TUpDown.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'msctls_updown32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or UDS_ARROWKEYS or UDS_NOTHOUSANDS or UDS_SETBUDDYINT;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TUpDown.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FAssociate <> nil then
    SendMessageW(HandleNeeded(), UDM_SETBUDDY, UInt64(FAssociate.HandleNeeded()), 0);
  SendMessageW(HandleNeeded(), UDM_SETRANGE32, UInt64(FMin), Int64(FMax));
  SendMessageW(HandleNeeded(), UDM_SETPOS32, 0, Int64(FPosition));
end;

procedure TUpDown.SetMin(AValue: Int32);
begin
  FMin := AValue;
  if FPosition < FMin then FPosition := FMin;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), UDM_SETRANGE32, UInt64(FMin), Int64(FMax));
end;

procedure TUpDown.SetMax(AValue: Int32);
begin
  FMax := AValue;
  if FPosition > FMax then FPosition := FMax;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), UDM_SETRANGE32, UInt64(FMin), Int64(FMax));
end;

function TUpDown.GetPosition(): Int32;
begin
  if HandleNeeded() <> nil then
    FPosition := Int32(SendMessageW(HandleNeeded(), UDM_GETPOS32, 0, 0));
  Result := FPosition;
end;

procedure TUpDown.SetPosition(AValue: Int32);
begin
  if AValue < FMin then AValue := FMin;
  if AValue > FMax then AValue := FMax;
  FPosition := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), UDM_SETPOS32, 0, Int64(FPosition));
end;

procedure TUpDown.SetAssociate(AValue: TWinControl);
begin
  FAssociate := AValue;
  if (HandleNeeded() <> nil) and (FAssociate <> nil) then
    SendMessageW(HandleNeeded(), UDM_SETBUDDY, UInt64(FAssociate.HandleNeeded()), 0);
end;

{ TSpinEdit }

constructor TSpinEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 96;
  Height := 24;
  FMin := 0;
  FMax := 100;
  FValue := 0;
  FEdit := TEdit.Create(Self);
  FEdit.Parent := Self;
  FEdit.Text := '0';
  FEdit.OnChange := @Self.HandleEditChange;
  FUpDown := TUpDown.Create(Self);
  FUpDown.Parent := Self;
  FUpDown.Min := FMin;
  FUpDown.Max := FMax;
  FUpDown.Position := FValue;
  FUpDown.Associate := FEdit;
  LayoutInner();
end;

procedure TSpinEdit.LayoutInner;
var
  EW: Int32;
begin
  if (FEdit = nil) or (FUpDown = nil) then Exit;
  EW := Width - 18;
  if EW < 24 then EW := 24;
  FEdit.SetBounds(0, 0, EW, Height);
  FUpDown.SetBounds(EW, 0, 18, Height);
end;

procedure TSpinEdit.SetBounds(ALeft, ATop, AWidth, AHeight: Int32);
begin
  inherited SetBounds(ALeft, ATop, AWidth, AHeight);
  LayoutInner();
end;

procedure TSpinEdit.Realign;
begin
  inherited Realign();
  LayoutInner();
end;

procedure TSpinEdit.HandleEditChange(Sender: TObject);
var
  Ev: TNotifyEvent;
begin
  if FEdit <> nil then
  begin
    FValue := Int32(StrToIntTiny(FEdit.Text, FValue));
    if FValue < FMin then FValue := FMin;
    if FValue > FMax then FValue := FMax;
  end;
  Ev := FOnChange;
  if Assigned(Ev) then Ev(Self);
end;

procedure TSpinEdit.SetMin(AValue: Int32);
begin
  FMin := AValue;
  if FUpDown <> nil then FUpDown.Min := AValue;
  if FValue < FMin then SetValue(FMin);
end;

procedure TSpinEdit.SetMax(AValue: Int32);
begin
  FMax := AValue;
  if FUpDown <> nil then FUpDown.Max := AValue;
  if FValue > FMax then SetValue(FMax);
end;

function TSpinEdit.GetValue(): Int32;
begin
  if FEdit <> nil then
    FValue := Int32(StrToIntTiny(FEdit.Text, FValue));
  if FValue < FMin then FValue := FMin;
  if FValue > FMax then FValue := FMax;
  Result := FValue;
end;

procedure TSpinEdit.SetValue(AValue: Int32);
begin
  if AValue < FMin then AValue := FMin;
  if AValue > FMax then AValue := FMax;
  FValue := AValue;
  if FEdit <> nil then FEdit.Text := IntToStrTiny(AValue);
  if FUpDown <> nil then FUpDown.Position := AValue;
end;

{ TDateTimePicker }

constructor TDateTimePicker.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 140;
  Height := 24;
  FKind := dtkDate;
  FYear := 2026;
  FMonth := 12;
  FDay := 12;
  FHour := 9;
  FMinute := 0;
  FSecond := 0;
end;

procedure TDateTimePicker.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysDateTimePick32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP;
  if FKind = dtkTime then AStyle := AStyle or DTS_TIMEFORMAT
  else AStyle := AStyle or DTS_SHORTDATEFORMAT;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TDateTimePicker.SyncToHandle;
var
  St: TSystemTime;
begin
  if HandleNeeded() = nil then Exit;
  St.WYear := FYear;
  St.WMonth := FMonth;
  St.WDayOfWeek := 0;
  St.WDay := FDay;
  St.WHour := FHour;
  St.WMinute := FMinute;
  St.WSecond := FSecond;
  St.WMilliseconds := 0;
  SendMessageW(HandleNeeded(), DTM_SETSYSTEMTIME, GDT_VALID, Int64(@St));
end;

procedure TDateTimePicker.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SyncToHandle();
end;

procedure TDateTimePicker.SetDate(AYear, AMouth, ADay: UInt16);
begin
  FYear := AYear;
  FMonth := AMouth;
  FDay := ADay;
  SyncToHandle();
end;

procedure TDateTimePicker.GetDate(var AYear, AMonth, ADay: UInt16);
var
  St: TSystemTime;
begin
  if HandleNeeded() <> nil then
  begin
    if SendMessageW(HandleNeeded(), DTM_GETSYSTEMTIME, 0, Int64(@St)) = GDT_VALID then
    begin
      FYear := St.WYear;
      FMonth := St.WMonth;
      FDay := St.WDay;
    end;
  end;
  AYear := FYear;
  AMonth := FMonth;
  ADay := FDay;
end;

function TDateTimePicker.GetDateText(): string;
var
  Y, M, D: UInt16;
begin
  Y := FYear; M := FMonth; D := FDay;
  GetDate(Y, M, D);
  Result := IntToStrTiny(Y) + '-' + TwoDigitStr(M) + '-' + TwoDigitStr(D);
end;

procedure TDateTimePicker.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
begin
  if (ANm <> nil) and (ANm^.Code = DTN_DATETIMECHANGE) then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TMonthCalendar }

constructor TMonthCalendar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 230;
  Height := 170;
  FYear := 2026;
  FMonth := 12;
  FDay := 12;
end;

procedure TMonthCalendar.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysMonthCal32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_BORDER;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TMonthCalendar.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SetDate(FYear, FMonth, FDay);
end;

procedure TMonthCalendar.SetDate(AYear, AMonth, ADay: UInt16);
var
  St: TSystemTime;
begin
  FYear := AYear;
  FMonth := AMonth;
  FDay := ADay;
  if HandleNeeded() = nil then Exit;
  St.WYear := FYear;
  St.WMonth := FMonth;
  St.WDayOfWeek := 0;
  St.WDay := FDay;
  St.WHour := 0;
  St.WMinute := 0;
  St.WSecond := 0;
  St.WMilliseconds := 0;
  SendMessageW(HandleNeeded(), MCM_SETCURSEL, 0, Int64(@St));
end;

procedure TMonthCalendar.GetDate(var AYear, AMonth, ADay: UInt16);
var
  St: TSystemTime;
begin
  if (HandleNeeded() <> nil) and (SendMessageW(HandleNeeded(), MCM_GETCURSEL, 0, Int64(@St)) <> 0) then
  begin
    FYear := St.WYear;
    FMonth := St.WMonth;
    FDay := St.WDay;
  end;
  AYear := FYear;
  AMonth := FMonth;
  ADay := FDay;
end;

function TMonthCalendar.GetDateText(): string;
var
  Y, M, D: UInt16;
begin
  Y := FYear; M := FMonth; D := FDay;
  GetDate(Y, M, D);
  Result := IntToStrTiny(Y) + '-' + TwoDigitStr(M) + '-' + TwoDigitStr(D);
end;

procedure TMonthCalendar.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
begin
  if (ANm <> nil) and (ANm^.Code = MCN_SELCHANGE) then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TRichEdit }

constructor TRichEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 160;
  FReadOnly := False;
end;

procedure TRichEdit.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  EnsureRichEditLoaded();
  AClassName := 'RICHEDIT50W';
  AExStyle := WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_VSCROLL or
            ES_MULTILINE or ES_AUTOVSCROLL or ES_WANTRETURN;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TRichEdit.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FReadOnly then
    SendMessageW(HandleNeeded(), EM_SETREADONLY, 1, 0);
end;

procedure TRichEdit.SetReadOnly(AValue: Boolean);
begin
  FReadOnly := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue then SendMessageW(HandleNeeded(), EM_SETREADONLY, 1, 0)
    else SendMessageW(HandleNeeded(), EM_SETREADONLY, 0, 0);
  end;
end;

procedure TRichEdit.Clear;
begin
  Text := '';
end;

procedure TRichEdit.Append(const ALine: string);
var
  H: Pointer;
  Len: Int32;
  W: TWideBuf;
  S: string;
begin
  H := HandleNeeded();
  if H = nil then
  begin
    Text := Text + ALine + #13#10;
    Exit;
  end;
  Len := GetWindowTextLengthW(H);
  if Len > 0 then S := #13#10 + ALine else S := ALine;
  SendMessageW(H, EM_SETSEL, UInt64(Len), Int64(Len));
  W := Utf8ToWide(S);
  SendMessageW(H, EM_REPLACESEL, 0, Int64(WidePtr(W)));
end;

procedure TRichEdit.SetSelection(AStart, AEnd: Int32);
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), EM_SETSEL, UInt64(AStart), Int64(AEnd));
end;

procedure TRichEdit.SelectAll;
begin
  SetSelection(0, -1);
end;

procedure TRichEdit.SetSelFormat(ABold, AItalic: Boolean; AColor: TColor;
  const AFace: string = ''; APointSize: Int32 = 0);
var
  Cf: TCharFormatW;
  WFace: TWideBuf;
  I, N: Int;
begin
  if HandleNeeded() = nil then Exit;
  Cf.CbSize := SizeOf(TCharFormatW);
  Cf.DwMask := CFM_BOLD or CFM_ITALIC or CFM_COLOR;
  Cf.DwEffects := 0;
  if ABold then Cf.DwEffects := Cf.DwEffects or CFE_BOLD;
  if AItalic then Cf.DwEffects := Cf.DwEffects or CFE_ITALIC;
  Cf.YHeight := 0;
  Cf.YOffset := 0;
  Cf.CrTextColor := AColor;
  Cf.BCharSet := 1;
  Cf.BPitchAndFamily := 0;
  Cf.PadEnd := 0;
  for I := 0 to 31 do Cf.SzFaceName[I] := 0;
  if APointSize > 0 then
  begin
    Cf.DwMask := Cf.DwMask or CFM_SIZE;
    Cf.YHeight := APointSize * 20;
  end;
  if AFace <> '' then
  begin
    Cf.DwMask := Cf.DwMask or CFM_FACE;
    WFace := Utf8ToWide(AFace);
    N := Length(WFace);
    if N > 31 then N := 31;
    for I := 0 to N - 1 do Cf.SzFaceName[I] := WFace[I];
  end;
  SendMessageW(HandleNeeded(), EM_SETCHARFORMAT, SCF_SELECTION, Int64(@Cf));
end;

procedure TRichEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = EN_CHANGE then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ THotKey }

constructor THotKey.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 24;
  FPendingKey := 0;
end;

procedure THotKey.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'msctls_hotkey32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure THotKey.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FPendingKey <> 0 then
    SendMessageW(HandleNeeded(), HKM_SETHOTKEY, UInt64(FPendingKey), 0);
end;

function THotKey.GetHotKey(): UInt16;
begin
  if HandleNeeded() <> nil then
    FPendingKey := UInt16(SendMessageW(HandleNeeded(), HKM_GETHOTKEY, 0, 0));
  Result := FPendingKey;
end;

procedure THotKey.SetHotKey(AValue: UInt16);
begin
  FPendingKey := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), HKM_SETHOTKEY, UInt64(AValue), 0);
end;

{ TLinkLabel }

constructor TLinkLabel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 220;
  Height := 22;
  Caption := '<a href="#">GUI Link</a>';
end;

procedure TLinkLabel.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysLink';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TLinkLabel.HandleNotify(ANm: PNMHdr);
begin
  if (ANm <> nil) and (ANm^.Code = NM_CLICK) then
    Click();
end;

{ TImageList }

constructor TImageList.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FWidth := 16;
  FHeight := 16;
  FHandle := nil;
end;

destructor TImageList.Destroy;
begin
  if FHandle <> nil then
  begin
    ImageList_Destroy(FHandle);
    FHandle := nil;
  end;
  inherited Destroy();
end;

procedure TImageList.EnsureHandle;
begin
  if FHandle = nil then
    FHandle := ImageList_Create(FWidth, FHeight, ILC_COLOR32 or ILC_MASK, 4, 4);
end;

function TImageList.AddIcon(AHIcon: Pointer): Int32;
begin
  EnsureHandle();
  if (FHandle = nil) or (AHIcon = nil) then Exit(-1);
  Result := ImageList_ReplaceIcon(FHandle, -1, AHIcon);
end;

procedure TImageList.Clear;
begin
  if FHandle <> nil then
    ImageList_Remove(FHandle, -1);
end;

function TImageList.Count(): Int32;
begin
  if FHandle = nil then Exit(0);
  Result := ImageList_GetImageCount(FHandle);
end;

function TImageList.Draw(ACanvas: TCanvas; AX, AY, AIndex: Int32): Boolean;
begin
  if (FHandle = nil) or (ACanvas = nil) or (ACanvas.Handle = nil) then Exit(False);
  Result := ImageList_Draw(FHandle, AIndex, ACanvas.Handle, AX, AY, ILD_NORMAL) <> 0;
end;

{ TTabControlItems }

constructor TTabControlItems.Create(ACtrl: TTabControl);
begin
  inherited Create();
  FOwnerCtrl := ACtrl;
end;

function TTabControlItems.Add(const S: string): Int32;
begin
  Result := inherited Add(S);
  if FOwnerCtrl <> nil then
    FOwnerCtrl.InsertWinTab(S);
end;

procedure TTabControlItems.Clear;
begin
  inherited Clear();
  if FOwnerCtrl <> nil then
    FOwnerCtrl.SyncTabs();
end;

{ TTabControl }

constructor TTabControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 180;
  FTabs := TTabControlItems.Create(Self);
  FTabIndex := 0;
end;

destructor TTabControl.Destroy;
begin
  if FTabs <> nil then
    FTabs.FOwnerCtrl := nil;
  inherited Destroy();
end;

procedure TTabControl.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysTabControl32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPSIBLINGS or WS_TABSTOP or TCS_TABS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TTabControl.InsertWinTab(const ACaption: string);
var
  Ti: TTCItemW;
  WT: TWideBuf;
  Cnt: Int32;
begin
  if HandleNeeded() = nil then Exit;
  WT := Utf8ToWide(ACaption);
  Ti.Mask := TCIF_TEXT;
  Ti.DwState := 0;
  Ti.DwStateMask := 0;
  Ti.Pad0 := 0;
  Ti.PszText := WidePtr(WT);
  Ti.CchTextMax := 0;
  Ti.IImage := -1;
  Ti.LParam := 0;
  Cnt := Int32(SendMessageW(HandleNeeded(), TCM_GETITEMCOUNT, 0, 0));
  SendMessageW(HandleNeeded(), TCM_INSERTITEMW, UInt64(Cnt), Int64(@Ti));
end;

procedure TTabControl.SyncTabs;
var
  I: Int32;
begin
  if HandleNeeded() = nil then Exit;
  for I := 0 to FTabs.Count() - 1 do
    InsertWinTab(FTabs.GetString(I));
  if FTabs.Count() > 0 then
    SetTabIndex(FTabIndex);
end;

procedure TTabControl.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SyncTabs();
end;

function TTabControl.AddTab(const ACaption: string): Int32;
begin
  Result := FTabs.Add(ACaption);
end;

function TTabControl.GetTabIndex(): Int32;
begin
  if HandleNeeded() <> nil then
    FTabIndex := Int32(SendMessageW(HandleNeeded(), TCM_GETCURSEL, 0, 0));
  Result := FTabIndex;
end;

procedure TTabControl.SetTabIndex(AValue: Int32);
begin
  FTabIndex := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), TCM_SETCURSEL, UInt64(AValue), 0);
end;

procedure TTabControl.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
begin
  if (ANm <> nil) and (ANm^.Code = TCN_SELCHANGE) then
  begin
    FTabIndex := Int32(SendMessageW(HandleNeeded(), TCM_GETCURSEL, 0, 0));
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ THeaderControl }

constructor THeaderControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 320;
  Height := 26;
end;

procedure THeaderControl.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysHeader32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or HDS_BUTTONS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure THeaderControl.InsertWinSection(const ACaption: string; AWidth: Int32; AIndex: Int32);
var
  Hdi: THdItemW;
  WT: TWideBuf;
begin
  if HandleNeeded() = nil then Exit;
  WT := Utf8ToWide(ACaption);
  Hdi.Mask := HDI_TEXT or HDI_WIDTH or HDI_FORMAT;
  Hdi.Cxy := ScaleValue(AWidth);
  Hdi.PszText := WidePtr(WT);
  Hdi.Hbm := nil;
  Hdi.CchTextMax := Length(WT);
  Hdi.Fmt := HDF_LEFT;
  Hdi.LParam := 0;
  Hdi.IImage := 0;
  Hdi.IOrder := AIndex;
  Hdi.Typ := 0;
  Hdi.Pad0 := 0;
  Hdi.PvFilter := nil;
  Hdi.State := 0;
  Hdi.Pad1 := 0;
  SendMessageW(HandleNeeded(), HDM_INSERTITEMW, UInt64(AIndex), Int64(@Hdi));
end;

procedure THeaderControl.AfterCreateHandle;
var
  I: Int;
begin
  inherited AfterCreateHandle();
  for I := 0 to Length(FCaptions) - 1 do
    InsertWinSection(FCaptions[I], FWidths[I], Int32(I));
end;

function THeaderControl.AddSection(const AText: string; AWidth: Int32 = 120): Int32;
var
  N: Int;
begin
  N := Length(FCaptions);
  SetLength(FCaptions, N + 1);
  SetLength(FWidths, N + 1);
  FCaptions[N] := AText;
  FWidths[N] := AWidth;
  if HandleNeeded() <> nil then
    InsertWinSection(AText, AWidth, Int32(N));
  Result := Int32(N);
end;

function THeaderControl.SectionCount(): Int32;
begin
  Result := Int32(Length(FCaptions));
end;

function THeaderControl.GetSectionText(AIndex: Int32): string;
begin
  if (AIndex < 0) or (AIndex >= Length(FCaptions)) then Exit('');
  Result := FCaptions[AIndex];
end;

procedure THeaderControl.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
begin
  if (ANm <> nil) and (ANm^.Code = HDN_ITEMCLICKW) then
  begin
    Ev := FOnSectionClick;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TToolTip }

const
  LOCAL_TTS_BALLOON        = $40;
  LOCAL_TTM_SETDELAYTIME   = WM_USER + 3;
  LOCAL_TTM_DELTOOLW       = WM_USER + 51;
  LOCAL_TTM_SETMAXTIPWIDTH = WM_USER + 24;
  LOCAL_TTM_SETTITLEW      = WM_USER + 33;
  LOCAL_TTDT_INITIAL       = 3;

constructor TToolTip.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FHandle := nil;
  FBalloon := False;
  FTitle := '';
  FTitleIcon := 1;
  FMaxWidth := 320;
  FDelayMs := 400;
end;

destructor TToolTip.Destroy;
begin
  if FHandle <> nil then
  begin
    DestroyWindow(FHandle);
    FHandle := nil;
  end;
  inherited Destroy();
end;

procedure TToolTip.ApplySettings;
var
  WT: TWideBuf;
begin
  if FHandle = nil then Exit;
  SendMessageW(FHandle, LOCAL_TTM_SETMAXTIPWIDTH, 0, Int64(FMaxWidth));
  SendMessageW(FHandle, LOCAL_TTM_SETDELAYTIME, LOCAL_TTDT_INITIAL, Int64(FDelayMs));
  if FTitle <> '' then
  begin
    WT := Utf8ToWide(FTitle);
    SendMessageW(FHandle, LOCAL_TTM_SETTITLEW, UInt64(FTitleIcon), Int64(WidePtr(WT)));
  end
  else
  begin
    WT := Utf8ToWide('');
    SendMessageW(FHandle, LOCAL_TTM_SETTITLEW, 0, Int64(WidePtr(WT)));
  end;
end;

procedure TToolTip.EnsureTooltipHandle;
var
  WCls, WEmpty: TWideBuf;
  Style: UInt32;
begin
  if FHandle <> nil then Exit;
  EnsureGuiInitialized();
  WCls := Utf8ToWide('tooltips_class32');
  WEmpty := Utf8ToWide('');
  Style := WS_POPUP or TTS_ALWAYSTIP or TTS_NOPREFIX;
  if FBalloon then Style := Style or LOCAL_TTS_BALLOON;
  FHandle := CreateWindowExW(0, WidePtr(WCls), WidePtr(WEmpty), Style,
    CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT,
    nil, nil, GetModuleHandleW(nil), nil);
  if FHandle <> nil then
  begin
    SendMessageW(FHandle, TTM_ACTIVATE, 1, 0);
    ApplySettings();
  end;
end;

procedure TToolTip.RecreateTooltipHandle;
begin
  if FHandle <> nil then
  begin
    DestroyWindow(FHandle);
    FHandle := nil;
  end;
  EnsureTooltipHandle();
end;

procedure TToolTip.SetBalloon(AValue: Boolean);
begin
  if FBalloon <> AValue then
  begin
    FBalloon := AValue;
    if FHandle <> nil then RecreateTooltipHandle();
  end;
end;

procedure TToolTip.SetMaxWidth(AValue: Int32);
begin
  if AValue < 40 then AValue := 40;
  FMaxWidth := AValue;
  if FHandle <> nil then
    SendMessageW(FHandle, LOCAL_TTM_SETMAXTIPWIDTH, 0, Int64(FMaxWidth));
end;

procedure TToolTip.SetDelayMs(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  FDelayMs := AValue;
  if FHandle <> nil then
    SendMessageW(FHandle, LOCAL_TTM_SETDELAYTIME, LOCAL_TTDT_INITIAL, Int64(FDelayMs));
end;

procedure TToolTip.SetTitle(const ATitle: string; AIcon: Int32 = 1);
begin
  FTitle := ATitle;
  FTitleIcon := AIcon;
  ApplySettings();
end;

procedure TToolTip.Attach(AControl: TWinControl; const AText: string);
var
  Hw: Pointer;
  Ti: TToolInfoW;
  W: TWideBuf;
begin
  if AControl = nil then Exit;
  Hw := AControl.HandleNeeded();
  if Hw = nil then Exit;
  EnsureTooltipHandle();
  if FHandle = nil then Exit;
  Ti.CbSize := SizeOf(TToolInfoW);
  Ti.UFlags := TTF_IDISHWND or TTF_SUBCLASS;
  Ti.Hwnd := Hw;
  Ti.UId := UInt64(Hw);
  Ti.Rect.Left := 0;
  Ti.Rect.Top := 0;
  Ti.Rect.Right := 0;
  Ti.Rect.Bottom := 0;
  Ti.HInst := nil;
  W := Utf8ToWide(AText);
  Ti.LpszText := WidePtr(W);
  Ti.LParam := 0;
  Ti.LpReserved := nil;
  if SendMessageW(FHandle, TTM_ADDTOOLW, 0, Int64(@Ti)) = 0 then
    SendMessageW(FHandle, TTM_UPDATETIPTEXTW, 0, Int64(@Ti));
end;

procedure TToolTip.Detach(AControl: TWinControl);
var
  Hw: Pointer;
  Ti: TToolInfoW;
begin
  if (FHandle = nil) or (AControl = nil) then Exit;
  Hw := AControl.HandleNeeded();
  if Hw = nil then Exit;
  Ti.CbSize := SizeOf(TToolInfoW);
  Ti.UFlags := TTF_IDISHWND;
  Ti.Hwnd := Hw;
  Ti.UId := UInt64(Hw);
  Ti.Rect.Left := 0;
  Ti.Rect.Top := 0;
  Ti.Rect.Right := 0;
  Ti.Rect.Bottom := 0;
  Ti.HInst := nil;
  Ti.LpszText := nil;
  Ti.LParam := 0;
  Ti.LpReserved := nil;
  SendMessageW(FHandle, LOCAL_TTM_DELTOOLW, 0, Int64(@Ti));
end;

procedure TToolTip.UpdateText(AControl: TWinControl; const AText: string);
var
  Hw: Pointer;
  Ti: TToolInfoW;
  W: TWideBuf;
begin
  if AControl = nil then Exit;
  Hw := AControl.HandleNeeded();
  if Hw = nil then Exit;
  EnsureTooltipHandle();
  if FHandle = nil then Exit;
  Ti.CbSize := SizeOf(TToolInfoW);
  Ti.UFlags := TTF_IDISHWND or TTF_SUBCLASS;
  Ti.Hwnd := Hw;
  Ti.UId := UInt64(Hw);
  Ti.Rect.Left := 0;
  Ti.Rect.Top := 0;
  Ti.Rect.Right := 0;
  Ti.Rect.Bottom := 0;
  Ti.HInst := nil;
  W := Utf8ToWide(AText);
  Ti.LpszText := WidePtr(W);
  Ti.LParam := 0;
  Ti.LpReserved := nil;
  SendMessageW(FHandle, TTM_UPDATETIPTEXTW, 0, Int64(@Ti));
end;

function IpByteToStr(V: UInt8): string;
var
  D0, D1, D2: UInt8;
begin
  if V >= 100 then
  begin
    D0 := V div 100;
    D1 := (V div 10) mod 10;
    D2 := V mod 10;
    Result := Chr(Ord('0') + D0) + Chr(Ord('0') + D1) + Chr(Ord('0') + D2);
  end
  else if V >= 10 then
  begin
    D1 := V div 10;
    D2 := V mod 10;
    Result := Chr(Ord('0') + D1) + Chr(Ord('0') + D2);
  end
  else
    Result := Chr(Ord('0') + V);
end;

{ TIPAddressEdit }

constructor TIPAddressEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 156;
  Height := 24;
  FAddress := ($7F shl 24) or 1; { 127.0.0.1 }
end;

procedure TIPAddressEdit.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysIPAddress32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TIPAddressEdit.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SendMessageW(HandleNeeded(), IPM_SETADDRESS, 0, Int64(FAddress));
end;

procedure TIPAddressEdit.SetAddressBytes(B1, B2, B3, B4: UInt8);
begin
  FAddress := (UInt32(B1) shl 24) or (UInt32(B2) shl 16) or (UInt32(B3) shl 8) or UInt32(B4);
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), IPM_SETADDRESS, 0, Int64(FAddress));
end;

function TIPAddressEdit.GetAddressBytes(out B1, B2, B3, B4: UInt8): Boolean;
var
  Val: UInt32;
begin
  Val := FAddress;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), IPM_GETADDRESS, 0, Int64(@Val));
  FAddress := Val;
  B1 := UInt8((Val shr 24) and $FF);
  B2 := UInt8((Val shr 16) and $FF);
  B3 := UInt8((Val shr 8) and $FF);
  B4 := UInt8(Val and $FF);
  Result := True;
end;

function TIPAddressEdit.GetAddressStr(): string;
var
  B1, B2, B3, B4: UInt8;
begin
  GetAddressBytes(B1, B2, B3, B4);
  Result := IpByteToStr(B1) + '.' + IpByteToStr(B2) + '.' + IpByteToStr(B3) + '.' + IpByteToStr(B4);
end;

procedure TIPAddressEdit.Clear;
begin
  FAddress := 0;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), IPM_CLEARADDRESS, 0, 0);
end;

function TIPAddressEdit.IsBlank(): Boolean;
begin
  if HandleNeeded() <> nil then
    Result := SendMessageW(HandleNeeded(), IPM_ISBLANK, 0, 0) <> 0
  else
    Result := (FAddress = 0);
end;

procedure TIPAddressEdit.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
begin
  if (ANm <> nil) and (ANm^.Code = IPN_FIELDCHANGED) then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TComboBoxEx }

constructor TComboBoxEx.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 180;
  Height := 240;
  FImages := nil;
  FItemIndex := -1;
  SetLength(FPendingText, 0);
  SetLength(FPendingImg, 0);
end;

procedure TComboBoxEx.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'ComboBoxEx32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or CBS_DROPDOWNLIST;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TComboBoxEx.SetImages(AValue: TImageList);
begin
  FImages := AValue;
  if (HandleNeeded() <> nil) and (FImages <> nil) and (FImages.Handle <> nil) then
    SendMessageW(HandleNeeded(), CBEM_SETIMAGELIST, 0, Int64(FImages.Handle));
end;

procedure TComboBoxEx.InsertNativeItem(const AText: string; AImgIdx: Int32);
var
  Item: TComboBoxExItemW;
  WT: TWideBuf;
begin
  if HandleNeeded() = nil then Exit;
  WT := Utf8ToWide(AText);
  Item.Mask := CBEIF_TEXT;
  if AImgIdx >= 0 then
    Item.Mask := Item.Mask or CBEIF_IMAGE or CBEIF_SELECTEDIMAGE;
  Item.Pad0 := 0;
  Item.IItem := -1;
  Item.PszText := WidePtr(WT);
  Item.CchTextMax := Length(WT);
  Item.IImage := AImgIdx;
  Item.ISelectedImage := AImgIdx;
  Item.IOverlay := 0;
  Item.IIndent := 0;
  Item.Pad1 := 0;
  Item.LParam := 0;
  SendMessageW(HandleNeeded(), CBEM_INSERTITEMW, 0, Int64(@Item));
end;

procedure TComboBoxEx.AfterCreateHandle;
var
  I: Int;
begin
  inherited AfterCreateHandle();
  if (FImages <> nil) and (FImages.Handle <> nil) then
    SendMessageW(HandleNeeded(), CBEM_SETIMAGELIST, 0, Int64(FImages.Handle));
  for I := 0 to Length(FPendingText) - 1 do
    InsertNativeItem(FPendingText[I], FPendingImg[I]);
  if FItemIndex >= 0 then
    SendMessageW(HandleNeeded(), CB_SETCURSEL, UInt64(FItemIndex), 0);
end;

function TComboBoxEx.AddItem(const AText: string; AImageIndex: Int32 = -1): Int32;
var
  N: Int;
begin
  N := Length(FPendingText);
  SetLength(FPendingText, N + 1);
  SetLength(FPendingImg, N + 1);
  FPendingText[N] := AText;
  FPendingImg[N] := AImageIndex;
  if HandleNeeded() <> nil then
    InsertNativeItem(AText, AImageIndex);
  Result := Int32(N);
end;

procedure TComboBoxEx.Clear;
begin
  SetLength(FPendingText, 0);
  SetLength(FPendingImg, 0);
  FItemIndex := -1;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), CB_RESETCONTENT, 0, 0);
end;

function TComboBoxEx.ItemCount(): Int32;
begin
  Result := Int32(Length(FPendingText));
end;

function TComboBoxEx.GetItemIndex(): Int32;
begin
  if HandleNeeded() <> nil then
    FItemIndex := Int32(SendMessageW(HandleNeeded(), CB_GETCURSEL, 0, 0));
  Result := FItemIndex;
end;

procedure TComboBoxEx.SetItemIndex(AValue: Int32);
begin
  FItemIndex := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), CB_SETCURSEL, UInt64(AValue), 0);
end;

procedure TComboBoxEx.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = CBN_SELCHANGE then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TReBar }

constructor TReBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 420;
  Height := 36;
  Align := alTop;
  SetLength(FBandTitles, 0);
  SetLength(FBandCtrls, 0);
  SetLength(FBandWidths, 0);
end;

procedure TReBar.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'ReBarWindow32';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN or RBS_VARHEIGHT or RBS_BANDBORDERS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TReBar.InsertNativeBand(const ATitle: string; ACtrl: TWinControl; AWidth: Int32);
var
  Rb: TReBarBandInfoW;
  WT: TWideBuf;
  ChHwnd: Pointer;
begin
  if HandleNeeded() = nil then Exit;
  ChHwnd := nil;
  if ACtrl <> nil then
  begin
    if ACtrl.Parent <> Self then ACtrl.Parent := Self;
    ChHwnd := ACtrl.HandleNeeded();
  end;
  WT := Utf8ToWide(ATitle);
  FillByte(Rb, SizeOf(TReBarBandInfoW), 0);
  Rb.CbSize := SizeOf(TReBarBandInfoW);
  Rb.FMask := RBBIM_STYLE or RBBIM_SIZE;
  if ATitle <> '' then Rb.FMask := Rb.FMask or RBBIM_TEXT;
  if ChHwnd <> nil then Rb.FMask := Rb.FMask or RBBIM_CHILD or RBBIM_CHILDSIZE;
  Rb.FStyle := RBBS_GRIPPERALWAYS;
  Rb.LpText := WidePtr(WT);
  Rb.Cch := UInt32(Length(WT));
  Rb.HwndChild := ChHwnd;
  Rb.CxMinChild := 60;
  if ACtrl <> nil then Rb.CyMinChild := UInt32(ScaleValue(ACtrl.Height))
  else Rb.CyMinChild := 26;
  Rb.Cx := UInt32(ScaleValue(AWidth));
  SendMessageW(HandleNeeded(), RB_INSERTBANDW, UInt64($FFFFFFFF), Int64(@Rb));
end;

procedure TReBar.AfterCreateHandle;
var
  I: Int;
begin
  inherited AfterCreateHandle();
  for I := 0 to Length(FBandCtrls) - 1 do
    InsertNativeBand(FBandTitles[I], FBandCtrls[I], FBandWidths[I]);
end;

function TReBar.AddBand(ACtrl: TWinControl; const ATitle: string = ''; AWidth: Int32 = 160): Int32;
var
  N: Int;
begin
  N := Length(FBandCtrls);
  SetLength(FBandTitles, N + 1);
  SetLength(FBandCtrls, N + 1);
  SetLength(FBandWidths, N + 1);
  FBandTitles[N] := ATitle;
  FBandCtrls[N] := ACtrl;
  FBandWidths[N] := AWidth;
  if ACtrl <> nil then ACtrl.Parent := Self;
  if HandleNeeded() <> nil then
    InsertNativeBand(ATitle, ACtrl, AWidth);
  Result := Int32(N);
end;

function TReBar.BandCount(): Int32;
begin
  Result := Int32(Length(FBandCtrls));
end;

{ TPager }

constructor TPager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 40;
  FChildCtrl := nil;
  FHorizontal := True;
end;

procedure TPager.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SysPager';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN;
  if FHorizontal then AStyle := AStyle or PGS_HORZ else AStyle := AStyle or PGS_VERT;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TPager.SetChildCtrl(AValue: TWinControl);
var
  CH: Pointer;
begin
  FChildCtrl := AValue;
  if (AValue <> nil) and (AValue.Parent <> Self) then
    AValue.Parent := Self;
  if HandleNeeded() <> nil then
  begin
    if AValue <> nil then CH := AValue.HandleNeeded() else CH := nil;
    SendMessageW(HandleNeeded(), PGM_SETCHILD, 0, Int64(CH));
    SendMessageW(HandleNeeded(), PGM_RECALCSIZE, 0, 0);
  end;
end;

procedure TPager.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FChildCtrl <> nil then
  begin
    SendMessageW(HandleNeeded(), PGM_SETCHILD, 0, Int64(FChildCtrl.HandleNeeded()));
    SendMessageW(HandleNeeded(), PGM_RECALCSIZE, 0, 0);
  end;
end;

procedure TPager.RecalcSize;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), PGM_RECALCSIZE, 0, 0);
end;

end.
