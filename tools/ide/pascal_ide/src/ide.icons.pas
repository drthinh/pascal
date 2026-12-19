{
  Embedded Icon Manager for Pascal Win64 IDE
  Loads multi-resolution (16/24/32/48px) Tabler Icons (MIT) from PE resources (app.rc)
  with disk fallback and renders HiDPI-crisp 48->N area-box supersampled bitmaps
  cached per pixel size via 32-bit premultiplied AlphaBlend.
}
unit ide.icons;

interface

uses
  gui.win32,
  gui.classes,
  gui.comctrls,
  ide.proc;

const
  ICO_FIRST = 101;
  ICO_LAST = 154;

  ICO_NEW_PROJ = 101;
  ICO_OPEN_PROJ = 102;
  ICO_NEW_FILE = 103;
  ICO_OPEN_FILE = 104;
  ICO_SAVE = 105;
  ICO_SAVE_ALL = 106;
  ICO_UNDO = 107;
  ICO_REDO = 108;
  ICO_CUT = 109;
  ICO_COPY = 110;
  ICO_PASTE = 111;
  ICO_FIND = 112;
  ICO_CHECK = 113;
  ICO_BUILD = 114;
  ICO_RUN = 115;
  ICO_TEST = 116;
  ICO_DEBUG = 117;
  ICO_PAUSE = 118;
  ICO_STEP_OVER = 119;
  ICO_STEP_INTO = 120;
  ICO_STEP_OUT = 121;
  ICO_STOP = 122;
  ICO_TOGGLE_FORM = 123;
  ICO_GODEF = 124;
  ICO_USAGES = 125;
  ICO_PROJ_OPTS = 126;
  ICO_FORMAT = 127;
  ICO_DOCS = 128;
  ICO_SETTINGS = 129;
  ICO_ABOUT = 130;

  ICO_HDR_STRUCT = 131;
  ICO_HDR_INSP = 132;
  ICO_HDR_PROJ = 133;
  ICO_HDR_PAL = 134;
  ICO_HDR_MSG = 135;

  ICO_TREE_PACKAGE = 136;
  ICO_TREE_METHOD = 137;
  ICO_TREE_FIELD = 138;
  ICO_TREE_FORM = 139;
  ICO_TREE_PAS = 140;
  ICO_TREE_INI = 141;
  ICO_TREE_FOLDER = 142;
  ICO_TREE_COMP = 143;
  ICO_TREE_EXE = 144;
  ICO_ERR_BP = 145;
  ICO_CONTINUE = 146;
  ICO_USAGES_ALT = 147;
  ICO_PROJ_OPTS_ALT = 148;
  ICO_OPEN_PROJ_ALT = 149;
  ICO_INSERT_SYM = 150;
  ICO_ADD_USES = 151;
  ICO_DOC_HOME = 152;
  ICO_DOC_BACK = 153;
  ICO_DOC_EXT = 154;

  { Indices inside TImageList built by BuildTreeImageList }
  IMG_FOLDER = 0;
  IMG_PACKAGE = 1;
  IMG_EXE = 2;
  IMG_PAS = 3;
  IMG_FORM = 4;
  IMG_INI = 5;
  IMG_CLASS = 6;
  IMG_METHOD = 7;
  IMG_FIELD = 8;
  IMG_CONTROL = 9;
  IMG_ERR_BP = 10;

procedure InitIdeIcons;
procedure FreeIdeIcons;
function IdeIconLoadedCount(): Int32;
function GetIdeIcon(AResId: Int32): Pointer;
procedure DrawIdeIcon(ADC: Pointer; AResId, AX, AY, ASize: Int32; AEnabled: Boolean);
function BuildTreeImageList(AOwner: TComponent): TImageList;

implementation

function WinDestroyIcon(AHIcon: Pointer): Int32; cdecl;
external 'user32' name 'DestroyIcon';
function WinAlphaBlend(AHdcDest: Pointer; ADstX, ADstY, ADstW, ADstH: Int32;
  AHdcSrc: Pointer; ASrcX, ASrcY, ASrcW, ASrcH: Int32; ABlendFn: UInt32): Int32; cdecl;
