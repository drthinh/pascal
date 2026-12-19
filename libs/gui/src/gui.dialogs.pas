{
  GUI Dialogs & Clipboard - Object Pascal ShowMessage, MessageDlg, TOpenDialog,
  TSaveDialog, TColorDialog, TFontDialog, SelectDirectory & TClipboard
}
unit gui.dialogs;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls;

type
  TMsgDlgType = (mtInformation, mtWarning, mtError, mtConfirmation);
  TMsgDlgBtn = (mbOk, mbCancel, mbYes, mbNo);
  TMsgDlgButtons = set of TMsgDlgBtn;

  TCommonDialog = class(TComponent)
  private
    FTitle: string;
  public
    function Execute(): Boolean; virtual; abstract;
    property Title: string read FTitle write FTitle;
  end;

  TOpenDialog = class(TCommonDialog)
  private
    FFileName: string;
    FFilter: string;
    FDefaultExt: string;
  public
    function Execute(): Boolean; override;
    property FileName: string read FFileName write FFileName;
    property Filter: string read FFilter write FFilter;
    property DefaultExt: string read FDefaultExt write FDefaultExt;
  end;

  TSaveDialog = class(TOpenDialog)
  public
    function Execute(): Boolean; override;
  end;

  TOpenPictureDialog = class(TOpenDialog)
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TSavePictureDialog = class(TSaveDialog)
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TPrinterSetupDialog = class(TCommonDialog)
  public
    function Execute(): Boolean; override;
  end;

  TColorDialog = class(TCommonDialog)
  private
    FColor: TColor;
  public
    function Execute(): Boolean; override;
    property Color: TColor read FColor write FColor;
  end;

  TFontDialog = class(TCommonDialog)
  private
    FFont: TFont;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Execute(): Boolean; override;
    property Font: TFont read FFont;
  end;

  TClipboard = class
  private
    function GetAsText(): string;
    procedure SetAsText(const AValue: string);
  public
    function HasText(): Boolean;
    function HasFiles(): Boolean;
    function GetFiles(AOutFiles: TStringItems): Boolean;
    function SetFiles(AFiles: TStringItems): Boolean;
    function HasBitmap(): Boolean;
    function SetBitmap(ABmp: TBitmap): Boolean;
    property AsText: string read GetAsText write SetAsText;
  end;

  TTaskDialogIcon = (tdiNone, tdiInformation, tdiWarning, tdiError, tdiShield);
  TTaskDialogBtn = (tdbOk, tdbYes, tdbNo, tdbCancel, tdbRetry, tdbClose);
  TTaskDialogButtons = set of TTaskDialogBtn;

  TTaskDialog = class(TCommonDialog)
  private
    FMainInstruction: string;
    FContent: string;
    FExpandedInfo: string;
    FFooter: string;
    FMainIcon: TTaskDialogIcon;
    FCommonButtons: TTaskDialogButtons;
    FDefaultButton: Int32;
    FModalResult: Int32;
  public
    constructor Create(AOwner: TComponent); override;
    function Execute(): Boolean; override;
    property MainInstruction: string read FMainInstruction write FMainInstruction;
    property Content: string read FContent write FContent;
    property ExpandedInfo: string read FExpandedInfo write FExpandedInfo;
    property Footer: string read FFooter write FFooter;
    property MainIcon: TTaskDialogIcon read FMainIcon write FMainIcon;
    property CommonButtons: TTaskDialogButtons read FCommonButtons write FCommonButtons;
    property DefaultButton: Int32 read FDefaultButton write FDefaultButton;
    property ModalResult: Int32 read FModalResult;
  end;

  TFindOption = (frMatchCase, frWholeWord, frFindNext, frReplace, frReplaceAll);
  TFindOptions = set of TFindOption;

  TFindDialog = class(TCommonDialog)
  private
    FFindText: string;
    FMatchCase: Boolean;
    FWholeWord: Boolean;
    FOnFind: TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    function Execute(): Boolean; override;
    property FindText: string read FFindText write FFindText;
    property MatchCase: Boolean read FMatchCase write FMatchCase;
    property WholeWord: Boolean read FWholeWord write FWholeWord;
    property OnFind: TNotifyEvent read FOnFind write FOnFind;
  end;

  TReplaceDialog = class(TFindDialog)
  private
    FReplaceText: string;
    FReplaceAllClicked: Boolean;
    FOnReplace: TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    function Execute(): Boolean; override;
    property ReplaceText: string read FReplaceText write FReplaceText;
    property ReplaceAllClicked: Boolean read FReplaceAllClicked;
    property OnReplace: TNotifyEvent read FOnReplace write FOnReplace;
  end;

  TPrintDialog = class(TCommonDialog)
  private
    FFromPage: Int32;
    FToPage: Int32;
    FMinPage: Int32;
    FMaxPage: Int32;
    FCopies: Int32;
    FPrintToFile: Boolean;
    FPrinterDC: Pointer;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Execute(): Boolean; override;
    property FromPage: Int32 read FFromPage write FFromPage;
    property ToPage: Int32 read FToPage write FToPage;
    property MinPage: Int32 read FMinPage write FMinPage;
    property MaxPage: Int32 read FMaxPage write FMaxPage;
    property Copies: Int32 read FCopies write FCopies;
    property PrintToFile: Boolean read FPrintToFile write FPrintToFile;
    property PrinterDC: Pointer read FPrinterDC;
  end;

  TPageSetupDialog = class(TCommonDialog)
  private
    FMarginLeft: Int32;
    FMarginTop: Int32;
    FMarginRight: Int32;
    FMarginBottom: Int32;
    FPaperWidth: Int32;
    FPaperHeight: Int32;
  public
    constructor Create(AOwner: TComponent); override;
    function Execute(): Boolean; override;
    property MarginLeft: Int32 read FMarginLeft write FMarginLeft;
    property MarginTop: Int32 read FMarginTop write FMarginTop;
    property MarginRight: Int32 read FMarginRight write FMarginRight;
    property MarginBottom: Int32 read FMarginBottom write FMarginBottom;
    property PaperWidth: Int32 read FPaperWidth;
    property PaperHeight: Int32 read FPaperHeight;
  end;

