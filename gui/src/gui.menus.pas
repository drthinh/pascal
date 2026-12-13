{
  GUI Menus - Object Pascal TMenuItem, TMainMenu & TPopupMenu
}
unit gui.menus;

interface

uses
  gui.win32,
  gui.classes;

type
  TMenuItem = class(TComponent)
  private
    FCaption: string;
    FChecked: Boolean;
    FEnabled: Boolean;
    FCommandId: UInt32;
    FPopupHandle: Pointer;
    FParentMenuHandle: Pointer;
    FChildren: array of TMenuItem;
    FOnClick: TNotifyEvent;
    procedure SetChecked(AValue: Boolean);
    procedure SetEnabled(AValue: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    function AddItem(const ACaption: string; AOnClick: TNotifyEvent = nil): TMenuItem;
    function AddSubMenu(const ACaption: string): TMenuItem;
    procedure AddSeparator;
    function FindByCommand(ACmdId: UInt32): TMenuItem;
    procedure Click;
    property Caption: string read FCaption write FCaption;
    property Checked: Boolean read FChecked write SetChecked;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property CommandId: UInt32 read FCommandId;
    property PopupHandle: Pointer read FPopupHandle;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;

  TMainMenu = class(TComponent)
  private
    FHandle: Pointer;
    FRootItems: array of TMenuItem;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddMenu(const ACaption: string): TMenuItem;
    function FindByCommand(ACmdId: UInt32): TMenuItem;
    function DispatchCommand(ACmdId: UInt32): Boolean;
    property Handle: Pointer read FHandle;
  end;

  TPopupMenu = class(TComponent)
  private
    FHandle: Pointer;
    FRootItems: array of TMenuItem;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddItem(const ACaption: string; AOnClick: TNotifyEvent = nil): TMenuItem;
    procedure AddSeparator;
    procedure Popup(AOwnerHwnd: Pointer; AX, AY: Int32);
    function DispatchCommand(ACmdId: UInt32): Boolean;
    property Handle: Pointer read FHandle;
  end;

implementation

var
  GNextMenuCmdId: UInt32 = 10000;

function AllocMenuCmdId(): UInt32;
begin
  Result := GNextMenuCmdId;
  Inc(GNextMenuCmdId);
end;

{ TMenuItem }

constructor TMenuItem.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEnabled := True;
  FChecked := False;
  FCommandId := AllocMenuCmdId();
  FPopupHandle := nil;
  FParentMenuHandle := nil;
end;

function TMenuItem.AddItem(const ACaption: string; AOnClick: TNotifyEvent = nil): TMenuItem;
var
  W: TWideBuf;
  N: Int;
begin
  if FPopupHandle = nil then
    FPopupHandle := CreatePopupMenu();
  Result := TMenuItem.Create(Self);
  Result.FCaption := ACaption;
  Result.FOnClick := AOnClick;
  Result.FParentMenuHandle := FPopupHandle;
  N := Length(FChildren);
  SetLength(FChildren, N + 1);
  FChildren[N] := Result;
  W := Utf8ToWide(ACaption);
  AppendMenuW(FPopupHandle, MF_STRING, UInt64(Result.FCommandId), WidePtr(W));
end;

function TMenuItem.AddSubMenu(const ACaption: string): TMenuItem;
var
  W: TWideBuf;
  N: Int;
begin
  if FPopupHandle = nil then
    FPopupHandle := CreatePopupMenu();
  Result := TMenuItem.Create(Self);
  Result.FCaption := ACaption;
  Result.FPopupHandle := CreatePopupMenu();
  Result.FParentMenuHandle := FPopupHandle;
  N := Length(FChildren);
  SetLength(FChildren, N + 1);
  FChildren[N] := Result;
  W := Utf8ToWide(ACaption);
  AppendMenuW(FPopupHandle, MF_POPUP, UInt64(Result.FPopupHandle), WidePtr(W));
end;

procedure TMenuItem.AddSeparator;
begin
  if FPopupHandle = nil then
    FPopupHandle := CreatePopupMenu();
  AppendMenuW(FPopupHandle, MF_SEPARATOR, 0, nil);
end;

procedure TMenuItem.SetChecked(AValue: Boolean);
var
  Flags: UInt32;
begin
  FChecked := AValue;
  if FParentMenuHandle <> nil then
  begin
    if AValue then Flags := MF_CHECKED else Flags := 0;
    CheckMenuItem(FParentMenuHandle, FCommandId, MF_BYCOMMAND or Flags);
  end;
end;

procedure TMenuItem.SetEnabled(AValue: Boolean);
var
  Flags: UInt32;
begin
  FEnabled := AValue;
  if FParentMenuHandle <> nil then
  begin
    if AValue then Flags := 0 else Flags := MF_GRAYED;
    EnableMenuItem(FParentMenuHandle, FCommandId, MF_BYCOMMAND or Flags);
  end;
end;

function TMenuItem.FindByCommand(ACmdId: UInt32): TMenuItem;
var
  I: Int;
  Sub: TMenuItem;
begin
  if (FPopupHandle = nil) and (FCommandId = ACmdId) then
    Exit(Self);
  for I := 0 to Length(FChildren) - 1 do
  begin
    Sub := FChildren[I].FindByCommand(ACmdId);
    if Sub <> nil then Exit(Sub);
  end;
  Result := nil;
end;

procedure TMenuItem.Click;
var
  Ev: TNotifyEvent;
begin
  if not FEnabled then Exit;
  Ev := FOnClick;
  if Assigned(Ev) then
    Ev(Self);
end;

{ TMainMenu }

constructor TMainMenu.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FHandle := CreateMenu();
end;

destructor TMainMenu.Destroy;
begin
  SetLength(FRootItems, 0);
  if FHandle <> nil then
    DestroyMenu(FHandle);
  FHandle := nil;
  inherited Destroy();
end;

function TMainMenu.AddMenu(const ACaption: string): TMenuItem;
var
  W: TWideBuf;
  N: Int;
begin
  Result := TMenuItem.Create(Self);
  Result.FCaption := ACaption;
  Result.FPopupHandle := CreatePopupMenu();
  Result.FParentMenuHandle := FHandle;
  N := Length(FRootItems);
  SetLength(FRootItems, N + 1);
  FRootItems[N] := Result;
  W := Utf8ToWide(ACaption);
  AppendMenuW(FHandle, MF_POPUP, UInt64(Result.FPopupHandle), WidePtr(W));
end;

function TMainMenu.FindByCommand(ACmdId: UInt32): TMenuItem;
var
  I: Int;
  Found: TMenuItem;
begin
  for I := 0 to Length(FRootItems) - 1 do
  begin
    Found := FRootItems[I].FindByCommand(ACmdId);
    if Found <> nil then Exit(Found);
  end;
  Result := nil;
end;

function TMainMenu.DispatchCommand(ACmdId: UInt32): Boolean;
var
  Item: TMenuItem;
begin
  Item := FindByCommand(ACmdId);
  if Item <> nil then
  begin
    Item.Click();
    Exit(True);
  end;
  Result := False;
end;

{ TPopupMenu }

constructor TPopupMenu.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FHandle := CreatePopupMenu();
end;

destructor TPopupMenu.Destroy;
begin
  SetLength(FRootItems, 0);
  if FHandle <> nil then
    DestroyMenu(FHandle);
  FHandle := nil;
  inherited Destroy();
end;

function TPopupMenu.AddItem(const ACaption: string; AOnClick: TNotifyEvent = nil): TMenuItem;
var
  W: TWideBuf;
  N: Int;
begin
  Result := TMenuItem.Create(Self);
  Result.FCaption := ACaption;
  Result.FOnClick := AOnClick;
  Result.FParentMenuHandle := FHandle;
  N := Length(FRootItems);
  SetLength(FRootItems, N + 1);
  FRootItems[N] := Result;
  W := Utf8ToWide(ACaption);
  AppendMenuW(FHandle, MF_STRING, UInt64(Result.FCommandId), WidePtr(W));
end;

procedure TPopupMenu.AddSeparator;
begin
  if FHandle <> nil then
    AppendMenuW(FHandle, MF_SEPARATOR, 0, nil);
end;

procedure TPopupMenu.Popup(AOwnerHwnd: Pointer; AX, AY: Int32);
begin
  if FHandle <> nil then
    TrackPopupMenu(FHandle, TPM_LEFTALIGN or TPM_RIGHTBUTTON, AX, AY, 0, AOwnerHwnd, nil);
end;

function TPopupMenu.DispatchCommand(ACmdId: UInt32): Boolean;
var
  I: Int;
  Found: TMenuItem;
begin
  for I := 0 to Length(FRootItems) - 1 do
  begin
    Found := FRootItems[I].FindByCommand(ACmdId);
    if Found <> nil then
    begin
      Found.Click();
      Exit(True);
    end;
  end;
  Result := False;
end;

end.
