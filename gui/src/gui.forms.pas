{
  GUI Forms - Object Pascal TForm & TApplication
  Per-Monitor V2 HiDPI Scaling, TMainMenu/TPopupMenu integration, Message Loop
}
unit gui.forms;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.menus,
  gui.stdctrls,
  gui.buttons;

type
  TFormPosition = (poDesigned, poScreenCenter, poMainFormCenter, poDesktopCenter);
  TFormBorderStyle = (bsSizeable, bsDialog);
  TFormWindowState = (wsNormal, wsMinimized, wsMaximized);
  TFormStyle = (fsNormal, fsStayOnTop);
  TDropFilesEvent = procedure(Sender: TObject; AFiles: TStringItems) of object;
  TDpiChangedEvent = procedure(Sender: TObject; ANewDpi: UInt32) of object;

  TScreen = class
  private
    function GetWidth(): Int32;
    function GetHeight(): Int32;
    function GetPixelsPerInch(): UInt32;
  public
    property Width: Int32 read GetWidth;
    property Height: Int32 read GetHeight;
    property PixelsPerInch: UInt32 read GetPixelsPerInch;
  end;

  TForm = class(TWinControl)
  private
    FPosition: TFormPosition;
    FBorderStyle: TFormBorderStyle;
    FWindowState: TFormWindowState;
    FFormStyle: TFormStyle;
    FKeyPreview: Boolean;
    FAlphaBlend: Boolean;
    FAlphaBlendValue: UInt8;
    FDarkMode: Boolean;
    FAcceptDropFiles: Boolean;
    FModalRunning: Boolean;
    FMenu: TMainMenu;
    FPopupMenu: TPopupMenu;
    FOnCreate: TNotifyEvent;
    FOnClose: TNotifyEvent;
    FOnCloseQuery: TCloseQueryEvent;
    FOnDropFiles: TDropFilesEvent;
    FOnDpiChanged: TDpiChangedEvent;
    procedure SetMenu(AValue: TMainMenu);
    procedure SetWindowState(AValue: TFormWindowState);
    procedure SetFormStyle(AValue: TFormStyle);
    procedure SetAlphaBlend(AValue: Boolean);
    procedure SetAlphaBlendValue(AValue: UInt8);
    procedure SyncAlphaBlend;
    procedure SetDarkMode(AValue: Boolean);
    procedure SetAcceptDropFiles(AValue: Boolean);
    procedure ApplyDarkModeRecursive(ACtrl: TWinControl; AEnable: Boolean);
    function GetPixelsPerInch(): UInt32;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure HandleContextMenu(AXScreen, AYScreen: Int32); override;
    procedure HandleDropFiles(AHDrop: Pointer); override;
    function HandleCloseQuery(): Boolean; override;
    procedure HandleDestroy; override;
    procedure DoDpiChanged(ANewDpi: UInt32); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure DoCreate; virtual;
    procedure Show;
    function ShowModal(): Int32;
    procedure Hide;
    procedure Close;
    procedure TriggerMenuCommand(AItem: TMenuItem);
    property Position: TFormPosition read FPosition write FPosition;
    property BorderStyle: TFormBorderStyle read FBorderStyle write FBorderStyle;
    property WindowState: TFormWindowState read FWindowState write SetWindowState;
    property FormStyle: TFormStyle read FFormStyle write SetFormStyle;
    property KeyPreview: Boolean read FKeyPreview write FKeyPreview;
    property AlphaBlend: Boolean read FAlphaBlend write SetAlphaBlend;
    property AlphaBlendValue: UInt8 read FAlphaBlendValue write SetAlphaBlendValue;
    property DarkMode: Boolean read FDarkMode write SetDarkMode;
    property AcceptDropFiles: Boolean read FAcceptDropFiles write SetAcceptDropFiles;
    property Menu: TMainMenu read FMenu write SetMenu;
    property PopupMenu: TPopupMenu read FPopupMenu write FPopupMenu;
    property PixelsPerInch: UInt32 read GetPixelsPerInch;
    property OnCreate: TNotifyEvent read FOnCreate write FOnCreate;
    property OnClose: TNotifyEvent read FOnClose write FOnClose;
    property OnCloseQuery: TCloseQueryEvent read FOnCloseQuery write FOnCloseQuery;
    property OnDropFiles: TDropFilesEvent read FOnDropFiles write FOnDropFiles;
    property OnDpiChanged: TDpiChangedEvent read FOnDpiChanged write FOnDpiChanged;
  end;

  TApplication = class
  private
    FMainForm: TForm;
    FTitle: string;
    FTerminated: Boolean;
    FInitialized: Boolean;
  public
    constructor Create;
    procedure Initialize;
    procedure Run;
    procedure Terminate;
    procedure ProcessMessages;
    function ComCtlMajorVersion(): UInt32;
    function ExeName(): string;
    function MessageBox(const AText, ACaption: string; AFlags: UInt32): Int32;
    property MainForm: TForm read FMainForm write FMainForm;
    property Title: string read FTitle write FTitle;
    property Terminated: Boolean read FTerminated;
  end;

