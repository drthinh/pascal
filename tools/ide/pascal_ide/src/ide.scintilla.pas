{
  TScintilla - Native Win64 Scintilla + Lexilla Control Wrapper for libgui
  Loads Scintilla.dll + Lexilla.dll dynamically (zero module-level mutable globals).
  Supports Object Pascal lexer (SCE_PAS_*), code folding, DirectWrite, UTF-8,
  IME tiếng Việt, breakpoint/exec-line markers, squiggle diagnostics, and autocomplete.
}
unit ide.scintilla;

interface

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  ide.proc,
  ide.settings;

const
  SC_CP_UTF8 = 65001;
  SC_TECHNOLOGY_DIRECTWRITE = 1;

  STYLE_DEFAULT = 32;
  STYLE_LINENUMBER = 33;

  SC_MARGIN_SYMBOL = 0;
  SC_MARGIN_NUMBER = 1;
  SC_MASK_FOLDERS = $FE000000;

  SC_MARK_CIRCLE = 0;
  SC_MARK_ARROW = 2;
  SC_MARK_SHORTARROW = 4;
  SC_MARK_BACKGROUND = 22;
  SC_MARK_BOXPLUS = 12;
  SC_MARK_BOXMINUS = 14;
  SC_MARK_VLINE = 9;
  SC_MARK_LCORNER = 10;
  SC_MARK_TCORNER = 11;
  SC_MARK_BOXPLUSCONNECTED = 13;
  SC_MARK_BOXMINUSCONNECTED = 15;
  SC_MARKNUM_FOLDEREND = 25;
  SC_MARKNUM_FOLDEROPENMID = 26;
  SC_MARKNUM_FOLDERMIDTAIL = 27;
  SC_MARKNUM_FOLDERTAIL = 28;
  SC_MARKNUM_FOLDERSUB = 29;
  SC_MARKNUM_FOLDER = 30;
  SC_MARKNUM_FOLDEROPEN = 31;

  INDIC_SQUIGGLE = 1;
  INDIC_ERROR = 8;
  INDIC_WARNING = 9;

  MARK_BREAKPOINT = 1;
  MARK_EXEC_ARROW = 2;
  MARK_EXEC_LINEBG = 3;

  { Pascal lexer styles (SciLexer.h) }
  SCE_PAS_DEFAULT = 0;
  SCE_PAS_IDENTIFIER = 1;
  SCE_PAS_COMMENT = 2;
  SCE_PAS_COMMENT2 = 3;
  SCE_PAS_COMMENTLINE = 4;
  SCE_PAS_PREPROCESSOR = 5;
  SCE_PAS_PREPROCESSOR2 = 6;
  SCE_PAS_NUMBER = 7;
  SCE_PAS_HEXNUMBER = 8;
  SCE_PAS_WORD = 9;
  SCE_PAS_STRING = 10;
  SCE_PAS_STRINGEOL = 11;
  SCE_PAS_CHARACTER = 12;
  SCE_PAS_OPERATOR = 13;
  SCE_PAS_ASM = 14;
  SCE_PAS_MULTILINESTRING = 15;

  { Scintilla messages }
  SCI_GETLENGTH = 2006;
  SCI_GETCURRENTPOS = 2008;
  SCI_REDO = 2011;
  SCI_CANUNDO = 2174;
  SCI_CANREDO = 2016;
  SCI_EMPTYUNDOBUFFER = 2175;
  SCI_SELECTALL = 2013;
  SCI_SETSAVEPOINT = 2014;
  SCI_GOTOLINE = 2024;
  SCI_GOTOPOS = 2025;
  SCI_SETTABWIDTH = 2036;
  SCI_SETCODEPAGE = 2037;
  SCI_MARKERDEFINE = 2040;
  SCI_MARKERSETFORE = 2041;
  SCI_MARKERSETBACK = 2042;
  SCI_MARKERADD = 2043;
  SCI_MARKERDELETE = 2044;
  SCI_MARKERDELETEALL = 2045;
  SCI_MARKERGET = 2046;
  SCI_MARKERLINEFROMHANDLE = 2017;
  SCI_MARKERDELETEHANDLE = 2018;
  SCI_STYLECLEARALL = 2050;
  SCI_STYLESETFORE = 2051;
  SCI_STYLESETBACK = 2052;
  SCI_STYLESETBOLD = 2053;
  SCI_STYLESETITALIC = 2054;
  SCI_STYLESETSIZE = 2055;
  SCI_STYLESETFONT = 2056;
  SCI_SETSELFORE = 2067;
  SCI_SETSELBACK = 2068;
  SCI_SETCARETFORE = 2069;
  SCI_INDICSETSTYLE = 2080;
  SCI_INDICSETFORE = 2082;
  SCI_SETCARETLINEVISIBLE = 2096;
  SCI_SETCARETLINEBACK = 2098;
  SCI_SETWRAPMODE = 2268;
  SCI_AUTOCSHOW = 2100;
  SCI_AUTOCSETSEPARATOR = 2106;
  SCI_AUTOCSETIGNORECASE = 2115;
  SCI_SETUSETABS = 2124;
  SCI_GETCOLUMN = 2129;
  SCI_GETLINE = 2153;
  SCI_GETLINECOUNT = 2154;
  SCI_GETMODIFY = 2159;
  SCI_SETSEL = 2160;
  SCI_GETSELTEXT = 2161;
  SCI_LINEFROMPOSITION = 2166;
  SCI_POSITIONFROMLINE = 2167;
  SCI_REPLACESEL = 2170;
  SCI_UNDO = 2176;
  SCI_CUT = 2177;
  SCI_COPY = 2178;
  SCI_PASTE = 2179;
  SCI_SETTEXT = 2181;
  SCI_GETTEXT = 2182;
  SCI_SETMARGINTYPEN = 2240;
  SCI_SETMARGINWIDTHN = 2242;
  SCI_SETMARGINMASKN = 2244;
  SCI_SETMARGINSENSITIVEN = 2246;
  SCI_WORDSTARTPOSITION = 2266;
  SCI_WORDENDPOSITION = 2267;
  SCI_SETINDENTATIONGUIDES = 2132;
  SCI_SETTECHNOLOGY = 2630;
  SCI_SETAUTOMATICFOLD = 2663;
  SCI_SETINDICATORCURRENT = 2500;
  SCI_INDICATORFILLRANGE = 2504;
  SCI_INDICATORCLEARRANGE = 2505;
  SCI_SETSEARCHFLAGS = 2198;
  SCI_TARGETWHOLEDOCUMENT = 2197;
  SCI_SEARCHINTARGET = 2197;
  SCI_SETTARGETSTART = 2190;
  SCI_SETTARGETEND = 2192;
  SCI_GETTARGETSTART = 2191;
  SCI_GETTARGETEND = 2193;
  SCI_FINDTEXT = 2150;
  SCI_SETPROPERTY = 4004;
  SCI_SETKEYWORDS = 4005;
  SCI_SETILEXER = 4033;
  SCI_GETLINEENDPOSITION = 2136;
  SCI_GETFIRSTVISIBLELINE = 2152;
  SCI_TEXTHEIGHT = 2177;
  SCI_SETREADONLY = 2171;
  SCI_GETSEL = 2160;
  SCI_BEGINUNDOACTION = 2292;
  SCI_ENDUNDOACTION = 2293;

  SCFIND_MATCHCASE = 4;
  SC_MOD_INSERTTEXT = 1;
  SC_MOD_DELETETEXT = 2;

  { Scintilla notifications }
  SCN_CHARADDED = 2001;
  SCN_UPDATEUI = 2007;
  SCN_MODIFIED = 2008;
  SCN_MARGINCLICK = 2010;

