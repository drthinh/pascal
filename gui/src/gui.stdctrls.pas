{
  GUI StdCtrls - Object Pascal Standard Controls:
  TLabel, TButton, TCheckBox, TRadioButton, TGroupBox, TEdit, TMemo, TListBox,
  TComboBox, TScrollBar, TStaticText
}
unit gui.stdctrls;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus;

type
  TComboBoxStyle = (csDropDown, csSimple, csDropDownList);
  TScrollBarKind = (sbHorizontal, sbVertical);
  TStaticBorderStyle = (sbsNone, sbsSingle, sbsSunken);

  TLabel = class(TWinControl)
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TButton = class(TWinControl)
  private
    FDefault: Boolean;
    FCancel: Boolean;
    FModalResult: Int32;
    FElevationRequired: Boolean;
    procedure SetDefault(AValue: Boolean);
    procedure SetElevationRequired(AValue: Boolean);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
    property Default: Boolean read FDefault write SetDefault;
    property Cancel: Boolean read FCancel write FCancel;
    property ModalResult: Int32 read FModalResult write FModalResult;
    property ElevationRequired: Boolean read FElevationRequired write SetElevationRequired;
  end;

  TSplitButton = class(TButton)
  private
    FDropDownMenu: TPopupMenu;
    FOnDropDown: TNotifyEvent;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    property DropDownMenu: TPopupMenu read FDropDownMenu write FDropDownMenu;
    property OnDropDown: TNotifyEvent read FOnDropDown write FOnDropDown;
  end;

  TCommandLink = class(TButton)
  private
    FNote: string;
    procedure SetNote(const AValue: string);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    property Note: string read FNote write SetNote;
  end;

  TCheckBox = class(TWinControl)
  private
    FChecked: Boolean;
    function GetChecked(): Boolean;
    procedure SetChecked(AValue: Boolean);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    property Checked: Boolean read GetChecked write SetChecked;
  end;

  TRadioButton = class(TWinControl)
  private
    FChecked: Boolean;
    FGroupStart: Boolean;
    function GetChecked(): Boolean;
    procedure SetChecked(AValue: Boolean);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    property Checked: Boolean read GetChecked write SetChecked;
    property GroupStart: Boolean read FGroupStart write FGroupStart;
  end;

  TGroupBox = class(TWinControl)
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TEdit = class(TWinControl)
  private
    FReadOnly: Boolean;
    FMaxLength: Int32;
    FPasswordChar: string;
    FTextHint: string;
    FOnChange: TNotifyEvent;
    procedure SetReadOnly(AValue: Boolean);
    procedure SetMaxLength(AValue: Int32);
    procedure SetTextHint(const AValue: string);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    function GetValidationValue(): string; override;
    procedure Clear;
    procedure SelectAll;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    property MaxLength: Int32 read FMaxLength write SetMaxLength;
    property PasswordChar: string read FPasswordChar write FPasswordChar;
    property TextHint: string read FTextHint write SetTextHint;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TMemo = class(TWinControl)
  private
    FReadOnly: Boolean;
    FWordWrap: Boolean;
    FOnChange: TNotifyEvent;
    procedure SetReadOnly(AValue: Boolean);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    function GetValidationValue(): string; override;
    procedure Clear;
    procedure Append(const ALine: string);
    procedure SelectAll;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    property WordWrap: Boolean read FWordWrap write FWordWrap;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TListBox = class;
  TListBoxItems = class(TStringItems)
  private
    [Weak] FListBox: TListBox;
  public
    constructor Create(AListBox: TListBox);
    procedure SyncToHandle;
    function Add(const S: string): Int32; override;
    procedure Clear; override;
    function Count(): Int32; override;
    function GetString(AIndex: Int32): string; override;
  end;

  TListBox = class(TWinControl)
  private
    FItems: TListBoxItems;
    FMultiSelect: Boolean;
    function GetItemIndex(): Int32;
    procedure SetItemIndex(AValue: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetSelected(AIndex: Int32): Boolean;
    procedure SetSelected(AIndex: Int32; AValue: Boolean);
    property Items: TListBoxItems read FItems;
    property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    property MultiSelect: Boolean read FMultiSelect write FMultiSelect;
  end;

  TComboBox = class;
  TComboBoxItems = class(TStringItems)
  private
    [Weak] FComboBox: TComboBox;
  public
    constructor Create(AComboBox: TComboBox);
    function Add(const S: string): Int32; override;
    procedure Clear; override;
    function Count(): Int32; override;
    function GetString(AIndex: Int32): string; override;
  end;

  TComboBox = class(TWinControl)
  private
    FItems: TComboBoxItems;
    FPendingIndex: Int32;
    FStyle: TComboBoxStyle;
    FOnChange: TNotifyEvent;
    function GetItemIndex(): Int32;
    procedure SetItemIndex(AValue: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetValidationValue(): string; override;
    property Items: TComboBoxItems read FItems;
    property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    property DropDownStyle: TComboBoxStyle read FStyle write FStyle;
    property Style: TComboBoxStyle read FStyle write FStyle;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TScrollBar = class(TWinControl)
  private
    FKind: TScrollBarKind;
    FMin: Int32;
    FMax: Int32;
    FPosition: Int32;
    FPageSize: Int32;
    FSmallChange: Int32;
    FLargeChange: Int32;
    FOnChange: TNotifyEvent;
    procedure SyncScrollInfo;
    procedure SetKind(AValue: TScrollBarKind);
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    procedure SetPosition(AValue: Int32);
    procedure SetPageSize(AValue: Int32);
    procedure HandleScrollEvent(ACode, AThumbPos: Int32);
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleHScrollCode(ACode, AThumbPos: Int32); override;
    procedure HandleVScrollCode(ACode, AThumbPos: Int32); override;
  public
    constructor Create(AOwner: TComponent); override;
    property Kind: TScrollBarKind read FKind write SetKind;
    property Min: Int32 read FMin write SetMin;
    property Max: Int32 read FMax write SetMax;
    property Position: Int32 read FPosition write SetPosition;
    property PageSize: Int32 read FPageSize write SetPageSize;
    property SmallChange: Int32 read FSmallChange write FSmallChange;
    property LargeChange: Int32 read FLargeChange write FLargeChange;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TStaticText = class(TWinControl)
  private
    FBorderStyle: TStaticBorderStyle;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
  public
    constructor Create(AOwner: TComponent); override;
    property BorderStyle: TStaticBorderStyle read FBorderStyle write FBorderStyle;
  end;

implementation

{ TLabel }

constructor TLabel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 80;
  Height := 18;
end;

procedure TLabel.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'STATIC';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or SS_LEFT or SS_NOPREFIX;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

{ TButton }

constructor TButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 88;
  Height := 28;
  FDefault := False;
  FCancel := False;
  FModalResult := mrNone;
  FElevationRequired := False;
end;

procedure TButton.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'BUTTON';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or BS_PUSHBUTTON or BS_NOTIFY;
  if FDefault then AStyle := AStyle or BS_DEFPUSHBUTTON;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TButton.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FElevationRequired then
    SendMessageW(HandleNeeded(), BCM_SETSHIELD, 0, 1);
end;

procedure TButton.SetElevationRequired(AValue: Boolean);
var
  Sh: Int64;
begin
  FElevationRequired := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue then Sh := 1 else Sh := 0;
    SendMessageW(HandleNeeded(), BCM_SETSHIELD, 0, Sh);
  end;
end;

procedure TButton.SetDefault(AValue: Boolean);
var
  St: Int64;
begin
  FDefault := AValue;
  if HandleNeeded() <> nil then
  begin
    St := GetWindowLongPtrW(HandleNeeded(), GWL_STYLE);
    if AValue then St := St or Int64(BS_DEFPUSHBUTTON)
    else St := St and (not Int64(BS_DEFPUSHBUTTON));
    SetWindowLongPtrW(HandleNeeded(), GWL_STYLE, St);
  end;
end;

procedure TButton.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = BN_CLICKED then
  begin
    if FModalResult <> mrNone then
      NotifyParentModalResult(FModalResult);
    Ev := OnClick;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANotifyCode = BN_SETFOCUS then
    DoEnter()
  else if ANotifyCode = BN_KILLFOCUS then
    DoExit();
end;

procedure TButton.Click;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), BM_CLICK, 0, 0)
  else
    inherited Click();