external 'msimg32' name 'AlphaBlend';

type
  PU8Byte = ^UInt8;

const
  CACHE_SLOTS = 64;
  BANK_COUNT = 4;

type
  TIconBmpBank = record
    Size: Int32;
    EnabledBmp: array[0..CACHE_SLOTS - 1] of Pointer;
    DisabledBmp: array[0..CACHE_SLOTS - 1] of Pointer;
  end;

var
  GIconCache: array[0..CACHE_SLOTS - 1] of Pointer;
  GMaster48: array[0..CACHE_SLOTS - 1] of Pointer;
  GBanks: array[0..BANK_COUNT - 1] of TIconBmpBank;
  GBankNextEvict: Int32 = 0;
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
    146: Result := 'control_play_blue.ico';
    147: Result := 'page_white_find.ico';
    148: Result := 'wrench_orange.ico';
    149: Result := 'folder_explore.ico';
    150: Result := 'api_insert.ico';
    151: Result := 'api_uses.ico';
    152: Result := 'doc_home.ico';
    153: Result := 'doc_back.ico';
    154: Result := 'doc_external.ico';
  else
    Result := '';
  end;
end;

function LoadSingleIconSized(AResId, ASize: Int32): Pointer;
var
  HInst: Pointer;
  ExeDir, DiskPath, FName: string;
  WPath: TWideBuf;
  ReqSz: Int32;
begin
  Result := nil;
  ReqSz := ASize;
  if ReqSz < 16 then ReqSz := 16;
  HInst := GetModuleHandleW(nil);
  if HInst <> nil then
    Result := LoadImageW(HInst, Pointer(UInt64(AResId)), IMAGE_ICON, ReqSz, ReqSz, 0);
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
    Result := LoadImageW(nil, WidePtr(WPath), IMAGE_ICON, ReqSz, ReqSz, LR_LOADFROMFILE);
  end;
end;

procedure ClearBank(var ABank: TIconBmpBank);
var
  Slot: Int32;
begin
  ABank.Size := 0;
  for Slot := 0 to CACHE_SLOTS - 1 do
  begin
    if ABank.EnabledBmp[Slot] <> nil then
    begin
      DeleteObject(ABank.EnabledBmp[Slot]);
      ABank.EnabledBmp[Slot] := nil;
    end;
    if ABank.DisabledBmp[Slot] <> nil then
    begin
      DeleteObject(ABank.DisabledBmp[Slot]);
      ABank.DisabledBmp[Slot] := nil;
    end;
  end;
end;

procedure ClearAllBanks;
var
  B: Int32;
begin
  for B := 0 to BANK_COUNT - 1 do
    ClearBank(GBanks[B]);
  GBankNextEvict := 0;
end;

procedure InitIdeIcons;
var
  Id, Slot, B: Int32;
begin
  if GInitialized then Exit;
  for Slot := 0 to CACHE_SLOTS - 1 do
  begin
    GIconCache[Slot] := nil;
    GMaster48[Slot] := nil;
  end;
  for B := 0 to BANK_COUNT - 1 do
  begin
    GBanks[B].Size := 0;
    for Slot := 0 to CACHE_SLOTS - 1 do
    begin
      GBanks[B].EnabledBmp[Slot] := nil;
      GBanks[B].DisabledBmp[Slot] := nil;
    end;
  end;
  GBankNextEvict := 0;
  for Id := ICO_FIRST to ICO_LAST do
  begin
    Slot := Id - ICO_FIRST;
    if (Slot >= 0) and (Slot < CACHE_SLOTS) then
      GIconCache[Slot] := LoadSingleIconSized(Id, 16);
  end;
  GInitialized := True;
end;

procedure FreeIdeIcons;
var
  Slot: Int32;
begin
  ClearAllBanks();
  for Slot := 0 to CACHE_SLOTS - 1 do
  begin
    if GMaster48[Slot] <> nil then
    begin
      WinDestroyIcon(GMaster48[Slot]);
      GMaster48[Slot] := nil;
    end;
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

