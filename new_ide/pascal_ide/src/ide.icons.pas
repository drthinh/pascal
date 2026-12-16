{
  Embedded Icon Manager for Pascal Win64 IDE
  Loads 16x16 FamFamFam Silk Icons (CC BY 2.5) from PE resources (app.rc)
  with fallback to assets\icons\<name>.ico on disk.
}
unit ide.icons;

interface

uses
  gui.win32,
  gui.classes,
  gui.comctrls,
  ide.proc;

const
  ICO_FIRST       = 101;
  ICO_LAST        = 145;

  ICO_NEW_PROJ    = 101;
  ICO_OPEN_PROJ   = 102;
  ICO_NEW_FILE    = 103;
  ICO_OPEN_FILE   = 104;
  ICO_SAVE        = 105;
  ICO_SAVE_ALL    = 106;
  ICO_UNDO        = 107;
  ICO_REDO        = 108;
  ICO_CUT         = 109;
  ICO_COPY        = 110;
  ICO_PASTE       = 111;
  ICO_FIND        = 112;
  ICO_CHECK       = 113;
  ICO_BUILD       = 114;
  ICO_RUN         = 115;
  ICO_TEST        = 116;
  ICO_DEBUG       = 117;
  ICO_PAUSE       = 118;
  ICO_STEP_OVER   = 119;
  ICO_STEP_INTO   = 120;
  ICO_STEP_OUT    = 121;
  ICO_STOP        = 122;
  ICO_TOGGLE_FORM = 123;
  ICO_GODEF       = 124;
  ICO_USAGES      = 125;
  ICO_PROJ_OPTS   = 126;
  ICO_FORMAT      = 127;
  ICO_DOCS        = 128;
  ICO_SETTINGS    = 129;
  ICO_ABOUT       = 130;

  ICO_HDR_STRUCT  = 131;
  ICO_HDR_INSP    = 132;
  ICO_HDR_PROJ    = 133;
  ICO_HDR_PAL     = 134;
  ICO_HDR_MSG     = 135;

  ICO_TREE_PACKAGE = 136;
  ICO_TREE_METHOD  = 137;
  ICO_TREE_FIELD   = 138;
  ICO_TREE_FORM    = 139;
  ICO_TREE_PAS     = 140;
  ICO_TREE_INI     = 141;
  ICO_TREE_FOLDER  = 142;
  ICO_TREE_COMP    = 143;
  ICO_TREE_EXE     = 144;
  ICO_ERR_BP       = 145;

  { Indices inside TImageList built by BuildTreeImageList }
  IMG_FOLDER  = 0;
  IMG_PACKAGE = 1;
  IMG_EXE     = 2;
  IMG_PAS     = 3;
  IMG_FORM    = 4;
  IMG_INI     = 5;
  IMG_CLASS   = 6;
  IMG_METHOD  = 7;
  IMG_FIELD   = 8;
  IMG_CONTROL = 9;
  IMG_ERR_BP  = 10;

procedure InitIdeIcons;
procedure FreeIdeIcons;
function IdeIconLoadedCount(): Int32;
function GetIdeIcon(AResId: Int32): Pointer;
procedure DrawIdeIcon(ADC: Pointer; AResId, AX, AY, ASize: Int32; AEnabled: Boolean);
function BuildTreeImageList(AOwner: TComponent): TImageList;

implementation

function WinDestroyIcon(AHIcon: Pointer): Int32; cdecl;
  external 'user32' name 'DestroyIcon';

const
  CACHE_SLOTS = 64;

var
  GIconCache: array[0..CACHE_SLOTS - 1] of Pointer;
  GInitialized: Boolean = False;

function IconFileNameForId(AResId: Int32): string;
begin
  case AResId of
    101: Result := 'folder_add.ico';
    102: Result := 'folder_go.ico';
    103: Result := 'page_white_add.ico';
    104: Result := 'folder_page.ico';
    105: Result := 'disk.ico';
    106: Result := 'disk_multiple.ico';
    107: Result := 'arrow_undo.ico';
    108: Result := 'arrow_redo.ico';
    109: Result := 'cut.ico';
    110: Result := 'page_copy.ico';
    111: Result := 'paste_plain.ico';
    112: Result := 'find.ico';
    113: Result := 'tick.ico';
    114: Result := 'cog_go.ico';
    115: Result := 'resultset_next.ico';
    116: Result := 'script_go.ico';
    117: Result := 'bug_go.ico';
    118: Result := 'control_pause_blue.ico';
    119: Result := 'arrow_turn_right.ico';
    120: Result := 'arrow_down.ico';
    121: Result := 'arrow_up.ico';
    122: Result := 'control_stop_blue.ico';
    123: Result := 'application_form_edit.ico';
    124: Result := 'page_go.ico';
    125: Result := 'magnifier.ico';
    126: Result := 'wrench.ico';
    127: Result := 'wand.ico';
    128: Result := 'book_open.ico';
    129: Result := 'cog.ico';
    130: Result := 'information.ico';
    131: Result := 'application_view_tile.ico';
    132: Result := 'application_view_list.ico';
    133: Result := 'application_side_tree.ico';
    134: Result := 'bricks.ico';
    135: Result := 'application_xp_terminal.ico';
    136: Result := 'package.ico';
    137: Result := 'bullet_green.ico';
    138: Result := 'bullet_blue.ico';
    139: Result := 'application_form.ico';
    140: Result := 'page_white_code.ico';
    141: Result := 'page_white_gear.ico';
    142: Result := 'folder.ico';
    143: Result := 'brick.ico';
    144: Result := 'application.ico';
    145: Result := 'exclamation.ico';
  else
    Result := '';
  end;
