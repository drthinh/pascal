{
  GUI Shell - Clean-Room Shell Utilities & System Tray Icon (shell32)
}
unit gui.shell;

interface

uses
  gui.win32,
  gui.classes,
  gui.controls;

const
  WM_TRAYICON = $8001;
  NIM_ADD    = $00000000;
  NIM_MODIFY = $00000001;
  NIM_DELETE = $00000002;

  NIF_MESSAGE = $00000001;
  NIF_ICON    = $00000002;
  NIF_TIP     = $00000004;
  NIF_INFO    = $00000010;

  NIIF_NONE    = $00000000;
  NIIF_INFO    = $00000001;
  NIIF_WARNING = $00000002;
  NIIF_ERROR   = $00000003;

type
  TNotifyIconDataW = record
    CbSize: UInt32;
    Pad0: UInt32;
    Hwnd: Pointer;
    UId: UInt32;
    UFlags: UInt32;
    UCallbackMessage: UInt32;
    Pad1: UInt32;
    HIcon: Pointer;
    SzTip: array[0..127] of UInt16;
    DwState: UInt32;
    DwStateMask: UInt32;
    SzInfo: array[0..255] of UInt16;
    UTimeoutOrVersion: UInt32;
    SzInfoTitle: array[0..63] of UInt16;
    DwInfoFlags: UInt32;
    GuidData0: UInt64;
    GuidData1: UInt64;
    HBalloonIcon: Pointer;
  end;

  TTrayIcon = class(TComponent)
  private
    FVisible: Boolean;
    FAdded: Boolean;
    FHint: string;
    FBalloonTitle: string;
    FBalloonHint: string;
    FIconHandle: Pointer;
    FId: UInt32;
    procedure SetVisible(AValue: Boolean);
    procedure SetHint(const AValue: string);
    procedure FillNid(var ANid: TNotifyIconDataW; AFlags: UInt32);
    procedure ApplyModify;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ShowBalloonHint;
    property Visible: Boolean read FVisible write SetVisible;
    property Hint: string read FHint write SetHint;
    property BalloonTitle: string read FBalloonTitle write FBalloonTitle;
    property BalloonHint: string read FBalloonHint write FBalloonHint;
    property IconHandle: Pointer read FIconHandle write FIconHandle;
  end;

function ShellOpen(const AFile: string; const AParams: string = '';
  const ADir: string = ''): Boolean;

implementation

var
  GNextTrayId: UInt32;
  GModShell32Tray: Pointer;

type
  TShellNotifyIconWFn = function(ADwMessage: UInt32; ANidPtr: Pointer): Int32; cdecl;

function Shell_NotifyIconW(ADwMessage: UInt32; ANidPtr: Pointer): Int32;
var
  WLib: TWideBuf;
  P: Pointer;
  Fn: TShellNotifyIconWFn;
begin
  if GModShell32Tray = nil then
  begin
    WLib := Utf8ToWide('shell32.dll');
    GModShell32Tray := LoadLibraryW(WidePtr(WLib));
  end;
  if GModShell32Tray = nil then Exit(0);
  P := GetProcAddress(GModShell32Tray, PChar('Shell_NotifyIconW'));
  if P = nil then Exit(0);
  Fn := TShellNotifyIconWFn(P);
  Result := Fn(ADwMessage, ANidPtr);
end;

procedure CopyWideFixed(const ASrc: string; ADst: Pointer; AMaxWChars: Int);
var
  W: TWideBuf;
  I, Lim: Int;
  P: PUInt16;
begin
  W := Utf8ToWide(ASrc);
  Lim := Length(W);
  if Lim > AMaxWChars - 1 then Lim := AMaxWChars - 1;
  for I := 0 to Lim - 1 do
  begin
    P := ADst + I * 2;
    P^ := W[I];
  end;
  for I := Lim to AMaxWChars - 1 do
  begin
    P := ADst + I * 2;
    P^ := 0;
  end;
end;

function ShellOpen(const AFile: string; const AParams: string = '';
  const ADir: string = ''): Boolean;