var
  Clipboard: TClipboard;

procedure ShowMessage(const AMsg: string);
function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType;
  AButtons: TMsgDlgButtons): Int32;
function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;

implementation

uses
  gui.stdctrls,
  gui.buttons,
  gui.forms;

var
  GCustomColors: array[0..15] of UInt32;

procedure ShowMessage(const AMsg: string);
var
  WT, WC: TWideBuf;
begin
  WT := Utf8ToWide(AMsg);
  WC := Utf8ToWide('Thông báo');
  MessageBoxW(GetMainFormHwnd(), WidePtr(WT), WidePtr(WC), MB_OK or MB_ICONINFORMATION);
end;

function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType;
  AButtons: TMsgDlgButtons): Int32;
var
  Flags: UInt32;
  WT, WC: TWideBuf;
  Cap: string;
begin
  Flags := 0;
  Cap := 'Thông báo';
  case ADlgType of
    mtWarning: begin Flags := Flags or MB_ICONWARNING; Cap := 'Cảnh báo'; end;
    mtError: begin Flags := Flags or MB_ICONERROR; Cap := 'Lỗi'; end;
    mtConfirmation: begin Flags := Flags or MB_ICONQUESTION; Cap := 'Xác nhận'; end;
  else
    Flags := Flags or MB_ICONINFORMATION;
  end;
  if (mbYes in AButtons) and (mbNo in AButtons) and (mbCancel in AButtons) then
    Flags := Flags or MB_YESNOCANCEL
  else if (mbYes in AButtons) and (mbNo in AButtons) then
    Flags := Flags or MB_YESNO
  else if (mbOk in AButtons) and (mbCancel in AButtons) then
    Flags := Flags or MB_OKCANCEL
  else
    Flags := Flags or MB_OK;

  WT := Utf8ToWide(AMsg);
  WC := Utf8ToWide(Cap);
  Result := MessageBoxW(GetMainFormHwnd(), WidePtr(WT), WidePtr(WC), Flags);
end;

function BuildFilterWide(const AFilter: string): TWideBuf;
var
  W: TWideBuf;
  I, N: Int;
begin
  if AFilter = '' then
  begin
    SetLength(Result, 2);
    Result[0] := 0;
    Result[1] := 0;
    Exit;
  end;
  W := Utf8ToWide(AFilter);
  N := Length(W);
  SetLength(Result, N + 1);
  for I := 0 to N - 1 do
  begin
    if W[I] = UInt16(124) then
      Result[I] := 0
    else
      Result[I] := W[I];
  end;
  Result[N] := 0;
end;

function RunFileDlg(ASave: Boolean; AOwner: TComponent;
  const ATitle, AFilter, ADefExt: string; var AFileName: string): Boolean;
var
  Ofn: TOpenFileNameW;
  WFilter, WTitle, WDefExt, WInitFile, FileBuf: TWideBuf;
  I, N: Int;
  OwnerHwnd: Pointer;
