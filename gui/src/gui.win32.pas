{
  GUI Win32 FFI - Pointer-Safe Win64 API Bindings, ComCtl6 Version Check & HiDPI
  Every C struct parameter is typed as Pointer and passed via @Rec.
}
unit gui.win32;

interface

type
  TWideBuf = array of UInt16;
  PUInt8 = ^UInt8;
  PUInt16 = ^UInt16;
  PInt32 = ^Int32;
  PUInt32 = ^UInt32;

  TWndClassExW = record
    Size: UInt32;
    Style: UInt32;
    WndProc: Pointer;
    ClsExtra: Int32;
    WndExtra: Int32;
    Instance: Pointer;
    Icon: Pointer;
    Cursor: Pointer;
    Background: Pointer;
    MenuName: Pointer;
    ClassName: Pointer;
    IconSm: Pointer;
  end;

  TMsg = record
    Hwnd: Pointer;
    Message: UInt32;
    Pad: UInt32;
    WParam: UInt64;
    LParam: Int64;
    Time: UInt32;
    PtX, PtY: Int32;
    LPrivate: UInt32;
  end;

  TRect = record
    Left, Top, Right, Bottom: Int32;
  end;
  PRect = ^TRect;

  TPoint = record
    X, Y: Int32;
  end;

  TMinMaxInfo = record
    Reserved: TPoint;
    MaxSize: TPoint;
    MaxPosition: TPoint;
    MinTrackSize: TPoint;
    MaxTrackSize: TPoint;
  end;
  PMinMaxInfo = ^TMinMaxInfo;

  TPaintStruct = record
    Hdc: Pointer;
    Rest: array[0..63] of UInt8;
  end;

  TInitCommonControlsEx = record
    Size: UInt32;
    ICC: UInt32;
  end;

  TDllVersionInfo = record
    CbSize: UInt32;
    DwMajorVersion: UInt32;
    DwMinorVersion: UInt32;
    DwBuildNumber: UInt32;
    DwPlatformID: UInt32;
  end;

  TNMHdr = record
    HwndFrom: Pointer;
    IdFrom: UInt64;
    Code: UInt32;
    Pad: UInt32;
  end;
  PNMHdr = ^TNMHdr;

  TNMListView = record
    Hdr: TNMHdr;
    IItem: Int32;
    ISubItem: Int32;
    UNewState: UInt32;
    UOldState: UInt32;
    UChanged: UInt32;
    PtAction: TPoint;
    Pad0: UInt32;
    LParam: Int64;
  end;
  PNMListView = ^TNMListView;

  TTCItemW = record
    Mask: UInt32;
    DwState: UInt32;
    DwStateMask: UInt32;
    Pad0: UInt32;
    PszText: Pointer;
    CchTextMax: Int32;
    IImage: Int32;
    LParam: Int64;
  end;

  TLVColumnW = record
    Mask: UInt32;
    Fmt: Int32;
    Cx: Int32;
    Pad0: UInt32;
    PszText: Pointer;
    CchTextMax: Int32;
    ISubItem: Int32;
    IImage: Int32;
    IOrder: Int32;
    CxMin: Int32;
    CxDefault: Int32;
    CxIdeal: Int32;
    Pad1: UInt32;
  end;

  TLVItemW = record
    Mask: UInt32;
    IItem: Int32;
    ISubItem: Int32;
    State: UInt32;
    StateMask: UInt32;
    Pad0: UInt32;
    PszText: Pointer;
    CchTextMax: Int32;
    IImage: Int32;
    LParam: Int64;
    IIndent: Int32;
    IGroupId: Int32;
    CColumns: UInt32;
    Pad1: UInt32;
    PuColumns: Pointer;
    PiColFmt: Pointer;
    IGroup: Int32;
    Pad2: UInt32;
  end;
  PLVItemW = ^TLVItemW;

  TNMLVDispInfoW = record
    Hdr: TNMHdr;
    Item: TLVItemW;
  end;
  PNMLVDispInfoW = ^TNMLVDispInfoW;

  TTVItemW = record
    Mask: UInt32;
    Pad0: UInt32;
    HItem: Pointer;
    State: UInt32;
    StateMask: UInt32;
    PszText: Pointer;
    CchTextMax: Int32;
    IImage: Int32;
    ISelectedImage: Int32;
    CChildren: Int32;
    LParam: Int64;
  end;

  TTVInsertStructW = record
    HParent: Pointer;
    HInsertAfter: Pointer;
    Item: TTVItemW;
  end;

  THdItemW = record
    Mask: UInt32;
    Cxy: Int32;
    PszText: Pointer;
    Hbm: Pointer;
    CchTextMax: Int32;
    Fmt: Int32;
    LParam: Int64;
    IImage: Int32;
    IOrder: Int32;
    Typ: UInt32;
    Pad0: UInt32;
    PvFilter: Pointer;
    State: UInt32;
    Pad1: UInt32;
  end;

  PDrawItemStruct = ^TDrawItemStruct;
  TDrawItemStruct = record
    CtlType: UInt32;
    CtlID: UInt32;
    ItemID: UInt32;
    ItemAction: UInt32;
    ItemState: UInt32;
    Pad0: UInt32;
    HwndItem: Pointer;
    HDC: Pointer;
    RcItem: TRect;
    ItemData: UInt64;
  end;

  PMeasureItemStruct = ^TMeasureItemStruct;
  TMeasureItemStruct = record
    CtlType: UInt32;
    CtlID: UInt32;
    ItemID: UInt32;
    ItemWidth: UInt32;
    ItemHeight: UInt32;
    Pad0: UInt32;
    ItemData: UInt64;
  end;

  TDocInfoW = record
    CbSize: Int32;
    Pad0: Int32;
    LpszDocName: Pointer;
    LpszOutput: Pointer;
    LpszDatatype: Pointer;
    FwType: UInt32;
    Pad1: UInt32;
  end;

  PPrinterInfo4W = ^TPrinterInfo4W;
  TPrinterInfo4W = record
    PPrinterName: Pointer;
    PServerName: Pointer;
    Attributes: UInt32;
    Pad0: UInt32;
  end;

  TOpenFileNameW = record
    LStructSize: UInt32;
    Pad0: UInt32;
    HwndOwner: Pointer;
    HInstance: Pointer;
    LpstrFilter: Pointer;
    LpstrCustomFilter: Pointer;
    NMaxCustFilter: UInt32;
    NFilterIndex: UInt32;
    LpstrFile: Pointer;
    NMaxFile: UInt32;
    Pad1: UInt32;
    LpstrFileTitle: Pointer;
    NMaxFileTitle: UInt32;
    Pad2: UInt32;
    LpstrInitialDir: Pointer;
    LpstrTitle: Pointer;
    Flags: UInt32;
    NFileOffset: UInt16;
    NFileExtension: UInt16;
    LpstrDefExt: Pointer;
    LCustData: Int64;
    LpfnHook: Pointer;
    LpTemplateName: Pointer;
    PvReserved: Pointer;
    DwReserved: UInt32;
    FlagsEx: UInt32;
  end;

  TChooseColorW = record
    LStructSize: UInt32;
    Pad0: UInt32;
    HwndOwner: Pointer;
    HInstance: Pointer;
    RgbResult: UInt32;
    Pad1: UInt32;
    LpCustColors: Pointer;
    Flags: UInt32;
    Pad2: UInt32;
    LCustData: Int64;
    LpfnHook: Pointer;
    LpTemplateName: Pointer;
  end;

  TToolInfoW = record
    CbSize: UInt32;
    UFlags: UInt32;
    Hwnd: Pointer;
    UId: UInt64;
    Rect: TRect;
    HInst: Pointer;
    LpszText: Pointer;
    LParam: Int64;
    LpReserved: Pointer;
  end;

  TComboBoxExItemW = record
    Mask: UInt32;
    Pad0: UInt32;
    IItem: Int64;
    PszText: Pointer;
    CchTextMax: Int32;
    IImage: Int32;
    ISelectedImage: Int32;
    IOverlay: Int32;
    IIndent: Int32;
    Pad1: UInt32;
    LParam: Int64;
  end;

  TReBarBandInfoW = record
    CbSize: UInt32;
    FMask: UInt32;
    FStyle: UInt32;
    ClrFore: UInt32;
    ClrBack: UInt32;
    Pad0: UInt32;
    LpText: Pointer;
    Cch: UInt32;
    IImage: Int32;
    HwndChild: Pointer;
    CxMinChild: UInt32;
    CyMinChild: UInt32;
    Cx: UInt32;
    Pad1: UInt32;
    HbmBack: Pointer;
    WId: UInt32;
    CyChild: UInt32;
    CyMaxChild: UInt32;
    CyIntegral: UInt32;
    CxIdeal: UInt32;
    Pad2: UInt32;
    LParam: Int64;
    CxHeader: UInt32;
    Pad3: UInt32;
  end;

  TPrintDlgW = record
    LStructSize: UInt32;
    Pad0: UInt32;
    HwndOwner: Pointer;
    HDevMode: Pointer;
    HDevNames: Pointer;
    HDC: Pointer;
    Flags: UInt32;
    NFromPage: UInt16;
    NToPage: UInt16;
    NMinPage: UInt16;
    NMaxPage: UInt16;
    NCopies: UInt16;
    Pad1: UInt16;
    HInstance: Pointer;
    LCustData: Int64;
    LpfnPrintHook: Pointer;
    LpfnSetupHook: Pointer;
    LpPrintTemplateName: Pointer;
    LpSetupTemplateName: Pointer;
    HPrintTemplate: Pointer;
    HSetupTemplate: Pointer;
  end;

  TPageSetupDlgW = record
    LStructSize: UInt32;
    Pad0: UInt32;
    HwndOwner: Pointer;
    HDevMode: Pointer;
    HDevNames: Pointer;
    Flags: UInt32;
    PtPaperSize: TPoint;
    RtMinMargin: TRect;
    RtMargin: TRect;
    Pad1: UInt32;
    HInstance: Pointer;
    LCustData: Int64;
    LpfnPageSetupHook: Pointer;
    LpfnPagePaintHook: Pointer;
    LpPageSetupTemplateName: Pointer;
    HPageSetupTemplate: Pointer;
  end;

  TScrollInfo = record
    CbSize: UInt32;
    FMask: UInt32;
    NMin: Int32;
    NMax: Int32;
    NPage: UInt32;
    NPos: Int32;
    NTrackPos: Int32;
  end;

  TSystemTime = record
    WYear: UInt16;
    WMonth: UInt16;
    WDayOfWeek: UInt16;
    WDay: UInt16;
    WHour: UInt16;
    WMinute: UInt16;
    WSecond: UInt16;
    WMilliseconds: UInt16;
  end;

  TCharFormatW = record
    CbSize: UInt32;
    DwMask: UInt32;
    DwEffects: UInt32;
    YHeight: Int32;
    YOffset: Int32;
    CrTextColor: UInt32;
    BCharSet: UInt8;
    BPitchAndFamily: UInt8;
    SzFaceName: array[0..31] of UInt16;
    PadEnd: UInt16;
  end;

  TLogFontW = record
    LfHeight: Int32;
    LfWidth: Int32;
    LfEscapement: Int32;
    LfOrientation: Int32;
    LfWeight: Int32;
    LfItalic: UInt8;
    LfUnderline: UInt8;
    LfStrikeOut: UInt8;
    LfCharSet: UInt8;
    LfOutPrecision: UInt8;
    LfClipPrecision: UInt8;
    LfQuality: UInt8;
    LfPitchAndFamily: UInt8;
    LfFaceName: array[0..31] of UInt16;
  end;

  TChooseFontW = record
    LStructSize: UInt32;
    Pad0: UInt32;
    HwndOwner: Pointer;
    Hdc: Pointer;
    LpLogFont: Pointer;
    IPointSize: Int32;
    Flags: UInt32;
    RgbColors: UInt32;
    Pad1: UInt32;
    LCustData: Int64;
    LpfnHook: Pointer;
    LpTemplateName: Pointer;
    HInstance: Pointer;
    LpszStyle: Pointer;
    NFontType: UInt16;
    MissingAlign: UInt16;
    NSizeMin: Int32;
    NSizeMax: Int32;
    Pad2: UInt32;
  end;

  TBrowseInfoW = record
    HwndOwner: Pointer;
    PidlRoot: Pointer;
    PszDisplayName: Pointer;
    LpszTitle: Pointer;
    UlFlags: UInt32;
    Pad0: UInt32;
    Lpfn: Pointer;
    LParam: Int64;
    IImage: Int32;
    Pad1: UInt32;
  end;

  TTrackMouseEvent = record
    CbSize: UInt32;
    DwFlags: UInt32;
    HwndTrack: Pointer;
    DwHoverTime: UInt32;
    Pad0: UInt32;
  end;

  TNMLVCustomDraw = packed record
    Hdr: TNMHdr;
    DwDrawStage: UInt32;
    Pad1: UInt32;
    Hdc: Pointer;
    Rc: TRect;
    DwItemSpec: UInt64;
    UItemState: UInt32;
    Pad2: UInt32;
    LItemlParam: Int64;
    ClrText: UInt32;
    ClrTextBk: UInt32;
    ISubItem: Int32;
    DwItemType: UInt32;
    ClrFace: UInt32;
    IIconEffect: Int32;
    IIconPhase: Int32;
    IPartId: Int32;
    IStateId: Int32;
    RcText: TRect;
    UAlign: UInt32;
  end;
  PNMLVCustomDraw = ^TNMLVCustomDraw;

  TDropFilesHeader = packed record
    PFiles: UInt32;
    PtX: Int32;
    PtY: Int32;
    FNC: Int32;
    FWide: Int32;
  end;
  PDropFilesHeader = ^TDropFilesHeader;

  TBitmapInfoHeaderDIB = packed record
    BiSize: UInt32;
    BiWidth: Int32;
    BiHeight: Int32;
    BiPlanes: UInt16;
    BiBitCount: UInt16;
    BiCompression: UInt32;
    BiSizeImage: UInt32;
    BiXPelsPerMeter: Int32;
    BiYPelsPerMeter: Int32;
    BiClrUsed: UInt32;
    BiClrImportant: UInt32;
  end;
  PBitmapInfoHeaderDIB = ^TBitmapInfoHeaderDIB;

  TTaskDialogConfig = packed record
    CbSize: UInt32;
    HwndParent: Pointer;
    HInstance: Pointer;
    DwFlags: UInt32;
    DwCommonButtons: UInt32;
    PszWindowTitle: Pointer;
    HMainIcon: Pointer;
    PszMainInstruction: Pointer;
    PszContent: Pointer;
    CButtons: UInt32;
    PButtons: Pointer;
    NDefaultButton: Int32;
    CRadioButtons: UInt32;
    PRadioButtons: Pointer;
    NDefaultRadioButton: Int32;
    PszVerificationText: Pointer;
    PszExpandedInformation: Pointer;
    PszExpandedControlText: Pointer;
    PszCollapsedControlText: Pointer;
    HFooterIcon: Pointer;
    PszFooter: Pointer;
    PfCallback: Pointer;
    LpCallbackData: Int64;
    CxWidth: UInt32;
  end;

  TBitmapRec = record
    BmType: Int32;
    BmWidth: Int32;
    BmHeight: Int32;
    BmWidthBytes: Int32;
    BmPlanes: UInt16;
    BmBitsPixel: UInt16;
    Pad0: UInt32;
    BmBits: Pointer;
  end;

  TBitmapInfoHeader = record
    BiSize: UInt32;
    BiWidth: Int32;
    BiHeight: Int32;
    BiPlanes: UInt16;
    BiBitCount: UInt16;
    BiCompression: UInt32;
    BiSizeImage: UInt32;
    BiXPelsPerMeter: Int32;
    BiYPelsPerMeter: Int32;
    BiClrUsed: UInt32;
    BiClrImportant: UInt32;
  end;

