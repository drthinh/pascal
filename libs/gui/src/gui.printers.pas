{
  GUI Printers - Object Pascal TPrinter (GDI Print Engine & Lazy winspool.drv)
  Zero static winspool.drv imports: printer enumeration loads dynamically on demand.
}
unit gui.printers;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics;

type
  TPrinterOrientation = (poPortrait, poLandscape);

  TPrinter = class
  private
    FPrinters: TStringItems;
    FPrinterIndex: Int32;
    FTitle: string;
    FOrientation: TPrinterOrientation;
    FPrinting: Boolean;
    FAborted: Boolean;
    FPageNumber: Int32;
    FPageWidth: Int32;
    FPageHeight: Int32;
    FDpiX: Int32;
    FDpiY: Int32;
    FPrinterDC: Pointer;
    FOwnsDC: Boolean;
    FCanvas: TCanvas;
    procedure ClosePrinterDC;
    procedure SetPrinterIndex(AValue: Int32);
    procedure RefreshCapabilities;
  public
    constructor Create;
    destructor Destroy; override;
    procedure RefreshPrinters;
    procedure AttachDC(AHdc: Pointer; AOwnsDC: Boolean = False);
    procedure BeginDoc;
    procedure NewPage;
    procedure EndDoc;
    procedure Abort;
    property Printers: TStringItems read FPrinters;
    property PrinterIndex: Int32 read FPrinterIndex write SetPrinterIndex;
    property Title: string read FTitle write FTitle;
    property Orientation: TPrinterOrientation read FOrientation write FOrientation;
    property Printing: Boolean read FPrinting;
    property Aborted: Boolean read FAborted;
    property PageNumber: Int32 read FPageNumber;
    property PageWidth: Int32 read FPageWidth;
    property PageHeight: Int32 read FPageHeight;
    property DpiX: Int32 read FDpiX;
    property DpiY: Int32 read FDpiY;
    property Handle: Pointer read FPrinterDC;
    property Canvas: TCanvas read FCanvas;
  end;

function Printer(): TPrinter;
procedure ReleasePrinter();

implementation

var
  GPrinter: TPrinter;

function Printer(): TPrinter;
begin
  if GPrinter = nil then
    GPrinter := TPrinter.Create();
  Result := GPrinter;
end;

procedure ReleasePrinter();
begin
  if GPrinter <> nil then
  begin
    GPrinter.Free();
    GPrinter := nil;
  end;
end;

{ TPrinter }

constructor TPrinter.Create;
begin
  inherited Create();
  FPrinters := TStringItems.Create();
  FCanvas := TCanvas.Create();
  FPrinterIndex := -1;
  FTitle := 'Blaise Document';
  FOrientation := poPortrait;
  FPrinting := False;
  FAborted := False;
  FPageNumber := 0;
  FPageWidth := 0;
  FPageHeight := 0;
  FDpiX := 600;
  FDpiY := 600;
  FPrinterDC := nil;
  FOwnsDC := False;
end;

destructor TPrinter.Destroy;
begin
  if FPrinting then Abort();
  ClosePrinterDC();
  FCanvas.Free();
  FPrinters.Free();
  inherited Destroy();
end;

procedure TPrinter.ClosePrinterDC;
begin
  if FCanvas <> nil then
    FCanvas.Bind(nil, 96);
  if (FPrinterDC <> nil) and FOwnsDC then
    DeleteDC(FPrinterDC);
  FPrinterDC := nil;
  FOwnsDC := False;
end;

procedure TPrinter.SetPrinterIndex(AValue: Int32);
begin
  if FPrinting then Exit;
  if (AValue >= -1) and (AValue < FPrinters.Count()) then
  begin
    FPrinterIndex := AValue;
    ClosePrinterDC();
  end;
end;

procedure TPrinter.RefreshPrinters;
var
  DefBuf: TWideBuf;
  DefLen, Needed, Returned, I: UInt32;
  DefName, NameS: string;
  Buf: array of UInt8;
  Pi: PPrinterInfo4W;