var
  WOp, WF, WP, WD: TWideBuf;
  PP, PD: Pointer;
  Res: Pointer;
begin
  WOp := Utf8ToWide('open');
  WF := Utf8ToWide(AFile);
  PP := nil;
  PD := nil;
  if AParams <> '' then
  begin
    WP := Utf8ToWide(AParams);
    PP := WidePtr(WP);
  end;
  if ADir <> '' then
  begin
    WD := Utf8ToWide(ADir);
    PD := WidePtr(WD);
  end;
  Res := ShellExecuteW(GetMainFormHwnd(), WidePtr(WOp), WidePtr(WF), PP, PD, SW_SHOWNORMAL);
  Result := Int64(Res) > 32;
end;

{ TTrayIcon }

constructor TTrayIcon.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Inc(GNextTrayId);
  FId := 500 + GNextTrayId;
  FVisible := False;
  FAdded := False;
  FHint := '';
  FBalloonTitle := '';
  FBalloonHint := '';
  FIconHandle := nil;
end;

destructor TTrayIcon.Destroy;
begin
  Visible := False;
  inherited Destroy();
end;

procedure TTrayIcon.FillNid(var ANid: TNotifyIconDataW; AFlags: UInt32);
var
  OwnerH: Pointer;
begin
  OwnerH := nil;
  if (Owner <> nil) and (Owner is TWinControl) then
    OwnerH := TWinControl(Owner).HandleNeeded();
  if OwnerH = nil then
    OwnerH := GetMainFormHwnd();
  ANid.CbSize := SizeOf(TNotifyIconDataW);
  ANid.Pad0 := 0;
  ANid.Hwnd := OwnerH;
  ANid.UId := FId;
  ANid.UFlags := AFlags;
  ANid.UCallbackMessage := WM_TRAYICON;
  ANid.Pad1 := 0;
  if FIconHandle <> nil then
    ANid.HIcon := FIconHandle
  else
    ANid.HIcon := LoadIconW(nil, UInt64(IDI_APPLICATION));
  ANid.DwState := 0;
  ANid.DwStateMask := 0;
  ANid.UTimeoutOrVersion := 0;
  ANid.DwInfoFlags := NIIF_INFO;
  ANid.GuidData0 := 0;
  ANid.GuidData1 := 0;
  ANid.HBalloonIcon := nil;
  CopyWideFixed(FHint, @ANid.SzTip[0], 128);
  CopyWideFixed(FBalloonHint, @ANid.SzInfo[0], 256);
  CopyWideFixed(FBalloonTitle, @ANid.SzInfoTitle[0], 64);
end;

procedure TTrayIcon.ApplyModify;
var
  Nid: TNotifyIconDataW;
begin
  if not FAdded then Exit;
  FillNid(Nid, NIF_ICON or NIF_TIP);
  Shell_NotifyIconW(NIM_MODIFY, @Nid);
end;

procedure TTrayIcon.SetVisible(AValue: Boolean);
var
  Nid: TNotifyIconDataW;
begin
  if FVisible = AValue then Exit;
  FVisible := AValue;
  if AValue then
  begin
    FillNid(Nid, NIF_ICON or NIF_TIP or NIF_MESSAGE);
    if not FAdded then
    begin
      if Shell_NotifyIconW(NIM_ADD, @Nid) <> 0 then
        FAdded := True;
    end
    else
      Shell_NotifyIconW(NIM_MODIFY, @Nid);
  end
  else if FAdded then
  begin
    FillNid(Nid, 0);
    Shell_NotifyIconW(NIM_DELETE, @Nid);
    FAdded := False;
  end;
end;

procedure TTrayIcon.SetHint(const AValue: string);
begin
  FHint := AValue;
  ApplyModify();
end;

procedure TTrayIcon.ShowBalloonHint;
var
  Nid: TNotifyIconDataW;
begin
  if not FAdded then Visible := True;
  if not FAdded then Exit;
  FillNid(Nid, NIF_INFO or NIF_TIP or NIF_ICON);
  Shell_NotifyIconW(NIM_MODIFY, @Nid);
end;

end.