function GetMaster48Icon(AResId: Int32): Pointer;
var
  Slot: Int32;
begin
  if not GInitialized then InitIdeIcons();
  Slot := AResId - ICO_FIRST;
  if (Slot < 0) or (Slot >= CACHE_SLOTS) then Exit(nil);
  if GMaster48[Slot] = nil then
    GMaster48[Slot] := LoadSingleIconSized(AResId, 48);
  if GMaster48[Slot] <> nil then Exit(GMaster48[Slot]);
  Result := GIconCache[Slot];
end;

function CreateDib32(ADC: Pointer; AW, AH: Int32; out ABits: Pointer): Pointer;
var
  Bmi: TBitmapInfoHeaderDIB;
begin
  ABits := nil;
  FillByte(Bmi, SizeOf(TBitmapInfoHeaderDIB), 0);
  Bmi.BiSize := SizeOf(TBitmapInfoHeaderDIB);
  Bmi.BiWidth := AW;
  Bmi.BiHeight := -AH;
  Bmi.BiPlanes := 1;
  Bmi.BiBitCount := 32;
  Bmi.BiCompression := 0;
  Result := CreateDIBSection(ADC, @Bmi, 0, @ABits, nil, 0);
end;

function BuildSupersampledIconBmp(ADC, HIcon48: Pointer; ASize: Int32; AEnabled: Boolean): Pointer;
var
  SrcDC, SrcBmp, OldSrc, DstBmp, SrcBits, DstBits: Pointer;
  DX, DY, IX, IY, IX0, IX1, IY0, IY1, SX0, SX1, SY0, SY1: Int32;
  LoX, HiX, LoY, HiY, WX, WY: Int32;
  SumB, SumG, SumR, SumA, W, WSum, HalfW: Int64;
  OutB, OutG, OutR, OutA, Lum, Gray, OutC, K, TotalPx: Int32;
  PSrc, PDst: PU8Byte;
  SrcOff, DstOff: UInt64;
