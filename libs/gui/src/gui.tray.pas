{
  Blaise Windows x64 SDK - gui.tray
  Clean-room Win32 System Tray icon component (Shell_NotifyIconW) with
  strict Win64 976-byte NOTIFYICONDATAW alignment.
}
unit gui.tray;

interface

uses
  gui.win32,
  gui.classes;

const
  NIM_ADD = $00000000;
  NIM_MODIFY = $00000001;
  NIM_DELETE = $00000002;

  NIF_MESSAGE = $00000001;
  NIF_ICON = $00000002;
  NIF_TIP = $00000004;
  NIF_INFO = $00000010;

  NIIF_NONE = $00000000;
  NIIF_INFO = $00000001;
  NIIF_WARNING = $00000002;
  NIIF_ERROR = $00000003;

type
  TNotifyIconDataW = record
    CbSize: UInt32;
    Pad0: UInt32;
    HWnd: Pointer;
    UId: UInt32;
    UFlags: UInt32;
    UCallbackMessage: UInt32;
    Pad1: UInt32;
    HIcon: Pointer;
    SzTip: array[0..127] of UInt16;
    DwState: UInt32;
    DwStateMask: UInt32;
    SzInfo: array[0..255] of UInt16;
    UVersion: UInt32;
    SzInfoTitle: array[0..63] of UInt16;
    DwInfoFlags: UInt32;
    GuidItem: array[0..15] of UInt8;
    HBalloonIcon: Pointer;
  end;

  TTrayIcon = class (TComponent)
  private
    FOwnerHwnd: Pointer;
    FIconHandle: Pointer;
    FTip: string;
    FBalloonTitle: string;
    FBalloonText: string;
    FCallbackMsg: UInt32;
    FId: UInt32;
    FVisible: Boolean;
    procedure FillBase(out ADat: TNotifyIconDataW; AFlags: UInt32);
    procedure SetTip(const AValue: string);
    procedure SetVisible(AValue: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Show(): Boolean;
    function Hide(): Boolean;
    function UpdateTip(const ATip: string): Boolean;
    function ShowBalloon(const ATitle, AText: string; AFlags: UInt32 = NIIF_INFO): Boolean;
    property OwnerHwnd: Pointer read FOwnerHwnd write FOwnerHwnd;
    property IconHandle: Pointer read FIconHandle write FIconHandle;
    property Tip: string read FTip write SetTip;
    property BalloonTitle: string read FBalloonTitle write FBalloonTitle;
    property BalloonText: string read FBalloonText write FBalloonText;
    property CallbackMessage: UInt32 read FCallbackMsg write FCallbackMsg;
    property Visible: Boolean read FVisible write SetVisible;
  end;

implementation

function Shell_NotifyIconW(ADwMessage: UInt32; ALpData: Pointer): Int32; cdecl;
external 'shell32' name 'Shell_NotifyIconW';

var
  GNextTrayId: UInt32 = 1001;

procedure CopyWideFixed(const ASrc: string; ADst: Pointer; AMaxChars: Int);
var
  W: TWideBuf;
  I, Lim: Int;
begin
  for I := 0 to AMaxChars - 1 do
    PUInt16(ADst + I * 2)^ := 0;
  if ASrc = '' then Exit;
  W := Utf8ToWide(ASrc);
  Lim := Length(W);
  if Lim > AMaxChars - 1 then Lim := AMaxChars - 1;
  for I := 0 to Lim - 1 do
    PUInt16(ADst + I * 2)^ := W[I];
  PUInt16(ADst + Lim * 2)^ := 0;
end;

constructor TTrayIcon.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FId := GNextTrayId;
  Inc(GNextTrayId);
  FOwnerHwnd := nil;
  FIconHandle := nil;
  FTip := '';
  FBalloonTitle := '';
  FBalloonText := '';
  FCallbackMsg := $8000 + 201; { WM_APP + 201 }
  FVisible := False;
end;

destructor TTrayIcon.Destroy;
begin
  if FVisible then
    Hide();
  inherited Destroy();
end;

procedure TTrayIcon.FillBase(out ADat: TNotifyIconDataW; AFlags: UInt32);
var
  I: Int;
begin
  ADat.CbSize := SizeOf(TNotifyIconDataW);
  ADat.Pad0 := 0;
  ADat.HWnd := FOwnerHwnd;
  ADat.UId := FId;
  ADat.UFlags := AFlags;
  ADat.UCallbackMessage := FCallbackMsg;
  ADat.Pad1 := 0;
  if FIconHandle <> nil then
    ADat.HIcon := FIconHandle
  else
    ADat.HIcon := LoadIconW(nil, UInt64(IDI_APPLICATION));
  CopyWideFixed(FTip, @ADat.SzTip[0], 128);
  ADat.DwState := 0;
  ADat.DwStateMask := 0;
  for I := 0 to 255 do ADat.SzInfo[I] := 0;
  ADat.UVersion := 0;
  for I := 0 to 63 do ADat.SzInfoTitle[I] := 0;
  ADat.DwInfoFlags := 0;
  for I := 0 to 15 do ADat.GuidItem[I] := 0;
  ADat.HBalloonIcon := nil;
end;

procedure TTrayIcon.SetTip(const AValue: string);
begin
  FTip := AValue;
  if FVisible then
    UpdateTip(AValue);
end;

procedure TTrayIcon.SetVisible(AValue: Boolean);
begin
  if AValue then Show()
  else Hide();
end;

function TTrayIcon.Show(): Boolean;
var
  Dat: TNotifyIconDataW;
begin
  if FVisible then Exit(True);
  FillBase(Dat, NIF_MESSAGE or NIF_ICON or NIF_TIP);
  Result := (Shell_NotifyIconW(NIM_ADD, @Dat) <> 0);
  if Result then FVisible := True;
end;

function TTrayIcon.Hide(): Boolean;
var
  Dat: TNotifyIconDataW;
begin
  if not FVisible then Exit(True);
  FillBase(Dat, 0);
  Result := (Shell_NotifyIconW(NIM_DELETE, @Dat) <> 0);
  FVisible := False;
end;

function TTrayIcon.UpdateTip(const ATip: string): Boolean;
var
  Dat: TNotifyIconDataW;
begin
  FTip := ATip;
  if not FVisible then Exit(False);
  FillBase(Dat, NIF_TIP);
  Result := (Shell_NotifyIconW(NIM_MODIFY, @Dat) <> 0);
end;

function TTrayIcon.ShowBalloon(const ATitle, AText: string; AFlags: UInt32 = NIIF_INFO): Boolean;
var
  Dat: TNotifyIconDataW;
begin
  FBalloonTitle := ATitle;
  FBalloonText := AText;
  if not FVisible then Exit(False);
  FillBase(Dat, NIF_INFO);
  CopyWideFixed(ATitle, @Dat.SzInfoTitle[0], 64);
  CopyWideFixed(AText, @Dat.SzInfo[0], 256);
  Dat.DwInfoFlags := AFlags;
  Result := (Shell_NotifyIconW(NIM_MODIFY, @Dat) <> 0);
end;

end.