begin
  OwnerHwnd := GetMainFormHwnd();
  if (AOwner <> nil) and (AOwner is TWinControl) then
    OwnerHwnd := TWinControl(AOwner).HandleNeeded();

  WFilter := BuildFilterWide(AFilter);
  WTitle := Utf8ToWide(ATitle);
  WDefExt := Utf8ToWide(ADefExt);
  SetLength(FileBuf, 1024);
  for I := 0 to 1023 do FileBuf[I] := 0;
  if AFileName <> '' then
  begin
    WInitFile := Utf8ToWide(AFileName);
    N := Length(WInitFile);
    if N > 1023 then N := 1023;
    for I := 0 to N - 1 do FileBuf[I] := WInitFile[I];
  end;

  Ofn.LStructSize := SizeOf(TOpenFileNameW);
  Ofn.Pad0 := 0;
  Ofn.HwndOwner := OwnerHwnd;
  Ofn.HInstance := nil;
  Ofn.LpstrFilter := WidePtr(WFilter);
  Ofn.LpstrCustomFilter := nil;
  Ofn.NMaxCustFilter := 0;
  Ofn.NFilterIndex := 1;
  Ofn.LpstrFile := @FileBuf[0];
  Ofn.NMaxFile := 1024;
  Ofn.Pad1 := 0;
  Ofn.LpstrFileTitle := nil;
  Ofn.NMaxFileTitle := 0;
  Ofn.Pad2 := 0;
  Ofn.LpstrInitialDir := nil;
  if ATitle <> '' then Ofn.LpstrTitle := WidePtr(WTitle)
  else Ofn.LpstrTitle := nil;
  if ASave then
    Ofn.Flags := OFN_OVERWRITEPROMPT or OFN_PATHMUSTEXIST or OFN_NOCHANGEDIR
  else
    Ofn.Flags := OFN_FILEMUSTEXIST or OFN_PATHMUSTEXIST or OFN_NOCHANGEDIR;
  Ofn.NFileOffset := 0;
  Ofn.NFileExtension := 0;
  if ADefExt <> '' then Ofn.LpstrDefExt := WidePtr(WDefExt)
  else Ofn.LpstrDefExt := nil;
  Ofn.LCustData := 0;
  Ofn.LpfnHook := nil;
  Ofn.LpTemplateName := nil;
  Ofn.PvReserved := nil;
  Ofn.DwReserved := 0;
  Ofn.FlagsEx := 0;

  if ASave then
    Result := GetSaveFileNameW(@Ofn) <> 0
  else
    Result := GetOpenFileNameW(@Ofn) <> 0;

  if Result then
    AFileName := WideToUtf8(@FileBuf[0], -1);
end;

function TOpenDialog.Execute(): Boolean;
begin
  Result := RunFileDlg(False, Owner, FTitle, FFilter, FDefaultExt, FFileName);
end;

function TSaveDialog.Execute(): Boolean;
begin
  Result := RunFileDlg(True, Owner, FTitle, FFilter, FDefaultExt, FFileName);
end;

constructor TOpenPictureDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Title := 'Open Picture';
  Filter := 'Image Files (*.png;*.jpg;*.jpeg;*.bmp;*.gif;*.ico)|*.png;*.jpg;*.jpeg;*.bmp;*.gif;*.ico|All Files (*.*)|*.*';
end;

constructor TSavePictureDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Title := 'Save Picture';
  DefaultExt := 'png';
  Filter := 'PNG Image (*.png)|*.png|Bitmap Image (*.bmp)|*.bmp|All Files (*.*)|*.*';
end;

function TPrinterSetupDialog.Execute(): Boolean;
var
  Pd: TPrintDlgW;
begin
  FillByte(Pd, SizeOf(TPrintDlgW), 0);
  Pd.LStructSize := SizeOf(TPrintDlgW);
  Pd.HwndOwner := GetMainFormHwnd();
  Pd.Flags := PD_PRINTSETUP;
  Result := PrintDlgW(@Pd) <> 0;
end;

function TColorDialog.Execute(): Boolean;
var
  Cc: TChooseColorW;
  OwnerHwnd: Pointer;
begin
  OwnerHwnd := GetMainFormHwnd();
  if (Owner <> nil) and (Owner is TWinControl) then
    OwnerHwnd := TWinControl(Owner).HandleNeeded();
  Cc.LStructSize := SizeOf(TChooseColorW);
  Cc.Pad0 := 0;
  Cc.HwndOwner := OwnerHwnd;
  Cc.HInstance := nil;
  Cc.RgbResult := FColor;
  Cc.Pad1 := 0;
  Cc.LpCustColors := @GCustomColors[0];
  Cc.Flags := CC_RGBINIT or CC_FULLOPEN;
  Cc.Pad2 := 0;
  Cc.LCustData := 0;
  Cc.LpfnHook := nil;
  Cc.LpTemplateName := nil;
  Result := ChooseColorW(@Cc) <> 0;
  if Result then FColor := Cc.RgbResult;
end;

constructor TFontDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFont := TFont.Create();
end;

destructor TFontDialog.Destroy;
begin
  FFont.Free();
  inherited Destroy();
end;

function TFontDialog.Execute(): Boolean;
var
  Lf: TLogFontW;
  Cf: TChooseFontW;
  WName: TWideBuf;
  I, N, DpiVal: Int32;
  OwnerHwnd: Pointer;
  NewStyles: TFontStyles;