begin
  Result := nil;
  if (ADC = nil) or (HIcon48 = nil) or (ASize <= 0) then Exit;
  SrcDC := CreateCompatibleDC(ADC);
  if SrcDC = nil then Exit;
  SrcBmp := CreateDib32(SrcDC, 48, 48, SrcBits);
  if (SrcBmp = nil) or (SrcBits = nil) then
  begin
    if SrcBmp <> nil then DeleteObject(SrcBmp);
    DeleteDC(SrcDC);
    Exit;
  end;
  OldSrc := SelectObject(SrcDC, SrcBmp);
  DstBmp := nil;
  DstBits := nil;
  try
    FillByte(PU8Byte(SrcBits)^, 48 * 48 * 4, 0);
    DrawIconEx(SrcDC, 0, 0, HIcon48, 48, 48, 0, nil, DI_NORMAL);

    DstBmp := CreateDib32(ADC, ASize, ASize, DstBits);
    if (DstBmp = nil) or (DstBits = nil) then
    begin
      if DstBmp <> nil then DeleteObject(DstBmp);
      Exit(nil);
    end;

    if ASize = 48 then
    begin
      TotalPx := 48 * 48 * 4;
      for K := 0 to TotalPx - 1 do
        PU8Byte(UInt64(DstBits) + UInt64(K))^ := PU8Byte(UInt64(SrcBits) + UInt64(K))^;
    end
    else
    begin
      for DY := 0 to ASize - 1 do
      begin
        SY0 := DY * 48;
        SY1 := (DY + 1) * 48;
        IY0 := SY0 div ASize;
        IY1 := (SY1 - 1) div ASize;
        if IY1 > 47 then IY1 := 47;
        for DX := 0 to ASize - 1 do
        begin
          SX0 := DX * 48;
          SX1 := (DX + 1) * 48;
          IX0 := SX0 div ASize;
          IX1 := (SX1 - 1) div ASize;
          if IX1 > 47 then IX1 := 47;

          SumB := 0;
          SumG := 0;
          SumR := 0;
          SumA := 0;
          WSum := 0;
          for IY := IY0 to IY1 do
          begin
            LoY := IY * ASize;
            if LoY < SY0 then LoY := SY0;
            HiY := (IY + 1) * ASize;
            if HiY > SY1 then HiY := SY1;
            WY := HiY - LoY;
            if WY <= 0 then Continue;
            for IX := IX0 to IX1 do
            begin
              LoX := IX * ASize;
              if LoX < SX0 then LoX := SX0;
              HiX := (IX + 1) * ASize;
              if HiX > SX1 then HiX := SX1;
              WX := HiX - LoX;
              if WX <= 0 then Continue;
              W := Int64(WX) * Int64(WY);
              SrcOff := UInt64((IY * 48 + IX) * 4);
              PSrc := PU8Byte(UInt64(SrcBits) + SrcOff);
              SumB := SumB + Int64(PSrc^) * W;
              SumG := SumG + Int64(PU8Byte(UInt64(PSrc) + 1)^) * W;
              SumR := SumR + Int64(PU8Byte(UInt64(PSrc) + 2)^) * W;
              SumA := SumA + Int64(PU8Byte(UInt64(PSrc) + 3)^) * W;
              WSum := WSum + W;
            end;
          end;

          DstOff := UInt64((DY * ASize + DX) * 4);
          PDst := PU8Byte(UInt64(DstBits) + DstOff);
          if WSum > 0 then
          begin
            HalfW := WSum div 2;
            OutA := Int32((SumA + HalfW) div WSum);
            if OutA > 255 then OutA := 255;
            OutB := Int32((SumB + HalfW) div WSum);
            OutG := Int32((SumG + HalfW) div WSum);
            OutR := Int32((SumR + HalfW) div WSum);
            if OutB > OutA then OutB := OutA;
            if OutG > OutA then OutG := OutA;
            if OutR > OutA then OutR := OutA;
          end
          else
          begin
            OutB := 0; OutG := 0; OutR := 0; OutA := 0;
          end;
          PDst^ := UInt8(OutB);
          PU8Byte(UInt64(PDst) + 1)^ := UInt8(OutG);
          PU8Byte(UInt64(PDst) + 2)^ := UInt8(OutR);
          PU8Byte(UInt64(PDst) + 3)^ := UInt8(OutA);
        end;
      end;
    end;

    if not AEnabled then
    begin
      TotalPx := ASize * ASize;
      for K := 0 to TotalPx - 1 do
      begin
        PDst := PU8Byte(UInt64(DstBits) + UInt64(K * 4));
        OutB := Int32(PDst^);
        OutG := Int32(PU8Byte(UInt64(PDst) + 1)^);
        OutR := Int32(PU8Byte(UInt64(PDst) + 2)^);
        OutA := Int32(PU8Byte(UInt64(PDst) + 3)^);
        if OutA > 0 then
        begin
          Lum := (OutR * 77 + OutG * 150 + OutB * 29) shr 8;
          Gray := (Lum + OutA) div 2;
          OutA := (OutA * 98) shr 8;
          OutC := (Gray * 98) shr 8;
          if OutC > OutA then OutC := OutA;
          PDst^ := UInt8(OutC);
          PU8Byte(UInt64(PDst) + 1)^ := UInt8(OutC);
          PU8Byte(UInt64(PDst) + 2)^ := UInt8(OutC);
          PU8Byte(UInt64(PDst) + 3)^ := UInt8(OutA);
        end;
      end;
    end;
    Result := DstBmp;
  finally
    SelectObject(SrcDC, OldSrc);
    DeleteObject(SrcBmp);
    DeleteDC(SrcDC);
  end;
end;

function AcquireBankIndex(ASize: Int32): Int32;
var
  B: Int32;
begin
  for B := 0 to BANK_COUNT - 1 do
    if GBanks[B].Size = ASize then Exit(B);
  for B := 0 to BANK_COUNT - 1 do
    if GBanks[B].Size = 0 then
  begin
    GBanks[B].Size := ASize;
    Exit(B);
  end;
  B := GBankNextEvict;
  GBankNextEvict := (GBankNextEvict + 1) mod BANK_COUNT;
  ClearBank(GBanks[B]);
  GBanks[B].Size := ASize;
  Result := B;