end;

{ TSplitButton }

constructor TSplitButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 120;
  Height := 28;
  FDropDownMenu := nil;
end;

procedure TSplitButton.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'BUTTON';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or BS_SPLITBUTTON;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TSplitButton.HandleNotify(ANm: PNMHdr);
var
  Ev: TNotifyEvent;
  RC: TRect;
begin
  if (ANm <> nil) and (ANm^.Code = BCN_DROPDOWN) then
  begin
    Ev := FOnDropDown;
    if Assigned(Ev) then Ev(Self);
    if (FDropDownMenu <> nil) and (HandleNeeded() <> nil) then
    begin
      GetWindowRect(HandleNeeded(), @RC);
      FDropDownMenu.Popup(HandleNeeded(), RC.Left, RC.Bottom);
    end;
  end;
end;

{ TCommandLink }

constructor TCommandLink.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 260;
  Height := 64;
  FNote := '';
end;

procedure TCommandLink.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'BUTTON';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or BS_COMMANDLINK;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TCommandLink.AfterCreateHandle;
var
  W: TWideBuf;
begin
  inherited AfterCreateHandle();
  if FNote <> '' then
  begin
    W := Utf8ToWide(FNote);
    SendMessageW(HandleNeeded(), BCM_SETNOTE, 0, Int64(WidePtr(W)));
  end;