begin
  OwnerHwnd := GetMainFormHwnd();
  if (Owner <> nil) and (Owner is TWinControl) then
    OwnerHwnd := TWinControl(Owner).HandleNeeded();
  DpiVal := Int32(GetDpiForSystem());
  if DpiVal < 96 then DpiVal := 96;

  Lf.LfHeight := -MulDiv(FFont.Size, DpiVal, 72);
  Lf.LfWidth := 0;
  Lf.LfEscapement := 0;
  Lf.LfOrientation := 0;
  if fsBold in FFont.Style then Lf.LfWeight := 700 else Lf.LfWeight := 400;
  if fsItalic in FFont.Style then Lf.LfItalic := 1 else Lf.LfItalic := 0;
  if fsUnderline in FFont.Style then Lf.LfUnderline := 1 else Lf.LfUnderline := 0;
  if fsStrikeOut in FFont.Style then Lf.LfStrikeOut := 1 else Lf.LfStrikeOut := 0;
  Lf.LfCharSet := 1;
  Lf.LfOutPrecision := 0;
  Lf.LfClipPrecision := 0;
  Lf.LfQuality := 5;
  Lf.LfPitchAndFamily := 0;
  for I := 0 to 31 do Lf.LfFaceName[I] := 0;
  WName := Utf8ToWide(FFont.Name);
  N := Int32(Length(WName));
  if N > 31 then N := 31;
  for I := 0 to N - 1 do
    Lf.LfFaceName[I] := WName[I];

  Cf.LStructSize := SizeOf(TChooseFontW);
  Cf.Pad0 := 0;
  Cf.HwndOwner := OwnerHwnd;
  Cf.Hdc := nil;
  Cf.LpLogFont := @Lf;
  Cf.IPointSize := FFont.Size * 10;
  Cf.Flags := CF_SCREENFONTS or CF_INITTOLOGFONTSTRUCT or CF_EFFECTS;
  Cf.RgbColors := FFont.Color;
  Cf.Pad1 := 0;
  Cf.LCustData := 0;
  Cf.LpfnHook := nil;
  Cf.LpTemplateName := nil;
  Cf.HInstance := nil;
  Cf.LpszStyle := nil;
  Cf.NFontType := 0;
  Cf.MissingAlign := 0;

  Result := ChooseFontW(@Cf) <> 0;
  if Result then
  begin
    FFont.Name := WideToUtf8(@Lf.LfFaceName[0], -1);
    if Cf.IPointSize > 0 then FFont.Size := Cf.IPointSize div 10;
    FFont.Color := Cf.RgbColors;
    NewStyles := [];
    if Lf.LfWeight >= 700 then NewStyles := NewStyles + [fsBold];
    if Lf.LfItalic <> 0 then NewStyles := NewStyles + [fsItalic];
    if Lf.LfUnderline <> 0 then NewStyles := NewStyles + [fsUnderline];
    if Lf.LfStrikeOut <> 0 then NewStyles := NewStyles + [fsStrikeOut];
    FFont.Style := NewStyles;
  end;
end;

function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;
const
  CLSID_FileOpenDialogBytes: array[0..15] of UInt8 = (
    $9C, $5A, $1C, $DC, $8A, $E8, $DE, $4D,
    $A5, $A1, $60, $F8, $2A, $20, $AE, $F7
  );
  IID_IFileOpenDialogBytes: array[0..15] of UInt8 = (
    $88, $72, $7C, $D5, $AD, $D4, $68, $47,
    $BE, $02, $9D, $96, $95, $32, $D9, $60
  );
type
  TPtrArr = array[0..63] of Pointer;
  PPtrArr = ^TPtrArr;
  PPtr = ^Pointer;
  TUnkReleaseFn = function(AThis: Pointer): UInt32; cdecl;
  TDlgShowFn = function(AThis, AHwndOwner: Pointer): Int32; cdecl;
  TDlgSetOptsFn = function(AThis: Pointer; AOpts: UInt32): Int32; cdecl;
  TDlgGetOptsFn = function(AThis: Pointer; AOutOpts: PUInt32): Int32; cdecl;
  TDlgSetTitleFn = function(AThis, ATitleW: Pointer): Int32; cdecl;
  TDlgGetResultFn = function(AThis: Pointer; AOutItem: PPtr): Int32; cdecl;
  TShellItemGetNameFn = function(AThis: Pointer; ASigdn: UInt32; AOutStr: PPtr): Int32; cdecl;
var
  Bi: TBrowseInfoW;
  WT, DispBuf, PathBuf: TWideBuf;
  Pidl, DlgObj, ItemObj, PathW: Pointer;
  InitHr, Hr: Int32;
  Opts: UInt32;
  I: Int;