const
  CS_HREDRAW = 2;
  CS_VREDRAW = 1;
  CS_DBLCLKS = 8;

  CW_USEDEFAULT = Int32($80000000);

  WS_OVERLAPPED = $00000000;
  WS_POPUP = $80000000;
  WS_CHILD = $40000000;
  WS_VISIBLE = $10000000;
  WS_DISABLED = $08000000;
  WS_CLIPSIBLINGS = $04000000;
  WS_CLIPCHILDREN = $02000000;
  WS_MAXIMIZEBOX = $00010000;
  WS_MINIMIZEBOX = $00020000;
  WS_TABSTOP = $00010000;
  WS_GROUP = $00020000;
  WS_THICKFRAME = $00040000;
  WS_SYSMENU = $00080000;
  WS_BORDER = $00800000;
  WS_DLGFRAME = $00400000;
  WS_CAPTION = $00C00000;
  WS_VSCROLL = $00200000;
  WS_HSCROLL = $00100000;
  WS_OVERLAPPEDWINDOW = $00CF0000;
  WS_DIALOGWINDOW = WS_OVERLAPPED or WS_CAPTION or WS_SYSMENU;

  WS_EX_CLIENTEDGE = $00000200;
  WS_EX_STATICEDGE = $00020000;
  WS_EX_CONTROLPARENT = $00010000;
  WS_EX_LAYERED = $00080000;
  LWA_ALPHA = $00000002;
  GWL_EXSTYLE = -20;
  GWLP_WNDPROC = -4;

  SS_LEFT = $00000000;
  SS_SUNKEN = $00001000;
  SS_ETCHEDHORZ = $00000010;
  SS_ETCHEDVERT = $00000011;
  SS_ETCHEDFRAME = $00000012;
  SS_NOPREFIX = $00000080;

  SBS_HORZ = $0000;
  SBS_VERT = $0001;
  SIF_RANGE = $0001;
  SIF_PAGE = $0002;
  SIF_POS = $0004;
  SIF_TRACKPOS = $0010;
  SIF_ALL = SIF_RANGE or SIF_PAGE or SIF_POS or SIF_TRACKPOS;
  SB_HORZ = 0;
  SB_VERT = 1;
  SB_CTL = 2;
  SB_LINEUP = 0;
  SB_LINEDOWN = 1;
  SB_PAGEUP = 2;
  SB_PAGEDOWN = 3;
  SB_THUMBPOSITION = 4;
  SB_THUMBTRACK = 5;

  LBS_MULTIPLESEL = $0008;
  LBS_EXTENDEDSEL = $0800;
  LB_SETSEL = $0185;
  LB_GETSEL = $0187;

  CBS_DROPDOWN = $0002;
  CBS_DROPDOWNLIST = $0003;
  CBS_OWNERDRAWFIXED = $0010;
  CBS_HASSTRINGS = $0200;

  ODS_SELECTED = $0001;
  ODS_FOCUS = $0010;

  SIZE_RESTORED = 0;
  SIZE_MINIMIZED = 1;
  SIZE_MAXIMIZED = 2;

  SW_HIDE = 0;
  SW_SHOWNORMAL = 1;
  SW_MAXIMIZE = 3;
  SW_SHOW = 5;
  SW_MINIMIZE = 6;
  SW_RESTORE = 9;

  HWND_TOP = 0;
  HWND_BOTTOM = 1;

  WM_DESTROY = $0002;
  WM_SIZE = $0005;
  WM_SETFOCUS = $0007;
  WM_KILLFOCUS = $0008;
  WM_SETREDRAW = $000B;
  WM_PAINT = $000F;
  WM_CLOSE = $0010;
  WM_QUIT = $0012;
  WM_ERASEBKGND = $0014;
  WM_ACTIVATEAPP = $001C;
  WM_GETMINMAXINFO = $0024;
  WM_DRAWITEM = $002B;
  WM_MEASUREITEM = $002C;
  WM_SETFONT = $0030;
  WM_NOTIFY = $004E;
  WM_CONTEXTMENU = $007B;
  WM_SETICON = $0080;
  WM_KEYDOWN = $0100;
  WM_CHAR = $0102;
  WM_COMMAND = $0111;
  WM_TIMER = $0113;
  WM_HSCROLL = $0114;
  WM_VSCROLL = $0115;
  WM_SETCURSOR = $0020;
  WM_MOUSEMOVE = $0200;
  WM_LBUTTONDOWN = $0201;
  WM_LBUTTONUP = $0202;
  WM_LBUTTONDBLCLK = $0203;
  WM_RBUTTONDOWN = $0204;
  WM_RBUTTONUP = $0205;
  WM_MBUTTONDOWN = $0207;
  WM_MBUTTONUP = $0208;
  WM_MOUSELEAVE = $02A3;
  WM_DROPFILES = $0233;
  WM_DPICHANGED = $02E0;
  TME_LEAVE = $00000002;

  { Tooltips }
  TTS_ALWAYSTIP = $01;
  TTS_NOPREFIX = $02;
  TTF_IDISHWND = $0001;
  TTF_SUBCLASS = $0010;
  TTM_ACTIVATE = $0401;
  TTM_ADDTOOLW = $0432;
  TTM_UPDATETIPTEXTW = $0439;

  { UpDown }
  UDS_SETBUDDYINT = $0002;
  UDS_ALIGNRIGHT = $0004;
  UDS_ARROWKEYS = $0020;
  UDS_NOTHOUSANDS = $0080;
  UDM_SETRANGE32 = $046F;
  UDM_GETPOS32 = $0472;
  UDM_SETPOS32 = $0471;
  UDM_SETBUDDY = $0469;

  { DateTimePicker & MonthCal }
  DTS_SHORTDATEFORMAT = $0000;
  DTS_TIMEFORMAT = $0009;
  DTM_GETSYSTEMTIME = $1001;
  DTM_SETSYSTEMTIME = $1002;
  GDT_VALID = 0;
  DTN_DATETIMECHANGE = UInt32($FFFFFD09);
  MCM_GETCURSEL = $1001;
  MCM_SETCURSEL = $1002;
  MCN_SELCHANGE = UInt32($FFFFFD0E);

  { HotKey }
  HKM_SETHOTKEY = $0401;
  HKM_GETHOTKEY = $0402;

  { RichEdit & CharFormat }
  EM_SETCHARFORMAT = $0444;
  SCF_SELECTION = $0001;
  CFM_BOLD = $00000001;
  CFM_ITALIC = $00000002;
  CFM_COLOR = $40000000;
  CFM_SIZE = $80000000;
  CFM_FACE = $20000000;
  CFE_BOLD = $0001;
  CFE_ITALIC = $0002;

  { ListView Checkboxes }
  LVS_LIST = $0003;
  LVS_EX_CHECKBOXES = $00000004;
  LVM_GETITEMSTATE = $102C;
  LVIS_STATEIMAGEMASK = $F000;

  { ChooseFont & SHBrowseForFolder }
  CF_SCREENFONTS = $00000001;
  CF_INITTOLOGFONTSTRUCT = $00000040;
  CF_EFFECTS = $00000100;
  BIF_RETURNONLYFSDIRS = $00000001;
  BIF_NEWDIALOGSTYLE = $00000040;

  { LoadImage / StretchBlt / DIB / Cursor / Controls }
  IMAGE_BITMAP = 0;
  LR_LOADFROMFILE = $00000010;
  HALFTONE = 4;
  BI_RGB = 0;
  DIB_RGB_COLORS = 0;
  HTCLIENT = 1;
  GWL_STYLE = -16;
  CBS_SIMPLE = $0001;
  PBS_MARQUEE = $08;
  LVSIL_SMALL = 1;
  TVSIL_NORMAL = 0;

  SWP_NOSIZE = $0001;
  SWP_NOMOVE = $0002;
  SWP_NOZORDER = $0004;
  SWP_NOACTIVATE = $0010;

  SM_CXSCREEN = 0;
  SM_CYSCREEN = 1;

  BS_PUSHBUTTON = $00000000;
  BS_DEFPUSHBUTTON = $00000001;
  BS_NOTIFY = $00004000;
  BS_AUTOCHECKBOX = $00000003;
  BS_AUTORADIOBUTTON = $00000009;
  BS_GROUPBOX = $00000007;

  ES_LEFT = $0000;
  ES_MULTILINE = $0004;
  ES_PASSWORD = $0020;
  ES_AUTOHSCROLL = $0080;
  ES_AUTOVSCROLL = $0040;
  ES_READONLY = $0800;
  ES_WANTRETURN = $1000;

  LBS_NOTIFY = $0001;
  LBS_NOINTEGRALHEIGHT = $0100;

  TBS_AUTOTICKS = $0001;
  TBS_HORZ = $0000;

  SBARS_SIZEGRIP = $0100;

  BN_CLICKED = 0;
  BN_SETFOCUS = 6;
  BN_KILLFOCUS = 7;
  EN_SETFOCUS = $0100;
  EN_KILLFOCUS = $0200;
  EN_CHANGE = $0300;
  LBN_SELCHANGE = 1;
  LBN_SETFOCUS = 4;
  LBN_KILLFOCUS = 5;
  CBN_SELCHANGE = 1;
  CBN_SETFOCUS = 3;
  CBN_KILLFOCUS = 4;
  GW_HWNDNEXT = 2;
  OBJID_CLIENT = UInt32($FFFFFFFC);
  CHILDID_SELF = 0;

  BM_GETCHECK = $00F0;
  BM_SETCHECK = $00F1;
  BM_CLICK = $00F5;
  BST_UNCHECKED = 0;
  BST_CHECKED = 1;

  EM_SETSEL = $00B1;
  EM_REPLACESEL = $00C2;
  EM_SETLIMITTEXT = $00C5;
  EM_SETREADONLY = $00CF;

  LB_ADDSTRING = $0180;
  LB_RESETCONTENT = $0184;
  LB_SETCURSEL = $0186;
  LB_GETCURSEL = $0188;
  LB_GETTEXT = $0189;
  LB_GETTEXTLEN = $018A;
  LB_GETCOUNT = $018B;

  CB_ADDSTRING = $0143;
  CB_RESETCONTENT = $014B;
  CB_GETCOUNT = $0146;
  CB_GETCURSEL = $0147;
  CB_GETLBTEXT = $0148;
  CB_GETLBTEXTLEN = $0149;
  CB_SETCURSEL = $014E;

  WM_USER = $0400;
  PBM_SETRANGE32 = WM_USER + 6;
  PBM_SETPOS = WM_USER + 2;
  PBM_SETMARQUEE = WM_USER + 10;

  TBM_GETPOS = WM_USER;
  TBM_SETPOS = WM_USER + 5;
  TBM_SETRANGEMIN = WM_USER + 7;
  TBM_SETRANGEMAX = WM_USER + 8;

  SB_SETPARTS = WM_USER + 4;
  SB_SETTEXTW = WM_USER + 11;

  TCS_TABS = $0000;
  TCIF_TEXT = $0001;
  TCM_GETITEMCOUNT = $1304;
  TCM_DELETEITEM = $1308;
  TCM_GETCURSEL = $130B;
  TCM_SETCURSEL = $130C;
  TCM_ADJUSTRECT = $1328;
  TCM_SETITEMW = $133D;
  TCM_INSERTITEMW = $133E;
  TCN_SELCHANGE = UInt32($FFFFFDD9);
  NM_DBLCLK = UInt32($FFFFFFFD);

  LVS_REPORT = $0001;
  LVS_SINGLESEL = $0004;
  LVS_SHOWSELALWAYS = $0008;
  LVS_OWNERDATA = $1000;
  LVS_EX_GRIDLINES = $00000001;
  LVS_EX_FULLROWSELECT = $00000020;
  LVS_EX_DOUBLEBUFFER = $00010000;
  LVSICF_NOINVALIDATEALL = $0001;
  LVSICF_NOSCROLL = $0002;
  LVCF_FMT = $0001;
  LVCF_WIDTH = $0002;
  LVCF_TEXT = $0004;
  LVCF_SUBITEM = $0008;
  LVCFMT_LEFT = $0000;
  LVIF_TEXT = $0001;
  LVIF_IMAGE = $0002;
  LVIF_STATE = $0008;
  LVIS_SELECTED = $0002;
  LVIS_FOCUSED = $0001;
  LVNI_SELECTED = $0002;
  LVM_FIRST = $1000;
  LVM_SETIMAGELIST = LVM_FIRST + 3;
  LVM_GETITEMCOUNT = LVM_FIRST + 4;
  LVM_DELETEITEM = LVM_FIRST + 8;
  LVM_DELETEALLITEMS = LVM_FIRST + 9;
  LVM_GETNEXTITEM = LVM_FIRST + 12;
  LVM_ENSUREVISIBLE = LVM_FIRST + 19;
  LVM_GETHEADER = LVM_FIRST + 31;
  LVM_GETTOPINDEX = LVM_FIRST + 39;
  LVM_SETITEMSTATE = LVM_FIRST + 43;
  LVM_SETITEMCOUNT = LVM_FIRST + 47;
  LVM_SORTITEMS = LVM_FIRST + 48;
  LVM_SETEXTENDEDLISTVIEWSTYLE = LVM_FIRST + 54;
  LVM_INSERTITEMW = LVM_FIRST + 77;
  LVM_SETCOLUMNW = LVM_FIRST + 96;
  LVM_INSERTCOLUMNW = LVM_FIRST + 97;
  LVM_GETITEMTEXTW = LVM_FIRST + 115;
  LVM_SETITEMTEXTW = LVM_FIRST + 116;
  LVN_ITEMCHANGED = UInt32($FFFFFF9B);
  LVN_COLUMNCLICK = UInt32($FFFFFF94);
  LVN_GETDISPINFOW = UInt32($FFFFFF4F);

  NM_CUSTOMDRAW = UInt32($FFFFFFF4);
  CDDS_PREPAINT = $00000001;
  CDDS_ITEM = $00010000;
  CDDS_ITEMPREPAINT = $00010001;
  CDDS_SUBITEM = $00020000;
  CDRF_DODEFAULT = $00000000;
  CDRF_NEWFONT = $00000002;
  CDRF_NOTIFYITEMDRAW = $00000020;
  CDRF_NOTIFYSUBITEMDRAW = $00000020;

  TVS_HASBUTTONS = $0001;
  TVS_HASLINES = $0002;
  TVS_LINESATROOT = $0004;
  TVS_SHOWSELALWAYS = $0020;
  TVIF_TEXT = $0001;
  TVIF_IMAGE = $0002;
  TVIF_HANDLE = $0010;
  TVIF_SELECTEDIMAGE = $0020;
  TVE_EXPAND = $0002;
  TVGN_CARET = $0009;
  TVI_ROOT_VAL = $FFFFFFFFFFFF0000;
  TVI_LAST_VAL = $FFFFFFFFFFFF0002;
  TV_FIRST = $1100;
  TVM_DELETEITEM = TV_FIRST + 1;
  TVM_EXPAND = TV_FIRST + 2;
  TVM_SETIMAGELIST = TV_FIRST + 9;
  TVM_GETNEXTITEM = TV_FIRST + 10;
  TVM_SELECTITEM = TV_FIRST + 11;
  TVM_INSERTITEMW = TV_FIRST + 50;
  TVM_GETITEMW = TV_FIRST + 62;
  TVN_SELCHANGEDW = UInt32($FFFFFE3D);

  MF_STRING = $00000000;
  MF_GRAYED = $00000001;
  MF_DISABLED = $00000002;
  MF_CHECKED = $00000008;
  MF_POPUP = $00000010;
  MF_SEPARATOR = $00000800;
  MF_BYCOMMAND = $00000000;
  TPM_LEFTALIGN = $0000;
  TPM_RIGHTBUTTON = $0002;

  CF_DIB = 8;
  CF_UNICODETEXT = 13;
  CF_HDROP = 15;
  GMEM_MOVEABLE = 2;
  GMEM_ZEROINIT = $0040;
  GHND = GMEM_MOVEABLE or GMEM_ZEROINIT;

  TDCBF_OK_BUTTON = $0001;
  TDCBF_YES_BUTTON = $0002;
  TDCBF_NO_BUTTON = $0004;
  TDCBF_CANCEL_BUTTON = $0008;
  TDCBF_RETRY_BUTTON = $0010;
  TDCBF_CLOSE_BUTTON = $0020;
  TD_WARNING_ICON = 65535;
  TD_ERROR_ICON = 65534;
  TD_INFORMATION_ICON = 65533;
  TD_SHIELD_ICON = 65532;

  OFN_OVERWRITEPROMPT = $00000002;
  OFN_PATHMUSTEXIST = $00000800;
  OFN_FILEMUSTEXIST = $00001000;
  OFN_NOCHANGEDIR = $00000008;
  CC_RGBINIT = $00000001;
  CC_FULLOPEN = $00000002;

  COLOR_BTNFACE = 15;
  COLOR_WINDOW = 5;

  IDC_ARROW = 32512;
  IDC_IBEAM = 32513;
  IDC_WAIT = 32514;
  IDC_CROSS = 32515;
  IDC_SIZEWE = 32644;
  IDC_SIZENS = 32645;
  IDC_SIZEALL = 32646;
  IDC_NO = 32648;
  IDC_HAND = 32649;
  IDI_APPLICATION = 32512;

  ICON_SMALL = 0;
  ICON_BIG = 1;
  IMAGE_ICON = 1;
  LR_DEFAULTSIZE = $0040;
  LR_SHARED = $8000;
  DI_NORMAL = $0003;
  SM_CXICON = 11;
  SM_CYICON = 12;
  SM_CXSMICON = 49;
  SM_CYSMICON = 50;

  DEFAULT_GUI_FONT = 17;
  TRANSPARENT = 1;
  PS_SOLID = 0;
  PS_DASH = 1;
  PS_DOT = 2;
  SRCCOPY = $00CC0020;

  DT_LEFT = $0000;
  DT_CENTER = $0001;
  DT_VCENTER = $0004;
  DT_SINGLELINE = $0020;
  DT_NOPREFIX = $0800;

  MB_OK = $00000000;
  MB_OKCANCEL = $00000001;
  MB_YESNO = $00000004;
  MB_YESNOCANCEL = $00000003;
  MB_ICONERROR = $00000010;
  MB_ICONQUESTION = $00000020;
  MB_ICONWARNING = $00000030;
  MB_ICONINFORMATION = $00000040;
  IDOK = 1;
  IDCANCEL = 2;
  IDYES = 6;
  IDNO = 7;

  ICC_WIN95_CLASSES = $000000FF;
  ICC_ANIMATE_CLASS = $00000080;
  ICC_DATE_CLASSES = $00000100;
  ICC_USEREX_CLASSES = $00000200;
  ICC_COOL_CLASSES = $00000400;
  ICC_INTERNET_CLASSES = $00000800;
  ICC_PAGESCROLLER_CLASS = $00001000;
  ICC_STANDARD_CLASSES = $00004000;
  ICC_LINK_CLASS = $00008000;
  WM_CAPTURECHANGED = $0215;
  SPI_GETWORKAREA = $0030;
  GA_ROOT = 2;
  WM_MOUSEWHEEL = $020A;
  EM_SETCUEBANNER = $1501;
  BS_SPLITBUTTON = $0000000C;
  BS_COMMANDLINK = $0000000E;
  BCM_SETNOTE = $1609;
  BCM_SETSHIELD = $160C;
  BCN_DROPDOWN = UInt32($FFFFFB20);
  IPM_CLEARADDRESS = WM_USER + 100;
  IPM_SETADDRESS = WM_USER + 101;
  IPM_GETADDRESS = WM_USER + 102;
  IPM_ISBLANK = WM_USER + 105;
  IPN_FIELDCHANGED = UInt32($FFFFFCA4);
  CBEM_SETIMAGELIST = WM_USER + 2;
  CBEM_INSERTITEMW = WM_USER + 11;
  CBEIF_TEXT = $00000001;
  CBEIF_IMAGE = $00000002;
  CBEIF_SELECTEDIMAGE = $00000004;
  CBEIF_INDENT = $00000010;
  RBS_VARHEIGHT = $00000200;
  RBS_BANDBORDERS = $00000400;
  RB_INSERTBANDW = WM_USER + 10;
  RBBIM_STYLE = $00000001;
  RBBIM_TEXT = $00000004;
  RBBIM_CHILD = $00000010;
  RBBIM_CHILDSIZE = $00000020;
  RBBIM_SIZE = $00000040;
  RBBS_GRIPPERALWAYS = $00000080;
  PGS_VERT = $0000;
  PGS_HORZ = $0001;
  PGM_SETCHILD = $1401;
  PGM_RECALCSIZE = $1402;
  PD_RETURNDC = $00000100;
  PD_NOSELECTION = $00000004;
  PD_NOPAGENUMS = $00000008;
  PD_PRINTSETUP = $00000040;
  PD_RETURNDEFAULT = $00000400;

  HORZRES = 8;
  VERTRES = 10;
  LOGPIXELSX = 88;
  LOGPIXELSY = 90;
  PHYSICALWIDTH = 110;
  PHYSICALHEIGHT = 111;
  PHYSICALOFFSETX = 112;
  PHYSICALOFFSETY = 113;

  PRINTER_ENUM_LOCAL = $00000002;
  PRINTER_ENUM_CONNECTIONS = $00000004;
  PSD_RETURNDEFAULT = $00000400;
  PSD_INTHOUSANDTHSOFINCHES = $00000004;
  PSD_INHUNDREDTHSOFMILLIMETERS = $00000008;
  NM_CLICK = UInt32($FFFFFFFE);
  DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2 = -4;

  HDI_WIDTH = $0001;
  HDI_TEXT = $0002;
  HDI_FORMAT = $0004;
  HDF_LEFT = $0000;
  HDF_SORTDOWN = $0200;
  HDF_SORTUP = $0400;
  HDS_BUTTONS = $0002;
  HDM_FIRST = $1200;
  HDM_GETITEMCOUNT = HDM_FIRST + 0;
  HDM_INSERTITEMW = HDM_FIRST + 10;
  HDM_GETITEMW = HDM_FIRST + 11;
  HDM_SETITEMW = HDM_FIRST + 12;
  HDN_ITEMCLICKW = UInt32($FFFFFEC0);

  ILC_MASK = $0001;
  ILC_COLOR32 = $0020;
  ILD_NORMAL = $0000;

  GENERIC_READ = $80000000;
  GENERIC_WRITE = $40000000;
  FILE_SHARE_READ = $00000001;
  CREATE_ALWAYS = 2;
  OPEN_EXISTING = 3;
  FILE_ATTRIBUTE_NORMAL = $00000080;

  HWND_TOPMOST_VAL = Int64(-1);
  HWND_NOTOPMOST_VAL = Int64(-2);