end;

procedure DrawIdeIcon(ADC: Pointer; AResId, AX, AY, ASize: Int32; AEnabled: Boolean);
var
  Slot, BankIdx, DrawSz: Int32;
  HIcon48, HBmp, MemDC, OldBmp: Pointer;
begin
  if (ADC = nil) or (AResId <= 0) then Exit;
  DrawSz := ASize;
  if DrawSz < 12 then DrawSz := 12;
  if not GInitialized then InitIdeIcons();
  Slot := AResId - ICO_FIRST;
  if (Slot < 0) or (Slot >= CACHE_SLOTS) then Exit;

  BankIdx := AcquireBankIndex(DrawSz);
  if AEnabled then
    HBmp := GBanks[BankIdx].EnabledBmp[Slot]
  else
    HBmp := GBanks[BankIdx].DisabledBmp[Slot];

  if HBmp = nil then
  begin
    HIcon48 := GetMaster48Icon(AResId);
    if HIcon48 = nil then Exit;
    HBmp := BuildSupersampledIconBmp(ADC, HIcon48, DrawSz, AEnabled);
    if HBmp = nil then Exit;
    if AEnabled then
      GBanks[BankIdx].EnabledBmp[Slot] := HBmp
    else
      GBanks[BankIdx].DisabledBmp[Slot] := HBmp;
  end;

  MemDC := CreateCompatibleDC(ADC);
  if MemDC = nil then Exit;
  OldBmp := SelectObject(MemDC, HBmp);
  WinAlphaBlend(ADC, AX, AY, DrawSz, DrawSz, MemDC, 0, 0, DrawSz, DrawSz, $01FF0000);
  SelectObject(MemDC, OldBmp);
  DeleteDC(MemDC);
end;

procedure AddTreeIconSized(AList: TImageList; AResId, ASize: Int32);
var
  H: Pointer;
begin
  H := LoadSingleIconSized(AResId, ASize);
  if H <> nil then
  begin
    AList.AddIcon(H);
    WinDestroyIcon(H);
  end
  else
    AList.AddIcon(GetIdeIcon(AResId));
end;

function BuildTreeImageList(AOwner: TComponent): TImageList;
var
  SysDpi, ImgSz: Int32;
begin
  InitIdeIcons();
  SysDpi := Int32(GetDpiForSystem());
  if SysDpi < 96 then SysDpi := 96;
  ImgSz := MulDiv(16, SysDpi, 96);
  if ImgSz < 16 then ImgSz := 16;

  Result := TImageList.Create(AOwner);
  Result.Width := ImgSz;
  Result.Height := ImgSz;
  AddTreeIconSized(Result, ICO_TREE_FOLDER, ImgSz); { 0: IMG_FOLDER }
  AddTreeIconSized(Result, ICO_TREE_PACKAGE, ImgSz); { 1: IMG_PACKAGE }
  AddTreeIconSized(Result, ICO_TREE_EXE, ImgSz); { 2: IMG_EXE }
  AddTreeIconSized(Result, ICO_TREE_PAS, ImgSz); { 3: IMG_PAS }
  AddTreeIconSized(Result, ICO_TREE_FORM, ImgSz); { 4: IMG_FORM }
  AddTreeIconSized(Result, ICO_TREE_INI, ImgSz); { 5: IMG_INI }
  AddTreeIconSized(Result, ICO_HDR_STRUCT, ImgSz); { 6: IMG_CLASS }
  AddTreeIconSized(Result, ICO_TREE_METHOD, ImgSz); { 7: IMG_METHOD }
  AddTreeIconSized(Result, ICO_TREE_FIELD, ImgSz); { 8: IMG_FIELD }
  AddTreeIconSized(Result, ICO_TREE_COMP, ImgSz); { 9: IMG_CONTROL }
  AddTreeIconSized(Result, ICO_ERR_BP, ImgSz); { 10: IMG_ERR_BP }
end;

end.