begin
  Result := False;
  WT := Utf8ToWide(ACaption);

  { Try modern Vista+ IFileOpenDialog (FOS_PICKFOLDERS = $20) via lazy ole32.dll }
  DlgObj := nil;
  ItemObj := nil;
  PathW := nil;
  InitHr := CoInitializeEx(nil, 2 {COINIT_APARTMENTTHREADED});
  try
    Hr := CoCreateInstance(@CLSID_FileOpenDialogBytes[0], nil, 1 {CLSCTX_INPROC_SERVER},
      @IID_IFileOpenDialogBytes[0], @DlgObj);
    if (Hr >= 0) and (DlgObj <> nil) then
    begin
      try
        Opts := 0;
        TDlgGetOptsFn(PPtrArr(PPtr(DlgObj)^)^[10])(DlgObj, @Opts);
        TDlgSetOptsFn(PPtrArr(PPtr(DlgObj)^)^[9])(DlgObj, Opts or $20 or $40 or $800);
        if Length(ACaption) > 0 then
          TDlgSetTitleFn(PPtrArr(PPtr(DlgObj)^)^[17])(DlgObj, WidePtr(WT));
        Hr := TDlgShowFn(PPtrArr(PPtr(DlgObj)^)^[3])(DlgObj, GetMainFormHwnd());
        if Hr >= 0 then
        begin
          Hr := TDlgGetResultFn(PPtrArr(PPtr(DlgObj)^)^[20])(DlgObj, @ItemObj);
          if (Hr >= 0) and (ItemObj <> nil) then
          begin
            try
              Hr := TShellItemGetNameFn(PPtrArr(PPtr(ItemObj)^)^[5])(ItemObj, $80058000, @PathW);
              if (Hr >= 0) and (PathW <> nil) then
              begin
                ADirectory := WideToUtf8(PathW, -1);
                CoTaskMemFree(PathW);
                Result := True;
              end;
            finally
              TUnkReleaseFn(PPtrArr(PPtr(ItemObj)^)^[2])(ItemObj);
            end;
          end;
          Exit;
        end
        else if Hr = Int32($800704C7) {ERROR_CANCELLED} then
          Exit(False);
      finally
        TUnkReleaseFn(PPtrArr(PPtr(DlgObj)^)^[2])(DlgObj);
      end;
    end;
  finally
    if InitHr >= 0 then
      CoUninitialize();
  end;

  { Legacy fallback: SHBrowseForFolderW }
  SetLength(DispBuf, 512);
  SetLength(PathBuf, 1024);
  for I := 0 to 511 do DispBuf[I] := 0;
  for I := 0 to 1023 do PathBuf[I] := 0;
  Bi.HwndOwner := GetMainFormHwnd();
  Bi.PidlRoot := nil;
  Bi.PszDisplayName := @DispBuf[0];
  Bi.LpszTitle := WidePtr(WT);
  Bi.UlFlags := BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE;
  Bi.Pad0 := 0;
  Bi.Lpfn := nil;
  Bi.LParam := 0;
  Bi.IImage := 0;
  Bi.Pad1 := 0;
  Pidl := SHBrowseForFolderW(@Bi);
  if Pidl <> nil then
  begin
    if SHGetPathFromIDListW(Pidl, @PathBuf[0]) <> 0 then
    begin
      ADirectory := WideToUtf8(@PathBuf[0], -1);
      Result := True;
    end;
    CoTaskMemFree(Pidl);
  end;
end;

function TClipboard.HasText(): Boolean;
begin
  Result := IsClipboardFormatAvailable(CF_UNICODETEXT) <> 0;
end;

function TClipboard.HasFiles(): Boolean;
begin
  Result := IsClipboardFormatAvailable(CF_HDROP) <> 0;
end;

function TClipboard.GetFiles(AOutFiles: TStringItems): Boolean;
var
  H, P: Pointer;
  Count, I, Len: UInt32;
  Buf: TWideBuf;
begin
  if AOutFiles = nil then Exit(False);
  AOutFiles.Clear();
  if IsClipboardFormatAvailable(CF_HDROP) = 0 then Exit(False);
  if OpenClipboard(nil) = 0 then Exit(False);
  Result := False;
  try
    H := GetClipboardData(CF_HDROP);
    if H <> nil then
    begin
      P := GlobalLock(H);
      if P <> nil then
      begin
        try
          Count := DragQueryFileW(P, $FFFFFFFF, nil, 0);
          for I := 0 to Count - 1 do
          begin
            Len := DragQueryFileW(P, I, nil, 0);
            if Len > 0 then
            begin
              SetLength(Buf, Len + 1);
              if DragQueryFileW(P, I, @Buf[0], Len + 1) > 0 then
                AOutFiles.Add(WideToUtf8(@Buf[0], Int(Len)));
            end;
          end;
          Result := Count > 0;
        finally
          GlobalUnlock(H);
        end;
      end;
    end;
  finally
    CloseClipboard();
  end;
end;

function TClipboard.SetFiles(AFiles: TStringItems): Boolean;
var
  WArr: array of TWideBuf;
  TotalChars, I, J, K, ByteLen: Int;
  H, P: Pointer;
  Hdr: PDropFilesHeader;
  Dst: PUInt16;
begin
  if (AFiles = nil) or (AFiles.Count() = 0) then Exit(False);
  SetLength(WArr, AFiles.Count());
  TotalChars := 1; { final extra NUL }
  for I := 0 to AFiles.Count() - 1 do
  begin
    WArr[I] := Utf8ToWide(AFiles.GetString(I));
    TotalChars := TotalChars + Length(WArr[I]);
  end;
  ByteLen := SizeOf(TDropFilesHeader) + TotalChars * 2;
  if OpenClipboard(nil) = 0 then Exit(False);
  Result := False;
  try
    EmptyClipboard();
    H := GlobalAlloc(GHND, UInt64(ByteLen));
    if H <> nil then
    begin
      P := GlobalLock(H);
      if P <> nil then
      begin
        Hdr := PDropFilesHeader(P);
        Hdr^.PFiles := SizeOf(TDropFilesHeader);
        Hdr^.PtX := 0;
        Hdr^.PtY := 0;
        Hdr^.FNC := 0;
        Hdr^.FWide := 1;
        K := 0;
        for I := 0 to Length(WArr) - 1 do
        begin
          for J := 0 to Length(WArr[I]) - 1 do
          begin
            Dst := P + SizeOf(TDropFilesHeader) + K * 2;
            Dst^ := WArr[I][J];
            Inc(K);
          end;
        end;
        Dst := P + SizeOf(TDropFilesHeader) + K * 2;
        Dst^ := 0;
        GlobalUnlock(H);
        if SetClipboardData(CF_HDROP, H) <> nil then
          Result := True;
      end;
    end;
  finally
    CloseClipboard();
  end;