function GetModuleHandleW(AName: Pointer): Pointer; cdecl;
  external 'kernel32' name 'GetModuleHandleW';
function GetModuleFileNameW(AModule, ABuf: Pointer; ASize: UInt32): UInt32; cdecl;
  external 'kernel32' name 'GetModuleFileNameW';
function CreateFileW(AFileName: Pointer; AAccess, AShare: UInt32;
  ASec: Pointer; ADisp, AFlags: UInt32; ATmpl: Pointer): Pointer; cdecl;
  external 'kernel32' name 'CreateFileW';
function ReadFile(AHFile, ABuf: Pointer; ANBytes: UInt32;
  AReadPtr, AOverlapped: Pointer): Int32; cdecl;
  external 'kernel32' name 'ReadFile';
function WriteFile(AHFile, ABuf: Pointer; ANBytes: UInt32;
  AWrittenPtr, AOverlapped: Pointer): Int32; cdecl;
  external 'kernel32' name 'WriteFile';
function GetFileSize(AHFile, AHighPtr: Pointer): UInt32; cdecl;
  external 'kernel32' name 'GetFileSize';
function CloseHandle(AHObj: Pointer): Int32; cdecl;
  external 'kernel32' name 'CloseHandle';
function LoadLibraryW(AName: Pointer): Pointer; cdecl;
  external 'kernel32' name 'LoadLibraryW';