begin
  FPrinters.Clear();
  FPrinterIndex := -1;

  DefName := '';
  SetLength(DefBuf, 260);
  DefLen := 260;
  if GetDefaultPrinterW(@DefBuf[0], @DefLen) <> 0 then
    DefName := WideToUtf8(@DefBuf[0], -1);

  Needed := 0;
  Returned := 0;
  EnumPrintersW(PRINTER_ENUM_LOCAL or PRINTER_ENUM_CONNECTIONS, nil, 4, nil, 0, @Needed, @Returned);
  if Needed = 0 then Exit;

  SetLength(Buf, Int(Needed));
  Returned := 0;
  if EnumPrintersW(PRINTER_ENUM_LOCAL or PRINTER_ENUM_CONNECTIONS, nil, 4, @Buf[0], Needed, @Needed, @Returned) = 0 then
    Exit;

  for I := 0 to Returned - 1 do
  begin
    Pi := PPrinterInfo4W(@Buf[Int(I) * SizeOf(TPrinterInfo4W)]);
    if Pi^.PPrinterName <> nil then
    begin
      NameS := WideToUtf8(Pi^.PPrinterName, -1);
      FPrinters.Add(NameS);
      if (DefName <> '') and (NameS = DefName) then
        FPrinterIndex := Int32(I);
    end;
  end;
  if (FPrinterIndex < 0) and (FPrinters.Count() > 0) then
    FPrinterIndex := 0;
end;

procedure TPrinter.AttachDC(AHdc: Pointer; AOwnsDC: Boolean = False);
begin
  if FPrinting then Exit;
  ClosePrinterDC();
  FPrinterDC := AHdc;
  FOwnsDC := AOwnsDC and (AHdc <> nil);
  RefreshCapabilities();
end;

procedure TPrinter.RefreshCapabilities;
var
  W, H, DX, DY: Int32;
begin
  if FPrinterDC = nil then Exit;
  W := GetDeviceCaps(FPrinterDC, HORZRES);
  H := GetDeviceCaps(FPrinterDC, VERTRES);
  DX := GetDeviceCaps(FPrinterDC, LOGPIXELSX);
  DY := GetDeviceCaps(FPrinterDC, LOGPIXELSY);
  if W > 0 then FPageWidth := W;
  if H > 0 then FPageHeight := H;
  if DX > 0 then FDpiX := DX else FDpiX := 96;
  if DY > 0 then FDpiY := DY else FDpiY := 96;
end;

procedure TPrinter.BeginDoc;
var
  WDrv, WDev, WTitle: TWideBuf;
  DevName: string;
  Pd: TPrintDlgW;
  Di: TDocInfoW;
begin
  if FPrinting then Exit;
  FAborted := False;
  FPageNumber := 0;

  if FPrinterDC = nil then
  begin
    if FPrinters.Count() = 0 then RefreshPrinters();
    if (FPrinterIndex >= 0) and (FPrinterIndex < FPrinters.Count()) then
    begin
      DevName := FPrinters.GetString(FPrinterIndex);
      WDrv := Utf8ToWide('WINSPOOL');
      WDev := Utf8ToWide(DevName);
      FPrinterDC := CreateDCW(WidePtr(WDrv), WidePtr(WDev), nil, nil);
      FOwnsDC := FPrinterDC <> nil;
    end;
    if FPrinterDC = nil then
    begin
      FillByte(Pd, SizeOf(TPrintDlgW), 0);
      Pd.LStructSize := SizeOf(TPrintDlgW);
      Pd.Flags := PD_RETURNDEFAULT or PD_RETURNDC;
      if PrintDlgW(@Pd) <> 0 then
      begin
        FPrinterDC := Pd.HDC;
        FOwnsDC := FPrinterDC <> nil;
      end;
    end;
  end;

  if FPrinterDC = nil then Exit;
  RefreshCapabilities();

  FillByte(Di, SizeOf(TDocInfoW), 0);
  Di.CbSize := SizeOf(TDocInfoW);
  WTitle := Utf8ToWide(FTitle);
  Di.LpszDocName := WidePtr(WTitle);

  if StartDocW(FPrinterDC, @Di) > 0 then
  begin
    StartPage(FPrinterDC);
    FPrinting := True;
    FPageNumber := 1;
    FCanvas.Bind(FPrinterDC, UInt32(FDpiX));
  end;
end;

procedure TPrinter.NewPage;
begin
  if (not FPrinting) or (FPrinterDC = nil) then Exit;
  EndPage(FPrinterDC);
  StartPage(FPrinterDC);
  Inc(FPageNumber);
end;

procedure TPrinter.EndDoc;
begin
  if not FPrinting then Exit;
  FCanvas.Bind(nil, 96);
  if FPrinterDC <> nil then
  begin
    EndPage(FPrinterDC);
    gui.win32.EndDoc(FPrinterDC);
  end;
  FPrinting := False;
  ClosePrinterDC();
end;

procedure TPrinter.Abort;
begin
  if not FPrinting then Exit;
  FCanvas.Bind(nil, 96);
  if FPrinterDC <> nil then
    AbortDoc(FPrinterDC);
  FPrinting := False;
  FAborted := True;
  ClosePrinterDC();
end;

end.