end;

procedure TCommandLink.SetNote(const AValue: string);
var
  W: TWideBuf;
begin
  FNote := AValue;
  if HandleNeeded() <> nil then
  begin
    W := Utf8ToWide(FNote);
    SendMessageW(HandleNeeded(), BCM_SETNOTE, 0, Int64(WidePtr(W)));
  end;
end;

{ TCheckBox }

constructor TCheckBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 110;
  Height := 22;
  FChecked := False;
end;

procedure TCheckBox.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'BUTTON';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or BS_AUTOCHECKBOX;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TCheckBox.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FChecked then
    SendMessageW(HandleNeeded(), BM_SETCHECK, BST_CHECKED, 0);
end;

function TCheckBox.GetChecked(): Boolean;
begin
  if HandleNeeded() <> nil then
    FChecked := SendMessageW(HandleNeeded(), BM_GETCHECK, 0, 0) = BST_CHECKED;
  Result := FChecked;
end;

procedure TCheckBox.SetChecked(AValue: Boolean);
var
  St: UInt64;
begin
  FChecked := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue then St := BST_CHECKED else St := BST_UNCHECKED;
    SendMessageW(HandleNeeded(), BM_SETCHECK, St, 0);
  end;
end;

procedure TCheckBox.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = BN_CLICKED then
  begin
    Ev := OnClick;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TRadioButton }

constructor TRadioButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 120;
  Height := 22;
  FChecked := False;
  FGroupStart := False;
end;

procedure TRadioButton.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'BUTTON';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or BS_AUTORADIOBUTTON;
  if FGroupStart then AStyle := AStyle or WS_GROUP;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TRadioButton.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FChecked then
    SendMessageW(HandleNeeded(), BM_SETCHECK, BST_CHECKED, 0);
end;

function TRadioButton.GetChecked(): Boolean;
begin
  if HandleNeeded() <> nil then
    FChecked := SendMessageW(HandleNeeded(), BM_GETCHECK, 0, 0) = BST_CHECKED;
  Result := FChecked;
end;

procedure TRadioButton.SetChecked(AValue: Boolean);
var
  St: UInt64;
begin
  FChecked := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue then St := BST_CHECKED else St := BST_UNCHECKED;
    SendMessageW(HandleNeeded(), BM_SETCHECK, St, 0);
  end;