function GetProcAddress(AModule, AName: Pointer): Pointer; cdecl;
  external 'kernel32' name 'GetProcAddress';
function GetCommandLineW(): Pointer; cdecl;
  external 'kernel32' name 'GetCommandLineW';
function MulDiv(ANumber, ANumerator, ADenominator: Int32): Int32; cdecl;
  external 'kernel32' name 'MulDiv';
procedure Win32ExitProcess(ACode: UInt32);
  external 'kernel32' name 'ExitProcess';
function GlobalAlloc(AFlags: UInt32; ABytes: UInt64): Pointer; cdecl;
  external 'kernel32' name 'GlobalAlloc';
function GlobalLock(AMem: Pointer): Pointer; cdecl;
  external 'kernel32' name 'GlobalLock';
function GlobalUnlock(AMem: Pointer): Int32; cdecl;
  external 'kernel32' name 'GlobalUnlock';

function RegisterClassExW(AClassPtr: Pointer): UInt16; cdecl;
  external 'user32' name 'RegisterClassExW';
function CreateWindowExW(AExStyle: UInt32; AClassName, AWindowName: Pointer;
  AStyle: UInt32; AX, AY, AWidth, AHeight: Int32;
  AParent, AMenu, AInstance, AParam: Pointer): Pointer; cdecl;
  external 'user32' name 'CreateWindowExW';
function DefWindowProcW(AHwnd: Pointer; AMsg: UInt32;
  AWParam: UInt64; ALParam: Int64): Int64; cdecl;
  external 'user32' name 'DefWindowProcW';
function DestroyWindow(AHwnd: Pointer): Int32; cdecl;
  external 'user32' name 'DestroyWindow';
function ShowWindow(AHwnd: Pointer; ACmd: Int32): Int32; cdecl;
  external 'user32' name 'ShowWindow';
function UpdateWindow(AHwnd: Pointer): Int32; cdecl;
  external 'user32' name 'UpdateWindow';
function MoveWindow(AHwnd: Pointer; AX, AY, AW, AH: Int32; ARedraw: Int32): Int32; cdecl;
  external 'user32' name 'MoveWindow';
function SetWindowPos(AHwnd, AAfter: Pointer; AX, AY, ACx, ACy: Int32; AFlags: UInt32): Int32; cdecl;
  external 'user32' name 'SetWindowPos';
function BeginDeferWindowPos(ANumWindows: Int32): Pointer; cdecl;
  external 'user32' name 'BeginDeferWindowPos';
function DeferWindowPos(AWinPosInfo, AHwnd, AHwndInsertAfter: Pointer;
  AX, AY, ACx, ACy: Int32; AFlags: UInt32): Pointer; cdecl;
  external 'user32' name 'DeferWindowPos';
function EndDeferWindowPos(AWinPosInfo: Pointer): Int32; cdecl;
  external 'user32' name 'EndDeferWindowPos';
function GetSystemMetrics(AIndex: Int32): Int32; cdecl;
  external 'user32' name 'GetSystemMetrics';
function GetWindowRect(AHwnd, ARectPtr: Pointer): Int32; cdecl;
  external 'user32' name 'GetWindowRect';
function SetWindowTextW(AHwnd, AText: Pointer): Int32; cdecl;
  external 'user32' name 'SetWindowTextW';
function GetWindowTextLengthW(AHwnd: Pointer): Int32; cdecl;
  external 'user32' name 'GetWindowTextLengthW';
function GetWindowTextW(AHwnd, ABuf: Pointer; AMaxCount: Int32): Int32; cdecl;
  external 'user32' name 'GetWindowTextW';
function GetClientRect(AHwnd, ARectPtr: Pointer): Int32; cdecl;
  external 'user32' name 'GetClientRect';
function InvalidateRect(AHwnd, ARect: Pointer; AErase: Int32): Int32; cdecl;
  external 'user32' name 'InvalidateRect';
function BeginPaint(AHwnd, APaintPtr: Pointer): Pointer; cdecl;
  external 'user32' name 'BeginPaint';
function EndPaint(AHwnd, APaintPtr: Pointer): Int32; cdecl;
  external 'user32' name 'EndPaint';
procedure PostQuitMessage(AExitCode: Int32); cdecl;
  external 'user32' name 'PostQuitMessage';
