unit task_ui;

{ Shared icon button and resource icon helpers for Task Manager tabs. }

interface

uses
  gui.win32,
  gui.classes,
  gui.controls,
  gui.stdctrls,
  gui.comctrls;

const
  BM_SETIMAGE = $00F7;
  IMAGE_ICON = 1;
  ILD_NORMAL = $00000000;
  BS_ICON = $00000040;
  BS_PUSHBUTTON = $00000000;

function DestroyIconWin(AHIcon: Pointer): Int32; cdecl;
external 'user32' name 'DestroyIcon';

function LoadResIconSize(AResId: UInt16; ASize: Int32; out AOwnsHandle: Boolean): Pointer;
function LoadResIcon(AResId: UInt16): Pointer;

type
  { IconButton: TButton with BS_ICON style + crisp 24x24 resource HICON + Hint tooltip }
  TIconButton = class (TButton)
  private
    FIconResId: UInt16;
    FIconHandle: Pointer;
    FOwnsIcon: Boolean;
    procedure SetIconResId(AValue: UInt16);
    procedure ReleaseOwnIcon;
    procedure UpdateImage;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    property IconResId: UInt16 read FIconResId write SetIconResId;
  end;

function MakeIconBtn(AOwner: TComponent; AParent: TWinControl;
  AX, AY: Int32; AResId: UInt16; const AHint: string; AOnClick: TNotifyEvent): TIconButton;

implementation

function LoadResIconSize(AResId: UInt16; ASize: Int32; out AOwnsHandle: Boolean): Pointer;
var
  HMod: Pointer;
begin
  HMod := GetModuleHandleW(nil);
  Result := LoadImageW(HMod, Pointer(UInt64(AResId)), IMAGE_ICON, ASize, ASize, 0);
  if Result <> nil then
    AOwnsHandle := True
  else
  begin
    Result := LoadIconW(nil, UInt64(IDI_APPLICATION));
    AOwnsHandle := False;
  end;
end;

function LoadResIcon(AResId: UInt16): Pointer;
var
  OwnsDummy: Boolean;
begin
  Result := LoadResIconSize(AResId, 16, OwnsDummy);
end;

constructor TIconButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FIconResId := 0;
  FIconHandle := nil;
  FOwnsIcon := False;
  Width := 38;
  Height := 34;
  Caption := '';
  ShowHint := True;
  Cursor := crHandPoint;
end;

destructor TIconButton.Destroy;
begin
  OnClick := nil;
  ReleaseOwnIcon();
  inherited Destroy();
end;

procedure TIconButton.ReleaseOwnIcon;
begin
  if FOwnsIcon and (FIconHandle <> nil) then
    DestroyIconWin(FIconHandle);
  FIconHandle := nil;
  FOwnsIcon := False;
end;

procedure TIconButton.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  inherited GetWindowParams(AClassName, AExStyle, AStyle, AParentHwnd);
  AStyle := AStyle and (not UInt64(BS_PUSHBUTTON)) or UInt64(BS_ICON);
end;

procedure TIconButton.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  UpdateImage();
end;

procedure TIconButton.SetIconResId(AValue: UInt16);
begin
  if FIconResId = AValue then Exit;
  FIconResId := AValue;
  ReleaseOwnIcon();
  UpdateImage();
end;

procedure TIconButton.UpdateImage;
begin
  if HandleNeeded() = nil then Exit;
  if FIconResId <> 0 then
  begin
    if FIconHandle = nil then
      FIconHandle := LoadResIconSize(FIconResId, 24, FOwnsIcon);
    SendMessageW(HandleNeeded(), BM_SETIMAGE, UInt64(IMAGE_ICON), Int64(FIconHandle));
  end;
end;

function MakeIconBtn(AOwner: TComponent; AParent: TWinControl;
  AX, AY: Int32; AResId: UInt16; const AHint: string; AOnClick: TNotifyEvent): TIconButton;
begin
  Result := TIconButton.Create(AOwner);
  Result.Parent := AParent;
  Result.SetBounds(AX, AY, 38, 34);
  Result.IconResId := AResId;
  Result.Hint := AHint;
  Result.ShowHint := True;
  Result.Cursor := crHandPoint;
  Result.OnClick := AOnClick;
end;

end.