end;

procedure TRadioButton.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = BN_CLICKED then
  begin
    Ev := OnClick;
    if Assigned(Ev) then Ev(Self);
  end;
end;

{ TGroupBox }

constructor TGroupBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 120;
end;

procedure TGroupBox.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'BUTTON';
  AExStyle := WS_EX_CONTROLPARENT;
  AStyle := WS_CHILD or WS_VISIBLE or WS_CLIPCHILDREN or BS_GROUPBOX;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

{ TEdit }

constructor TEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 24;
  FReadOnly := False;
  FMaxLength := 0;
  FPasswordChar := '';
  FTextHint := '';
end;

procedure TEdit.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'EDIT';
  AExStyle := WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or ES_LEFT or ES_AUTOHSCROLL;
  if FReadOnly then AStyle := AStyle or ES_READONLY;
  if FPasswordChar <> '' then AStyle := AStyle or ES_PASSWORD;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TEdit.AfterCreateHandle;
var
  W: TWideBuf;
begin
  inherited AfterCreateHandle();
  if FMaxLength > 0 then
    SendMessageW(HandleNeeded(), EM_SETLIMITTEXT, UInt64(FMaxLength), 0);
  if FTextHint <> '' then
  begin
    W := Utf8ToWide(FTextHint);
    SendMessageW(HandleNeeded(), EM_SETCUEBANNER, 1, Int64(WidePtr(W)));
  end;
end;

procedure TEdit.SetTextHint(const AValue: string);
var
  W: TWideBuf;
begin
  FTextHint := AValue;
  if HandleNeeded() <> nil then
  begin
    W := Utf8ToWide(FTextHint);
    SendMessageW(HandleNeeded(), EM_SETCUEBANNER, 1, Int64(WidePtr(W)));
  end;
end;

procedure TEdit.SetReadOnly(AValue: Boolean);
var
  RO: UInt64;
begin
  FReadOnly := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue then RO := 1 else RO := 0;
    SendMessageW(HandleNeeded(), EM_SETREADONLY, RO, 0);
  end;
end;

procedure TEdit.SetMaxLength(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  FMaxLength := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), EM_SETLIMITTEXT, UInt64(AValue), 0);
end;

procedure TEdit.Clear;
begin
  Text := '';
end;

function TEdit.GetValidationValue(): string;
begin
  Result := Text;
end;

procedure TEdit.SelectAll;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), EM_SETSEL, 0, -1);
end;

procedure TEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = EN_CHANGE then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANotifyCode = EN_SETFOCUS then
    DoEnter()
  else if ANotifyCode = EN_KILLFOCUS then
    DoExit();
end;

{ TMemo }

constructor TMemo.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  Height := 160;
  FReadOnly := False;
  FWordWrap := False;
end;

procedure TMemo.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'EDIT';
  AExStyle := WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_VSCROLL or
            ES_LEFT or ES_MULTILINE or ES_AUTOVSCROLL or ES_WANTRETURN;
  if not FWordWrap then
    AStyle := AStyle or WS_HSCROLL or ES_AUTOHSCROLL;
  if FReadOnly then AStyle := AStyle or ES_READONLY;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TMemo.SetReadOnly(AValue: Boolean);
var
  RO: UInt64;
begin
  FReadOnly := AValue;
  if HandleNeeded() <> nil then
  begin
    if AValue then RO := 1 else RO := 0;
    SendMessageW(HandleNeeded(), EM_SETREADONLY, RO, 0);
  end;
end;

procedure TMemo.Clear;
begin
  Text := '';
end;

function TMemo.GetValidationValue(): string;
begin
  Result := Text;
end;

procedure TMemo.Append(const ALine: string);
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

procedure TMemo.SelectAll;
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), EM_SETSEL, 0, -1);
end;

procedure TMemo.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = EN_CHANGE then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANotifyCode = EN_SETFOCUS then
    DoEnter()
  else if ANotifyCode = EN_KILLFOCUS then
    DoExit();