end;

function LoadSingleIcon(AResId: Int32): Pointer;
var
  HInst: Pointer;
  ExeDir, DiskPath, FName: string;
  WPath: TWideBuf;
begin
  Result := nil;
  HInst := GetModuleHandleW(nil);
  if HInst <> nil then
    Result := LoadImageW(HInst, Pointer(UInt64(AResId)), IMAGE_ICON, 16, 16, 0);
  if Result <> nil then Exit;

  FName := IconFileNameForId(AResId);
  if FName = '' then Exit;
  ExeDir := GetExeDirPath();
  DiskPath := PathJoin(PathJoin(PathJoin(ExeDir, 'assets'), 'icons'), FName);
  if not FileExistsW(DiskPath) then
    DiskPath := PathJoin(PathJoin(PathJoin(ExtractFileDir(ExeDir), 'assets'), 'icons'), FName);
  if FileExistsW(DiskPath) then
  begin
    WPath := Utf8ToWide(DiskPath);
    Result := LoadImageW(nil, WidePtr(WPath), IMAGE_ICON, 16, 16, LR_LOADFROMFILE);
  end;
end;

procedure InitIdeIcons;
var
  Id, Slot: Int32;
begin
  if GInitialized then Exit;
  for Slot := 0 to CACHE_SLOTS - 1 do
    GIconCache[Slot] := nil;
  for Id := ICO_FIRST to ICO_LAST do
  begin
    Slot := Id - ICO_FIRST;
    if (Slot >= 0) and (Slot < CACHE_SLOTS) then
      GIconCache[Slot] := LoadSingleIcon(Id);
  end;
  GInitialized := True;
end;

procedure FreeIdeIcons;
var
  Slot: Int32;
begin
  for Slot := 0 to CACHE_SLOTS - 1 do
  begin
    if GIconCache[Slot] <> nil then
    begin
      WinDestroyIcon(GIconCache[Slot]);
      GIconCache[Slot] := nil;
    end;
  end;
  GInitialized := False;
end;

function IdeIconLoadedCount(): Int32;
var
  Slot: Int32;
begin
  if not GInitialized then InitIdeIcons();
  Result := 0;
  for Slot := 0 to ICO_LAST - ICO_FIRST do
    if GIconCache[Slot] <> nil then Inc(Result);
end;

function GetIdeIcon(AResId: Int32): Pointer;
var
  Slot: Int32;
begin
  if not GInitialized then InitIdeIcons();
  Slot := AResId - ICO_FIRST;
  if (Slot >= 0) and (Slot < CACHE_SLOTS) then
    Result := GIconCache[Slot]
  else
    Result := nil;
end;

procedure DrawIdeIcon(ADC: Pointer; AResId, AX, AY, ASize: Int32; AEnabled: Boolean);
var
  H: Pointer;
begin
  if (ADC = nil) or (AResId <= 0) then Exit;
  H := GetIdeIcon(AResId);
  if H = nil then Exit;
  DrawIconEx(ADC, AX, AY, H, ASize, ASize, 0, nil, DI_NORMAL);
end;

function BuildTreeImageList(AOwner: TComponent): TImageList;
begin
  InitIdeIcons();
  Result := TImageList.Create(AOwner);
  Result.Width := 16;
  Result.Height := 16;
  Result.AddIcon(GetIdeIcon(ICO_TREE_FOLDER));   { 0: IMG_FOLDER }
  Result.AddIcon(GetIdeIcon(ICO_TREE_PACKAGE));  { 1: IMG_PACKAGE }
  Result.AddIcon(GetIdeIcon(ICO_TREE_EXE));      { 2: IMG_EXE }
  Result.AddIcon(GetIdeIcon(ICO_TREE_PAS));      { 3: IMG_PAS }
  Result.AddIcon(GetIdeIcon(ICO_TREE_FORM));     { 4: IMG_FORM }
  Result.AddIcon(GetIdeIcon(ICO_TREE_INI));      { 5: IMG_INI }
  Result.AddIcon(GetIdeIcon(ICO_HDR_STRUCT));    { 6: IMG_CLASS }
  Result.AddIcon(GetIdeIcon(ICO_TREE_METHOD));   { 7: IMG_METHOD }
  Result.AddIcon(GetIdeIcon(ICO_TREE_FIELD));    { 8: IMG_FIELD }
  Result.AddIcon(GetIdeIcon(ICO_TREE_COMP));     { 9: IMG_CONTROL }
  Result.AddIcon(GetIdeIcon(ICO_ERR_BP));        { 10: IMG_ERR_BP }
end;

end.