function PostMessageW(AHwnd: Pointer; AMsg: UInt32;
  AWParam: UInt64; ALParam: Int64): Int32; cdecl;
  external 'user32' name 'PostMessageW';
function GetMessageW(AMsgPtr, AHwnd: Pointer;
  AMin, AMax: UInt32): Int32; cdecl;
  external 'user32' name 'GetMessageW';
function PeekMessageW(AMsgPtr, AHwnd: Pointer;
  AMin, AMax, ARemove: UInt32): Int32; cdecl;
  external 'user32' name 'PeekMessageW';
function TranslateMessage(AMsgPtr: Pointer): Int32; cdecl;
  external 'user32' name 'TranslateMessage';
function DispatchMessageW(AMsgPtr: Pointer): Int64; cdecl;
  external 'user32' name 'DispatchMessageW';
function CallWindowProcW(APrevProc, AHwnd: Pointer; AMsg: UInt32;
  AWParam: UInt64; ALParam: Int64): Int64; cdecl;
  external 'user32' name 'CallWindowProcW';
function WaitMessage(): Int32; cdecl;
  external 'user32' name 'WaitMessage';
function IsDialogMessageW(ADlg, AMsgPtr: Pointer): Int32; cdecl;
  external 'user32' name 'IsDialogMessageW';
function SendMessageW(AHwnd: Pointer; AMsg: UInt32;
  AWParam: UInt64; ALParam: Int64): Int64; cdecl;
  external 'user32' name 'SendMessageW';
function EnableWindow(AHwnd: Pointer; AEnable: Int32): Int32; cdecl;
  external 'user32' name 'EnableWindow';
function MessageBoxW(AHwnd, AText, ACaption: Pointer; AType: UInt32): Int32; cdecl;
  external 'user32' name 'MessageBoxW';
function SetTimer(AHwnd: Pointer; AId: UInt64; AElapseMs: UInt32;
  AFunc: Pointer): UInt64; cdecl;
  external 'user32' name 'SetTimer';
function KillTimer(AHwnd: Pointer; AId: UInt64): Int32; cdecl;
  external 'user32' name 'KillTimer';
function LoadCursorW(AInst: Pointer; AName: UInt64): Pointer; cdecl;
  external 'user32' name 'LoadCursorW';
function Win32SetCursor(ACursor: Pointer): Pointer; cdecl;
  external 'user32' name 'SetCursor';
function LoadIconW(AInst: Pointer; AName: UInt64): Pointer; cdecl;
  external 'user32' name 'LoadIconW';
function SetFocus(AHwnd: Pointer): Pointer; cdecl;
  external 'user32' name 'SetFocus';
function GetFocus(): Pointer; cdecl;
  external 'user32' name 'GetFocus';
function GetWindow(AHwnd: Pointer; AUCmd: UInt32): Pointer; cdecl;
  external 'user32' name 'GetWindow';
function SetCapture(AHwnd: Pointer): Pointer; cdecl;
  external 'user32' name 'SetCapture';
function ReleaseCapture(): Int32; cdecl;
  external 'user32' name 'ReleaseCapture';
function WindowFromPointPacked(APointPacked: UInt64): Pointer; cdecl;
  external 'user32' name 'WindowFromPoint';
function ScreenToClient(AHwnd, APointPtr: Pointer): Int32; cdecl;
  external 'user32' name 'ScreenToClient';
function GetParent(AHwnd: Pointer): Pointer; cdecl;
  external 'user32' name 'GetParent';
function GetAncestor(AHwnd: Pointer; AGaFlags: UInt32): Pointer; cdecl;
  external 'user32' name 'GetAncestor';
function IsChild(AHwndParent, AHwnd: Pointer): Int32; cdecl;
  external 'user32' name 'IsChild';
function SystemParametersInfoW(AUiAction, AUiParam: UInt32; APvParam: Pointer;
  AFWinIni: UInt32): Int32; cdecl;
  external 'user32' name 'SystemParametersInfoW';
function GetCursorPos(APointPtr: Pointer): Int32; cdecl;
  external 'user32' name 'GetCursorPos';
function ClientToScreen(AHwnd, APointPtr: Pointer): Int32; cdecl;
  external 'user32' name 'ClientToScreen';
function GetSysColorBrush(AIndex: Int32): Pointer; cdecl;
  external 'user32' name 'GetSysColorBrush';
function FillRect(AHdc, ARectPtr, ABrush: Pointer): Int32; cdecl;
  external 'user32' name 'FillRect';
function DrawTextW(AHdc, AText: Pointer; ACount: Int32;
  ARectPtr: Pointer; AFormat: UInt32): Int32; cdecl;
  external 'user32' name 'DrawTextW';
function SetProcessDpiAwarenessContext(AContext: Int64): Int32; cdecl;
  external 'user32' name 'SetProcessDpiAwarenessContext';
function GetDpiForWindow(AHwnd: Pointer): UInt32; cdecl;
  external 'user32' name 'GetDpiForWindow';
function GetDpiForSystem(): UInt32; cdecl;
  external 'user32' name 'GetDpiForSystem';
function AdjustWindowRectExForDpi(ARectPtr: Pointer; AStyle: UInt32;
  AMenu: Int32; AExStyle, ADpi: UInt32): Int32; cdecl;
  external 'user32' name 'AdjustWindowRectExForDpi';
function GetWindowLongPtrW(AHwnd: Pointer; AIdx: Int32): Int64; cdecl;
  external 'user32' name 'GetWindowLongPtrW';
function SetWindowLongPtrW(AHwnd: Pointer; AIdx: Int32; AVal: Int64): Int64; cdecl;
  external 'user32' name 'SetWindowLongPtrW';
function SetLayeredWindowAttributes(AHwnd: Pointer; AKey: UInt32;
  AAlpha: UInt8; AFlags: UInt32): Int32; cdecl;
  external 'user32' name 'SetLayeredWindowAttributes';
function SetScrollInfo(AHwnd: Pointer; ABar: Int32; ASiPtr: Pointer;
  ARedraw: Int32): Int32; cdecl;
  external 'user32' name 'SetScrollInfo';
function GetScrollInfo(AHwnd: Pointer; ABar: Int32; ASiPtr: Pointer): Int32; cdecl;
  external 'user32' name 'GetScrollInfo';
function TrackMouseEvent(ATmePtr: Pointer): Int32; cdecl;
  external 'user32' name 'TrackMouseEvent';
function LoadImageW(AInst, AName: Pointer; AType: UInt32;
  ACx, ACy: Int32; AFuLoad: UInt32): Pointer; cdecl;
  external 'user32' name 'LoadImageW';
function DrawIconEx(AHdc: Pointer; AX, AY: Int32; AHIcon: Pointer;
  ACx, ACy: Int32; AStep: UInt32; AHbr: Pointer; AFlags: UInt32): Int32; cdecl;
  external 'user32' name 'DrawIconEx';