var
  Application: TApplication;
  Screen: TScreen;

function InputQuery(const ACaption, APrompt: string; var AValue: string): Boolean;
function InputBox(const ACaption, APrompt, ADefault: string): string;

implementation

{ TScreen }

function TScreen.GetWidth(): Int32;
begin
  Result := GetSystemMetrics(SM_CXSCREEN);
end;

function TScreen.GetHeight(): Int32;
begin
  Result := GetSystemMetrics(SM_CYSCREEN);
end;

function TScreen.GetPixelsPerInch(): UInt32;
begin
  Result := GetDpiForSystem();
  if Result < 96 then Result := 96;
end;

{ TForm }

constructor TForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 640;
  Height := 480;
  FPosition := poScreenCenter;
  FBorderStyle := bsSizeable;
  FWindowState := wsNormal;
  FFormStyle := fsNormal;
  FKeyPreview := False;
  FAlphaBlend := False;
  FAlphaBlendValue := 255;
  FDarkMode := False;
  FModalRunning := False;
  FMenu := nil;
  FPopupMenu := nil;
  HandleNeeded();
  DoCreate();
end;

procedure TForm.DoCreate;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnCreate;
  if Assigned(Ev) then Ev(Self);
end;

procedure TForm.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  AClassName := 'GuiWindowForm';
  AExStyle := WS_EX_CONTROLPARENT;
  if FBorderStyle = bsDialog then
    AStyle := WS_DIALOGWINDOW or WS_CLIPCHILDREN
  else
    AStyle := WS_OVERLAPPEDWINDOW or WS_CLIPCHILDREN;
  AParentHwnd := nil;
end;

procedure TForm.AfterCreateHandle;
var
  SX, SY, PW, PH, OX, OY, OW, OH: Int32;
  ORect: TRect;
  OwnerH: Pointer;