type
  TSCNotification = record
    Nmhdr: TNMHdr; { 0..23 }
    Position: Int64; { 24..31 }
    Ch: Int32; { 32..35 }
    Modifiers: Int32; { 36..39 }
    ModificationType: Int32; { 40..43 }
    Pad1: Int32; { 44..47 }
    Text: Pointer; { 48..55 }
    Length: Int64; { 56..63 }
    LinesAdded: Int64; { 64..71 }
    Message: Int32; { 72..75 }
    Pad2: Int32; { 76..79 }
    WParam: UInt64; { 80..87 }
    LParam: Int64; { 88..95 }
    Line: Int64; { 96..103 }
    FoldLevelNow: Int32; { 104..107 }
    FoldLevelPrev: Int32; { 108..111 }
    Margin: Int32; { 112..115 }
    ListType: Int32; { 116..119 }
    X: Int32; { 120..123 }
    Y: Int32; { 124..127 }
    Token: Int32; { 128..131 }
    Pad3: Int32; { 132..135 }
    AnnotationLinesAdded: Int64; { 136..143 }
    Updated: Int32; { 144..147 }
    ListCompletionMethod: Int32; { 148..151 }
    CharacterSource: Int32; { 152..155 }
    Pad4: Int32; { 156..159 }
  end;
  PSCNotification = ^TSCNotification;

  TSciTextRange = record
    CpMin: Int32;
    CpMax: Int32;
    LpstrText: Pointer;
  end;

  TSciTextToFind = record
    ChrgMin: Int32;
    ChrgMax: Int32;
    LpstrText: Pointer;
    ChrgTextMin: Int32;
    ChrgTextMax: Int32;
  end;

  TSciMarginClickEvent = procedure(Sender: TObject; ALine1Based, AMargin: Int32) of object;
  TSciCharAddedEvent = procedure(Sender: TObject; ACh: Int32) of object;
  TSciFormatRequestEvent = procedure(Sender: TObject; ALine1: Int32) of object;

  TInt32Array = array of Int32;

  TSciThemePalette = record
    Bg: UInt32;
    Fg: UInt32;
    GutterBg: UInt32;
    GutterFg: UInt32;
    CaretLineBg: UInt32;
    CaretFg: UInt32;
    SelBg: UInt32;
    KwFg: UInt32;
    CommentFg: UInt32;
    StringFg: UInt32;
    NumberFg: UInt32;
    PreprocFg: UInt32;
    OpFg: UInt32;
    AccentFg: UInt32;
    ExecBg: UInt32;
    ErrFg: UInt32;
  end;

  TScintilla = class (TWinControl)
  private
    FLexerMode: string;
    FSettings: TIdeSettings;
    FOnModified: TNotifyEvent;
    FOnUpdateUI: TNotifyEvent;
    FOnMarginClick: TSciMarginClickEvent;
    FOnCharAdded: TSciCharAddedEvent;
    FOnFormatRequest: TSciFormatRequestEvent;
    FExecMarkerHandle: Int32;
    FExecLineHandle: Int32;
    procedure ConfigureEditor;
    procedure ApplyThemeAndLexer;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure AfterCreateHandle; override;
    procedure HandleNotify(ANm: PNMHdr); override;
  public
    constructor Create(AOwner: TComponent); override;
    function Sci(AMsg: UInt32; AWParam: UInt64 = 0; ALParam: Int64 = 0): Int64;
    function SciStr(AMsg: UInt32; AWParam: UInt64; const AStr: string): Int64;

    procedure ApplySettings(const ASettings: TIdeSettings);
    function GetThemeName(): string;
    procedure SetLexerLanguage(const ALang: string);
    procedure LoadText(const AText: string);
    procedure LoadReadOnlyText(const AText: string);
    procedure SetReadOnly(AValue: Boolean);
    function GetText(): string;
    function GetLength(): Int32;
    function IsModified(): Boolean;
    procedure SetSavePoint;

    procedure ClearDiagnostics;
    procedure AddDiagnosticSquiggle(ALine1, ACol1, ALen: Int32; AIsError: Boolean);

    function ToggleBreakpoint(ALine1: Int32): Boolean;
    function HasBreakpoint(ALine1: Int32): Boolean;
    function GetBreakpointLines(): TInt32Array;
    procedure SetCurrentExecLine(ALine1: Int32);
    procedure ClearCurrentExecLine;

    procedure GotoLineCol(ALine1, ACol1: Int32);
    function CurrentPos(): Int32;
    function CurrentLine(): Int32;
    function CurrentCol(): Int32;
    function LineCount(): Int32;
    function GetLineText(ALine1: Int32): string;

    { Minimap support }
    function FirstVisibleLine(): Int32;
    function LinesOnScreen(): Int32;
    function WordAtCaret(out AStartPos, AEndPos: Int32): string;
    procedure ShowAutoComplete(AEnteredLen: Int32; const AItemsSpaceSep: string);

    function FindAndSelect(const ANeedle: string; ACaseSens, AForward: Boolean): Boolean;
    procedure ReplaceSelection(const AText: string);
    procedure Undo;
    procedure Redo;
    procedure Cut;
    procedure Copy;
    procedure Paste;
    procedure SelectAll;
    procedure AddCursorBelow();
    procedure AddCursorAbove();
    procedure BeginUndoAction;
    procedure EndUndoAction;
    function GetSelection(out AStart, AEnd: Int32): Boolean;
    function GetSelectedText(): string;
    procedure ReplaceSelectedText(const AText: string);

    property OnModified: TNotifyEvent read FOnModified write FOnModified;
    property OnUpdateUI: TNotifyEvent read FOnUpdateUI write FOnUpdateUI;
    property OnMarginClick: TSciMarginClickEvent read FOnMarginClick write FOnMarginClick;
    property OnCharAdded: TSciCharAddedEvent read FOnCharAdded write FOnCharAdded;
    property OnFormatRequest: TSciFormatRequestEvent read FOnFormatRequest write FOnFormatRequest;
  end;

function DetectLexerForFile(const AFilePath: string): string;
function GetThemePalette(AThm: TEditorTheme): TSciThemePalette;
function EnsureScintillaDllsLoaded(): Boolean;