function GetDC(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'GetDC';
function ReleaseDC(AHwnd, AHdc: Pointer): Int32; cdecl; external 'user32' name 'ReleaseDC';

function CreateMenu(): Pointer; cdecl; external 'user32' name 'CreateMenu';
function CreatePopupMenu(): Pointer; cdecl; external 'user32' name 'CreatePopupMenu';
function AppendMenuW(AMenu: Pointer; AFlags: UInt32; AId: UInt64; AText: Pointer): Int32; cdecl;
  external 'user32' name 'AppendMenuW';
function SetMenu(AHwnd, AMenu: Pointer): Int32; cdecl; external 'user32' name 'SetMenu';
function DestroyMenu(AMenu: Pointer): Int32; cdecl; external 'user32' name 'DestroyMenu';
function EnableMenuItem(AMenu: Pointer; AItem, AEnable: UInt32): Int32; cdecl;
  external 'user32' name 'EnableMenuItem';
function CheckMenuItem(AMenu: Pointer; AItem, ACheck: UInt32): UInt32; cdecl;
  external 'user32' name 'CheckMenuItem';
function TrackPopupMenu(AMenu: Pointer; AFlags: UInt32; AX, AY, AReserved: Int32;
  AHwnd, ARectPtr: Pointer): Int32; cdecl;
  external 'user32' name 'TrackPopupMenu';

function OpenClipboard(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'OpenClipboard';
function CloseClipboard(): Int32; cdecl; external 'user32' name 'CloseClipboard';
function EmptyClipboard(): Int32; cdecl; external 'user32' name 'EmptyClipboard';
function GetClipboardData(AFormat: UInt32): Pointer; cdecl; external 'user32' name 'GetClipboardData';
function SetClipboardData(AFormat: UInt32; AMem: Pointer): Pointer; cdecl;
  external 'user32' name 'SetClipboardData';
function IsClipboardFormatAvailable(AFormat: UInt32): Int32; cdecl;
  external 'user32' name 'IsClipboardFormatAvailable';

function CreateFontW(AH, AW, AEscape, AOrient, AWeight: Int32;
  AItalic, AUnderline, AStrikeOut, ACharSet, AOutPrec, AClipPrec,
  AQuality, APitchAndFamily: UInt32; AFaceName: Pointer): Pointer; cdecl;
  external 'gdi32' name 'CreateFontW';
function CreateSolidBrush(AColor: UInt32): Pointer; cdecl;
  external 'gdi32' name 'CreateSolidBrush';
function CreatePen(AStyle, AWidth: Int32; AColor: UInt32): Pointer; cdecl;
  external 'gdi32' name 'CreatePen';
function SelectObject(AHdc, AObj: Pointer): Pointer; cdecl;
  external 'gdi32' name 'SelectObject';
function DeleteObject(AObj: Pointer): Int32; cdecl;
  external 'gdi32' name 'DeleteObject';
function CreateCompatibleDC(AHdc: Pointer): Pointer; cdecl;
  external 'gdi32' name 'CreateCompatibleDC';
function CreateCompatibleBitmap(AHdc: Pointer; AW, AH: Int32): Pointer; cdecl;
  external 'gdi32' name 'CreateCompatibleBitmap';
function DeleteDC(AHdc: Pointer): Int32; cdecl;
  external 'gdi32' name 'DeleteDC';
function BitBlt(ADst: Pointer; AX, AY, AW, AH: Int32; ASrc: Pointer;
  ASX, ASY: Int32; ARop: UInt32): Int32; cdecl;
  external 'gdi32' name 'BitBlt';
function StretchBlt(ADst: Pointer; AX, AY, AW, AH: Int32; ASrc: Pointer;
  ASX, ASY, ASW, ASH: Int32; ARop: UInt32): Int32; cdecl;
  external 'gdi32' name 'StretchBlt';
function SetStretchBltMode(AHdc: Pointer; AMode: Int32): Int32; cdecl;
  external 'gdi32' name 'SetStretchBltMode';
function GetObjectW(AH: Pointer; ACb: Int32; APv: Pointer): Int32; cdecl;
  external 'gdi32' name 'GetObjectW';
function SetBkMode(AHdc: Pointer; AMode: Int32): Int32; cdecl;
  external 'gdi32' name 'SetBkMode';
function SetTextColor(AHdc: Pointer; AColor: UInt32): UInt32; cdecl;
  external 'gdi32' name 'SetTextColor';
function Rectangle(AHdc: Pointer; AL, AT, AR, AB: Int32): Int32; cdecl;
  external 'gdi32' name 'Rectangle';
function RoundRect(AHdc: Pointer; AL, AT, AR, AB, AW, AH: Int32): Int32; cdecl;
  external 'gdi32' name 'RoundRect';
function Ellipse(AHdc: Pointer; AL, AT, AR, AB: Int32): Int32; cdecl;
  external 'gdi32' name 'Ellipse';
function MoveToEx(AHdc: Pointer; AX, AY: Int32; APrev: Pointer): Int32; cdecl;
  external 'gdi32' name 'MoveToEx';
function LineTo(AHdc: Pointer; AX, AY: Int32): Int32; cdecl;
  external 'gdi32' name 'LineTo';
function GetStockObject(AIndex: Int32): Pointer; cdecl;
  external 'gdi32' name 'GetStockObject';
function CreateDIBSection(AHdc, ABmiPtr: Pointer; AUsage: UInt32;
  ABitsPtrOut, ASec: Pointer; AOff: UInt32): Pointer; cdecl;
  external 'gdi32' name 'CreateDIBSection';
function GetDIBits(AHdc, AHbmp: Pointer; AStart, ALines: UInt32;
  ABits, ABmiPtr: Pointer; AUsage: UInt32): Int32; cdecl;
  external 'gdi32' name 'GetDIBits';
function SetPixel(AHdc: Pointer; AX, AY: Int32; AColor: UInt32): UInt32; cdecl;
  external 'gdi32' name 'SetPixel';
function GetPixel(AHdc: Pointer; AX, AY: Int32): UInt32; cdecl;
  external 'gdi32' name 'GetPixel';
function CreateDCW(ADriver, ADevice, APort, ADevMode: Pointer): Pointer; cdecl;
  external 'gdi32' name 'CreateDCW';
function GetDeviceCaps(AHdc: Pointer; AIndex: Int32): Int32; cdecl;
  external 'gdi32' name 'GetDeviceCaps';
function StartDocW(AHdc, ADocInfo: Pointer): Int32; cdecl;
  external 'gdi32' name 'StartDocW';
function EndDoc(AHdc: Pointer): Int32; cdecl;
  external 'gdi32' name 'EndDoc';
function AbortDoc(AHdc: Pointer): Int32; cdecl;
  external 'gdi32' name 'AbortDoc';
function StartPage(AHdc: Pointer): Int32; cdecl;
  external 'gdi32' name 'StartPage';
function EndPage(AHdc: Pointer): Int32; cdecl;
  external 'gdi32' name 'EndPage';

function InitCommonControlsEx(AIccPtr: Pointer): Int32; cdecl;
  external 'comctl32' name 'InitCommonControlsEx';
function ImageList_Create(ACx, ACy: Int32; AFlags: UInt32;
  ACInitial, ACGrow: Int32): Pointer; cdecl;
  external 'comctl32' name 'ImageList_Create';
function ImageList_Destroy(AHiml: Pointer): Int32; cdecl;
  external 'comctl32' name 'ImageList_Destroy';
function ImageList_GetImageCount(AHiml: Pointer): Int32; cdecl;
  external 'comctl32' name 'ImageList_GetImageCount';
function ImageList_ReplaceIcon(AHiml: Pointer; AIndex: Int32;
  AHIcon: Pointer): Int32; cdecl;
  external 'comctl32' name 'ImageList_ReplaceIcon';
function ImageList_Remove(AHiml: Pointer; AIndex: Int32): Int32; cdecl;
  external 'comctl32' name 'ImageList_Remove';
function ImageList_Draw(AHiml: Pointer; AIndex: Int32; AHdc: Pointer;
  AX, AY: Int32; AStyle: UInt32): Int32; cdecl;
  external 'comctl32' name 'ImageList_Draw';

{ Lazy-loaded Win32 wrappers for comdlg32, shell32, and ole32 so GUI apps do not pull
  10+ MB of shell/common-dialog DLLs into Working Set until actually used. }
function GetOpenFileNameW(AOfnPtr: Pointer): Int32;
function GetSaveFileNameW(AOfnPtr: Pointer): Int32;
function ChooseColorW(ACcPtr: Pointer): Int32;
function ChooseFontW(ACfPtr: Pointer): Int32;
function PrintDlgW(APdPtr: Pointer): Int32;
function PageSetupDlgW(APsdPtr: Pointer): Int32;

function ShellExecuteW(AHwnd, AOp, AFile, AParams, ADir: Pointer; AShow: Int32): Pointer;
function SHBrowseForFolderW(ABiPtr: Pointer): Pointer;
function SHGetPathFromIDListW(APidl, APathPtr: Pointer): Int32;
procedure DragAcceptFiles(AHwnd: Pointer; FAccept: Int32);
function DragQueryFileW(AHDrop: Pointer; AIFile: UInt32; ALpszFile: Pointer; ACch: UInt32): UInt32;
procedure DragFinish(AHDrop: Pointer);
procedure CoTaskMemFree(APv: Pointer);
function CoInitializeEx(AReserved: Pointer; ACoInit: UInt32): Int32;
procedure CoUninitialize;
function CoCreateInstance(AClsId, AOuter: Pointer; ACtx: UInt32;
  ARiid, AOutObj: Pointer): Int32;
function EnumPrintersW(AFlags: UInt32; AName: Pointer; ALevel: UInt32;
  APrinterEnum: Pointer; ACbBuf: UInt32; APcbNeeded, APcReturned: PUInt32): Int32;
function GetDefaultPrinterW(ABuf: Pointer; APcchBuf: PUInt32): Int32;
function TaskDialogIndirect(AConfigPtr, ABtnPtr, ARadioPtr, AVerifPtr: Pointer): Int32;
function HasTaskDialogIndirect(): Boolean;

{ Lazy-loaded Win10/11 Dark Mode helpers (dwmapi.dll + uxtheme.dll; zero static imports) }
function DwmSetWindowAttribute(AHwnd: Pointer; AAttr: UInt32; AValPtr: Pointer;
  AValSize: UInt32): Int32;
function SetWindowTheme(AHwnd, ASubApp, ASubIdList: Pointer): Int32;
procedure ApplyWindowDarkTitleBar(AHwnd: Pointer; AEnable: Boolean);
procedure ApplyControlDarkTheme(AHwnd: Pointer; AEnable: Boolean);
procedure SetHwndAccessibleName(AHwnd: Pointer; const AName: string);
procedure SetHwndAccessibleRole(AHwnd: Pointer; ARoleId: Int32);
procedure ClearHwndAccessibleProps(AHwnd: Pointer);

function Utf8ToWide(const S: string): TWideBuf;
function WideToUtf8(P: Pointer; ACount: Int): string;
function WidePtr(const W: TWideBuf): Pointer;
function IntToStrTiny(V: Int64): string;
function StrToIntTiny(const S: string; ADefault: Int64 = 0): Int64;
function UpperAsciiStr(const S: string): string;
function CmdLineHasArg(const AFlag: string): Boolean;
function QueryComCtlMajorVersion(): UInt32;

implementation

type
  TDllGetVersionFn = function(ADviPtr: Pointer): Int32; cdecl;
  TOfnDialogFn = function(AOfnPtr: Pointer): Int32; cdecl;
  TChooseDlgFn = function(APtr: Pointer): Int32; cdecl;
  TShellExecuteWFn = function(AHwnd, AOp, AFile, AParams, ADir: Pointer; AShow: Int32): Pointer; cdecl;
  TSHBrowseForFolderWFn = function(ABiPtr: Pointer): Pointer; cdecl;
  TSHGetPathFromIDListWFn = function(APidl, APathPtr: Pointer): Int32; cdecl;
  TDragAcceptFilesFn = procedure(AHwnd: Pointer; FAccept: Int32); cdecl;
  TDragQueryFileWFn = function(AHDrop: Pointer; AIFile: UInt32; ALpszFile: Pointer; ACch: UInt32): UInt32; cdecl;
  TDragFinishFn = procedure(AHDrop: Pointer); cdecl;
  TCoTaskMemFreeFn = procedure(APv: Pointer); cdecl;
  TCoInitializeExFn = function(AReserved: Pointer; ACoInit: UInt32): Int32; cdecl;
  TCoUninitializeFn = procedure(); cdecl;
  TCoCreateInstanceFn = function(AClsId, AOuter: Pointer; ACtx: UInt32;
    ARiid, AOutObj: Pointer): Int32; cdecl;
  TEnumPrintersWFn = function(AFlags: UInt32; AName: Pointer; ALevel: UInt32;
    APrinterEnum: Pointer; ACbBuf: UInt32; APcbNeeded, APcReturned: PUInt32): Int32; cdecl;
  TGetDefaultPrinterWFn = function(ABuf: Pointer; APcchBuf: PUInt32): Int32; cdecl;
  TTaskDialogIndirectFn = function(ACfg, ABtn, ARadio, AVerif: Pointer): Int32; cdecl;
  TDwmSetWindowAttributeFn = function(AHwnd: Pointer; AAttr: UInt32; AValPtr: Pointer;
    AValSize: UInt32): Int32; cdecl;
  TSetWindowThemeFn = function(AHwnd, ASubApp, ASubIdList: Pointer): Int32; cdecl;

var
  GModComDlg32: Pointer;
  GModShell32: Pointer;
  GModOle32: Pointer;
  GModComCtl32: Pointer;
  GModDwmapi: Pointer;
  GModUxtheme: Pointer;
  GModWinSpool: Pointer;

function LoadLazyModule(var ACached: Pointer; const ADllName: string): Pointer;
var
  WLib: TWideBuf;
begin
  if ACached = nil then
  begin
    WLib := Utf8ToWide(ADllName);
    ACached := GetModuleHandleW(WidePtr(WLib));
    if ACached = nil then
      ACached := LoadLibraryW(WidePtr(WLib));
  end;
  Result := ACached;
end;

function ResolveLazyProc(var ACachedMod: Pointer; const ADllName, AProcName: string): Pointer;
var
  HMod: Pointer;
begin
  HMod := LoadLazyModule(ACachedMod, ADllName);
  if HMod = nil then Exit(nil);
  Result := GetProcAddress(HMod, PChar(AProcName));
end;

function GetOpenFileNameW(AOfnPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TOfnDialogFn;
begin
  P := ResolveLazyProc(GModComDlg32, 'comdlg32.dll', 'GetOpenFileNameW');
  if P = nil then Exit(0);
  Fn := TOfnDialogFn(P);
  Result := Fn(AOfnPtr);
end;

function GetSaveFileNameW(AOfnPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TOfnDialogFn;
begin
  P := ResolveLazyProc(GModComDlg32, 'comdlg32.dll', 'GetSaveFileNameW');
  if P = nil then Exit(0);
  Fn := TOfnDialogFn(P);
  Result := Fn(AOfnPtr);
end;

function ChooseColorW(ACcPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TChooseDlgFn;
begin
  P := ResolveLazyProc(GModComDlg32, 'comdlg32.dll', 'ChooseColorW');
  if P = nil then Exit(0);
  Fn := TChooseDlgFn(P);
  Result := Fn(ACcPtr);
end;

function ChooseFontW(ACfPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TChooseDlgFn;
begin
  P := ResolveLazyProc(GModComDlg32, 'comdlg32.dll', 'ChooseFontW');
  if P = nil then Exit(0);
  Fn := TChooseDlgFn(P);
  Result := Fn(ACfPtr);
end;

function PrintDlgW(APdPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TChooseDlgFn;
begin
  P := ResolveLazyProc(GModComDlg32, 'comdlg32.dll', 'PrintDlgW');
  if P = nil then Exit(0);
  Fn := TChooseDlgFn(P);
  Result := Fn(APdPtr);
end;

function PageSetupDlgW(APsdPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TChooseDlgFn;
begin
  P := ResolveLazyProc(GModComDlg32, 'comdlg32.dll', 'PageSetupDlgW');
  if P = nil then Exit(0);
  Fn := TChooseDlgFn(P);
  Result := Fn(APsdPtr);
end;

function ShellExecuteW(AHwnd, AOp, AFile, AParams, ADir: Pointer; AShow: Int32): Pointer;
var
  P: Pointer;
  Fn: TShellExecuteWFn;
begin
  P := ResolveLazyProc(GModShell32, 'shell32.dll', 'ShellExecuteW');
  if P = nil then Exit(nil);
  Fn := TShellExecuteWFn(P);
  Result := Fn(AHwnd, AOp, AFile, AParams, ADir, AShow);
end;

function SHBrowseForFolderW(ABiPtr: Pointer): Pointer;
var
  P: Pointer;
  Fn: TSHBrowseForFolderWFn;
begin
  P := ResolveLazyProc(GModShell32, 'shell32.dll', 'SHBrowseForFolderW');
  if P = nil then Exit(nil);
  Fn := TSHBrowseForFolderWFn(P);
  Result := Fn(ABiPtr);
end;

function SHGetPathFromIDListW(APidl, APathPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TSHGetPathFromIDListWFn;
begin
  P := ResolveLazyProc(GModShell32, 'shell32.dll', 'SHGetPathFromIDListW');
  if P = nil then Exit(0);
  Fn := TSHGetPathFromIDListWFn(P);
  Result := Fn(APidl, APathPtr);
end;

procedure DragAcceptFiles(AHwnd: Pointer; FAccept: Int32);
var
  P: Pointer;
  Fn: TDragAcceptFilesFn;
begin
  P := ResolveLazyProc(GModShell32, 'shell32.dll', 'DragAcceptFiles');
  if P = nil then Exit;
  Fn := TDragAcceptFilesFn(P);
  Fn(AHwnd, FAccept);
end;

function DragQueryFileW(AHDrop: Pointer; AIFile: UInt32; ALpszFile: Pointer; ACch: UInt32): UInt32;
var
  P: Pointer;
  Fn: TDragQueryFileWFn;
begin
  P := ResolveLazyProc(GModShell32, 'shell32.dll', 'DragQueryFileW');
  if P = nil then Exit(0);
  Fn := TDragQueryFileWFn(P);
  Result := Fn(AHDrop, AIFile, ALpszFile, ACch);
end;

procedure DragFinish(AHDrop: Pointer);
var
  P: Pointer;
  Fn: TDragFinishFn;
begin
  P := ResolveLazyProc(GModShell32, 'shell32.dll', 'DragFinish');
  if P = nil then Exit;
  Fn := TDragFinishFn(P);
  Fn(AHDrop);
end;

procedure CoTaskMemFree(APv: Pointer);
var
  P: Pointer;
  Fn: TCoTaskMemFreeFn;
begin
  P := ResolveLazyProc(GModOle32, 'ole32.dll', 'CoTaskMemFree');
  if P = nil then Exit;
  Fn := TCoTaskMemFreeFn(P);
  Fn(APv);
end;

function CoInitializeEx(AReserved: Pointer; ACoInit: UInt32): Int32;
var
  P: Pointer;
  Fn: TCoInitializeExFn;
begin
  P := ResolveLazyProc(GModOle32, 'ole32.dll', 'CoInitializeEx');
  if P = nil then Exit(-1);
  Fn := TCoInitializeExFn(P);
  Result := Fn(AReserved, ACoInit);
end;

procedure CoUninitialize;
var
  P: Pointer;
  Fn: TCoUninitializeFn;
begin
  P := ResolveLazyProc(GModOle32, 'ole32.dll', 'CoUninitialize');
  if P = nil then Exit;
  Fn := TCoUninitializeFn(P);
  Fn();
end;

function CoCreateInstance(AClsId, AOuter: Pointer; ACtx: UInt32;
  ARiid, AOutObj: Pointer): Int32;
var
  P: Pointer;
  Fn: TCoCreateInstanceFn;
begin
  P := ResolveLazyProc(GModOle32, 'ole32.dll', 'CoCreateInstance');
  if P = nil then Exit(-1);
  Fn := TCoCreateInstanceFn(P);
  Result := Fn(AClsId, AOuter, ACtx, ARiid, AOutObj);
end;

function EnumPrintersW(AFlags: UInt32; AName: Pointer; ALevel: UInt32;
  APrinterEnum: Pointer; ACbBuf: UInt32; APcbNeeded, APcReturned: PUInt32): Int32;
var
  P: Pointer;
  Fn: TEnumPrintersWFn;
begin
  P := ResolveLazyProc(GModWinSpool, 'winspool.drv', 'EnumPrintersW');
  if P = nil then Exit(0);
  Fn := TEnumPrintersWFn(P);
  Result := Fn(AFlags, AName, ALevel, APrinterEnum, ACbBuf, APcbNeeded, APcReturned);
end;

function GetDefaultPrinterW(ABuf: Pointer; APcchBuf: PUInt32): Int32;
var
  P: Pointer;
  Fn: TGetDefaultPrinterWFn;
begin
  P := ResolveLazyProc(GModWinSpool, 'winspool.drv', 'GetDefaultPrinterW');
  if P = nil then Exit(0);
  Fn := TGetDefaultPrinterWFn(P);
  Result := Fn(ABuf, APcchBuf);
end;

function HasTaskDialogIndirect(): Boolean;
begin
  Result := ResolveLazyProc(GModComCtl32, 'comctl32.dll', 'TaskDialogIndirect') <> nil;
end;

function TaskDialogIndirect(AConfigPtr, ABtnPtr, ARadioPtr, AVerifPtr: Pointer): Int32;
var
  P: Pointer;
  Fn: TTaskDialogIndirectFn;
begin
  P := ResolveLazyProc(GModComCtl32, 'comctl32.dll', 'TaskDialogIndirect');
  if P = nil then Exit(-1);
  Fn := TTaskDialogIndirectFn(P);
  Result := Fn(AConfigPtr, ABtnPtr, ARadioPtr, AVerifPtr);
end;

function DwmSetWindowAttribute(AHwnd: Pointer; AAttr: UInt32; AValPtr: Pointer;
  AValSize: UInt32): Int32;
var
  P: Pointer;
  Fn: TDwmSetWindowAttributeFn;
begin
  if AHwnd = nil then Exit(-1);
  P := ResolveLazyProc(GModDwmapi, 'dwmapi.dll', 'DwmSetWindowAttribute');
  if P = nil then Exit(-1);
  Fn := TDwmSetWindowAttributeFn(P);
  Result := Fn(AHwnd, AAttr, AValPtr, AValSize);
end;

function SetWindowTheme(AHwnd, ASubApp, ASubIdList: Pointer): Int32;
var
  P: Pointer;
  Fn: TSetWindowThemeFn;
begin
  if AHwnd = nil then Exit(-1);
  P := ResolveLazyProc(GModUxtheme, 'uxtheme.dll', 'SetWindowTheme');
  if P = nil then Exit(-1);
  Fn := TSetWindowThemeFn(P);
  Result := Fn(AHwnd, ASubApp, ASubIdList);
end;

procedure ApplyWindowDarkTitleBar(AHwnd: Pointer; AEnable: Boolean);
var
  Flag: Int32;
begin
  if AHwnd = nil then Exit;
  if AEnable then Flag := 1 else Flag := 0;
  { DWMWA_USE_IMMERSIVE_DARK_MODE: 20 (Win10 2004+/Win11), fallback 19 (Win10 1903-1909) }
  if DwmSetWindowAttribute(AHwnd, 20, @Flag, 4) < 0 then
    DwmSetWindowAttribute(AHwnd, 19, @Flag, 4);
end;

procedure ApplyControlDarkTheme(AHwnd: Pointer; AEnable: Boolean);
var
  W: TWideBuf;
begin
  if AHwnd = nil then Exit;
  if AEnable then
    W := Utf8ToWide('DarkMode_Explorer')
  else
    W := Utf8ToWide('Explorer');
  SetWindowTheme(AHwnd, WidePtr(W), nil);
end;

type
  TAccPtrArr = array[0..31] of Pointer;
  PAccPtrArr = ^TAccPtrArr;
  TAccSetHwndPropFn = function(AThis, AHwnd: Pointer; AIdObj, AIdChild: UInt32;
    APropGuid, AVarPtr: Pointer): Int32; cdecl;
  TAccSetHwndPropStrFn = function(AThis, AHwnd: Pointer; AIdObj, AIdChild: UInt32;
    APropGuid, AStr: Pointer): Int32; cdecl;
  TAccClearHwndPropsFn = function(AThis, AHwnd: Pointer; AIdObj, AIdChild: UInt32;
    APropsArr: Pointer; ACount: Int32): Int32; cdecl;
  TWinVariantI4 = packed record
    Vt: UInt16;
    Res1, Res2, Res3: UInt16;
    ValI4: Int32;
    Pad1: Int32;
    Pad2: Int64;
  end;

const
  CLSID_AccPropServices: array[0..15] of UInt8 = (
    $0B, $35, $F8, $B5, $48, $05, $B1, $48, $A6, $EE, $88, $BD, $00, $B4, $A5, $E7
  );
  IID_IAccPropServices: array[0..15] of UInt8 = (
    $76, $E7, $26, $6E, $F0, $04, $5D, $49, $80, $E4, $33, $30, $35, $2E, $31, $69
  );
  PROPID_ACC_NAME: array[0..15] of UInt8 = (
    $F8, $3D, $8D, $60, $28, $81, $A7, $4A, $A4, $28, $F5, $5E, $49, $26, $72, $91
  );
  PROPID_ACC_ROLE: array[0..15] of UInt8 = (
    $F2, $5F, $90, $CB, $D1, $7B, $05, $4C, $B3, $C8, $E6, $C2, $41, $36, $4D, $70
  );

var
  GAccPropSvc: Pointer = nil;
  GAccPropTried: Boolean = False;

function EnsureAccPropServices(): Pointer;
var
  Hr: Int32;
  Svc: Pointer;
begin
  if GAccPropSvc <> nil then Exit(GAccPropSvc);
  if GAccPropTried then Exit(nil);
  GAccPropTried := True;
  Hr := CoInitializeEx(nil, 2); { COINIT_APARTMENTTHREADED }
  { S_OK (0), S_FALSE (1), RPC_E_CHANGED_MODE ($80010106) are all initialized states }
  if (Hr < 0) and (UInt32(Hr) <> $80010106) then Exit(nil);
  Svc := nil;
  Hr := CoCreateInstance(@CLSID_AccPropServices[0], nil, 1 {CLSCTX_INPROC_SERVER},
    @IID_IAccPropServices[0], @Svc);
  if (Hr >= 0) and (Svc <> nil) then
    GAccPropSvc := Svc;
  Result := GAccPropSvc;
end;

function AccComSlot(AObj: Pointer; ASlot: Int32): Pointer;
var
  Vtbl: Pointer;
begin
  Vtbl := PPointer(AObj)^;
  Result := PAccPtrArr(Vtbl)^[ASlot];
end;

procedure SetHwndAccessibleName(AHwnd: Pointer; const AName: string);
var
  Svc: Pointer;
  Fn: TAccSetHwndPropStrFn;
  W: TWideBuf;
begin
  if AHwnd = nil then Exit;
  Svc := EnsureAccPropServices();
  if Svc = nil then Exit;
  W := Utf8ToWide(AName);
  Fn := TAccSetHwndPropStrFn(AccComSlot(Svc, 7));
  Fn(Svc, AHwnd, OBJID_CLIENT, CHILDID_SELF, @PROPID_ACC_NAME[0], WidePtr(W));
end;

procedure SetHwndAccessibleRole(AHwnd: Pointer; ARoleId: Int32);
var
  Svc: Pointer;
  Fn: TAccSetHwndPropFn;
  V: TWinVariantI4;
begin
  if (AHwnd = nil) or (ARoleId <= 0) then Exit;
  Svc := EnsureAccPropServices();
  if Svc = nil then Exit;
  V.Vt := 3; { VT_I4 }
  V.Res1 := 0; V.Res2 := 0; V.Res3 := 0;
  V.ValI4 := ARoleId;
  V.Pad1 := 0; V.Pad2 := 0;
  Fn := TAccSetHwndPropFn(AccComSlot(Svc, 6));
  Fn(Svc, AHwnd, OBJID_CLIENT, CHILDID_SELF, @PROPID_ACC_ROLE[0], @V);
end;

procedure ClearHwndAccessibleProps(AHwnd: Pointer);
var
  Svc: Pointer;
  Fn: TAccClearHwndPropsFn;
  Guids: array[0..31] of UInt8;
  I: Int32;
begin
  if AHwnd = nil then Exit;
  Svc := EnsureAccPropServices();
  if Svc = nil then Exit;
  for I := 0 to 15 do
  begin
    Guids[I] := PROPID_ACC_NAME[I];
    Guids[16 + I] := PROPID_ACC_ROLE[I];
  end;
  Fn := TAccClearHwndPropsFn(AccComSlot(Svc, 9));
  Fn(Svc, AHwnd, OBJID_CLIENT, CHILDID_SELF, @Guids[0], 2);
end;

function Utf8ToWide(const S: string): TWideBuf;
var
  I, N, L, SLen: Int;
  CP, B: UInt32;
begin
  SLen := Length(S);
  SetLength(Result, SLen * 2 + 1);
  I := 0;
  N := 0;
  while I < SLen do
  begin
    B := UInt32(S[I]);
    if B < $80 then begin CP := B; L := 1; end
    else if B < $E0 then begin CP := B and $1F; L := 2; end
    else if B < $F0 then begin CP := B and $0F; L := 3; end
    else begin CP := B and $07; L := 4; end;
    for B := 1 to L - 1 do
      if I + Int(B) < SLen then
        CP := (CP shl 6) or (UInt32(S[I + Int(B)]) and $3F);
    I := I + L;
    if CP >= $10000 then
    begin
      CP := CP - $10000;
      Result[N] := UInt16($D800 + (CP shr 10));
      Result[N + 1] := UInt16($DC00 + (CP and $3FF));
      N := N + 2;
    end
    else
    begin
      Result[N] := UInt16(CP);
      N := N + 1;
    end;
  end;
  Result[N] := 0;
  SetLength(Result, N + 1);
end;

function EncodeCp(CP: UInt32): string;
begin
  if CP < $80 then
    Result := Chr(CP)
  else if CP < $800 then
    Result := Chr($C0 or (CP shr 6)) + Chr($80 or (CP and $3F))
  else if CP < $10000 then
    Result := Chr($E0 or (CP shr 12)) + Chr($80 or ((CP shr 6) and $3F)) +
              Chr($80 or (CP and $3F))
  else
    Result := Chr($F0 or (CP shr 18)) + Chr($80 or ((CP shr 12) and $3F)) +
              Chr($80 or ((CP shr 6) and $3F)) + Chr($80 or (CP and $3F));
end;

function WideToUtf8(P: Pointer; ACount: Int): string;
var
  I, WLen, OutLen: Int;
  U, Lo: UInt32;
  W: PUInt16;
  Base: Pointer;
begin
  Result := '';
  if P = nil then Exit;
  if ACount >= 0 then
    WLen := ACount
  else
  begin
    WLen := 0;
    while PUInt16(P + WLen * 2)^ <> 0 do Inc(WLen);
  end;
  if WLen <= 0 then Exit('');
  SetLength(Result, WLen * 3);
  Base := Pointer(PChar(Result));
  OutLen := 0;
  I := 0;
  while I < WLen do
  begin
    W := P + I * 2;
    U := W^;
    if (ACount < 0) and (U = 0) then Break;
    I := I + 1;
    if (U >= $D800) and (U < $DC00) and (I < WLen) then
    begin
      W := P + I * 2;
      Lo := W^;
      if (Lo >= $DC00) and (Lo < $E000) then
      begin
        U := $10000 + ((U - $D800) shl 10) + (Lo - $DC00);
        I := I + 1;
      end;
    end;
    if U < $80 then
    begin
      PUInt8(Base + OutLen)^ := UInt8(U);
      Inc(OutLen);
    end
    else if U < $800 then
    begin
      PUInt8(Base + OutLen)^ := UInt8($C0 or (U shr 6));
      PUInt8(Base + OutLen + 1)^ := UInt8($80 or (U and $3F));
      OutLen := OutLen + 2;
    end
    else if U < $10000 then
    begin
      PUInt8(Base + OutLen)^ := UInt8($E0 or (U shr 12));
      PUInt8(Base + OutLen + 1)^ := UInt8($80 or ((U shr 6) and $3F));
      PUInt8(Base + OutLen + 2)^ := UInt8($80 or (U and $3F));
      OutLen := OutLen + 3;
    end
    else
    begin
      PUInt8(Base + OutLen)^ := UInt8($F0 or (U shr 18));
      PUInt8(Base + OutLen + 1)^ := UInt8($80 or ((U shr 12) and $3F));
      PUInt8(Base + OutLen + 2)^ := UInt8($80 or ((U shr 6) and $3F));
      PUInt8(Base + OutLen + 3)^ := UInt8($80 or (U and $3F));
      OutLen := OutLen + 4;
    end;
  end;
  SetLength(Result, OutLen);
end;

function WidePtr(const W: TWideBuf): Pointer;
begin
  if Length(W) = 0 then Exit(nil);
  Result := @W[0];
end;

function IntToStrTiny(V: Int64): string;
var
  Neg: Boolean;
  U: UInt64;
  Buf: array[0..23] of UInt8;
  Pos, K, Len: Int;
  Dst: Pointer;
begin
  if V = 0 then Exit('0');
  Neg := V < 0;
  if Neg then U := UInt64(-V) else U := UInt64(V);
  Pos := 24;
  while U > 0 do
  begin
    Dec(Pos);
    Buf[Pos] := UInt8(48 + Int(U mod 10));
    U := U div 10;
  end;
  if Neg then
  begin
    Dec(Pos);
    Buf[Pos] := 45;
  end;
  Len := 24 - Pos;
  SetLength(Result, Len);
  Dst := Pointer(PChar(Result));
  for K := 0 to Len - 1 do
    PUInt8(Dst + K)^ := Buf[Pos + K];
end;

function StrToIntTiny(const S: string; ADefault: Int64 = 0): Int64;
var
  I, N: Int;
  Neg: Boolean;
  Acc: Int64;
  C: UInt32;
begin
  N := Length(S);
  if N = 0 then Exit(ADefault);
  I := 0;
  Neg := False;
  if S[0] = '-' then begin Neg := True; Inc(I); end
  else if S[0] = '+' then Inc(I);
  if I >= N then Exit(ADefault);
  Acc := 0;
  while I < N do
  begin
    C := UInt32(S[I]);
    if (C < 48) or (C > 57) then Exit(ADefault);
    Acc := Acc * 10 + Int64(C - 48);
    Inc(I);
  end;
  if Neg then Result := -Acc else Result := Acc;
end;

function UpperAsciiStr(const S: string): string;
var
  I, N: Int;
  B: UInt32;
  Dst: Pointer;
begin
  N := Length(S);
  if N = 0 then Exit('');
  SetLength(Result, N);
  Dst := Pointer(PChar(Result));
  for I := 0 to N - 1 do
  begin
    B := UInt32(S[I]);
    if (B >= 97) and (B <= 122) then
      B := B - 32;
    PUInt8(Dst + I)^ := UInt8(B);
  end;
end;

function CmdLineHasArg(const AFlag: string): Boolean;
var
  Cmd: string;
  P, CLen, FLen, I: Int;
  Match: Boolean;
begin
  Result := False;
  Cmd := WideToUtf8(GetCommandLineW(), -1);
  CLen := Length(Cmd);
  FLen := Length(AFlag);
  if (FLen = 0) or (CLen < FLen) then Exit;
  for P := 0 to CLen - FLen do
  begin
    Match := True;
    for I := 0 to FLen - 1 do
      if Cmd[P + I] <> AFlag[I] then
      begin
        Match := False;
        Break;
      end;
    if Match and ((P + FLen = CLen) or (Cmd[P + FLen] = ' ') or (Cmd[P + FLen] = #9)) then
      Exit(True);
  end;
end;

function QueryComCtlMajorVersion(): UInt32;
var
  WLib: TWideBuf;
  HMod, Proc: Pointer;
  Fn: TDllGetVersionFn;
  Dvi: TDllVersionInfo;
begin
  Result := 0;
  WLib := Utf8ToWide('comctl32.dll');
  HMod := GetModuleHandleW(WidePtr(WLib));
  if HMod = nil then
    HMod := LoadLibraryW(WidePtr(WLib));
  if HMod = nil then Exit;
  Proc := GetProcAddress(HMod, PChar('DllGetVersion'));
  if Proc = nil then Exit;
  Dvi.CbSize := SizeOf(TDllVersionInfo);
  Dvi.DwMajorVersion := 0;
  Dvi.DwMinorVersion := 0;
  Dvi.DwBuildNumber := 0;
  Dvi.DwPlatformID := 0;
  Fn := TDllGetVersionFn(Proc);
  if Fn(@Dvi) = 0 then
    Result := Dvi.DwMajorVersion;
end;

end.