end;

{ TListBoxItems & TListBox }

constructor TListBoxItems.Create(AListBox: TListBox);
begin
  inherited Create();
  FListBox := AListBox;
end;

procedure TListBoxItems.SyncToHandle;
var
  I, Cnt: Int32;
  W: TWideBuf;
  H: Pointer;
begin
  if FListBox = nil then Exit;
  H := FListBox.HandleNeeded();
  if H = nil then Exit;
  Cnt := inherited Count();
  for I := 0 to Cnt - 1 do
  begin
    W := Utf8ToWide(inherited GetString(I));
    SendMessageW(H, LB_ADDSTRING, 0, Int64(WidePtr(W)));
  end;
end;

function TListBoxItems.Add(const S: string): Int32;
var
  W: TWideBuf;
begin
  Result := inherited Add(S);
  if (FListBox <> nil) and (FListBox.HandleNeeded() <> nil) then
  begin
    W := Utf8ToWide(S);
    Result := Int32(SendMessageW(FListBox.HandleNeeded(), LB_ADDSTRING, 0, Int64(WidePtr(W))));
  end;
end;

procedure TListBoxItems.Clear;
begin
  inherited Clear();
  if (FListBox <> nil) and (FListBox.HandleNeeded() <> nil) then
    SendMessageW(FListBox.HandleNeeded(), LB_RESETCONTENT, 0, 0);
end;

function TListBoxItems.Count(): Int32;
begin
  if (FListBox <> nil) and (FListBox.HandleNeeded() <> nil) then
    Exit(Int32(SendMessageW(FListBox.HandleNeeded(), LB_GETCOUNT, 0, 0)));
  Result := inherited Count();
end;

function TListBoxItems.GetString(AIndex: Int32): string;
var
  H: Pointer;
  Len: Int32;
  Buf: TWideBuf;
begin
  H := nil;
  if FListBox <> nil then H := FListBox.HandleNeeded();
  if H = nil then Exit(inherited GetString(AIndex));
  Len := Int32(SendMessageW(H, LB_GETTEXTLEN, UInt64(AIndex), 0));
  if Len <= 0 then Exit('');
  SetLength(Buf, Len + 1);
  Len := Int32(SendMessageW(H, LB_GETTEXT, UInt64(AIndex), Int64(@Buf[0])));
  Result := WideToUtf8(@Buf[0], Len);
end;

constructor TListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 140;
  FMultiSelect := False;
  FItems := TListBoxItems.Create(Self);
end;

destructor TListBox.Destroy;
begin
  FItems.Free();
  inherited Destroy();
end;

procedure TListBox.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'LISTBOX';
  AExStyle := WS_EX_CLIENTEDGE;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_VSCROLL or
            LBS_NOTIFY or LBS_NOINTEGRALHEIGHT;
  if FMultiSelect then
    AStyle := AStyle or LBS_MULTIPLESEL or LBS_EXTENDEDSEL;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

function TListBox.GetSelected(AIndex: Int32): Boolean;
begin
  if HandleNeeded() = nil then Exit(False);
  Result := Int32(SendMessageW(HandleNeeded(), LB_GETSEL, UInt64(AIndex), 0)) > 0;
end;

procedure TListBox.SetSelected(AIndex: Int32; AValue: Boolean);
begin
  if HandleNeeded() = nil then Exit;
  if AValue then
    SendMessageW(HandleNeeded(), LB_SETSEL, 1, Int64(AIndex))
  else
    SendMessageW(HandleNeeded(), LB_SETSEL, 0, Int64(AIndex));
end;

procedure TListBox.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  FItems.SyncToHandle();
end;

function TListBox.GetItemIndex(): Int32;
begin
  if HandleNeeded() = nil then Exit(-1);
  Result := Int32(SendMessageW(HandleNeeded(), LB_GETCURSEL, 0, 0));
end;

procedure TListBox.SetItemIndex(AValue: Int32);
begin
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), LB_SETCURSEL, UInt64(AValue), 0);
end;