begin
  inherited AfterCreateHandle();
  IncOpenTopLevelForms();
  if GetMainFormHwnd() = nil then
    SetMainFormHwnd(HandleNeeded());
  PW := ScaleValue(Width);
  PH := ScaleValue(Height);
  if (FPosition = poScreenCenter) or (FPosition = poDesktopCenter) then
  begin
    SX := GetSystemMetrics(SM_CXSCREEN);
    SY := GetSystemMetrics(SM_CYSCREEN);
    SetWindowPos(HandleNeeded(), nil, (SX - PW) div 2, (SY - PH) div 2,
      0, 0, SWP_NOSIZE or SWP_NOZORDER or SWP_NOACTIVATE);
  end
  else if FPosition = poMainFormCenter then
  begin
    OwnerH := GetMainFormHwnd();
    if (OwnerH <> nil) and (OwnerH <> HandleNeeded()) and (GetWindowRect(OwnerH, @ORect) <> 0) then
    begin
      OW := ORect.Right - ORect.Left;
      OH := ORect.Bottom - ORect.Top;
      OX := ORect.Left + (OW - PW) div 2;
      OY := ORect.Top + (OH - PH) div 2;
      SetWindowPos(HandleNeeded(), nil, OX, OY, 0, 0, SWP_NOSIZE or SWP_NOZORDER or SWP_NOACTIVATE);
    end
    else
    begin
      SX := GetSystemMetrics(SM_CXSCREEN);
      SY := GetSystemMetrics(SM_CYSCREEN);
      SetWindowPos(HandleNeeded(), nil, (SX - PW) div 2, (SY - PH) div 2,
        0, 0, SWP_NOSIZE or SWP_NOZORDER or SWP_NOACTIVATE);
    end;
  end;
  if FFormStyle = fsStayOnTop then
    SetWindowPos(HandleNeeded(), Pointer(HWND_TOPMOST_VAL), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
  if FMenu <> nil then
    gui.win32.SetMenu(HandleNeeded(), FMenu.Handle);
  SendMessageW(HandleNeeded(), WM_SETICON, ICON_BIG, Int64(LoadAppExeIcon(False)));
  SendMessageW(HandleNeeded(), WM_SETICON, ICON_SMALL, Int64(LoadAppExeIcon(True)));
  SyncAlphaBlend();
  if FDarkMode then
  begin
    ApplyWindowDarkTitleBar(HandleNeeded(), True);
    ApplyDarkModeRecursive(Self, True);
  end;
  if FAcceptDropFiles then
    DragAcceptFiles(HandleNeeded(), 1);
end;

procedure TForm.SetAcceptDropFiles(AValue: Boolean);
begin
  FAcceptDropFiles := AValue;
  if Handle <> nil then
  begin
    if AValue then DragAcceptFiles(Handle, 1)
    else DragAcceptFiles(Handle, 0);
  end;
end;

procedure TForm.DoDpiChanged(ANewDpi: UInt32);
var
  Ev: TDpiChangedEvent;
begin
  Ev := FOnDpiChanged;
  if Assigned(Ev) then Ev(Self, ANewDpi);
end;

procedure TForm.HandleDropFiles(AHDrop: Pointer);
var
  Count, I, Len: UInt32;
  Buf: TWideBuf;
  Files: TStringItems;
  Ev: TDropFilesEvent;
begin
  if AHDrop = nil then Exit;
  Files := TStringItems.Create();
  try
    try
      Count := DragQueryFileW(AHDrop, $FFFFFFFF, nil, 0);
      if Count > 0 then
      begin
        for I := 0 to Count - 1 do
        begin
          Len := DragQueryFileW(AHDrop, I, nil, 0);
          if Len > 0 then
          begin
            SetLength(Buf, Len + 1);
            if DragQueryFileW(AHDrop, I, @Buf[0], Len + 1) > 0 then
              Files.Add(WideToUtf8(@Buf[0], Int(Len)));
          end;
        end;
      end;
    finally
      DragFinish(AHDrop);
    end;
    Ev := FOnDropFiles;
    if Assigned(Ev) then Ev(Self, Files);
  finally
    Files.Free();
  end;
end;

procedure TForm.SyncAlphaBlend;
var
  H: Pointer;
  ExS: Int64;
begin
  H := HandleNeeded();
  if H = nil then Exit;
  ExS := GetWindowLongPtrW(H, GWL_EXSTYLE);
  if FAlphaBlend then
  begin
    if (ExS and WS_EX_LAYERED) = 0 then
      SetWindowLongPtrW(H, GWL_EXSTYLE, ExS or WS_EX_LAYERED);
    SetLayeredWindowAttributes(H, 0, FAlphaBlendValue, LWA_ALPHA);
  end
  else if (ExS and WS_EX_LAYERED) <> 0 then
    SetWindowLongPtrW(H, GWL_EXSTYLE, ExS and (not WS_EX_LAYERED));
end;

procedure TForm.SetAlphaBlend(AValue: Boolean);
begin
  FAlphaBlend := AValue;
  SyncAlphaBlend();
end;

procedure TForm.SetAlphaBlendValue(AValue: UInt8);
begin
  FAlphaBlendValue := AValue;
  SyncAlphaBlend();
end;

procedure TForm.ApplyDarkModeRecursive(ACtrl: TWinControl; AEnable: Boolean);
var
  I: Int32;
  Child: TControl;
begin
  if ACtrl = nil then Exit;
  if (ACtrl <> Self) and (ACtrl.Handle <> nil) then
    ApplyControlDarkTheme(ACtrl.Handle, AEnable);
  for I := 0 to ACtrl.ControlCount() - 1 do
  begin
    Child := ACtrl.GetControl(I);
    if Child is TWinControl then
      ApplyDarkModeRecursive(TWinControl(Child), AEnable);
  end;
end;

procedure TForm.SetDarkMode(AValue: Boolean);
var
  H: Pointer;
begin
  FDarkMode := AValue;
  H := HandleNeeded();
  if H = nil then Exit;
  ApplyWindowDarkTitleBar(H, AValue);
  ApplyDarkModeRecursive(Self, AValue);
  Invalidate();
end;

procedure TForm.SetWindowState(AValue: TFormWindowState);
begin
  FWindowState := AValue;
  if HandleNeeded() = nil then Exit;
  case AValue of
    wsMaximized: ShowWindow(HandleNeeded(), SW_MAXIMIZE);
    wsMinimized: ShowWindow(HandleNeeded(), SW_MINIMIZE);
  else
    ShowWindow(HandleNeeded(), SW_RESTORE);
  end;
end;

procedure TForm.SetFormStyle(AValue: TFormStyle);
begin
  FFormStyle := AValue;
  if HandleNeeded() = nil then Exit;
  if AValue = fsStayOnTop then
    SetWindowPos(HandleNeeded(), Pointer(HWND_TOPMOST_VAL), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE)
  else
    SetWindowPos(HandleNeeded(), Pointer(HWND_NOTOPMOST_VAL), 0, 0, 0, 0,
      SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
end;

function TForm.GetPixelsPerInch(): UInt32;
begin
  Result := CurrentDpi;
end;

procedure TForm.SetMenu(AValue: TMainMenu);
begin
  FMenu := AValue;
  if (AValue <> nil) and (HandleNeeded() <> nil) then
    gui.win32.SetMenu(HandleNeeded(), AValue.Handle);
end;

procedure TForm.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  if (FMenu <> nil) and FMenu.DispatchCommand(ACmdId) then Exit;
  if (FPopupMenu <> nil) and FPopupMenu.DispatchCommand(ACmdId) then Exit;
end;

procedure TForm.HandleContextMenu(AXScreen, AYScreen: Int32);
var
  PT: TPoint;
begin
  if FPopupMenu = nil then Exit;
  if (AXScreen = -1) and (AYScreen = -1) then
  begin
    PT.X := 16;
    PT.Y := 16;
    ClientToScreen(HandleNeeded(), @PT);
    AXScreen := PT.X;
    AYScreen := PT.Y;
  end;
  FPopupMenu.Popup(HandleNeeded(), AXScreen, AYScreen);
end;

function TForm.HandleCloseQuery(): Boolean;
var
  EvQ: TCloseQueryEvent;
  EvC: TNotifyEvent;
begin
  Result := True;
  EvQ := FOnCloseQuery;
  if Assigned(EvQ) then EvQ(Self, Result);
  if Result and FModalRunning then
  begin
    ModalResult := mrCancel;
    Hide();
    Result := False;
    Exit;
  end;
  if Result then
  begin
    EvC := FOnClose;
    if Assigned(EvC) then EvC(Self);
  end;
end;

procedure TForm.HandleDestroy;
var
  IsMain: Boolean;
begin
  IsMain := (GetMainFormHwnd() = HandleNeeded()) or
            ((Application <> nil) and (Application.FMainForm = Self));
  inherited HandleDestroy();
  DecOpenTopLevelForms();
  if IsMain then
    SetMainFormHwnd(nil);
  if IsMain or (GetOpenTopLevelForms() = 0) then
    PostQuitMessage(0);
end;

procedure TForm.Show;
begin
  case FWindowState of
    wsMaximized: ShowWindow(HandleNeeded(), SW_MAXIMIZE);
    wsMinimized: ShowWindow(HandleNeeded(), SW_MINIMIZE);
  else
    ShowWindow(HandleNeeded(), SW_SHOWNORMAL);
  end;
  UpdateWindow(HandleNeeded());
end;

function TForm.ShowModal(): Int32;
var
  SelfH, OwnerH: Pointer;
  M: TMsg;
begin
  SelfH := HandleNeeded();
  if SelfH = nil then Exit(mrCancel);
  OwnerH := GetMainFormHwnd();
  ModalResult := mrNone;
  FModalRunning := True;
  if (OwnerH <> nil) and (OwnerH <> SelfH) then
    EnableWindow(OwnerH, 0);
  try
    Show();
    while (ModalResult = mrNone) and (not Application.Terminated) and FModalRunning do
    begin
      if GetMessageW(@M, nil, 0, 0) <= 0 then
      begin
        if M.Message = WM_QUIT then
          PostQuitMessage(Int32(M.WParam));
        Break;
      end;
      if IsDialogMessageW(SelfH, @M) = 0 then
      begin
        TranslateMessage(@M);
        DispatchMessageW(@M);
      end;
    end;
  finally
    FModalRunning := False;
    if (OwnerH <> nil) and (OwnerH <> SelfH) then
    begin
      EnableWindow(OwnerH, 1);
      gui.win32.SetFocus(OwnerH);
    end;
    Hide();
  end;
  if ModalResult = mrNone then Result := mrCancel
  else Result := ModalResult;
end;

procedure TForm.Hide;
begin
  if HandleNeeded() <> nil then
    ShowWindow(HandleNeeded(), SW_HIDE);
end;

procedure TForm.Close;
begin
  if HandleNeeded() <> nil then
    PostMessageW(HandleNeeded(), WM_CLOSE, 0, 0);
end;

procedure TForm.TriggerMenuCommand(AItem: TMenuItem);
begin
  if AItem <> nil then
    SendMessageW(HandleNeeded(), WM_COMMAND, UInt64(AItem.CommandId), 0);
end;

{ TApplication }

constructor TApplication.Create;
begin
  inherited Create();
  FTerminated := False;
  FInitialized := False;
  FMainForm := nil;
  FTitle := 'GUI Application';
end;

procedure TApplication.Initialize;
begin
  if FInitialized then Exit;
  FInitialized := True;
  EnsureGuiInitialized();
end;

function TApplication.ComCtlMajorVersion(): UInt32;
begin
  Initialize();
  Result := QueryComCtlMajorVersion();
end;

function TApplication.ExeName(): string;
var
  Buf: TWideBuf;
  N: UInt32;
begin
  SetLength(Buf, 1024);
  N := GetModuleFileNameW(nil, @Buf[0], 1024);
  if N = 0 then Exit('');
  Result := WideToUtf8(@Buf[0], Int(N));
end;

function TApplication.MessageBox(const AText, ACaption: string; AFlags: UInt32): Int32;
var
  WT, WC: TWideBuf;
begin
  WT := Utf8ToWide(AText);
  WC := Utf8ToWide(ACaption);
  Result := MessageBoxW(GetMainFormHwnd(), WidePtr(WT), WidePtr(WC), AFlags);
end;

procedure TApplication.ProcessMessages;
var
  M: TMsg;
  MainH: Pointer;
begin
  MainH := GetMainFormHwnd();
  while PeekMessageW(@M, nil, 0, 0, 1) <> 0 do
  begin
    if M.Message = WM_QUIT then
    begin
      FTerminated := True;
      Break;
    end;
    if (MainH = nil) or (IsDialogMessageW(MainH, @M) = 0) then
    begin
      TranslateMessage(@M);
      DispatchMessageW(@M);
    end;
  end;
end;

procedure TApplication.Run;
var
  M: TMsg;
  MainH: Pointer;
begin
  Initialize();
  if FMainForm <> nil then
  begin
    SetMainFormHwnd(FMainForm.Handle);
    FMainForm.Show();
  end;
  while (not FTerminated) and (GetMessageW(@M, nil, 0, 0) > 0) do
  begin
    MainH := GetMainFormHwnd();
    if (MainH = nil) or (IsDialogMessageW(MainH, @M) = 0) then
    begin
      TranslateMessage(@M);
      DispatchMessageW(@M);
    end;
  end;
end;

procedure TApplication.Terminate;
begin
  FTerminated := True;
  PostQuitMessage(0);
end;

function InputQuery(const ACaption, APrompt: string; var AValue: string): Boolean;
var
  Dlg: TForm;
  Lbl: TLabel;
  Edt: TEdit;
  BtnOk, BtnCancel: TBitBtn;
begin
  Result := False;
  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poScreenCenter;
    Dlg.Width := 360;
    Dlg.Height := 148;
    Dlg.Caption := ACaption;

    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.SetBounds(16, 12, 320, 18);
    Lbl.Caption := APrompt;

    Edt := TEdit.Create(Dlg);
    Edt.Parent := Dlg;
    Edt.SetBounds(16, 34, 320, 24);
    Edt.Text := AValue;

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    BtnOk.SetBounds(164, 70, 82, 28);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    BtnCancel.SetBounds(254, 70, 82, 28);

    if Dlg.ShowModal() = mrOk then
    begin
      AValue := Edt.Text;
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

function InputBox(const ACaption, APrompt, ADefault: string): string;
var
  S: string;
begin
  S := ADefault;
  if InputQuery(ACaption, APrompt, S) then Result := S
  else Result := ADefault;
end;

initialization
  Application := TApplication.Create();
  Screen := TScreen.Create();

end.