end;

function TClipboard.HasBitmap(): Boolean;
begin
  Result := IsClipboardFormatAvailable(CF_DIB) <> 0;
end;

function TClipboard.SetBitmap(ABmp: TBitmap): Boolean;
var
  W, HImg, PixelBytes, TotalBytes: Int;
  HMem, P: Pointer;
  Bih: PBitmapInfoHeaderDIB;
begin
  if (ABmp = nil) or (ABmp.Handle = nil) or (ABmp.MemDc = nil) then Exit(False);
  W := ABmp.Width;
  HImg := ABmp.Height;
  if (W <= 0) or (HImg <= 0) then Exit(False);
  PixelBytes := W * HImg * 4;
  TotalBytes := SizeOf(TBitmapInfoHeaderDIB) + PixelBytes;
  if OpenClipboard(nil) = 0 then Exit(False);
  Result := False;
  try
    EmptyClipboard();
    HMem := GlobalAlloc(GHND, UInt64(TotalBytes));
    if HMem <> nil then
    begin
      P := GlobalLock(HMem);
      if P <> nil then
      begin
        Bih := PBitmapInfoHeaderDIB(P);
        Bih^.BiSize := SizeOf(TBitmapInfoHeaderDIB);
        Bih^.BiWidth := W;
        Bih^.BiHeight := HImg;
        Bih^.BiPlanes := 1;
        Bih^.BiBitCount := 32;
        Bih^.BiCompression := 0 {BI_RGB};
        Bih^.BiSizeImage := UInt32(PixelBytes);
        Bih^.BiXPelsPerMeter := 0;
        Bih^.BiYPelsPerMeter := 0;
        Bih^.BiClrUsed := 0;
        Bih^.BiClrImportant := 0;
        GetDIBits(ABmp.MemDc, ABmp.Handle, 0, UInt32(HImg),
          P + SizeOf(TBitmapInfoHeaderDIB), P, 0 {DIB_RGB_COLORS});
        GlobalUnlock(HMem);
        if SetClipboardData(CF_DIB, HMem) <> nil then
          Result := True;
      end;
    end;
  finally
    CloseClipboard();
  end;
end;

{ TTaskDialog }

constructor TTaskDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Title := 'Information';
  FMainIcon := tdiInformation;
  FCommonButtons := [tdbOk];
  FDefaultButton := IDOK;
  FModalResult := IDOK;
end;

function TTaskDialog.Execute(): Boolean;
var
  Cfg: TTaskDialogConfig;
  WTitle, WMain, WContent, WExp, WFooter: TWideBuf;
  BtnFlags, MbFlags: UInt32;
  BtnPressed, Hr: Int32;
  IconPtr: Pointer;