procedure TListBox.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = LBN_SELCHANGE then
  begin
    Ev := OnClick;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANotifyCode = LBN_SETFOCUS then
    DoEnter()
  else if ANotifyCode = LBN_KILLFOCUS then
    DoExit();
end;

{ TComboBoxItems & TComboBox }

constructor TComboBoxItems.Create(AComboBox: TComboBox);
begin
  inherited Create();
  FComboBox := AComboBox;
end;

function TComboBoxItems.Add(const S: string): Int32;
var
  W: TWideBuf;
begin
  Result := inherited Add(S);
  if (FComboBox <> nil) and (FComboBox.HandleNeeded() <> nil) then
  begin
    W := Utf8ToWide(S);
    Result := Int32(SendMessageW(FComboBox.HandleNeeded(), CB_ADDSTRING, 0, Int64(WidePtr(W))));
  end;
end;

procedure TComboBoxItems.Clear;
begin
  inherited Clear();
  if (FComboBox <> nil) and (FComboBox.HandleNeeded() <> nil) then
    SendMessageW(FComboBox.HandleNeeded(), CB_RESETCONTENT, 0, 0);
end;

function TComboBoxItems.Count(): Int32;
begin
  if (FComboBox <> nil) and (FComboBox.HandleNeeded() <> nil) then
    Exit(Int32(SendMessageW(FComboBox.HandleNeeded(), CB_GETCOUNT, 0, 0)));
  Result := inherited Count();
end;

function TComboBoxItems.GetString(AIndex: Int32): string;
var
  H: Pointer;
  Len: Int32;
  Buf: TWideBuf;
begin
  H := nil;
  if FComboBox <> nil then H := FComboBox.HandleNeeded();
  if H = nil then Exit(inherited GetString(AIndex));
  Len := Int32(SendMessageW(H, CB_GETLBTEXTLEN, UInt64(AIndex), 0));
  if Len <= 0 then Exit('');
  SetLength(Buf, Len + 1);
  Len := Int32(SendMessageW(H, CB_GETLBTEXT, UInt64(AIndex), Int64(@Buf[0])));
  Result := WideToUtf8(@Buf[0], Len);
end;

constructor TComboBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 24;
  FPendingIndex := -1;
  FStyle := csDropDownList;
  FItems := TComboBoxItems.Create(Self);
end;

destructor TComboBox.Destroy;
begin
  FItems.Free();
  inherited Destroy();
end;

procedure TComboBox.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
var
  Cbs: UInt32;
begin
  AClassName := 'COMBOBOX';
  AExStyle := 0;
  if FStyle = csDropDown then Cbs := CBS_DROPDOWN
  else if FStyle = csSimple then Cbs := CBS_SIMPLE
  else Cbs := CBS_DROPDOWNLIST;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_VSCROLL or
            Cbs or CBS_HASSTRINGS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TComboBox.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FPendingIndex >= 0 then
    SendMessageW(HandleNeeded(), CB_SETCURSEL, UInt64(FPendingIndex), 0);
end;

function TComboBox.GetValidationValue(): string;
var
  Idx: Int32;
begin
  Idx := ItemIndex;
  if (Idx >= 0) and (Idx < FItems.Count()) then
    Exit(FItems.GetString(Idx));
  Result := Text;
end;

function TComboBox.GetItemIndex(): Int32;
begin
  if HandleNeeded() = nil then Exit(FPendingIndex);
  Result := Int32(SendMessageW(HandleNeeded(), CB_GETCURSEL, 0, 0));
end;

procedure TComboBox.SetItemIndex(AValue: Int32);
begin
  FPendingIndex := AValue;
  if HandleNeeded() <> nil then
    SendMessageW(HandleNeeded(), CB_SETCURSEL, UInt64(AValue), 0);
end;

procedure TComboBox.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Ev: TNotifyEvent;
begin
  if ANotifyCode = CBN_SELCHANGE then
  begin
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANotifyCode = CBN_SETFOCUS then
    DoEnter()
  else if ANotifyCode = CBN_KILLFOCUS then
    DoExit();