implementation

type
  TCreateLexerFn = function(AName: Pointer): Pointer; cdecl;

const
  CPascalKeywords =
    'and array as asm begin case class const constructor destructor div do downto ' +
    'else end except exports external file finalization finally for function goto ' +
    'if implementation in inherited initialization inline interface is label library ' +
    'mod nil not object of on operator or out packed private procedure program ' +
    'property protected public published raise record reference repeat resourcestring ' +
    'set shl shr string then threadvar to try type unit until uses var while with xor ' +
    'true false boolean int8 uint8 int16 uint16 int32 uint32 int64 uint64 int uint ' +
    'integer byte word cardinal shortint smallint longint longword float32 float64 ' +
    'double single pointer pchar char widechar ansistring utf8string result self exit break continue';

  CFrmKeywords = 'object end inherited inline true false nil';
  CCppKeywords = 'icon versioninfo begin end block value bitmap cursor menu popup menuitem separator stringtable ' +
    'char short int long unsigned void struct enum typedef include define ifdef ifndef endif';

function DetectLexerForFile(const AFilePath: string): string;
var
  Ext: string;
begin
  if AFilePath = '' then Exit('pascal');
  Ext := ExtractFileExtLower(AFilePath);
  if (Ext = '.pas') or (Ext = '.pp') or (Ext = '.inc') or (Ext = '.dpr') or (Ext = '.lpr') then
    Exit('pascal');
  if Ext = '.frm' then Exit('frm');
  if (Ext = '.ini') or (Ext = '.cfg') or (Ext = '.conf') or (Ext = '.pproj') then Exit('props');
  if (Ext = '.rc') or (Ext = '.c') or (Ext = '.h') or (Ext = '.cpp') or (Ext = '.hpp') then Exit('cpp');
  if Ext = '.json' then Exit('json');
  if (Ext = '.xml') or (Ext = '.manifest') or (Ext = '.html') or (Ext = '.htm') then Exit('xml');
  if (Ext = '.bat') or (Ext = '.cmd') then Exit('batch');
  if Ext = '.ps1' then Exit('powershell');
  if (Ext = '.md') or (Ext = '.adoc') then Exit('markdown');
  if (Ext = '.asm') or (Ext = '.s') then Exit('asm');
  Result := 'text';
end;

function GetThemePalette(AThm: TEditorTheme): TSciThemePalette;
begin
  case AThm of
    etDark:
      begin
        Result.Bg := RGB(15, 23, 42);
        Result.Fg := RGB(226, 232, 240);
        Result.GutterBg := RGB(20, 29, 47);
        Result.GutterFg := RGB(100, 116, 139);
        Result.CaretLineBg := RGB(30, 41, 59);
        Result.CaretFg := RGB(248, 250, 252);
        Result.SelBg := RGB(51, 65, 85);
        Result.KwFg := RGB(96, 165, 250);
        Result.CommentFg := RGB(106, 153, 85);
        Result.StringFg := RGB(253, 186, 116);
        Result.NumberFg := RGB(167, 243, 208);
        Result.PreprocFg := RGB(192, 132, 252);
        Result.OpFg := RGB(148, 163, 184);
        Result.AccentFg := RGB(244, 114, 182);
        Result.ExecBg := RGB(66, 54, 20);
        Result.ErrFg := RGB(248, 113, 113);
      end;
    etClassicBlue:
      begin
        Result.Bg := RGB(0, 0, 128);
        Result.Fg := RGB(255, 255, 85);
        Result.GutterBg := RGB(0, 0, 96);
        Result.GutterFg := RGB(160, 196, 255);
        Result.CaretLineBg := RGB(0, 24, 156);
        Result.CaretFg := RGB(255, 255, 255);
        Result.SelBg := RGB(0, 128, 128);
        Result.KwFg := RGB(255, 255, 255);
        Result.CommentFg := RGB(170, 170, 170);
        Result.StringFg := RGB(85, 255, 255);
        Result.NumberFg := RGB(255, 170, 255);
        Result.PreprocFg := RGB(85, 255, 85);
        Result.OpFg := RGB(224, 224, 255);
        Result.AccentFg := RGB(255, 170, 0);
        Result.ExecBg := RGB(128, 0, 0);
        Result.ErrFg := RGB(255, 85, 85);
      end;
    etSolarized:
      begin
        Result.Bg := RGB(253, 246, 227);
        Result.Fg := RGB(88, 110, 117);
        Result.GutterBg := RGB(238, 232, 213);
        Result.GutterFg := RGB(147, 161, 161);
        Result.CaretLineBg := RGB(238, 232, 213);
        Result.CaretFg := RGB(7, 54, 66);
        Result.SelBg := RGB(211, 203, 184);
        Result.KwFg := RGB(38, 139, 210);
        Result.CommentFg := RGB(133, 153, 0);
        Result.StringFg := RGB(42, 161, 152);
        Result.NumberFg := RGB(211, 54, 130);
        Result.PreprocFg := RGB(108, 113, 196);
        Result.OpFg := RGB(101, 123, 131);
        Result.AccentFg := RGB(203, 75, 22);
        Result.ExecBg := RGB(254, 240, 138);
        Result.ErrFg := RGB(220, 50, 47);
      end;
  else
    begin
      { etLight (Delphi 2010 Crisp Light) }
      Result.Bg := RGB(255, 255, 255);
      Result.Fg := RGB(0, 0, 0);
      Result.GutterBg := RGB(242, 244, 248);
      Result.GutterFg := RGB(110, 127, 150);
      Result.CaretLineBg := RGB(255, 255, 230);
      Result.CaretFg := RGB(15, 23, 42);
      Result.SelBg := RGB(191, 219, 254);
      Result.KwFg := RGB(0, 0, 128);
      Result.CommentFg := RGB(0, 128, 0);
      Result.StringFg := RGB(0, 0, 255);
      Result.NumberFg := RGB(9, 134, 88);
      Result.PreprocFg := RGB(124, 58, 237);
      Result.OpFg := RGB(71, 85, 105);
      Result.AccentFg := RGB(180, 83, 9);
      Result.ExecBg := RGB(254, 240, 138);
      Result.ErrFg := RGB(220, 38, 38);
    end;
  end;
end;

function LoadDllCached(const ADllName: string): Pointer;
var
  W: TWideBuf;
  ExeDir, FullPath: string;
  N: UInt32;