begin
  BtnFlags := 0;
  if tdbOk in FCommonButtons then BtnFlags := BtnFlags or TDCBF_OK_BUTTON;
  if tdbYes in FCommonButtons then BtnFlags := BtnFlags or TDCBF_YES_BUTTON;
  if tdbNo in FCommonButtons then BtnFlags := BtnFlags or TDCBF_NO_BUTTON;
  if tdbCancel in FCommonButtons then BtnFlags := BtnFlags or TDCBF_CANCEL_BUTTON;
  if tdbRetry in FCommonButtons then BtnFlags := BtnFlags or TDCBF_RETRY_BUTTON;
  if tdbClose in FCommonButtons then BtnFlags := BtnFlags or TDCBF_CLOSE_BUTTON;
  if BtnFlags = 0 then BtnFlags := TDCBF_OK_BUTTON;

  case FMainIcon of
    tdiInformation: IconPtr := Pointer(TD_INFORMATION_ICON);
    tdiWarning:     IconPtr := Pointer(TD_WARNING_ICON);
    tdiError:       IconPtr := Pointer(TD_ERROR_ICON);
    tdiShield:      IconPtr := Pointer(TD_SHIELD_ICON);
  else
    IconPtr := nil;
  end;

  if HasTaskDialogIndirect() then
  begin
    WTitle := Utf8ToWide(Title);
    WMain := Utf8ToWide(FMainInstruction);
    WContent := Utf8ToWide(FContent);
    WExp := Utf8ToWide(FExpandedInfo);
    WFooter := Utf8ToWide(FFooter);

    FillByte(Cfg, SizeOf(Cfg), 0);
    Cfg.CbSize := SizeOf(TTaskDialogConfig);
    Cfg.HwndParent := GetMainFormHwnd();
    Cfg.DwCommonButtons := BtnFlags;
    if Length(Title) > 0 then Cfg.PszWindowTitle := WidePtr(WTitle);
    Cfg.HMainIcon := IconPtr;
    if Length(FMainInstruction) > 0 then Cfg.PszMainInstruction := WidePtr(WMain);
    if Length(FContent) > 0 then Cfg.PszContent := WidePtr(WContent);
    Cfg.NDefaultButton := FDefaultButton;
    if Length(FExpandedInfo) > 0 then Cfg.PszExpandedInformation := WidePtr(WExp);
    if Length(FFooter) > 0 then Cfg.PszFooter := WidePtr(WFooter);

    BtnPressed := 0;
    Hr := TaskDialogIndirect(@Cfg, @BtnPressed, nil, nil);
    if Hr >= 0 then
    begin
      FModalResult := BtnPressed;
      Exit((BtnPressed <> IDCANCEL) and (BtnPressed <> 0));
    end;
  end;

  { Fallback to MessageBoxW }
  MbFlags := MB_OK;
  if (tdbYes in FCommonButtons) and (tdbNo in FCommonButtons) then
  begin
    if tdbCancel in FCommonButtons then MbFlags := MB_YESNOCANCEL
    else MbFlags := MB_YESNO;
  end
  else if (tdbOk in FCommonButtons) and (tdbCancel in FCommonButtons) then
    MbFlags := MB_OKCANCEL;
  case FMainIcon of
    tdiInformation: MbFlags := MbFlags or MB_ICONINFORMATION;
    tdiWarning:     MbFlags := MbFlags or MB_ICONWARNING;
    tdiError:       MbFlags := MbFlags or MB_ICONERROR;
  else
    MbFlags := MbFlags or MB_ICONINFORMATION;
  end;
  WTitle := Utf8ToWide(Title);
  WContent := Utf8ToWide(FMainInstruction + #10#10 + FContent);
  FModalResult := MessageBoxW(GetMainFormHwnd(), WidePtr(WContent), WidePtr(WTitle), MbFlags);
  Result := (FModalResult <> IDCANCEL) and (FModalResult <> 0);
end;

function TClipboard.GetAsText(): string;
var
  H, P: Pointer;
begin
  Result := '';
  if IsClipboardFormatAvailable(CF_UNICODETEXT) = 0 then Exit;
  if OpenClipboard(nil) = 0 then Exit;
  H := GetClipboardData(CF_UNICODETEXT);
  if H <> nil then
  begin
    P := GlobalLock(H);
    if P <> nil then
    begin
      Result := WideToUtf8(P, -1);
      GlobalUnlock(H);
    end;
  end;
  CloseClipboard();
end;

procedure TClipboard.SetAsText(const AValue: string);
var
  W: TWideBuf;
  H, P: Pointer;
  I: Int;
  Dst: PUInt16;
begin
  W := Utf8ToWide(AValue);
  if OpenClipboard(nil) = 0 then Exit;
  EmptyClipboard();
  H := GlobalAlloc(GMEM_MOVEABLE, UInt64(Length(W) * 2));
  if H <> nil then
  begin
    P := GlobalLock(H);
    if P <> nil then
    begin
      for I := 0 to Length(W) - 1 do
      begin
        Dst := P + I * 2;
        Dst^ := W[I];
      end;
      GlobalUnlock(H);
      SetClipboardData(CF_UNICODETEXT, H);
    end;
  end;
  CloseClipboard();
end;

{ TFindDialog }

constructor TFindDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Title := 'Find';
  FFindText := '';
  FMatchCase := False;
  FWholeWord := False;
end;

function TFindDialog.Execute(): Boolean;
var
  Dlg: TForm;
  Lbl: TLabel;
  Edt: TEdit;
  ChkCase, ChkWord: TCheckBox;
  BtnOk, BtnCancel: TBitBtn;
  Ev: TNotifyEvent;
begin
  Result := False;
  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 380;
    Dlg.Height := 168;
    if Title <> '' then Dlg.Caption := Title
    else Dlg.Caption := 'Find';

    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.SetBounds(14, 14, 72, 20);
    Lbl.Caption := 'Find what:';

    Edt := TEdit.Create(Dlg);
    Edt.Parent := Dlg;
    Edt.SetBounds(90, 12, 266, 24);
    Edt.Text := FFindText;

    ChkCase := TCheckBox.Create(Dlg);
    ChkCase.Parent := Dlg;
    ChkCase.SetBounds(14, 48, 130, 22);
    ChkCase.Caption := 'Match case';
    ChkCase.Checked := FMatchCase;

    ChkWord := TCheckBox.Create(Dlg);
    ChkWord.Parent := Dlg;
    ChkWord.SetBounds(154, 48, 140, 22);
    ChkWord.Caption := 'Whole word';
    ChkWord.Checked := FWholeWord;

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    BtnOk.Caption := 'Find Next';
    BtnOk.SetBounds(184, 86, 84, 28);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    BtnCancel.SetBounds(274, 86, 82, 28);

    if Dlg.ShowModal() = mrOk then
    begin
      FFindText := Edt.Text;
      FMatchCase := ChkCase.Checked;
      FWholeWord := ChkWord.Checked;
      Ev := FOnFind;
      if Assigned(Ev) then Ev(Self);
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

{ TReplaceDialog }

constructor TReplaceDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Title := 'Replace';
  FReplaceText := '';
  FReplaceAllClicked := False;
end;

function TReplaceDialog.Execute(): Boolean;
var
  Dlg: TForm;
  LblFind, LblRep: TLabel;
  EdtFind, EdtRep: TEdit;
  ChkCase, ChkAll: TCheckBox;
  BtnOk, BtnCancel: TBitBtn;
  Ev: TNotifyEvent;
begin
  Result := False;
  FReplaceAllClicked := False;
  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 396;
    Dlg.Height := 196;
    if Title <> '' then Dlg.Caption := Title
    else Dlg.Caption := 'Replace';

    LblFind := TLabel.Create(Dlg);
    LblFind.Parent := Dlg;
    LblFind.SetBounds(14, 14, 84, 20);
    LblFind.Caption := 'Find what:';

    EdtFind := TEdit.Create(Dlg);
    EdtFind.Parent := Dlg;
    EdtFind.SetBounds(104, 12, 268, 24);
    EdtFind.Text := FindText;

    LblRep := TLabel.Create(Dlg);
    LblRep.Parent := Dlg;
    LblRep.SetBounds(14, 46, 84, 20);
    LblRep.Caption := 'Replace with:';

    EdtRep := TEdit.Create(Dlg);
    EdtRep.Parent := Dlg;
    EdtRep.SetBounds(104, 44, 268, 24);
    EdtRep.Text := FReplaceText;

    ChkCase := TCheckBox.Create(Dlg);
    ChkCase.Parent := Dlg;
    ChkCase.SetBounds(14, 78, 120, 22);
    ChkCase.Caption := 'Match case';
    ChkCase.Checked := MatchCase;

    ChkAll := TCheckBox.Create(Dlg);
    ChkAll.Parent := Dlg;
    ChkAll.SetBounds(154, 78, 140, 22);
    ChkAll.Caption := 'Replace all';

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    BtnOk.Caption := 'Replace';
    BtnOk.SetBounds(198, 114, 84, 28);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    BtnCancel.SetBounds(288, 114, 84, 28);

    if Dlg.ShowModal() = mrOk then
    begin
      FindText := EdtFind.Text;
      FReplaceText := EdtRep.Text;
      MatchCase := ChkCase.Checked;
      FReplaceAllClicked := ChkAll.Checked;
      Ev := FOnReplace;
      if Assigned(Ev) then Ev(Self);
      Result := True;
    end;
  finally
    Dlg.Free();
  end;
end;

{ TPrintDialog }

constructor TPrintDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFromPage := 1;
  FToPage := 1;
  FMinPage := 1;
  FMaxPage := 1;
  FCopies := 1;
  FPrintToFile := False;
  FPrinterDC := nil;
end;

destructor TPrintDialog.Destroy;
begin
  if FPrinterDC <> nil then
  begin
    DeleteDC(FPrinterDC);
    FPrinterDC := nil;
  end;
  inherited Destroy();
end;

function TPrintDialog.Execute(): Boolean;
var
  Pd: TPrintDlgW;
begin
  if FPrinterDC <> nil then
  begin
    DeleteDC(FPrinterDC);
    FPrinterDC := nil;
  end;
  FillByte(Pd, SizeOf(TPrintDlgW), 0);
  Pd.LStructSize := SizeOf(TPrintDlgW);
  Pd.HwndOwner := GetMainFormHwnd();
  Pd.Flags := PD_RETURNDC or PD_NOSELECTION;
  Pd.NFromPage := UInt16(FFromPage);
  Pd.NToPage := UInt16(FToPage);
  Pd.NMinPage := UInt16(FMinPage);
  Pd.NMaxPage := UInt16(FMaxPage);
  Pd.NCopies := UInt16(FCopies);
  Result := PrintDlgW(@Pd) <> 0;
  if Result then
  begin
    FFromPage := Int32(Pd.NFromPage);
    FToPage := Int32(Pd.NToPage);
    FCopies := Int32(Pd.NCopies);
    FPrinterDC := Pd.HDC;
  end;
end;

{ TPageSetupDialog }

constructor TPageSetupDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMarginLeft := 1000;
  FMarginTop := 1000;
  FMarginRight := 1000;
  FMarginBottom := 1000;
  FPaperWidth := 8500;
  FPaperHeight := 11000;
end;

function TPageSetupDialog.Execute(): Boolean;
var
  Psd: TPageSetupDlgW;
begin
  FillByte(Psd, SizeOf(TPageSetupDlgW), 0);
  Psd.LStructSize := SizeOf(TPageSetupDlgW);
  Psd.HwndOwner := GetMainFormHwnd();
  Psd.Flags := PSD_INTHOUSANDTHSOFINCHES;
  Psd.RtMargin.Left := FMarginLeft;
  Psd.RtMargin.Top := FMarginTop;
  Psd.RtMargin.Right := FMarginRight;
  Psd.RtMargin.Bottom := FMarginBottom;
  Result := PageSetupDlgW(@Psd) <> 0;
  if Result then
  begin
    FMarginLeft := Psd.RtMargin.Left;
    FMarginTop := Psd.RtMargin.Top;
    FMarginRight := Psd.RtMargin.Right;
    FMarginBottom := Psd.RtMargin.Bottom;
    FPaperWidth := Psd.PtPaperSize.X;
    FPaperHeight := Psd.PtPaperSize.Y;
  end;
end;

initialization
  Clipboard := TClipboard.Create();

end.