end;

{ TScrollBar }

constructor TScrollBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 160;
  Height := 18;
  FKind := sbHorizontal;
  FMin := 0;
  FMax := 100;
  FPosition := 0;
  FPageSize := 10;
  FSmallChange := 1;
  FLargeChange := 10;
end;

procedure TScrollBar.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'SCROLLBAR';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP;
  if FKind = sbVertical then AStyle := AStyle or SBS_VERT
  else AStyle := AStyle or SBS_HORZ;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TScrollBar.SyncScrollInfo;
var
  Si: TScrollInfo;
begin
  if HandleNeeded() = nil then Exit;
  Si.CbSize := SizeOf(TScrollInfo);
  Si.FMask := SIF_RANGE or SIF_PAGE or SIF_POS;
  Si.NMin := FMin;
  Si.NMax := FMax;
  if FPageSize < 0 then Si.NPage := 0 else Si.NPage := UInt32(FPageSize);
  Si.NPos := FPosition;
  Si.NTrackPos := FPosition;
  SetScrollInfo(HandleNeeded(), SB_CTL, @Si, 1);
end;

procedure TScrollBar.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  SyncScrollInfo();
end;

procedure TScrollBar.SetKind(AValue: TScrollBarKind);
begin
  if FKind = AValue then Exit;
  FKind := AValue;
  if FKind = sbVertical then
  begin
    if Width > Height then SetBounds(Left, Top, 18, Width);
  end
  else
  begin
    if Height > Width then SetBounds(Left, Top, Height, 18);
  end;
end;

procedure TScrollBar.SetMin(AValue: Int32);
begin
  FMin := AValue;
  if FPosition < FMin then FPosition := FMin;
  SyncScrollInfo();
end;

procedure TScrollBar.SetMax(AValue: Int32);
begin
  FMax := AValue;
  if FPosition > FMax then FPosition := FMax;
  SyncScrollInfo();
end;

procedure TScrollBar.SetPosition(AValue: Int32);
begin
  if AValue < FMin then AValue := FMin;
  if AValue > FMax then AValue := FMax;
  FPosition := AValue;
  SyncScrollInfo();
end;

procedure TScrollBar.SetPageSize(AValue: Int32);
begin
  FPageSize := AValue;
  SyncScrollInfo();
end;

procedure TScrollBar.HandleScrollEvent(ACode, AThumbPos: Int32);
var
  NewPos: Int32;
  Ev: TNotifyEvent;
begin
  NewPos := FPosition;
  case ACode of
    SB_LINEUP: NewPos := FPosition - FSmallChange;
    SB_LINEDOWN: NewPos := FPosition + FSmallChange;
    SB_PAGEUP: NewPos := FPosition - FLargeChange;
    SB_PAGEDOWN: NewPos := FPosition + FLargeChange;
    SB_THUMBPOSITION, SB_THUMBTRACK: NewPos := AThumbPos;
  end;
  if NewPos < FMin then NewPos := FMin;
  if NewPos > FMax then NewPos := FMax;
  if NewPos <> FPosition then
  begin
    FPosition := NewPos;
    SyncScrollInfo();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TScrollBar.HandleHScrollCode(ACode, AThumbPos: Int32);
begin
  if FKind = sbHorizontal then HandleScrollEvent(ACode, AThumbPos);
end;

procedure TScrollBar.HandleVScrollCode(ACode, AThumbPos: Int32);
begin
  if FKind = sbVertical then HandleScrollEvent(ACode, AThumbPos);
end;

{ TStaticText }

constructor TStaticText.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 120;
  Height := 22;
  FBorderStyle := sbsSingle;
end;

procedure TStaticText.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'STATIC';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or SS_LEFT or SS_NOPREFIX;
  if FBorderStyle = sbsSingle then AStyle := AStyle or WS_BORDER
  else if FBorderStyle = sbsSunken then AStyle := AStyle or SS_SUNKEN;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

end.