begin
  W := Utf8ToWide(ADllName);
  Result := GetModuleHandleW(WidePtr(W));
  if Result <> nil then Exit;
  Result := LoadLibraryW(WidePtr(W));
  if Result <> nil then Exit;

  { Also check next to executable }
  SetLength(W, 512);
  N := GetModuleFileNameW(nil, @W[0], 512);
  if N > 0 then
  begin
    FullPath := WideToUtf8(@W[0], Int(N));
    ExeDir := FullPath;
    while (Length(ExeDir) > 0) and (ExeDir[Length(ExeDir) - 1] <> '\') do
      ExeDir := Copy(ExeDir, 0, Length(ExeDir) - 1);
    if ExeDir <> '' then
    begin
      W := Utf8ToWide(ExeDir + ADllName);
      Result := LoadLibraryW(WidePtr(W));
    end;
  end;
end;

function EnsureScintillaDllsLoaded(): Boolean;
var
  HSci, HLex: Pointer;
begin
  HSci := LoadDllCached('Scintilla.dll');
  HLex := LoadDllCached('Lexilla.dll');
  Result := (HSci <> nil) and (HLex <> nil);
end;

function CreateLexillaLexer(const AName: string): Pointer;
var
  HLex, PFn: Pointer;
  Fn: TCreateLexerFn;
  Buf: array[0..63] of UInt8;
  I, N: Int;
begin
  Result := nil;
  HLex := LoadDllCached('Lexilla.dll');
  if HLex = nil then Exit;
  PFn := GetProcAddress(HLex, PChar('CreateLexer'));
  if PFn = nil then Exit;
  N := Length(AName);
  if N > 62 then N := 62;
  for I := 0 to N - 1 do
    Buf[I] := UInt8(AName[I]);
  Buf[N] := 0;
  Fn := TCreateLexerFn(PFn);
  Result := Fn(@Buf[0]);
end;

{ TScintilla }

constructor TScintilla.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 600;
  Height := 400;
  FLexerMode := 'pascal';
  FSettings := DefaultIdeSettings();
  FExecMarkerHandle := -1;
  FExecLineHandle := -1;
end;

procedure TScintilla.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  EnsureScintillaDllsLoaded();
  AClassName := 'Scintilla';
  AExStyle := 0;
  AStyle := WS_CHILD or WS_VISIBLE or WS_TABSTOP or WS_CLIPCHILDREN or WS_CLIPSIBLINGS;
  if not Visible then AStyle := AStyle and (not WS_VISIBLE);
  if Parent <> nil then AParentHwnd := Parent.HandleNeeded()
  else AParentHwnd := nil;
end;

procedure TScintilla.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  ConfigureEditor();
  SetLexerLanguage(FLexerMode);
end;

function TScintilla.Sci(AMsg: UInt32; AWParam: UInt64 = 0; ALParam: Int64 = 0): Int64;
begin
  if HandleNeeded() = nil then Exit(0);
  Result := SendMessageW(HandleNeeded(), AMsg, AWParam, ALParam);
end;

function TScintilla.SciStr(AMsg: UInt32; AWParam: UInt64; const AStr: string): Int64;
var
  Buf: array of UInt8;
  N: Int;
begin
  N := Length(AStr);
  SetLength(Buf, N + 1);
  if N > 0 then RtlMoveMemory(@Buf[0], Pointer(PChar(AStr)), UInt64(N));
  Buf[N] := 0;
  Result := Sci(AMsg, AWParam, Int64(@Buf[0]));
end;

procedure TScintilla.ConfigureEditor;
begin
  Sci(SCI_SETCODEPAGE, SC_CP_UTF8, 0);
  Sci(SCI_SETTECHNOLOGY, SC_TECHNOLOGY_DIRECTWRITE, 0);
  Sci(SCI_SETUSETABS, 0, 0);
  Sci(SCI_SETINDENTATIONGUIDES, 1, 0);
  Sci(SCI_SETCARETLINEVISIBLE, 1, 0);

  { Margin 0: Line Numbers }
  Sci(SCI_SETMARGINTYPEN, 0, SC_MARGIN_NUMBER);
  Sci(SCI_SETMARGINWIDTHN, 0, ScaleValue(46));

  { Margin 1: Breakpoint / Exec line symbols }
  Sci(SCI_SETMARGINTYPEN, 1, SC_MARGIN_SYMBOL);
  Sci(SCI_SETMARGINWIDTHN, 1, ScaleValue(18));
  Sci(SCI_SETMARGINMASKN, 1, (1 shl MARK_BREAKPOINT) or (1 shl MARK_EXEC_ARROW));
  Sci(SCI_SETMARGINSENSITIVEN, 1, 1);

  { Margin 2: Code Folding }
  Sci(SCI_SETMARGINTYPEN, 2, SC_MARGIN_SYMBOL);
  Sci(SCI_SETMARGINWIDTHN, 2, ScaleValue(14));
  Sci(SCI_SETMARGINMASKN, 2, SC_MASK_FOLDERS);
  Sci(SCI_SETMARGINSENSITIVEN, 2, 1);
  Sci(SCI_SETAUTOMATICFOLD, 7, 0);

  { Markers }
  Sci(SCI_MARKERDEFINE, MARK_BREAKPOINT, SC_MARK_CIRCLE);
  Sci(SCI_MARKERSETFORE, MARK_BREAKPOINT, Int64(RGB(255, 255, 255)));
  Sci(SCI_MARKERSETBACK, MARK_BREAKPOINT, Int64(RGB(220, 38, 38)));

  Sci(SCI_MARKERDEFINE, MARK_EXEC_ARROW, SC_MARK_SHORTARROW);
  Sci(SCI_MARKERSETFORE, MARK_EXEC_ARROW, Int64(RGB(15, 23, 42)));
  Sci(SCI_MARKERSETBACK, MARK_EXEC_ARROW, Int64(RGB(250, 204, 21)));

  Sci(SCI_MARKERDEFINE, MARK_EXEC_LINEBG, SC_MARK_BACKGROUND);

  { Fold markers }
  Sci(SCI_MARKERDEFINE, SC_MARKNUM_FOLDER, SC_MARK_BOXPLUS);
  Sci(SCI_MARKERDEFINE, SC_MARKNUM_FOLDEROPEN, SC_MARK_BOXMINUS);
  Sci(SCI_MARKERDEFINE, SC_MARKNUM_FOLDERSUB, SC_MARK_VLINE);
  Sci(SCI_MARKERDEFINE, SC_MARKNUM_FOLDERTAIL, SC_MARK_LCORNER);
  Sci(SCI_MARKERDEFINE, SC_MARKNUM_FOLDEREND, SC_MARK_BOXPLUSCONNECTED);
  Sci(SCI_MARKERDEFINE, SC_MARKNUM_FOLDEROPENMID, SC_MARK_BOXMINUSCONNECTED);
  Sci(SCI_MARKERDEFINE, SC_MARKNUM_FOLDERMIDTAIL, SC_MARK_TCORNER);

  { Diagnostic squiggle indicators }
  Sci(SCI_INDICSETSTYLE, INDIC_ERROR, INDIC_SQUIGGLE);
  Sci(SCI_INDICSETFORE, INDIC_ERROR, Int64(RGB(220, 38, 38)));
  Sci(SCI_INDICSETSTYLE, INDIC_WARNING, INDIC_SQUIGGLE);
  Sci(SCI_INDICSETFORE, INDIC_WARNING, Int64(RGB(217, 119, 6)));

  { Autocomplete config }
  Sci(SCI_AUTOCSETIGNORECASE, 1, 0);
  Sci(SCI_AUTOCSETSEPARATOR, Ord(' '), 0);
end;

procedure TScintilla.ApplyThemeAndLexer;
var
  Lex: Pointer;
  Pal: TSciThemePalette;
  LexName: string;
begin
  Pal := GetThemePalette(FSettings.Theme);

  { Phase 5: custom editor color/font overrides (0 or empty = use theme default) }
  if FSettings.EditorBgColor <> 0 then Pal.Bg := FSettings.EditorBgColor;
  if FSettings.EditorFgColor <> 0 then Pal.Fg := FSettings.EditorFgColor;
  if FSettings.EditorSelColor <> 0 then Pal.SelBg := FSettings.EditorSelColor;

  Sci(SCI_SETTABWIDTH, UInt64(FSettings.TabWidth), 0);
  if FSettings.WordWrap then Sci(SCI_SETWRAPMODE, 1, 0)
  else Sci(SCI_SETWRAPMODE, 0, 0);
  Sci(SCI_SETCARETLINEBACK, UInt64(Pal.CaretLineBg), 0);
  Sci(SCI_SETCARETFORE, UInt64(Pal.CaretFg), 0);
  Sci(SCI_SETSELBACK, 1, Int64(Pal.SelBg));
  Sci(SCI_MARKERSETBACK, MARK_EXEC_LINEBG, Int64(Pal.ExecBg));
  Sci(SCI_INDICSETFORE, INDIC_ERROR, Int64(Pal.ErrFg));

  { Phase 5: custom font override }
  if FSettings.EditorFontName <> '' then
    SciStr(SCI_STYLESETFONT, STYLE_DEFAULT, FSettings.EditorFontName)
  else
    SciStr(SCI_STYLESETFONT, STYLE_DEFAULT, FSettings.FontName);
  if FSettings.EditorFontSize > 0 then
    Sci(SCI_STYLESETSIZE, STYLE_DEFAULT, Int64(FSettings.EditorFontSize))
  else
    Sci(SCI_STYLESETSIZE, STYLE_DEFAULT, Int64(FSettings.FontSize));
  Sci(SCI_STYLESETFORE, STYLE_DEFAULT, Int64(Pal.Fg));
  Sci(SCI_STYLESETBACK, STYLE_DEFAULT, Int64(Pal.Bg));
  Sci(SCI_STYLECLEARALL, 0, 0);

  Sci(SCI_STYLESETFORE, STYLE_LINENUMBER, Int64(Pal.GutterFg));
  Sci(SCI_STYLESETBACK, STYLE_LINENUMBER, Int64(Pal.GutterBg));

  if (FLexerMode = 'pascal') or (FLexerMode = 'frm') then
  begin
    Lex := CreateLexillaLexer('pascal');
    if Lex <> nil then Sci(SCI_SETILEXER, 0, Int64(Lex));
    if FLexerMode = 'frm' then
      SciStr(SCI_SETKEYWORDS, 0, CFrmKeywords)
    else
      SciStr(SCI_SETKEYWORDS, 0, CPascalKeywords);
    SciStr(SCI_SETPROPERTY, UInt64(PChar('fold')), '1');
    SciStr(SCI_SETPROPERTY, UInt64(PChar('fold.compact')), '0');

    Sci(SCI_STYLESETFORE, SCE_PAS_DEFAULT, Int64(Pal.Fg));
    Sci(SCI_STYLESETFORE, SCE_PAS_IDENTIFIER, Int64(Pal.Fg));
    Sci(SCI_STYLESETFORE, SCE_PAS_WORD, Int64(Pal.KwFg));
    Sci(SCI_STYLESETBOLD, SCE_PAS_WORD, 1);
    Sci(SCI_STYLESETFORE, SCE_PAS_COMMENT, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETITALIC, SCE_PAS_COMMENT, 1);
    Sci(SCI_STYLESETFORE, SCE_PAS_COMMENT2, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETITALIC, SCE_PAS_COMMENT2, 1);
    Sci(SCI_STYLESETFORE, SCE_PAS_COMMENTLINE, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETITALIC, SCE_PAS_COMMENTLINE, 1);
    Sci(SCI_STYLESETFORE, SCE_PAS_PREPROCESSOR, Int64(Pal.PreprocFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_PREPROCESSOR2, Int64(Pal.PreprocFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_NUMBER, Int64(Pal.NumberFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_HEXNUMBER, Int64(Pal.NumberFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_STRING, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_CHARACTER, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_STRINGEOL, Int64(Pal.ErrFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_OPERATOR, Int64(Pal.OpFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_ASM, Int64(Pal.AccentFg));
    Sci(SCI_STYLESETFORE, SCE_PAS_MULTILINESTRING, Int64(Pal.StringFg));
  end
  else if FLexerMode = 'props' then
  begin
    Lex := CreateLexillaLexer('props');
    if Lex <> nil then Sci(SCI_SETILEXER, 0, Int64(Lex));
    Sci(SCI_STYLESETFORE, 1, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETITALIC, 1, 1);
    Sci(SCI_STYLESETFORE, 2, Int64(Pal.PreprocFg));
    Sci(SCI_STYLESETBOLD, 2, 1);
    Sci(SCI_STYLESETFORE, 3, Int64(Pal.OpFg));
    Sci(SCI_STYLESETFORE, 4, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, 5, Int64(Pal.KwFg));
    Sci(SCI_STYLESETBOLD, 5, 1);
  end
  else if FLexerMode = 'cpp' then
  begin
    Lex := CreateLexillaLexer('cpp');
    if Lex <> nil then Sci(SCI_SETILEXER, 0, Int64(Lex));
    SciStr(SCI_SETKEYWORDS, 0, CCppKeywords);
    Sci(SCI_STYLESETFORE, 1, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETFORE, 2, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETFORE, 4, Int64(Pal.NumberFg));
    Sci(SCI_STYLESETFORE, 5, Int64(Pal.KwFg));
    Sci(SCI_STYLESETBOLD, 5, 1);
    Sci(SCI_STYLESETFORE, 6, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, 7, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, 9, Int64(Pal.PreprocFg));
    Sci(SCI_STYLESETFORE, 10, Int64(Pal.OpFg));
  end
  else if FLexerMode = 'json' then
  begin
    Lex := CreateLexillaLexer('json');
    if Lex <> nil then Sci(SCI_SETILEXER, 0, Int64(Lex));
    Sci(SCI_STYLESETFORE, 1, Int64(Pal.NumberFg));
    Sci(SCI_STYLESETFORE, 2, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, 4, Int64(Pal.KwFg));
    Sci(SCI_STYLESETBOLD, 4, 1);
    Sci(SCI_STYLESETFORE, 6, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETFORE, 7, Int64(Pal.CommentFg));
    Sci(SCI_STYLESETFORE, 8, Int64(Pal.OpFg));
    Sci(SCI_STYLESETFORE, 11, Int64(Pal.PreprocFg));
  end
  else if FLexerMode = 'xml' then
  begin
    Lex := CreateLexillaLexer('xml');
    if Lex <> nil then Sci(SCI_SETILEXER, 0, Int64(Lex));
    Sci(SCI_STYLESETFORE, 1, Int64(Pal.KwFg));
    Sci(SCI_STYLESETBOLD, 1, 1);
    Sci(SCI_STYLESETFORE, 3, Int64(Pal.PreprocFg));
    Sci(SCI_STYLESETFORE, 5, Int64(Pal.NumberFg));
    Sci(SCI_STYLESETFORE, 6, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, 7, Int64(Pal.StringFg));
    Sci(SCI_STYLESETFORE, 9, Int64(Pal.CommentFg));
  end
  else if (FLexerMode = 'batch') or (FLexerMode = 'powershell') or
    (FLexerMode = 'markdown') or (FLexerMode = 'asm') then
  begin
    LexName := FLexerMode;
    Lex := CreateLexillaLexer(LexName);
    if Lex <> nil then Sci(SCI_SETILEXER, 0, Int64(Lex));
    if FLexerMode = 'batch' then
    begin
      Sci(SCI_STYLESETFORE, 1, Int64(Pal.CommentFg));
      Sci(SCI_STYLESETFORE, 2, Int64(Pal.KwFg));
      Sci(SCI_STYLESETFORE, 3, Int64(Pal.PreprocFg));
      Sci(SCI_STYLESETFORE, 5, Int64(Pal.AccentFg));
      Sci(SCI_STYLESETFORE, 6, Int64(Pal.NumberFg));
    end
    else if FLexerMode = 'powershell' then
    begin
      Sci(SCI_STYLESETFORE, 1, Int64(Pal.CommentFg));
      Sci(SCI_STYLESETFORE, 2, Int64(Pal.StringFg));
      Sci(SCI_STYLESETFORE, 4, Int64(Pal.NumberFg));
      Sci(SCI_STYLESETFORE, 5, Int64(Pal.PreprocFg));
      Sci(SCI_STYLESETFORE, 8, Int64(Pal.KwFg));
      Sci(SCI_STYLESETBOLD, 8, 1);
      Sci(SCI_STYLESETFORE, 9, Int64(Pal.AccentFg));
    end
    else if FLexerMode = 'markdown' then
    begin
      Sci(SCI_STYLESETFORE, 4, Int64(Pal.AccentFg));
      Sci(SCI_STYLESETBOLD, 4, 1);
      Sci(SCI_STYLESETFORE, 6, Int64(Pal.KwFg));
      Sci(SCI_STYLESETBOLD, 6, 1);
      Sci(SCI_STYLESETFORE, 7, Int64(Pal.KwFg));
      Sci(SCI_STYLESETBOLD, 7, 1);
      Sci(SCI_STYLESETFORE, 8, Int64(Pal.PreprocFg));
      Sci(SCI_STYLESETFORE, 19, Int64(Pal.StringFg));
      Sci(SCI_STYLESETFORE, 20, Int64(Pal.StringFg));
    end
    else
    begin
      Sci(SCI_STYLESETFORE, 1, Int64(Pal.CommentFg));
      Sci(SCI_STYLESETFORE, 2, Int64(Pal.NumberFg));
      Sci(SCI_STYLESETFORE, 3, Int64(Pal.StringFg));
      Sci(SCI_STYLESETFORE, 6, Int64(Pal.KwFg));
      Sci(SCI_STYLESETFORE, 8, Int64(Pal.PreprocFg));
    end;
  end
  else
  begin
    Sci(SCI_SETILEXER, 0, 0);
  end;
  Sci(2401 {SCI_COLOURISE} , 0, -1);
end;

procedure TScintilla.ApplySettings(const ASettings: TIdeSettings);
begin
  FSettings := ASettings;
  if HandleNeeded() <> nil then
    ApplyThemeAndLexer();
end;

function TScintilla.GetThemeName(): string;
begin
  Result := ThemeToStr(FSettings.Theme);
end;

procedure TScintilla.SetLexerLanguage(const ALang: string);
begin
  FLexerMode := LowerAsciiStr(ALang);
  if HandleNeeded() <> nil then
    ApplyThemeAndLexer();
end;

procedure TScintilla.LoadText(const AText: string);
begin
  SciStr(SCI_SETTEXT, 0, AText);
  Sci(SCI_EMPTYUNDOBUFFER, 0, 0);
  Sci(SCI_SETSAVEPOINT, 0, 0);
end;

procedure TScintilla.SetReadOnly(AValue: Boolean);
begin
  if HandleNeeded() = nil then Exit;
  if AValue then Sci(SCI_SETREADONLY, 1, 0)
  else Sci(SCI_SETREADONLY, 0, 0);
end;

procedure TScintilla.LoadReadOnlyText(const AText: string);
begin
  Sci(SCI_SETREADONLY, 0, 0);
  LoadText(AText);
  Sci(SCI_SETREADONLY, 1, 0);
end;

function TScintilla.GetText(): string;
var
  Len: Int32;
  Buf: array of UInt8;
begin
  Len := GetLength();
  if Len <= 0 then Exit('');
  SetLength(Buf, Len + 1);
  Sci(SCI_GETTEXT, UInt64(Len + 1), Int64(@Buf[0]));
  Buf[Len] := 0;
  Result := BytesToStr(@Buf[0], Len);
end;

function TScintilla.GetLength(): Int32;
begin
  Result := Int32(Sci(SCI_GETLENGTH, 0, 0));
end;

function TScintilla.IsModified(): Boolean;
begin
  Result := Sci(SCI_GETMODIFY, 0, 0) <> 0;
end;

procedure TScintilla.SetSavePoint;
begin
  Sci(SCI_SETSAVEPOINT, 0, 0);
end;

procedure TScintilla.ClearDiagnostics;
var
  Total: Int32;
begin
  Total := GetLength();
  if Total <= 0 then Exit;
  Sci(SCI_SETINDICATORCURRENT, INDIC_ERROR, 0);
  Sci(SCI_INDICATORCLEARRANGE, 0, Total);
  Sci(SCI_SETINDICATORCURRENT, INDIC_WARNING, 0);
  Sci(SCI_INDICATORCLEARRANGE, 0, Total);
end;

procedure TScintilla.AddDiagnosticSquiggle(ALine1, ACol1, ALen: Int32; AIsError: Boolean);
var
  Line0, LineStart, LineEnd, StartPos, Span: Int32;
begin
  if ALine1 < 1 then ALine1 := 1;
  Line0 := ALine1 - 1;
  LineStart := Int32(Sci(SCI_POSITIONFROMLINE, UInt64(Line0), 0));
  if LineStart < 0 then Exit;
  LineEnd := Int32(Sci(SCI_GETLINEENDPOSITION, UInt64(Line0), 0));
  if ACol1 < 1 then ACol1 := 1;
  StartPos := LineStart + (ACol1 - 1);
  if StartPos > LineEnd then StartPos := LineStart;
  Span := ALen;
  if Span <= 0 then
  begin
    Span := LineEnd - StartPos;
    if Span < 1 then Span := 1;
    if Span > 24 then Span := 24;
  end;
  if AIsError then Sci(SCI_SETINDICATORCURRENT, INDIC_ERROR, 0)
  else Sci(SCI_SETINDICATORCURRENT, INDIC_WARNING, 0);
  Sci(SCI_INDICATORFILLRANGE, UInt64(StartPos), Int64(Span));
end;

function TScintilla.HasBreakpoint(ALine1: Int32): Boolean;
var
  Mask: Int64;
begin
  if ALine1 < 1 then Exit(False);
  Mask := Sci(SCI_MARKERGET, UInt64(ALine1 - 1), 0);
  Result := (Mask and (1 shl MARK_BREAKPOINT)) <> 0;
end;

function TScintilla.ToggleBreakpoint(ALine1: Int32): Boolean;
begin
  if ALine1 < 1 then Exit(False);
  if HasBreakpoint(ALine1) then
  begin
    Sci(SCI_MARKERDELETE, UInt64(ALine1 - 1), MARK_BREAKPOINT);
    Result := False;
  end
  else
  begin
    Sci(SCI_MARKERADD, UInt64(ALine1 - 1), MARK_BREAKPOINT);
    Result := True;
  end;
end;

function TScintilla.GetBreakpointLines(): TInt32Array;
var
  I, Total, Cap, Cnt: Int32;
begin
  SetLength(Result, 0);
  Total := LineCount();
  Cap := 16;
  Cnt := 0;
  SetLength(Result, Cap);
  for I := 1 to Total do
  begin
    if HasBreakpoint(I) then
    begin
      if Cnt >= Cap then
      begin
        Cap := Cap * 2;
        SetLength(Result, Cap);
      end;
      Result[Cnt] := I;
      Inc(Cnt);
    end;
  end;
  SetLength(Result, Cnt);
end;

procedure TScintilla.ClearCurrentExecLine;
begin
  if FExecMarkerHandle >= 0 then
  begin
    Sci(SCI_MARKERDELETEHANDLE, UInt64(FExecMarkerHandle), 0);
    FExecMarkerHandle := -1;
  end;
  if FExecLineHandle >= 0 then
  begin
    Sci(SCI_MARKERDELETEHANDLE, UInt64(FExecLineHandle), 0);
    FExecLineHandle := -1;
  end;
  Sci(SCI_SETCARETLINEVISIBLE, 1, 0);
end;

procedure TScintilla.SetCurrentExecLine(ALine1: Int32);
begin
  ClearCurrentExecLine();
  if ALine1 < 1 then Exit;
  Sci(SCI_SETCARETLINEVISIBLE, 0, 0);
  FExecMarkerHandle := Int32(Sci(SCI_MARKERADD, UInt64(ALine1 - 1), MARK_EXEC_ARROW));
  FExecLineHandle := Int32(Sci(SCI_MARKERADD, UInt64(ALine1 - 1), MARK_EXEC_LINEBG));
  GotoLineCol(ALine1, 1);
end;

procedure TScintilla.GotoLineCol(ALine1, ACol1: Int32);
var
  Pos0, LineEnd: Int32;
begin
  if ALine1 < 1 then ALine1 := 1;
  if ACol1 < 1 then ACol1 := 1;
  Pos0 := Int32(Sci(SCI_POSITIONFROMLINE, UInt64(ALine1 - 1), 0));
  if Pos0 < 0 then Exit;
  LineEnd := Int32(Sci(SCI_GETLINEENDPOSITION, UInt64(ALine1 - 1), 0));
  Pos0 := Pos0 + (ACol1 - 1);
  if Pos0 > LineEnd then Pos0 := LineEnd;
  Sci(SCI_GOTOPOS, UInt64(Pos0), 0);
  SetFocus();
end;

function TScintilla.CurrentPos(): Int32;
begin
  Result := Int32(Sci(SCI_GETCURRENTPOS, 0, 0));
end;

function TScintilla.CurrentLine(): Int32;
begin
  Result := Int32(Sci(SCI_LINEFROMPOSITION, UInt64(CurrentPos()), 0)) + 1;
end;

function TScintilla.CurrentCol(): Int32;
begin
  Result := Int32(Sci(SCI_GETCOLUMN, UInt64(CurrentPos()), 0)) + 1;
end;

function TScintilla.LineCount(): Int32;
begin
  Result := Int32(Sci(SCI_GETLINECOUNT, 0, 0));
end;

function TScintilla.FirstVisibleLine(): Int32;
begin
  Result := Int32(Sci(SCI_GETFIRSTVISIBLELINE, 0, 0)) + 1;
end;

function TScintilla.LinesOnScreen(): Int32;
var
  ClientH, LineH: Int32;
begin
  ClientH := Self.ClientHeight;
  if ClientH <= 0 then Exit(1);
  LineH := Int32(Sci(SCI_TEXTHEIGHT, 0, 0));
  if LineH <= 0 then LineH := 16;
  Result := ClientH div LineH;
  if Result < 1 then Result := 1;
end;

function TScintilla.GetLineText(ALine1: Int32): string;
var
  L0, Len: Int32;
  Buf: array of UInt8;
begin
  Result := '';
  if ALine1 < 1 then Exit;
  L0 := ALine1 - 1;
  Len := Int32(Sci(SCI_GETLINE, UInt64(L0), 0));
  if Len <= 0 then Exit;
  SetLength(Buf, Len + 1);
  Sci(SCI_GETLINE, UInt64(L0), Int64(@Buf[0]));
  Buf[Len] := 0;
  while (Len > 0) and ((Buf[Len - 1] = 10) or (Buf[Len - 1] = 13)) do Dec(Len);
  Result := BytesToStr(@Buf[0], Len);
end;

function TScintilla.WordAtCaret(out AStartPos, AEndPos: Int32): string;
var
  Cur: Int32;
  Tr: TSciTextRange;
  Buf: array of UInt8;
  Span: Int32;
begin
  Result := '';
  Cur := CurrentPos();
  AStartPos := Int32(Sci(SCI_WORDSTARTPOSITION, UInt64(Cur), 1));
  AEndPos := Int32(Sci(SCI_WORDENDPOSITION, UInt64(Cur), 1));
  if AStartPos < 0 then AStartPos := 0;
  if AEndPos <= AStartPos then Exit;
  Span := AEndPos - AStartPos;
  if Span > 256 then Span := 256;
  SetLength(Buf, Span + 1);
  Tr.CpMin := AStartPos;
  Tr.CpMax := AStartPos + Span;
  Tr.LpstrText := @Buf[0];
  Sci(2162 {SCI_GETTEXTRANGE} , 0, Int64(@Tr));
  Buf[Span] := 0;
  Result := BytesToStr(@Buf[0], Span);
end;

procedure TScintilla.ShowAutoComplete(AEnteredLen: Int32; const AItemsSpaceSep: string);
begin
  if AItemsSpaceSep = '' then Exit;
  SciStr(SCI_AUTOCSHOW, UInt64(AEnteredLen), AItemsSpaceSep);
end;

function TScintilla.FindAndSelect(const ANeedle: string; ACaseSens, AForward: Boolean): Boolean;
var
  Ttf: TSciTextToFind;
  Cur, Total, Flags: Int32;
  Pat: array of UInt8;
  N: Int;
  Found: Int64;
begin
  if ANeedle = '' then Exit(False);
  N := Length(ANeedle);
  SetLength(Pat, N + 1);
  RtlMoveMemory(@Pat[0], Pointer(PChar(ANeedle)), UInt64(N));
  Pat[N] := 0;

  if ACaseSens then Flags := SCFIND_MATCHCASE else Flags := 0;
  Total := GetLength();
  Cur := CurrentPos();

  Ttf.LpstrText := @Pat[0];
  if AForward then
  begin
    Ttf.ChrgMin := Cur;
    Ttf.ChrgMax := Total;
    Found := Sci(SCI_FINDTEXT, UInt64(Flags), Int64(@Ttf));
    if Found < 0 then
    begin
      Ttf.ChrgMin := 0;
      Ttf.ChrgMax := Total;
      Found := Sci(SCI_FINDTEXT, UInt64(Flags), Int64(@Ttf));
    end;
  end
  else
  begin
    Ttf.ChrgMin := Cur - 1;
    if Ttf.ChrgMin < 0 then Ttf.ChrgMin := 0;
    Ttf.ChrgMax := 0;
    Found := Sci(SCI_FINDTEXT, UInt64(Flags), Int64(@Ttf));
  end;

  if Found >= 0 then
  begin
    Sci(SCI_SETSEL, UInt64(Ttf.ChrgTextMin), Ttf.ChrgTextMax);
    Result := True;
  end
  else
    Result := False;
end;

procedure TScintilla.ReplaceSelection(const AText: string);
begin
  SciStr(SCI_REPLACESEL, 0, AText);
end;

procedure TScintilla.Undo; begin Sci(SCI_UNDO); end;
procedure TScintilla.Redo; begin Sci(SCI_REDO); end;
procedure TScintilla.Cut; begin Sci(SCI_CUT); end;
procedure TScintilla.Copy; begin Sci(SCI_COPY); end;
procedure TScintilla.Paste; begin Sci(SCI_PASTE); end;
procedure TScintilla.SelectAll; begin Sci(SCI_SELECTALL); end;

const
  SCI_ADDCARET = 2642;

procedure TScintilla.AddCursorBelow();
var
  Line, Pos0: Int32;
begin
  Line := CurrentLine();
  Pos0 := Int32(Sci(SCI_POSITIONFROMLINE, UInt64(Line), 0));
  Sci(SCI_ADDCARET, UInt64(Pos0), Int64(Line + 1));
end;

procedure TScintilla.AddCursorAbove();
var
  Line, Pos0: Int32;
begin
  Line := CurrentLine();
  Pos0 := Int32(Sci(SCI_POSITIONFROMLINE, UInt64(Line), 0));
  if Line > 1 then
    Sci(SCI_ADDCARET, UInt64(Pos0), Int64(Line - 1));
end;

procedure TScintilla.BeginUndoAction; begin Sci(SCI_BEGINUNDOACTION); end;
procedure TScintilla.EndUndoAction; begin Sci(SCI_ENDUNDOACTION); end;

function TScintilla.GetSelection(out AStart, AEnd: Int32): Boolean;
var
  S, E: Int64;
begin
  Result := False;
  AStart := 0;
  AEnd := 0;
  S := Sci(SCI_GETSEL, 0, 0);
  E := Sci(SCI_GETSEL, 1, 0);
  if S = E then Exit(False);
  if S > E then begin AStart := Int32(E); AEnd := Int32(S); end
  else begin AStart := Int32(S); AEnd := Int32(E); end;
  Result := True;
end;

function TScintilla.GetSelectedText(): string;
var
  S, E, Len: Int32;
  Buf: array of UInt8;
begin
  Result := '';
  if not GetSelection(S, E) then Exit;
  Len := E - S;
  if Len <= 0 then Exit;
  SetLength(Buf, Len + 1);
  Sci(SCI_GETSELTEXT, UInt64(Len + 1), Int64(@Buf[0]));
  Buf[Len] := 0;
  Result := BytesToStr(@Buf[0], Len);
end;

procedure TScintilla.ReplaceSelectedText(const AText: string);
begin
  SciStr(SCI_REPLACESEL, 0, AText);
end;

procedure TScintilla.HandleNotify(ANm: PNMHdr);
var
  SciNm: PSCNotification;
  Line1: Int32;
  Ev: TNotifyEvent;
  EvM: TSciMarginClickEvent;
  EvC: TSciCharAddedEvent;
  EvF: TSciFormatRequestEvent;
begin
  if ANm = nil then Exit;
  SciNm := PSCNotification(ANm);
  if ANm^.Code = SCN_UPDATEUI then
  begin
    Ev := FOnUpdateUI;
    if Assigned(Ev) then Ev(Self);
  end
  else if ANm^.Code = SCN_MODIFIED then
  begin
    if (SciNm^.ModificationType and (SC_MOD_INSERTTEXT or SC_MOD_DELETETEXT)) <> 0 then
    begin
      Ev := FOnModified;
      if Assigned(Ev) then Ev(Self);
    end;
  end
  else if ANm^.Code = SCN_MARGINCLICK then
  begin
    Line1 := Int32(Sci(SCI_LINEFROMPOSITION, UInt64(SciNm^.Position), 0)) + 1;
    EvM := FOnMarginClick;
    if Assigned(EvM) then EvM(Self, Line1, SciNm^.Margin);
  end
  else if ANm^.Code = SCN_CHARADDED then
  begin
    EvC := FOnCharAdded;
    if Assigned(EvC) then EvC(Self, SciNm^.Ch);

    { Format-on-type: when the user types ';' or completes 'end', ask the
      editor host to re-format the current line via pasfmt --stdin --stdout --lines=A:A. }
    EvF := FOnFormatRequest;
    if Assigned(EvF) then
    begin
      { Format-on-type when the user types ';' or Enter (newline completes a statement). }
      if (SciNm^.Ch = Ord(';')) or (SciNm^.Ch = 13) then
        EvF(Self, CurrentLine());
    end;
  end;
end;

end.
