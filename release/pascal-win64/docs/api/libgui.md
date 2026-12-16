# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 21

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libgui.a` | [gui.win32](#unit-gui-win32) | 58 | 482 | 0 | 169 |
| `libgui.a` | [gui.classes](#unit-gui-classes) | 11 | 0 | 0 | 0 |
| `libgui.a` | [gui.graphics](#unit-gui-graphics) | 9 | 19 | 0 | 1 |
| `libgui.a` | [gui.controls](#unit-gui-controls) | 10 | 9 | 0 | 11 |
| `libgui.a` | [gui.menus](#unit-gui-menus) | 3 | 0 | 0 | 0 |
| `libgui.a` | [gui.stdctrls](#unit-gui-stdctrls) | 18 | 0 | 0 | 0 |
| `libgui.a` | [gui.buttons](#unit-gui-buttons) | 3 | 0 | 0 | 0 |
| `libgui.a` | [gui.extctrls](#unit-gui-extctrls) | 22 | 0 | 0 | 0 |
| `libgui.a` | [gui.actnlist](#unit-gui-actnlist) | 2 | 0 | 0 | 0 |
| `libgui.a` | [gui.grids](#unit-gui-grids) | 12 | 0 | 0 | 0 |
| `libgui.a` | [gui.comctrls](#unit-gui-comctrls) | 30 | 0 | 0 | 0 |
| `libgui.a` | [gui.forms](#unit-gui-forms) | 18 | 0 | 2 | 2 |
| `libgui.a` | [gui.dialogs](#unit-gui-dialogs) | 22 | 0 | 1 | 3 |
| `libgui.a` | [gui.printers](#unit-gui-printers) | 2 | 0 | 0 | 2 |
| `libgui.a` | [gui.inifiles](#unit-gui-inifiles) | 5 | 0 | 0 | 0 |
| `libgui.a` | [gui.registry](#unit-gui-registry) | 1 | 13 | 4 | 0 |
| `libgui.a` | [gui.shell](#unit-gui-shell) | 2 | 12 | 0 | 1 |
| `libgui.a` | [gui.mask](#unit-gui-mask) | 1 | 0 | 0 | 0 |
| `libgui.a` | [gui.validation](#unit-gui-validation) | 5 | 0 | 0 | 0 |
| `libgui.a` | [gui](#unit-gui) | 0 | 0 | 0 | 1 |
| `libgui.a` | [gui.d2d](#unit-gui-d2d) | 18 | 0 | 0 | 5 |

---

## Unit `gui.win32`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 58 | **Consts**: 482 | **Vars**: 0 | **Routines**: 169 | **Source**: `gui.win32.pas`
- **External Libs**: `kernel32,user32,gdi32,comctl32`

> GUI Win32 FFI - Pointer-Safe Win64 API Bindings, ComCtl6 Version Check & HiDPI Every C struct parameter is typed as Pointer and passed via @Rec.

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `CS_HREDRAW` | `2` |  |
| `CS_VREDRAW` | `1` |  |
| `CS_DBLCLKS` | `8` |  |
| `CW_USEDEFAULT` | `-2147483648` |  |
| `WS_OVERLAPPED` | `0` |  |
| `WS_POPUP` | `2147483648` |  |
| `WS_CHILD` | `1073741824` |  |
| `WS_VISIBLE` | `268435456` |  |
| `WS_DISABLED` | `134217728` |  |
| `WS_CLIPSIBLINGS` | `67108864` |  |
| `WS_CLIPCHILDREN` | `33554432` |  |
| `WS_MAXIMIZEBOX` | `65536` |  |
| `WS_MINIMIZEBOX` | `131072` |  |
| `WS_TABSTOP` | `65536` |  |
| `WS_GROUP` | `131072` |  |
| `WS_THICKFRAME` | `262144` |  |
| `WS_SYSMENU` | `524288` |  |
| `WS_BORDER` | `8388608` |  |
| `WS_DLGFRAME` | `4194304` |  |
| `WS_CAPTION` | `12582912` |  |
| `WS_VSCROLL` | `2097152` |  |
| `WS_HSCROLL` | `1048576` |  |
| `WS_OVERLAPPEDWINDOW` | `13565952` |  |
| `WS_DIALOGWINDOW` | `13107200` |  |
| `WS_EX_CLIENTEDGE` | `512` |  |
| `WS_EX_STATICEDGE` | `131072` |  |
| `WS_EX_CONTROLPARENT` | `65536` |  |
| `WS_EX_LAYERED` | `524288` |  |
| `LWA_ALPHA` | `2` |  |
| `GWL_EXSTYLE` | `-20` |  |
| `GWLP_WNDPROC` | `-4` |  |
| `SS_LEFT` | `0` |  |
| `SS_SUNKEN` | `4096` |  |
| `SS_ETCHEDHORZ` | `16` |  |
| `SS_ETCHEDVERT` | `17` |  |
| `SS_ETCHEDFRAME` | `18` |  |
| `SS_NOPREFIX` | `128` |  |
| `SBS_HORZ` | `0` |  |
| `SBS_VERT` | `1` |  |
| `SIF_RANGE` | `1` |  |
| `SIF_PAGE` | `2` |  |
| `SIF_POS` | `4` |  |
| `SIF_TRACKPOS` | `16` |  |
| `SIF_ALL` | `23` |  |
| `SB_HORZ` | `0` |  |
| `SB_VERT` | `1` |  |
| `SB_CTL` | `2` |  |
| `SB_LINEUP` | `0` |  |
| `SB_LINEDOWN` | `1` |  |
| `SB_PAGEUP` | `2` |  |
| `SB_PAGEDOWN` | `3` |  |
| `SB_THUMBPOSITION` | `4` |  |
| `SB_THUMBTRACK` | `5` |  |
| `LBS_MULTIPLESEL` | `8` |  |
| `LBS_EXTENDEDSEL` | `2048` |  |
| `LB_SETSEL` | `389` |  |
| `LB_GETSEL` | `391` |  |
| `CBS_DROPDOWN` | `2` |  |
| `CBS_DROPDOWNLIST` | `3` |  |
| `CBS_OWNERDRAWFIXED` | `16` |  |
| `CBS_HASSTRINGS` | `512` |  |
| `ODS_SELECTED` | `1` |  |
| `ODS_FOCUS` | `16` |  |
| `SIZE_RESTORED` | `0` |  |
| `SIZE_MINIMIZED` | `1` |  |
| `SIZE_MAXIMIZED` | `2` |  |
| `SW_HIDE` | `0` |  |
| `SW_SHOWNORMAL` | `1` |  |
| `SW_MAXIMIZE` | `3` |  |
| `SW_SHOW` | `5` |  |
| `SW_MINIMIZE` | `6` |  |
| `SW_RESTORE` | `9` |  |
| `HWND_TOP` | `0` |  |
| `HWND_BOTTOM` | `1` |  |
| `WM_DESTROY` | `2` |  |
| `WM_SIZE` | `5` |  |
| `WM_SETFOCUS` | `7` |  |
| `WM_KILLFOCUS` | `8` |  |
| `WM_SETREDRAW` | `11` |  |
| `WM_PAINT` | `15` |  |
| `WM_CLOSE` | `16` |  |
| `WM_QUIT` | `18` |  |
| `WM_ERASEBKGND` | `20` |  |
| `WM_ACTIVATEAPP` | `28` |  |
| `WM_GETMINMAXINFO` | `36` |  |
| `WM_DRAWITEM` | `43` |  |
| `WM_MEASUREITEM` | `44` |  |
| `WM_SETFONT` | `48` |  |
| `WM_NOTIFY` | `78` |  |
| `WM_CONTEXTMENU` | `123` |  |
| `WM_SETICON` | `128` |  |
| `WM_KEYDOWN` | `256` |  |
| `WM_CHAR` | `258` |  |
| `WM_COMMAND` | `273` |  |
| `WM_TIMER` | `275` |  |
| `WM_HSCROLL` | `276` |  |
| `WM_VSCROLL` | `277` |  |
| `WM_SETCURSOR` | `32` |  |
| `WM_MOUSEMOVE` | `512` |  |
| `WM_LBUTTONDOWN` | `513` |  |
| `WM_LBUTTONUP` | `514` |  |
| `WM_LBUTTONDBLCLK` | `515` |  |
| `WM_RBUTTONDOWN` | `516` |  |
| `WM_RBUTTONUP` | `517` |  |
| `WM_MBUTTONDOWN` | `519` |  |
| `WM_MBUTTONUP` | `520` |  |
| `WM_MOUSELEAVE` | `675` |  |
| `WM_DROPFILES` | `563` |  |
| `WM_DPICHANGED` | `736` |  |
| `TME_LEAVE` | `2` |  |
| `TTS_ALWAYSTIP` | `1` | Tooltips *(L693)* |
| `TTS_NOPREFIX` | `2` |  |
| `TTF_IDISHWND` | `1` |  |
| `TTF_SUBCLASS` | `16` |  |
| `TTM_ACTIVATE` | `1025` |  |
| `TTM_ADDTOOLW` | `1074` |  |
| `TTM_UPDATETIPTEXTW` | `1081` |  |
| `UDS_SETBUDDYINT` | `2` | UpDown *(L702)* |
| `UDS_ALIGNRIGHT` | `4` |  |
| `UDS_ARROWKEYS` | `32` |  |
| `UDS_NOTHOUSANDS` | `128` |  |
| `UDM_SETRANGE32` | `1135` |  |
| `UDM_GETPOS32` | `1138` |  |
| `UDM_SETPOS32` | `1137` |  |
| `UDM_SETBUDDY` | `1129` |  |
| `DTS_SHORTDATEFORMAT` | `0` | DateTimePicker & MonthCal *(L712)* |
| `DTS_TIMEFORMAT` | `9` |  |
| `DTM_GETSYSTEMTIME` | `4097` |  |
| `DTM_SETSYSTEMTIME` | `4098` |  |
| `GDT_VALID` | `0` |  |
| `DTN_DATETIMECHANGE` | `4294966537` |  |
| `MCM_GETCURSEL` | `4097` |  |
| `MCM_SETCURSEL` | `4098` |  |
| `MCN_SELCHANGE` | `4294966542` |  |
| `HKM_SETHOTKEY` | `1025` | HotKey *(L723)* |
| `HKM_GETHOTKEY` | `1026` |  |
| `EM_SETCHARFORMAT` | `1092` | RichEdit & CharFormat *(L727)* |
| `SCF_SELECTION` | `1` |  |
| `CFM_BOLD` | `1` |  |
| `CFM_ITALIC` | `2` |  |
| `CFM_COLOR` | `1073741824` |  |
| `CFM_SIZE` | `2147483648` |  |
| `CFM_FACE` | `536870912` |  |
| `CFE_BOLD` | `1` |  |
| `CFE_ITALIC` | `2` |  |
| `LVS_LIST` | `3` | ListView Checkboxes *(L738)* |
| `LVS_EX_CHECKBOXES` | `4` |  |
| `LVM_GETITEMSTATE` | `4140` |  |
| `LVIS_STATEIMAGEMASK` | `61440` |  |
| `CF_SCREENFONTS` | `1` | ChooseFont & SHBrowseForFolder *(L744)* |
| `CF_INITTOLOGFONTSTRUCT` | `64` |  |
| `CF_EFFECTS` | `256` |  |
| `BIF_RETURNONLYFSDIRS` | `1` |  |
| `BIF_NEWDIALOGSTYLE` | `64` |  |
| `IMAGE_BITMAP` | `0` | LoadImage / StretchBlt / DIB / Cursor / Controls *(L751)* |
| `LR_LOADFROMFILE` | `16` |  |
| `HALFTONE` | `4` |  |
| `BI_RGB` | `0` |  |
| `DIB_RGB_COLORS` | `0` |  |
| `HTCLIENT` | `1` |  |
| `GWL_STYLE` | `-16` |  |
| `CBS_SIMPLE` | `1` |  |
| `PBS_MARQUEE` | `8` |  |
| `LVSIL_SMALL` | `1` |  |
| `TVSIL_NORMAL` | `0` |  |
| `SWP_NOSIZE` | `1` |  |
| `SWP_NOMOVE` | `2` |  |
| `SWP_NOZORDER` | `4` |  |
| `SWP_NOACTIVATE` | `16` |  |
| `SM_CXSCREEN` | `0` |  |
| `SM_CYSCREEN` | `1` |  |
| `BS_PUSHBUTTON` | `0` |  |
| `BS_DEFPUSHBUTTON` | `1` |  |
| `BS_NOTIFY` | `16384` |  |
| `BS_AUTOCHECKBOX` | `3` |  |
| `BS_AUTORADIOBUTTON` | `9` |  |
| `BS_GROUPBOX` | `7` |  |
| `ES_LEFT` | `0` |  |
| `ES_MULTILINE` | `4` |  |
| `ES_PASSWORD` | `32` |  |
| `ES_AUTOHSCROLL` | `128` |  |
| `ES_AUTOVSCROLL` | `64` |  |
| `ES_READONLY` | `2048` |  |
| `ES_WANTRETURN` | `4096` |  |
| `LBS_NOTIFY` | `1` |  |
| `LBS_NOINTEGRALHEIGHT` | `256` |  |
| `TBS_AUTOTICKS` | `1` |  |
| `TBS_HORZ` | `0` |  |
| `SBARS_SIZEGRIP` | `256` |  |
| `BN_CLICKED` | `0` |  |
| `BN_SETFOCUS` | `6` |  |
| `BN_KILLFOCUS` | `7` |  |
| `EN_SETFOCUS` | `256` |  |
| `EN_KILLFOCUS` | `512` |  |
| `EN_CHANGE` | `768` |  |
| `LBN_SELCHANGE` | `1` |  |
| `LBN_SETFOCUS` | `4` |  |
| `LBN_KILLFOCUS` | `5` |  |
| `CBN_SELCHANGE` | `1` |  |
| `CBN_SETFOCUS` | `3` |  |
| `CBN_KILLFOCUS` | `4` |  |
| `GW_HWNDNEXT` | `2` |  |
| `OBJID_CLIENT` | `4294967292` |  |
| `CHILDID_SELF` | `0` |  |
| `BM_GETCHECK` | `240` |  |
| `BM_SETCHECK` | `241` |  |
| `BM_CLICK` | `245` |  |
| `BST_UNCHECKED` | `0` |  |
| `BST_CHECKED` | `1` |  |
| `EM_SETSEL` | `177` |  |
| `EM_REPLACESEL` | `194` |  |
| `EM_SETLIMITTEXT` | `197` |  |
| `EM_SETREADONLY` | `207` |  |
| `LB_ADDSTRING` | `384` |  |
| `LB_RESETCONTENT` | `388` |  |
| `LB_SETCURSEL` | `390` |  |
| `LB_GETCURSEL` | `392` |  |
| `LB_GETTEXT` | `393` |  |
| `LB_GETTEXTLEN` | `394` |  |
| `LB_GETCOUNT` | `395` |  |
| `CB_ADDSTRING` | `323` |  |
| `CB_RESETCONTENT` | `331` |  |
| `CB_GETCOUNT` | `326` |  |
| `CB_GETCURSEL` | `327` |  |
| `CB_GETLBTEXT` | `328` |  |
| `CB_GETLBTEXTLEN` | `329` |  |
| `CB_SETCURSEL` | `334` |  |
| `WM_USER` | `1024` |  |
| `PBM_SETRANGE32` | `1030` |  |
| `PBM_SETPOS` | `1026` |  |
| `PBM_SETMARQUEE` | `1034` |  |
| `TBM_GETPOS` | `1024` |  |
| `TBM_SETPOS` | `1029` |  |
| `TBM_SETRANGEMIN` | `1031` |  |
| `TBM_SETRANGEMAX` | `1032` |  |
| `SB_SETPARTS` | `1028` |  |
| `SB_SETTEXTW` | `1035` |  |
| `TCS_TABS` | `0` |  |
| `TCIF_TEXT` | `1` |  |
| `TCM_GETITEMCOUNT` | `4868` |  |
| `TCM_DELETEITEM` | `4872` |  |
| `TCM_GETCURSEL` | `4875` |  |
| `TCM_SETCURSEL` | `4876` |  |
| `TCM_ADJUSTRECT` | `4904` |  |
| `TCM_SETITEMW` | `4925` |  |
| `TCM_INSERTITEMW` | `4926` |  |
| `TCN_SELCHANGE` | `4294966745` |  |
| `NM_DBLCLK` | `4294967293` |  |
| `LVS_REPORT` | `1` |  |
| `LVS_SINGLESEL` | `4` |  |
| `LVS_SHOWSELALWAYS` | `8` |  |
| `LVS_OWNERDATA` | `4096` |  |
| `LVS_EX_GRIDLINES` | `1` |  |
| `LVS_EX_FULLROWSELECT` | `32` |  |
| `LVS_EX_DOUBLEBUFFER` | `65536` |  |
| `LVSICF_NOINVALIDATEALL` | `1` |  |
| `LVSICF_NOSCROLL` | `2` |  |
| `LVCF_FMT` | `1` |  |
| `LVCF_WIDTH` | `2` |  |
| `LVCF_TEXT` | `4` |  |
| `LVCF_SUBITEM` | `8` |  |
| `LVCFMT_LEFT` | `0` |  |
| `LVIF_TEXT` | `1` |  |
| `LVIF_IMAGE` | `2` |  |
| `LVIF_STATE` | `8` |  |
| `LVIS_SELECTED` | `2` |  |
| `LVIS_FOCUSED` | `1` |  |
| `LVNI_SELECTED` | `2` |  |
| `LVM_FIRST` | `4096` |  |
| `LVM_SETIMAGELIST` | `4099` |  |
| `LVM_GETITEMCOUNT` | `4100` |  |
| `LVM_DELETEITEM` | `4104` |  |
| `LVM_DELETEALLITEMS` | `4105` |  |
| `LVM_GETNEXTITEM` | `4108` |  |
| `LVM_ENSUREVISIBLE` | `4115` |  |
| `LVM_GETHEADER` | `4127` |  |
| `LVM_GETTOPINDEX` | `4135` |  |
| `LVM_SETITEMSTATE` | `4139` |  |
| `LVM_SETITEMCOUNT` | `4143` |  |
| `LVM_SORTITEMS` | `4144` |  |
| `LVM_SETEXTENDEDLISTVIEWSTYLE` | `4150` |  |
| `LVM_INSERTITEMW` | `4173` |  |
| `LVM_SETCOLUMNW` | `4192` |  |
| `LVM_INSERTCOLUMNW` | `4193` |  |
| `LVM_GETITEMTEXTW` | `4211` |  |
| `LVM_SETITEMTEXTW` | `4212` |  |
| `LVN_ITEMCHANGED` | `4294967195` |  |
| `LVN_COLUMNCLICK` | `4294967188` |  |
| `LVN_GETDISPINFOW` | `4294967119` |  |
| `NM_CUSTOMDRAW` | `4294967284` |  |
| `CDDS_PREPAINT` | `1` |  |
| `CDDS_ITEM` | `65536` |  |
| `CDDS_ITEMPREPAINT` | `65537` |  |
| `CDDS_SUBITEM` | `131072` |  |
| `CDRF_DODEFAULT` | `0` |  |
| `CDRF_NEWFONT` | `2` |  |
| `CDRF_NOTIFYITEMDRAW` | `32` |  |
| `CDRF_NOTIFYSUBITEMDRAW` | `32` |  |
| `TVS_HASBUTTONS` | `1` |  |
| `TVS_HASLINES` | `2` |  |
| `TVS_LINESATROOT` | `4` |  |
| `TVS_SHOWSELALWAYS` | `32` |  |
| `TVIF_TEXT` | `1` |  |
| `TVIF_IMAGE` | `2` |  |
| `TVIF_HANDLE` | `16` |  |
| `TVIF_SELECTEDIMAGE` | `32` |  |
| `TVE_EXPAND` | `2` |  |
| `TVGN_CARET` | `9` |  |
| `TVI_ROOT_VAL` | `-65536` |  |
| `TVI_LAST_VAL` | `-65534` |  |
| `TV_FIRST` | `4352` |  |
| `TVM_DELETEITEM` | `4353` |  |
| `TVM_EXPAND` | `4354` |  |
| `TVM_SETIMAGELIST` | `4361` |  |
| `TVM_GETNEXTITEM` | `4362` |  |
| `TVM_SELECTITEM` | `4363` |  |
| `TVM_INSERTITEMW` | `4402` |  |
| `TVM_GETITEMW` | `4414` |  |
| `TVN_SELCHANGEDW` | `4294966845` |  |
| `MF_STRING` | `0` |  |
| `MF_GRAYED` | `1` |  |
| `MF_DISABLED` | `2` |  |
| `MF_CHECKED` | `8` |  |
| `MF_POPUP` | `16` |  |
| `MF_SEPARATOR` | `2048` |  |
| `MF_BYCOMMAND` | `0` |  |
| `TPM_LEFTALIGN` | `0` |  |
| `TPM_RIGHTBUTTON` | `2` |  |
| `CF_DIB` | `8` |  |
| `CF_UNICODETEXT` | `13` |  |
| `CF_HDROP` | `15` |  |
| `GMEM_MOVEABLE` | `2` |  |
| `GMEM_ZEROINIT` | `64` |  |
| `GHND` | `66` |  |
| `TDCBF_OK_BUTTON` | `1` |  |
| `TDCBF_YES_BUTTON` | `2` |  |
| `TDCBF_NO_BUTTON` | `4` |  |
| `TDCBF_CANCEL_BUTTON` | `8` |  |
| `TDCBF_RETRY_BUTTON` | `16` |  |
| `TDCBF_CLOSE_BUTTON` | `32` |  |
| `TD_WARNING_ICON` | `65535` |  |
| `TD_ERROR_ICON` | `65534` |  |
| `TD_INFORMATION_ICON` | `65533` |  |
| `TD_SHIELD_ICON` | `65532` |  |
| `OFN_OVERWRITEPROMPT` | `2` |  |
| `OFN_PATHMUSTEXIST` | `2048` |  |
| `OFN_FILEMUSTEXIST` | `4096` |  |
| `OFN_NOCHANGEDIR` | `8` |  |
| `CC_RGBINIT` | `1` |  |
| `CC_FULLOPEN` | `2` |  |
| `COLOR_BTNFACE` | `15` |  |
| `COLOR_WINDOW` | `5` |  |
| `IDC_ARROW` | `32512` |  |
| `IDC_IBEAM` | `32513` |  |
| `IDC_WAIT` | `32514` |  |
| `IDC_CROSS` | `32515` |  |
| `IDC_SIZEWE` | `32644` |  |
| `IDC_SIZENS` | `32645` |  |
| `IDC_SIZEALL` | `32646` |  |
| `IDC_NO` | `32648` |  |
| `IDC_HAND` | `32649` |  |
| `IDI_APPLICATION` | `32512` |  |
| `ICON_SMALL` | `0` |  |
| `ICON_BIG` | `1` |  |
| `IMAGE_ICON` | `1` |  |
| `LR_DEFAULTSIZE` | `64` |  |
| `LR_SHARED` | `32768` |  |
| `DI_NORMAL` | `3` |  |
| `SM_CXICON` | `11` |  |
| `SM_CYICON` | `12` |  |
| `SM_CXSMICON` | `49` |  |
| `SM_CYSMICON` | `50` |  |
| `DEFAULT_GUI_FONT` | `17` |  |
| `TRANSPARENT` | `1` |  |
| `PS_SOLID` | `0` |  |
| `PS_DASH` | `1` |  |
| `PS_DOT` | `2` |  |
| `SRCCOPY` | `13369376` |  |
| `DT_LEFT` | `0` |  |
| `DT_CENTER` | `1` |  |
| `DT_VCENTER` | `4` |  |
| `DT_SINGLELINE` | `32` |  |
| `DT_NOPREFIX` | `2048` |  |
| `MB_OK` | `0` |  |
| `MB_OKCANCEL` | `1` |  |
| `MB_YESNO` | `4` |  |
| `MB_YESNOCANCEL` | `3` |  |
| `MB_ICONERROR` | `16` |  |
| `MB_ICONQUESTION` | `32` |  |
| `MB_ICONWARNING` | `48` |  |
| `MB_ICONINFORMATION` | `64` |  |
| `IDOK` | `1` |  |
| `IDCANCEL` | `2` |  |
| `IDYES` | `6` |  |
| `IDNO` | `7` |  |
| `ICC_WIN95_CLASSES` | `255` |  |
| `ICC_ANIMATE_CLASS` | `128` |  |
| `ICC_DATE_CLASSES` | `256` |  |
| `ICC_USEREX_CLASSES` | `512` |  |
| `ICC_COOL_CLASSES` | `1024` |  |
| `ICC_INTERNET_CLASSES` | `2048` |  |
| `ICC_PAGESCROLLER_CLASS` | `4096` |  |
| `ICC_STANDARD_CLASSES` | `16384` |  |
| `ICC_LINK_CLASS` | `32768` |  |
| `WM_CAPTURECHANGED` | `533` |  |
| `SPI_GETWORKAREA` | `48` |  |
| `GA_ROOT` | `2` |  |
| `WM_MOUSEWHEEL` | `522` |  |
| `EM_SETCUEBANNER` | `5377` |  |
| `BS_SPLITBUTTON` | `12` |  |
| `BS_COMMANDLINK` | `14` |  |
| `BCM_SETNOTE` | `5641` |  |
| `BCM_SETSHIELD` | `5644` |  |
| `BCN_DROPDOWN` | `4294966048` |  |
| `IPM_CLEARADDRESS` | `1124` |  |
| `IPM_SETADDRESS` | `1125` |  |
| `IPM_GETADDRESS` | `1126` |  |
| `IPM_ISBLANK` | `1129` |  |
| `IPN_FIELDCHANGED` | `4294966436` |  |
| `CBEM_SETIMAGELIST` | `1026` |  |
| `CBEM_INSERTITEMW` | `1035` |  |
| `CBEIF_TEXT` | `1` |  |
| `CBEIF_IMAGE` | `2` |  |
| `CBEIF_SELECTEDIMAGE` | `4` |  |
| `CBEIF_INDENT` | `16` |  |
| `RBS_VARHEIGHT` | `512` |  |
| `RBS_BANDBORDERS` | `1024` |  |
| `RB_INSERTBANDW` | `1034` |  |
| `RBBIM_STYLE` | `1` |  |
| `RBBIM_TEXT` | `4` |  |
| `RBBIM_CHILD` | `16` |  |
| `RBBIM_CHILDSIZE` | `32` |  |
| `RBBIM_SIZE` | `64` |  |
| `RBBS_GRIPPERALWAYS` | `128` |  |
| `PGS_VERT` | `0` |  |
| `PGS_HORZ` | `1` |  |
| `PGM_SETCHILD` | `5121` |  |
| `PGM_RECALCSIZE` | `5122` |  |
| `PD_RETURNDC` | `256` |  |
| `PD_NOSELECTION` | `4` |  |
| `PD_NOPAGENUMS` | `8` |  |
| `PD_PRINTSETUP` | `64` |  |
| `PD_RETURNDEFAULT` | `1024` |  |
| `HORZRES` | `8` |  |
| `VERTRES` | `10` |  |
| `LOGPIXELSX` | `88` |  |
| `LOGPIXELSY` | `90` |  |
| `PHYSICALWIDTH` | `110` |  |
| `PHYSICALHEIGHT` | `111` |  |
| `PHYSICALOFFSETX` | `112` |  |
| `PHYSICALOFFSETY` | `113` |  |
| `PRINTER_ENUM_LOCAL` | `2` |  |
| `PRINTER_ENUM_CONNECTIONS` | `4` |  |
| `PSD_RETURNDEFAULT` | `1024` |  |
| `PSD_INTHOUSANDTHSOFINCHES` | `4` |  |
| `PSD_INHUNDREDTHSOFMILLIMETERS` | `8` |  |
| `NM_CLICK` | `4294967294` |  |
| `DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2` | `-4` |  |
| `HDI_WIDTH` | `1` |  |
| `HDI_TEXT` | `2` |  |
| `HDI_FORMAT` | `4` |  |
| `HDF_LEFT` | `0` |  |
| `HDF_SORTDOWN` | `512` |  |
| `HDF_SORTUP` | `1024` |  |
| `HDS_BUTTONS` | `2` |  |
| `HDM_FIRST` | `4608` |  |
| `HDM_GETITEMCOUNT` | `4608` |  |
| `HDM_INSERTITEMW` | `4618` |  |
| `HDM_GETITEMW` | `4619` |  |
| `HDM_SETITEMW` | `4620` |  |
| `HDN_ITEMCLICKW` | `4294966976` |  |
| `ILC_MASK` | `1` |  |
| `ILC_COLOR32` | `32` |  |
| `ILD_NORMAL` | `0` |  |
| `GENERIC_READ` | `2147483648` |  |
| `GENERIC_WRITE` | `1073741824` |  |
| `FILE_SHARE_READ` | `1` |  |
| `CREATE_ALWAYS` | `2` |  |
| `OPEN_EXISTING` | `3` |  |
| `FILE_ATTRIBUTE_NORMAL` | `128` |  |
| `HWND_TOPMOST_VAL` | `-1` |  |
| `HWND_NOTOPMOST_VAL` | `-2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TWideBuf = array of UInt16;
  PUInt8 = ^UInt8;
  PUInt16 = ^UInt16;
  PInt32 = ^Int32;
  PUInt32 = ^UInt32;
  PRect = ^TRect;
  PMinMaxInfo = ^TMinMaxInfo;
  PNMHdr = ^TNMHdr;
  PNMListView = ^TNMListView;
  PLVItemW = ^TLVItemW;
  PNMLVDispInfoW = ^TNMLVDispInfoW;
  PDrawItemStruct = ^TDrawItemStruct;
  PMeasureItemStruct = ^TMeasureItemStruct;
  PPrinterInfo4W = ^TPrinterInfo4W;
  PNMLVCustomDraw = ^TNMLVCustomDraw;
  PDropFilesHeader = ^TDropFilesHeader;
  PBitmapInfoHeaderDIB = ^TBitmapInfoHeaderDIB;
```

#### record `TWndClassExW` *(line 16)*

```pascal
  TWndClassExW = record
    public Size: UInt32;
    public Style: UInt32;
    public WndProc: Pointer;
    public ClsExtra: Int32;
    public WndExtra: Int32;
    public Instance: Pointer;
    public Icon: Pointer;
    public Cursor: Pointer;
    public Background: Pointer;
    public MenuName: Pointer;
    public ClassName: Pointer;
    public IconSm: Pointer;
  end;
```

#### record `TMsg` *(line 31)*

```pascal
  TMsg = record
    public Hwnd: Pointer;
    public Message: UInt32;
    public Pad: UInt32;
    public WParam: UInt64;
    public LParam: Int64;
    public Time: UInt32;
    public PtX: Int32;
    public PtY: Int32;
    public LPrivate: UInt32;
  end;
```

#### record `TRect` *(line 42)*

```pascal
  TRect = record
    public Left: Int32;
    public Top: Int32;
    public Right: Int32;
    public Bottom: Int32;
  end;
```

#### record `TPoint` *(line 47)*

```pascal
  TPoint = record
    public X: Int32;
    public Y: Int32;
  end;
```

#### record `TMinMaxInfo` *(line 51)*

```pascal
  TMinMaxInfo = record
    public Reserved: TPoint;
    public MaxSize: TPoint;
    public MaxPosition: TPoint;
    public MinTrackSize: TPoint;
    public MaxTrackSize: TPoint;
  end;
```

#### record `TPaintStruct` *(line 60)*

```pascal
  TPaintStruct = record
    public Hdc: Pointer;
    public Rest: array[0..63] of Byte;
  end;
```

#### record `TInitCommonControlsEx` *(line 65)*

```pascal
  TInitCommonControlsEx = record
    public Size: UInt32;
    public ICC: UInt32;
  end;
```

#### record `TDllVersionInfo` *(line 70)*

```pascal
  TDllVersionInfo = record
    public CbSize: UInt32;
    public DwMajorVersion: UInt32;
    public DwMinorVersion: UInt32;
    public DwBuildNumber: UInt32;
    public DwPlatformID: UInt32;
  end;
```

#### record `TNMHdr` *(line 78)*

```pascal
  TNMHdr = record
    public HwndFrom: Pointer;
    public IdFrom: UInt64;
    public Code: UInt32;
    public Pad: UInt32;
  end;
```

#### record `TNMListView` *(line 86)*

```pascal
  TNMListView = record
    public Hdr: TNMHdr;
    public IItem: Int32;
    public ISubItem: Int32;
    public UNewState: UInt32;
    public UOldState: UInt32;
    public UChanged: UInt32;
    public PtAction: TPoint;
    public Pad0: UInt32;
    public LParam: Int64;
  end;
```

#### record `TTCItemW` *(line 99)*

```pascal
  TTCItemW = record
    public Mask: UInt32;
    public DwState: UInt32;
    public DwStateMask: UInt32;
    public Pad0: UInt32;
    public PszText: Pointer;
    public CchTextMax: Int32;
    public IImage: Int32;
    public LParam: Int64;
  end;
```

#### record `TLVColumnW` *(line 110)*

```pascal
  TLVColumnW = record
    public Mask: UInt32;
    public Fmt: Int32;
    public Cx: Int32;
    public Pad0: UInt32;
    public PszText: Pointer;
    public CchTextMax: Int32;
    public ISubItem: Int32;
    public IImage: Int32;
    public IOrder: Int32;
    public CxMin: Int32;
    public CxDefault: Int32;
    public CxIdeal: Int32;
    public Pad1: UInt32;
  end;
```

#### record `TLVItemW` *(line 126)*

```pascal
  TLVItemW = record
    public Mask: UInt32;
    public IItem: Int32;
    public ISubItem: Int32;
    public State: UInt32;
    public StateMask: UInt32;
    public Pad0: UInt32;
    public PszText: Pointer;
    public CchTextMax: Int32;
    public IImage: Int32;
    public LParam: Int64;
    public IIndent: Int32;
    public IGroupId: Int32;
    public CColumns: UInt32;
    public Pad1: UInt32;
    public PuColumns: Pointer;
    public PiColFmt: Pointer;
    public IGroup: Int32;
    public Pad2: UInt32;
  end;
```

#### record `TNMLVDispInfoW` *(line 148)*

```pascal
  TNMLVDispInfoW = record
    public Hdr: TNMHdr;
    public Item: TLVItemW;
  end;
```

#### record `TTVItemW` *(line 154)*

```pascal
  TTVItemW = record
    public Mask: UInt32;
    public Pad0: UInt32;
    public HItem: Pointer;
    public State: UInt32;
    public StateMask: UInt32;
    public PszText: Pointer;
    public CchTextMax: Int32;
    public IImage: Int32;
    public ISelectedImage: Int32;
    public CChildren: Int32;
    public LParam: Int64;
  end;
```

#### record `TTVInsertStructW` *(line 168)*

```pascal
  TTVInsertStructW = record
    public HParent: Pointer;
    public HInsertAfter: Pointer;
    public Item: TTVItemW;
  end;
```

#### record `THdItemW` *(line 174)*

```pascal
  THdItemW = record
    public Mask: UInt32;
    public Cxy: Int32;
    public PszText: Pointer;
    public Hbm: Pointer;
    public CchTextMax: Int32;
    public Fmt: Int32;
    public LParam: Int64;
    public IImage: Int32;
    public IOrder: Int32;
    public Typ: UInt32;
    public Pad0: UInt32;
    public PvFilter: Pointer;
    public State: UInt32;
    public Pad1: UInt32;
  end;
```

#### record `TDrawItemStruct` *(line 192)*

```pascal
  TDrawItemStruct = record
    public CtlType: UInt32;
    public CtlID: UInt32;
    public ItemID: UInt32;
    public ItemAction: UInt32;
    public ItemState: UInt32;
    public Pad0: UInt32;
    public HwndItem: Pointer;
    public HDC: Pointer;
    public RcItem: TRect;
    public ItemData: UInt64;
  end;
```

#### record `TMeasureItemStruct` *(line 206)*

```pascal
  TMeasureItemStruct = record
    public CtlType: UInt32;
    public CtlID: UInt32;
    public ItemID: UInt32;
    public ItemWidth: UInt32;
    public ItemHeight: UInt32;
    public Pad0: UInt32;
    public ItemData: UInt64;
  end;
```

#### record `TDocInfoW` *(line 216)*

```pascal
  TDocInfoW = record
    public CbSize: Int32;
    public Pad0: Int32;
    public LpszDocName: Pointer;
    public LpszOutput: Pointer;
    public LpszDatatype: Pointer;
    public FwType: UInt32;
    public Pad1: UInt32;
  end;
```

#### record `TPrinterInfo4W` *(line 227)*

```pascal
  TPrinterInfo4W = record
    public PPrinterName: Pointer;
    public PServerName: Pointer;
    public Attributes: UInt32;
    public Pad0: UInt32;
  end;
```

#### record `TOpenFileNameW` *(line 234)*

```pascal
  TOpenFileNameW = record
    public LStructSize: UInt32;
    public Pad0: UInt32;
    public HwndOwner: Pointer;
    public HInstance: Pointer;
    public LpstrFilter: Pointer;
    public LpstrCustomFilter: Pointer;
    public NMaxCustFilter: UInt32;
    public NFilterIndex: UInt32;
    public LpstrFile: Pointer;
    public NMaxFile: UInt32;
    public Pad1: UInt32;
    public LpstrFileTitle: Pointer;
    public NMaxFileTitle: UInt32;
    public Pad2: UInt32;
    public LpstrInitialDir: Pointer;
    public LpstrTitle: Pointer;
    public Flags: UInt32;
    public NFileOffset: UInt16;
    public NFileExtension: UInt16;
    public LpstrDefExt: Pointer;
    public LCustData: Int64;
    public LpfnHook: Pointer;
    public LpTemplateName: Pointer;
    public PvReserved: Pointer;
    public DwReserved: UInt32;
    public FlagsEx: UInt32;
  end;
```

#### record `TChooseColorW` *(line 263)*

```pascal
  TChooseColorW = record
    public LStructSize: UInt32;
    public Pad0: UInt32;
    public HwndOwner: Pointer;
    public HInstance: Pointer;
    public RgbResult: UInt32;
    public Pad1: UInt32;
    public LpCustColors: Pointer;
    public Flags: UInt32;
    public Pad2: UInt32;
    public LCustData: Int64;
    public LpfnHook: Pointer;
    public LpTemplateName: Pointer;
  end;
```

#### record `TToolInfoW` *(line 278)*

```pascal
  TToolInfoW = record
    public CbSize: UInt32;
    public UFlags: UInt32;
    public Hwnd: Pointer;
    public UId: UInt64;
    public Rect: TRect;
    public HInst: Pointer;
    public LpszText: Pointer;
    public LParam: Int64;
    public LpReserved: Pointer;
  end;
```

#### record `TComboBoxExItemW` *(line 290)*

```pascal
  TComboBoxExItemW = record
    public Mask: UInt32;
    public Pad0: UInt32;
    public IItem: Int64;
    public PszText: Pointer;
    public CchTextMax: Int32;
    public IImage: Int32;
    public ISelectedImage: Int32;
    public IOverlay: Int32;
    public IIndent: Int32;
    public Pad1: UInt32;
    public LParam: Int64;
  end;
```

#### record `TReBarBandInfoW` *(line 304)*

```pascal
  TReBarBandInfoW = record
    public CbSize: UInt32;
    public FMask: UInt32;
    public FStyle: UInt32;
    public ClrFore: UInt32;
    public ClrBack: UInt32;
    public Pad0: UInt32;
    public LpText: Pointer;
    public Cch: UInt32;
    public IImage: Int32;
    public HwndChild: Pointer;
    public CxMinChild: UInt32;
    public CyMinChild: UInt32;
    public Cx: UInt32;
    public Pad1: UInt32;
    public HbmBack: Pointer;
    public WId: UInt32;
    public CyChild: UInt32;
    public CyMaxChild: UInt32;
    public CyIntegral: UInt32;
    public CxIdeal: UInt32;
    public Pad2: UInt32;
    public LParam: Int64;
    public CxHeader: UInt32;
    public Pad3: UInt32;
  end;
```

#### record `TPrintDlgW` *(line 331)*

```pascal
  TPrintDlgW = record
    public LStructSize: UInt32;
    public Pad0: UInt32;
    public HwndOwner: Pointer;
    public HDevMode: Pointer;
    public HDevNames: Pointer;
    public HDC: Pointer;
    public Flags: UInt32;
    public NFromPage: UInt16;
    public NToPage: UInt16;
    public NMinPage: UInt16;
    public NMaxPage: UInt16;
    public NCopies: UInt16;
    public Pad1: UInt16;
    public HInstance: Pointer;
    public LCustData: Int64;
    public LpfnPrintHook: Pointer;
    public LpfnSetupHook: Pointer;
    public LpPrintTemplateName: Pointer;
    public LpSetupTemplateName: Pointer;
    public HPrintTemplate: Pointer;
    public HSetupTemplate: Pointer;
  end;
```

#### record `TPageSetupDlgW` *(line 355)*

```pascal
  TPageSetupDlgW = record
    public LStructSize: UInt32;
    public Pad0: UInt32;
    public HwndOwner: Pointer;
    public HDevMode: Pointer;
    public HDevNames: Pointer;
    public Flags: UInt32;
    public PtPaperSize: TPoint;
    public RtMinMargin: TRect;
    public RtMargin: TRect;
    public Pad1: UInt32;
    public HInstance: Pointer;
    public LCustData: Int64;
    public LpfnPageSetupHook: Pointer;
    public LpfnPagePaintHook: Pointer;
    public LpPageSetupTemplateName: Pointer;
    public HPageSetupTemplate: Pointer;
  end;
```

#### record `TScrollInfo` *(line 374)*

```pascal
  TScrollInfo = record
    public CbSize: UInt32;
    public FMask: UInt32;
    public NMin: Int32;
    public NMax: Int32;
    public NPage: UInt32;
    public NPos: Int32;
    public NTrackPos: Int32;
  end;
```

#### record `TSystemTime` *(line 384)*

```pascal
  TSystemTime = record
    public WYear: UInt16;
    public WMonth: UInt16;
    public WDayOfWeek: UInt16;
    public WDay: UInt16;
    public WHour: UInt16;
    public WMinute: UInt16;
    public WSecond: UInt16;
    public WMilliseconds: UInt16;
  end;
```

#### record `TCharFormatW` *(line 395)*

```pascal
  TCharFormatW = record
    public CbSize: UInt32;
    public DwMask: UInt32;
    public DwEffects: UInt32;
    public YHeight: Int32;
    public YOffset: Int32;
    public CrTextColor: UInt32;
    public BCharSet: UInt8;
    public BPitchAndFamily: UInt8;
    public SzFaceName: array[0..31] of UInt16;
    public PadEnd: UInt16;
  end;
```

#### record `TLogFontW` *(line 408)*

```pascal
  TLogFontW = record
    public LfHeight: Int32;
    public LfWidth: Int32;
    public LfEscapement: Int32;
    public LfOrientation: Int32;
    public LfWeight: Int32;
    public LfItalic: UInt8;
    public LfUnderline: UInt8;
    public LfStrikeOut: UInt8;
    public LfCharSet: UInt8;
    public LfOutPrecision: UInt8;
    public LfClipPrecision: UInt8;
    public LfQuality: UInt8;
    public LfPitchAndFamily: UInt8;
    public LfFaceName: array[0..31] of UInt16;
  end;
```

#### record `TChooseFontW` *(line 425)*

```pascal
  TChooseFontW = record
    public LStructSize: UInt32;
    public Pad0: UInt32;
    public HwndOwner: Pointer;
    public Hdc: Pointer;
    public LpLogFont: Pointer;
    public IPointSize: Int32;
    public Flags: UInt32;
    public RgbColors: UInt32;
    public Pad1: UInt32;
    public LCustData: Int64;
    public LpfnHook: Pointer;
    public LpTemplateName: Pointer;
    public HInstance: Pointer;
    public LpszStyle: Pointer;
    public NFontType: UInt16;
    public MissingAlign: UInt16;
    public NSizeMin: Int32;
    public NSizeMax: Int32;
    public Pad2: UInt32;
  end;
```

#### record `TBrowseInfoW` *(line 447)*

```pascal
  TBrowseInfoW = record
    public HwndOwner: Pointer;
    public PidlRoot: Pointer;
    public PszDisplayName: Pointer;
    public LpszTitle: Pointer;
    public UlFlags: UInt32;
    public Pad0: UInt32;
    public Lpfn: Pointer;
    public LParam: Int64;
    public IImage: Int32;
    public Pad1: UInt32;
  end;
```

#### record `TTrackMouseEvent` *(line 460)*

```pascal
  TTrackMouseEvent = record
    public CbSize: UInt32;
    public DwFlags: UInt32;
    public HwndTrack: Pointer;
    public DwHoverTime: UInt32;
    public Pad0: UInt32;
  end;
```

#### record `TNMLVCustomDraw` *(line 468)*

```pascal
  TNMLVCustomDraw = record
    public Hdr: TNMHdr;
    public DwDrawStage: UInt32;
    public Pad1: UInt32;
    public Hdc: Pointer;
    public Rc: TRect;
    public DwItemSpec: UInt64;
    public UItemState: UInt32;
    public Pad2: UInt32;
    public LItemlParam: Int64;
    public ClrText: UInt32;
    public ClrTextBk: UInt32;
    public ISubItem: Int32;
    public DwItemType: UInt32;
    public ClrFace: UInt32;
    public IIconEffect: Int32;
    public IIconPhase: Int32;
    public IPartId: Int32;
    public IStateId: Int32;
    public RcText: TRect;
    public UAlign: UInt32;
  end;
```

#### record `TDropFilesHeader` *(line 492)*

```pascal
  TDropFilesHeader = record
    public PFiles: UInt32;
    public PtX: Int32;
    public PtY: Int32;
    public FNC: Int32;
    public FWide: Int32;
  end;
```

#### record `TBitmapInfoHeaderDIB` *(line 501)*

```pascal
  TBitmapInfoHeaderDIB = record
    public BiSize: UInt32;
    public BiWidth: Int32;
    public BiHeight: Int32;
    public BiPlanes: UInt16;
    public BiBitCount: UInt16;
    public BiCompression: UInt32;
    public BiSizeImage: UInt32;
    public BiXPelsPerMeter: Int32;
    public BiYPelsPerMeter: Int32;
    public BiClrUsed: UInt32;
    public BiClrImportant: UInt32;
  end;
```

#### record `TTaskDialogConfig` *(line 516)*

```pascal
  TTaskDialogConfig = record
    public CbSize: UInt32;
    public HwndParent: Pointer;
    public HInstance: Pointer;
    public DwFlags: UInt32;
    public DwCommonButtons: UInt32;
    public PszWindowTitle: Pointer;
    public HMainIcon: Pointer;
    public PszMainInstruction: Pointer;
    public PszContent: Pointer;
    public CButtons: UInt32;
    public PButtons: Pointer;
    public NDefaultButton: Int32;
    public CRadioButtons: UInt32;
    public PRadioButtons: Pointer;
    public NDefaultRadioButton: Int32;
    public PszVerificationText: Pointer;
    public PszExpandedInformation: Pointer;
    public PszExpandedControlText: Pointer;
    public PszCollapsedControlText: Pointer;
    public HFooterIcon: Pointer;
    public PszFooter: Pointer;
    public PfCallback: Pointer;
    public LpCallbackData: Int64;
    public CxWidth: UInt32;
  end;
```

#### record `TBitmapRec` *(line 543)*

```pascal
  TBitmapRec = record
    public BmType: Int32;
    public BmWidth: Int32;
    public BmHeight: Int32;
    public BmWidthBytes: Int32;
    public BmPlanes: UInt16;
    public BmBitsPixel: UInt16;
    public Pad0: UInt32;
    public BmBits: Pointer;
  end;
```

#### record `TBitmapInfoHeader` *(line 554)*

```pascal
  TBitmapInfoHeader = record
    public BiSize: UInt32;
    public BiWidth: Int32;
    public BiHeight: Int32;
    public BiPlanes: UInt16;
    public BiBitCount: UInt16;
    public BiCompression: UInt32;
    public BiSizeImage: UInt32;
    public BiXPelsPerMeter: Int32;
    public BiYPelsPerMeter: Int32;
    public BiClrUsed: UInt32;
    public BiClrImportant: UInt32;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GetModuleHandleW(AName: Pointer): Pointer; cdecl; external 'kernel32' name 'GetModuleHandleW';` | `Res := GetModuleHandleW(AAName);` | *(L1116)* |
| `function GetModuleFileNameW(AModule: Pointer; ABuf: Pointer; ASize: UInt32): UInt32; cdecl; external 'kernel32' name 'GetModuleFileNameW';` | `Res := GetModuleFileNameW(AAModule, AABuf, 0);` | *(L1118)* |
| `function CreateFileW(AFileName: Pointer; AAccess: UInt32; AShare: UInt32; ASec: Pointer; ADisp: UInt32; AFlags: UInt32; ATmpl: Pointer): Pointer; cdecl; external 'kernel32' name 'CreateFileW';` | `Res := CreateFileW(AAFileName, 0, 0, AASec, 0, 0, AATmpl);` | *(L1120)* |
| `function ReadFile(AHFile: Pointer; ABuf: Pointer; ANBytes: UInt32; AReadPtr: Pointer; AOverlapped: Pointer): Int32; cdecl; external 'kernel32' name 'ReadFile';` | `Res := ReadFile(AAHFile, AABuf, 0, AAReadPtr, AAOverlapped);` | *(L1123)* |
| `function WriteFile(AHFile: Pointer; ABuf: Pointer; ANBytes: UInt32; AWrittenPtr: Pointer; AOverlapped: Pointer): Int32; cdecl; external 'kernel32' name 'WriteFile';` | `Res := WriteFile(AAHFile, AABuf, 0, AAWrittenPtr, AAOverlapped);` | *(L1126)* |
| `function GetFileSize(AHFile: Pointer; AHighPtr: Pointer): UInt32; cdecl; external 'kernel32' name 'GetFileSize';` | `Res := GetFileSize(AAHFile, AAHighPtr);` | *(L1129)* |
| `function CloseHandle(AHObj: Pointer): Int32; cdecl; external 'kernel32' name 'CloseHandle';` | `Res := CloseHandle(AAHObj);` | *(L1131)* |
| `function LoadLibraryW(AName: Pointer): Pointer; cdecl; external 'kernel32' name 'LoadLibraryW';` | `Res := LoadLibraryW(AAName);` | *(L1133)* |
| `function GetProcAddress(AModule: Pointer; AName: Pointer): Pointer; cdecl; external 'kernel32' name 'GetProcAddress';` | `Res := GetProcAddress(AAModule, AAName);` | *(L1135)* |
| `function GetCommandLineW(): Pointer; cdecl; external 'kernel32' name 'GetCommandLineW';` | `Res := GetCommandLineW();` | *(L1137)* |
| `function MulDiv(ANumber: Int32; ANumerator: Int32; ADenominator: Int32): Int32; cdecl; external 'kernel32' name 'MulDiv';` | `Res := MulDiv(0, 0, 0);` | *(L1139)* |
| `procedure Win32ExitProcess(ACode: UInt32); external 'kernel32' name 'ExitProcess';` | `Win32ExitProcess(0);` | *(L1141)* |
| `function GlobalAlloc(AFlags: UInt32; ABytes: UInt64): Pointer; cdecl; external 'kernel32' name 'GlobalAlloc';` | `Res := GlobalAlloc(0, 0);` | *(L1143)* |
| `function GlobalLock(AMem: Pointer): Pointer; cdecl; external 'kernel32' name 'GlobalLock';` | `Res := GlobalLock(AAMem);` | *(L1145)* |
| `function GlobalUnlock(AMem: Pointer): Int32; cdecl; external 'kernel32' name 'GlobalUnlock';` | `Res := GlobalUnlock(AAMem);` | *(L1147)* |
| `function RegisterClassExW(AClassPtr: Pointer): UInt16; cdecl; external 'user32' name 'RegisterClassExW';` | `Res := RegisterClassExW(AAClassPtr);` | *(L1150)* |
| `function CreateWindowExW(AExStyle: UInt32; AClassName: Pointer; AWindowName: Pointer; AStyle: UInt32; AX: Int32; AY: Int32; AWidth: Int32; AHeight: Int32; AParent: Pointer; AMenu: Pointer; AInstance: Pointer; AParam: Pointer): Pointer; cdecl; external 'user32' name 'CreateWindowExW';` | `Res := CreateWindowExW(0, AAClassName, AAWindowName, 0, 0, 0, 0, 0, AAParent, AAMenu, AAInstance, AAParam);` | *(L1152)* |
| `function DefWindowProcW(AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int64; cdecl; external 'user32' name 'DefWindowProcW';` | `Res := DefWindowProcW(AAHwnd, 0, 0, 0);` | *(L1156)* |
| `function DestroyWindow(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'DestroyWindow';` | `Res := DestroyWindow(AAHwnd);` | *(L1159)* |
| `function ShowWindow(AHwnd: Pointer; ACmd: Int32): Int32; cdecl; external 'user32' name 'ShowWindow';` | `Res := ShowWindow(AAHwnd, 0);` | *(L1161)* |
| `function UpdateWindow(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'UpdateWindow';` | `Res := UpdateWindow(AAHwnd);` | *(L1163)* |
| `function MoveWindow(AHwnd: Pointer; AX: Int32; AY: Int32; AW: Int32; AH: Int32; ARedraw: Int32): Int32; cdecl; external 'user32' name 'MoveWindow';` | `Res := MoveWindow(AAHwnd, 0, 0, 0, 0, 0);` | *(L1165)* |
| `function SetWindowPos(AHwnd: Pointer; AAfter: Pointer; AX: Int32; AY: Int32; ACx: Int32; ACy: Int32; AFlags: UInt32): Int32; cdecl; external 'user32' name 'SetWindowPos';` | `Res := SetWindowPos(AAHwnd, AAAfter, 0, 0, 0, 0, 0);` | *(L1167)* |
| `function BeginDeferWindowPos(ANumWindows: Int32): Pointer; cdecl; external 'user32' name 'BeginDeferWindowPos';` | `Res := BeginDeferWindowPos(0);` | *(L1169)* |
| `function DeferWindowPos(AWinPosInfo: Pointer; AHwnd: Pointer; AHwndInsertAfter: Pointer; AX: Int32; AY: Int32; ACx: Int32; ACy: Int32; AFlags: UInt32): Pointer; cdecl; external 'user32' name 'DeferWindowPos';` | `Res := DeferWindowPos(AAWinPosInfo, AAHwnd, AAHwndInsertAfter, 0, 0, 0, 0, 0);` | *(L1171)* |
| `function EndDeferWindowPos(AWinPosInfo: Pointer): Int32; cdecl; external 'user32' name 'EndDeferWindowPos';` | `Res := EndDeferWindowPos(AAWinPosInfo);` | *(L1174)* |
| `function GetSystemMetrics(AIndex: Int32): Int32; cdecl; external 'user32' name 'GetSystemMetrics';` | `Res := GetSystemMetrics(0);` | *(L1176)* |
| `function GetWindowRect(AHwnd: Pointer; ARectPtr: Pointer): Int32; cdecl; external 'user32' name 'GetWindowRect';` | `Res := GetWindowRect(AAHwnd, AARectPtr);` | *(L1178)* |
| `function SetWindowTextW(AHwnd: Pointer; AText: Pointer): Int32; cdecl; external 'user32' name 'SetWindowTextW';` | `Res := SetWindowTextW(AAHwnd, AAText);` | *(L1180)* |
| `function GetWindowTextLengthW(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'GetWindowTextLengthW';` | `Res := GetWindowTextLengthW(AAHwnd);` | *(L1182)* |
| `function GetWindowTextW(AHwnd: Pointer; ABuf: Pointer; AMaxCount: Int32): Int32; cdecl; external 'user32' name 'GetWindowTextW';` | `Res := GetWindowTextW(AAHwnd, AABuf, 0);` | *(L1184)* |
| `function GetClientRect(AHwnd: Pointer; ARectPtr: Pointer): Int32; cdecl; external 'user32' name 'GetClientRect';` | `Res := GetClientRect(AAHwnd, AARectPtr);` | *(L1186)* |
| `function InvalidateRect(AHwnd: Pointer; ARect: Pointer; AErase: Int32): Int32; cdecl; external 'user32' name 'InvalidateRect';` | `Res := InvalidateRect(AAHwnd, AARect, 0);` | *(L1188)* |
| `function BeginPaint(AHwnd: Pointer; APaintPtr: Pointer): Pointer; cdecl; external 'user32' name 'BeginPaint';` | `Res := BeginPaint(AAHwnd, AAPaintPtr);` | *(L1190)* |
| `function EndPaint(AHwnd: Pointer; APaintPtr: Pointer): Int32; cdecl; external 'user32' name 'EndPaint';` | `Res := EndPaint(AAHwnd, AAPaintPtr);` | *(L1192)* |
| `procedure PostQuitMessage(AExitCode: Int32); cdecl; external 'user32' name 'PostQuitMessage';` | `PostQuitMessage(0);` | *(L1194)* |
| `function PostMessageW(AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int32; cdecl; external 'user32' name 'PostMessageW';` | `Res := PostMessageW(AAHwnd, 0, 0, 0);` | *(L1196)* |
| `function GetMessageW(AMsgPtr: Pointer; AHwnd: Pointer; AMin: UInt32; AMax: UInt32): Int32; cdecl; external 'user32' name 'GetMessageW';` | `Res := GetMessageW(AAMsgPtr, AAHwnd, 0, 0);` | *(L1199)* |
| `function PeekMessageW(AMsgPtr: Pointer; AHwnd: Pointer; AMin: UInt32; AMax: UInt32; ARemove: UInt32): Int32; cdecl; external 'user32' name 'PeekMessageW';` | `Res := PeekMessageW(AAMsgPtr, AAHwnd, 0, 0, 0);` | *(L1202)* |
| `function TranslateMessage(AMsgPtr: Pointer): Int32; cdecl; external 'user32' name 'TranslateMessage';` | `Res := TranslateMessage(AAMsgPtr);` | *(L1205)* |
| `function DispatchMessageW(AMsgPtr: Pointer): Int64; cdecl; external 'user32' name 'DispatchMessageW';` | `Res := DispatchMessageW(AAMsgPtr);` | *(L1207)* |
| `function CallWindowProcW(APrevProc: Pointer; AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int64; cdecl; external 'user32' name 'CallWindowProcW';` | `Res := CallWindowProcW(AAPrevProc, AAHwnd, 0, 0, 0);` | *(L1209)* |
| `function WaitMessage(): Int32; cdecl; external 'user32' name 'WaitMessage';` | `Res := WaitMessage();` | *(L1212)* |
| `function IsDialogMessageW(ADlg: Pointer; AMsgPtr: Pointer): Int32; cdecl; external 'user32' name 'IsDialogMessageW';` | `Res := IsDialogMessageW(AADlg, AAMsgPtr);` | *(L1214)* |
| `function SendMessageW(AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int64; cdecl; external 'user32' name 'SendMessageW';` | `Res := SendMessageW(AAHwnd, 0, 0, 0);` | *(L1216)* |
| `function EnableWindow(AHwnd: Pointer; AEnable: Int32): Int32; cdecl; external 'user32' name 'EnableWindow';` | `Res := EnableWindow(AAHwnd, 0);` | *(L1219)* |
| `function MessageBoxW(AHwnd: Pointer; AText: Pointer; ACaption: Pointer; AType: UInt32): Int32; cdecl; external 'user32' name 'MessageBoxW';` | `Res := MessageBoxW(AAHwnd, AAText, AACaption, 0);` | *(L1221)* |
| `function SetTimer(AHwnd: Pointer; AId: UInt64; AElapseMs: UInt32; AFunc: Pointer): UInt64; cdecl; external 'user32' name 'SetTimer';` | `Res := SetTimer(AAHwnd, 0, 0, AAFunc);` | *(L1223)* |
| `function KillTimer(AHwnd: Pointer; AId: UInt64): Int32; cdecl; external 'user32' name 'KillTimer';` | `Res := KillTimer(AAHwnd, 0);` | *(L1226)* |
| `function LoadCursorW(AInst: Pointer; AName: UInt64): Pointer; cdecl; external 'user32' name 'LoadCursorW';` | `Res := LoadCursorW(AAInst, 0);` | *(L1228)* |
| `function Win32SetCursor(ACursor: Pointer): Pointer; cdecl; external 'user32' name 'SetCursor';` | `Res := Win32SetCursor(AACursor);` | *(L1230)* |
| `function LoadIconW(AInst: Pointer; AName: UInt64): Pointer; cdecl; external 'user32' name 'LoadIconW';` | `Res := LoadIconW(AAInst, 0);` | *(L1232)* |
| `function SetFocus(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'SetFocus';` | `Res := SetFocus(AAHwnd);` | *(L1234)* |
| `function GetFocus(): Pointer; cdecl; external 'user32' name 'GetFocus';` | `Res := GetFocus();` | *(L1236)* |
| `function GetWindow(AHwnd: Pointer; AUCmd: UInt32): Pointer; cdecl; external 'user32' name 'GetWindow';` | `Res := GetWindow(AAHwnd, 0);` | *(L1238)* |
| `function SetCapture(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'SetCapture';` | `Res := SetCapture(AAHwnd);` | *(L1240)* |
| `function ReleaseCapture(): Int32; cdecl; external 'user32' name 'ReleaseCapture';` | `Res := ReleaseCapture();` | *(L1242)* |
| `function WindowFromPointPacked(APointPacked: UInt64): Pointer; cdecl; external 'user32' name 'WindowFromPoint';` | `Res := WindowFromPointPacked(0);` | *(L1244)* |
| `function ScreenToClient(AHwnd: Pointer; APointPtr: Pointer): Int32; cdecl; external 'user32' name 'ScreenToClient';` | `Res := ScreenToClient(AAHwnd, AAPointPtr);` | *(L1246)* |
| `function GetParent(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'GetParent';` | `Res := GetParent(AAHwnd);` | *(L1248)* |
| `function GetAncestor(AHwnd: Pointer; AGaFlags: UInt32): Pointer; cdecl; external 'user32' name 'GetAncestor';` | `Res := GetAncestor(AAHwnd, 0);` | *(L1250)* |
| `function IsChild(AHwndParent: Pointer; AHwnd: Pointer): Int32; cdecl; external 'user32' name 'IsChild';` | `Res := IsChild(AAHwndParent, AAHwnd);` | *(L1252)* |
| `function SystemParametersInfoW(AUiAction: UInt32; AUiParam: UInt32; APvParam: Pointer; AFWinIni: UInt32): Int32; cdecl; external 'user32' name 'SystemParametersInfoW';` | `Res := SystemParametersInfoW(0, 0, AAPvParam, 0);` | *(L1254)* |
| `function GetCursorPos(APointPtr: Pointer): Int32; cdecl; external 'user32' name 'GetCursorPos';` | `Res := GetCursorPos(AAPointPtr);` | *(L1257)* |
| `function ClientToScreen(AHwnd: Pointer; APointPtr: Pointer): Int32; cdecl; external 'user32' name 'ClientToScreen';` | `Res := ClientToScreen(AAHwnd, AAPointPtr);` | *(L1259)* |
| `function GetSysColorBrush(AIndex: Int32): Pointer; cdecl; external 'user32' name 'GetSysColorBrush';` | `Res := GetSysColorBrush(0);` | *(L1261)* |
| `function FillRect(AHdc: Pointer; ARectPtr: Pointer; ABrush: Pointer): Int32; cdecl; external 'user32' name 'FillRect';` | `Res := FillRect(AAHdc, AARectPtr, AABrush);` | *(L1263)* |
| `function DrawTextW(AHdc: Pointer; AText: Pointer; ACount: Int32; ARectPtr: Pointer; AFormat: UInt32): Int32; cdecl; external 'user32' name 'DrawTextW';` | `Res := DrawTextW(AAHdc, AAText, 0, AARectPtr, 0);` | *(L1265)* |
| `function SetProcessDpiAwarenessContext(AContext: Int64): Int32; cdecl; external 'user32' name 'SetProcessDpiAwarenessContext';` | `Res := SetProcessDpiAwarenessContext(0);` | *(L1268)* |
| `function GetDpiForWindow(AHwnd: Pointer): UInt32; cdecl; external 'user32' name 'GetDpiForWindow';` | `Res := GetDpiForWindow(AAHwnd);` | *(L1270)* |
| `function GetDpiForSystem(): UInt32; cdecl; external 'user32' name 'GetDpiForSystem';` | `Res := GetDpiForSystem();` | *(L1272)* |
| `function AdjustWindowRectExForDpi(ARectPtr: Pointer; AStyle: UInt32; AMenu: Int32; AExStyle: UInt32; ADpi: UInt32): Int32; cdecl; external 'user32' name 'AdjustWindowRectExForDpi';` | `Res := AdjustWindowRectExForDpi(AARectPtr, 0, 0, 0, 0);` | *(L1274)* |
| `function GetWindowLongPtrW(AHwnd: Pointer; AIdx: Int32): Int64; cdecl; external 'user32' name 'GetWindowLongPtrW';` | `Res := GetWindowLongPtrW(AAHwnd, 0);` | *(L1277)* |
| `function SetWindowLongPtrW(AHwnd: Pointer; AIdx: Int32; AVal: Int64): Int64; cdecl; external 'user32' name 'SetWindowLongPtrW';` | `Res := SetWindowLongPtrW(AAHwnd, 0, 0);` | *(L1279)* |
| `function SetLayeredWindowAttributes(AHwnd: Pointer; AKey: UInt32; AAlpha: UInt8; AFlags: UInt32): Int32; cdecl; external 'user32' name 'SetLayeredWindowAttributes';` | `Res := SetLayeredWindowAttributes(AAHwnd, 0, 0, 0);` | *(L1281)* |
| `function SetScrollInfo(AHwnd: Pointer; ABar: Int32; ASiPtr: Pointer; ARedraw: Int32): Int32; cdecl; external 'user32' name 'SetScrollInfo';` | `Res := SetScrollInfo(AAHwnd, 0, AASiPtr, 0);` | *(L1284)* |
| `function GetScrollInfo(AHwnd: Pointer; ABar: Int32; ASiPtr: Pointer): Int32; cdecl; external 'user32' name 'GetScrollInfo';` | `Res := GetScrollInfo(AAHwnd, 0, AASiPtr);` | *(L1287)* |
| `function TrackMouseEvent(ATmePtr: Pointer): Int32; cdecl; external 'user32' name 'TrackMouseEvent';` | `Res := TrackMouseEvent(AATmePtr);` | *(L1289)* |
| `function LoadImageW(AInst: Pointer; AName: Pointer; AType: UInt32; ACx: Int32; ACy: Int32; AFuLoad: UInt32): Pointer; cdecl; external 'user32' name 'LoadImageW';` | `Res := LoadImageW(AAInst, AAName, 0, 0, 0, 0);` | *(L1291)* |
| `function DrawIconEx(AHdc: Pointer; AX: Int32; AY: Int32; AHIcon: Pointer; ACx: Int32; ACy: Int32; AStep: UInt32; AHbr: Pointer; AFlags: UInt32): Int32; cdecl; external 'user32' name 'DrawIconEx';` | `Res := DrawIconEx(AAHdc, 0, 0, AAHIcon, 0, 0, 0, AAHbr, 0);` | *(L1294)* |
| `function GetDC(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'GetDC';` | `Res := GetDC(AAHwnd);` | *(L1297)* |
| `function ReleaseDC(AHwnd: Pointer; AHdc: Pointer): Int32; cdecl; external 'user32' name 'ReleaseDC';` | `Res := ReleaseDC(AAHwnd, AAHdc);` | *(L1298)* |
| `function CreateMenu(): Pointer; cdecl; external 'user32' name 'CreateMenu';` | `Res := CreateMenu();` | *(L1300)* |
| `function CreatePopupMenu(): Pointer; cdecl; external 'user32' name 'CreatePopupMenu';` | `Res := CreatePopupMenu();` | *(L1301)* |
| `function AppendMenuW(AMenu: Pointer; AFlags: UInt32; AId: UInt64; AText: Pointer): Int32; cdecl; external 'user32' name 'AppendMenuW';` | `Res := AppendMenuW(AAMenu, 0, 0, AAText);` | *(L1302)* |
| `function SetMenu(AHwnd: Pointer; AMenu: Pointer): Int32; cdecl; external 'user32' name 'SetMenu';` | `Res := SetMenu(AAHwnd, AAMenu);` | *(L1304)* |
| `function DestroyMenu(AMenu: Pointer): Int32; cdecl; external 'user32' name 'DestroyMenu';` | `Res := DestroyMenu(AAMenu);` | *(L1305)* |
| `function EnableMenuItem(AMenu: Pointer; AItem: UInt32; AEnable: UInt32): Int32; cdecl; external 'user32' name 'EnableMenuItem';` | `Res := EnableMenuItem(AAMenu, 0, 0);` | *(L1306)* |
| `function CheckMenuItem(AMenu: Pointer; AItem: UInt32; ACheck: UInt32): UInt32; cdecl; external 'user32' name 'CheckMenuItem';` | `Res := CheckMenuItem(AAMenu, 0, 0);` | *(L1308)* |
| `function TrackPopupMenu(AMenu: Pointer; AFlags: UInt32; AX: Int32; AY: Int32; AReserved: Int32; AHwnd: Pointer; ARectPtr: Pointer): Int32; cdecl; external 'user32' name 'TrackPopupMenu';` | `Res := TrackPopupMenu(AAMenu, 0, 0, 0, 0, AAHwnd, AARectPtr);` | *(L1310)* |
| `function OpenClipboard(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'OpenClipboard';` | `Res := OpenClipboard(AAHwnd);` | *(L1314)* |
| `function CloseClipboard(): Int32; cdecl; external 'user32' name 'CloseClipboard';` | `Res := CloseClipboard();` | *(L1315)* |
| `function EmptyClipboard(): Int32; cdecl; external 'user32' name 'EmptyClipboard';` | `Res := EmptyClipboard();` | *(L1316)* |
| `function GetClipboardData(AFormat: UInt32): Pointer; cdecl; external 'user32' name 'GetClipboardData';` | `Res := GetClipboardData(0);` | *(L1317)* |
| `function SetClipboardData(AFormat: UInt32; AMem: Pointer): Pointer; cdecl; external 'user32' name 'SetClipboardData';` | `Res := SetClipboardData(0, AAMem);` | *(L1318)* |
| `function IsClipboardFormatAvailable(AFormat: UInt32): Int32; cdecl; external 'user32' name 'IsClipboardFormatAvailable';` | `Res := IsClipboardFormatAvailable(0);` | *(L1320)* |
| `function CreateFontW(AH: Int32; AW: Int32; AEscape: Int32; AOrient: Int32; AWeight: Int32; AItalic: UInt32; AUnderline: UInt32; AStrikeOut: UInt32; ACharSet: UInt32; AOutPrec: UInt32; AClipPrec: UInt32; AQuality: UInt32; APitchAndFamily: UInt32; AFaceName: Pointer): Pointer; cdecl; external 'gdi32' name 'CreateFontW';` | `Res := CreateFontW(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, AAFaceName);` | *(L1323)* |
| `function CreateSolidBrush(AColor: UInt32): Pointer; cdecl; external 'gdi32' name 'CreateSolidBrush';` | `Res := CreateSolidBrush(0);` | *(L1327)* |
| `function CreatePen(AStyle: Int32; AWidth: Int32; AColor: UInt32): Pointer; cdecl; external 'gdi32' name 'CreatePen';` | `Res := CreatePen(0, 0, 0);` | *(L1329)* |
| `function SelectObject(AHdc: Pointer; AObj: Pointer): Pointer; cdecl; external 'gdi32' name 'SelectObject';` | `Res := SelectObject(AAHdc, AAObj);` | *(L1331)* |
| `function DeleteObject(AObj: Pointer): Int32; cdecl; external 'gdi32' name 'DeleteObject';` | `Res := DeleteObject(AAObj);` | *(L1333)* |
| `function CreateCompatibleDC(AHdc: Pointer): Pointer; cdecl; external 'gdi32' name 'CreateCompatibleDC';` | `Res := CreateCompatibleDC(AAHdc);` | *(L1335)* |
| `function CreateCompatibleBitmap(AHdc: Pointer; AW: Int32; AH: Int32): Pointer; cdecl; external 'gdi32' name 'CreateCompatibleBitmap';` | `Res := CreateCompatibleBitmap(AAHdc, 0, 0);` | *(L1337)* |
| `function DeleteDC(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'DeleteDC';` | `Res := DeleteDC(AAHdc);` | *(L1339)* |
| `function BitBlt(ADst: Pointer; AX: Int32; AY: Int32; AW: Int32; AH: Int32; ASrc: Pointer; ASX: Int32; ASY: Int32; ARop: UInt32): Int32; cdecl; external 'gdi32' name 'BitBlt';` | `Res := BitBlt(AADst, 0, 0, 0, 0, AASrc, 0, 0, 0);` | *(L1341)* |
| `function StretchBlt(ADst: Pointer; AX: Int32; AY: Int32; AW: Int32; AH: Int32; ASrc: Pointer; ASX: Int32; ASY: Int32; ASW: Int32; ASH: Int32; ARop: UInt32): Int32; cdecl; external 'gdi32' name 'StretchBlt';` | `Res := StretchBlt(AADst, 0, 0, 0, 0, AASrc, 0, 0, 0, 0, 0);` | *(L1344)* |
| `function SetStretchBltMode(AHdc: Pointer; AMode: Int32): Int32; cdecl; external 'gdi32' name 'SetStretchBltMode';` | `Res := SetStretchBltMode(AAHdc, 0);` | *(L1347)* |
| `function GetObjectW(AH: Pointer; ACb: Int32; APv: Pointer): Int32; cdecl; external 'gdi32' name 'GetObjectW';` | `Res := GetObjectW(AAH, 0, AAPv);` | *(L1349)* |
| `function SetBkMode(AHdc: Pointer; AMode: Int32): Int32; cdecl; external 'gdi32' name 'SetBkMode';` | `Res := SetBkMode(AAHdc, 0);` | *(L1351)* |
| `function SetTextColor(AHdc: Pointer; AColor: UInt32): UInt32; cdecl; external 'gdi32' name 'SetTextColor';` | `Res := SetTextColor(AAHdc, 0);` | *(L1353)* |
| `function Rectangle(AHdc: Pointer; AL: Int32; AT: Int32; AR: Int32; AB: Int32): Int32; cdecl; external 'gdi32' name 'Rectangle';` | `Res := Rectangle(AAHdc, 0, 0, 0, 0);` | *(L1355)* |
| `function RoundRect(AHdc: Pointer; AL: Int32; AT: Int32; AR: Int32; AB: Int32; AW: Int32; AH: Int32): Int32; cdecl; external 'gdi32' name 'RoundRect';` | `Res := RoundRect(AAHdc, 0, 0, 0, 0, 0, 0);` | *(L1357)* |
| `function Ellipse(AHdc: Pointer; AL: Int32; AT: Int32; AR: Int32; AB: Int32): Int32; cdecl; external 'gdi32' name 'Ellipse';` | `Res := Ellipse(AAHdc, 0, 0, 0, 0);` | *(L1359)* |
| `function MoveToEx(AHdc: Pointer; AX: Int32; AY: Int32; APrev: Pointer): Int32; cdecl; external 'gdi32' name 'MoveToEx';` | `Res := MoveToEx(AAHdc, 0, 0, AAPrev);` | *(L1361)* |
| `function LineTo(AHdc: Pointer; AX: Int32; AY: Int32): Int32; cdecl; external 'gdi32' name 'LineTo';` | `Res := LineTo(AAHdc, 0, 0);` | *(L1363)* |
| `function GetStockObject(AIndex: Int32): Pointer; cdecl; external 'gdi32' name 'GetStockObject';` | `Res := GetStockObject(0);` | *(L1365)* |
| `function CreateDIBSection(AHdc: Pointer; ABmiPtr: Pointer; AUsage: UInt32; ABitsPtrOut: Pointer; ASec: Pointer; AOff: UInt32): Pointer; cdecl; external 'gdi32' name 'CreateDIBSection';` | `Res := CreateDIBSection(AAHdc, AABmiPtr, 0, AABitsPtrOut, AASec, 0);` | *(L1367)* |
| `function GetDIBits(AHdc: Pointer; AHbmp: Pointer; AStart: UInt32; ALines: UInt32; ABits: Pointer; ABmiPtr: Pointer; AUsage: UInt32): Int32; cdecl; external 'gdi32' name 'GetDIBits';` | `Res := GetDIBits(AAHdc, AAHbmp, 0, 0, AABits, AABmiPtr, 0);` | *(L1370)* |
| `function SetPixel(AHdc: Pointer; AX: Int32; AY: Int32; AColor: UInt32): UInt32; cdecl; external 'gdi32' name 'SetPixel';` | `Res := SetPixel(AAHdc, 0, 0, 0);` | *(L1373)* |
| `function GetPixel(AHdc: Pointer; AX: Int32; AY: Int32): UInt32; cdecl; external 'gdi32' name 'GetPixel';` | `Res := GetPixel(AAHdc, 0, 0);` | *(L1375)* |
| `function CreateDCW(ADriver: Pointer; ADevice: Pointer; APort: Pointer; ADevMode: Pointer): Pointer; cdecl; external 'gdi32' name 'CreateDCW';` | `Res := CreateDCW(AADriver, AADevice, AAPort, AADevMode);` | *(L1377)* |
| `function GetDeviceCaps(AHdc: Pointer; AIndex: Int32): Int32; cdecl; external 'gdi32' name 'GetDeviceCaps';` | `Res := GetDeviceCaps(AAHdc, 0);` | *(L1379)* |
| `function StartDocW(AHdc: Pointer; ADocInfo: Pointer): Int32; cdecl; external 'gdi32' name 'StartDocW';` | `Res := StartDocW(AAHdc, AADocInfo);` | *(L1381)* |
| `function EndDoc(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'EndDoc';` | `Res := EndDoc(AAHdc);` | *(L1383)* |
| `function AbortDoc(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'AbortDoc';` | `Res := AbortDoc(AAHdc);` | *(L1385)* |
| `function StartPage(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'StartPage';` | `Res := StartPage(AAHdc);` | *(L1387)* |
| `function EndPage(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'EndPage';` | `Res := EndPage(AAHdc);` | *(L1389)* |
| `function InitCommonControlsEx(AIccPtr: Pointer): Int32; cdecl; external 'comctl32' name 'InitCommonControlsEx';` | `Res := InitCommonControlsEx(AAIccPtr);` | *(L1392)* |
| `function ImageList_Create(ACx: Int32; ACy: Int32; AFlags: UInt32; ACInitial: Int32; ACGrow: Int32): Pointer; cdecl; external 'comctl32' name 'ImageList_Create';` | `Res := ImageList_Create(0, 0, 0, 0, 0);` | *(L1394)* |
| `function ImageList_Destroy(AHiml: Pointer): Int32; cdecl; external 'comctl32' name 'ImageList_Destroy';` | `Res := ImageList_Destroy(AAHiml);` | *(L1397)* |
| `function ImageList_GetImageCount(AHiml: Pointer): Int32; cdecl; external 'comctl32' name 'ImageList_GetImageCount';` | `Res := ImageList_GetImageCount(AAHiml);` | *(L1399)* |
| `function ImageList_ReplaceIcon(AHiml: Pointer; AIndex: Int32; AHIcon: Pointer): Int32; cdecl; external 'comctl32' name 'ImageList_ReplaceIcon';` | `Res := ImageList_ReplaceIcon(AAHiml, 0, AAHIcon);` | *(L1401)* |
| `function ImageList_Remove(AHiml: Pointer; AIndex: Int32): Int32; cdecl; external 'comctl32' name 'ImageList_Remove';` | `Res := ImageList_Remove(AAHiml, 0);` | *(L1404)* |
| `function ImageList_Draw(AHiml: Pointer; AIndex: Int32; AHdc: Pointer; AX: Int32; AY: Int32; AStyle: UInt32): Int32; cdecl; external 'comctl32' name 'ImageList_Draw';` | `Res := ImageList_Draw(AAHiml, 0, AAHdc, 0, 0, 0);` | *(L1406)* |
| `function GetOpenFileNameW(AOfnPtr: Pointer): Int32;` | `Res := GetOpenFileNameW(AAOfnPtr);` | Lazy-loaded Win32 wrappers for comdlg32, shell32, and ole32 so GUI apps do not pull 10+ MB of shell/common-dialog DLLs into Working Set until actually used. *(L1412)* |
| `function GetSaveFileNameW(AOfnPtr: Pointer): Int32;` | `Res := GetSaveFileNameW(AAOfnPtr);` | *(L1413)* |
| `function ChooseColorW(ACcPtr: Pointer): Int32;` | `Res := ChooseColorW(AACcPtr);` | *(L1414)* |
| `function ChooseFontW(ACfPtr: Pointer): Int32;` | `Res := ChooseFontW(AACfPtr);` | *(L1415)* |
| `function PrintDlgW(APdPtr: Pointer): Int32;` | `Res := PrintDlgW(AAPdPtr);` | *(L1416)* |
| `function PageSetupDlgW(APsdPtr: Pointer): Int32;` | `Res := PageSetupDlgW(AAPsdPtr);` | *(L1417)* |
| `function ShellExecuteW(AHwnd: Pointer; AOp: Pointer; AFile: Pointer; AParams: Pointer; ADir: Pointer; AShow: Int32): Pointer;` | `Res := ShellExecuteW(AAHwnd, AAOp, AAFile, AAParams, AADir, 0);` | *(L1419)* |
| `function SHBrowseForFolderW(ABiPtr: Pointer): Pointer;` | `Res := SHBrowseForFolderW(AABiPtr);` | *(L1420)* |
| `function SHGetPathFromIDListW(APidl: Pointer; APathPtr: Pointer): Int32;` | `Res := SHGetPathFromIDListW(AAPidl, AAPathPtr);` | *(L1421)* |
| `procedure DragAcceptFiles(AHwnd: Pointer; FAccept: Int32);` | `DragAcceptFiles(AAHwnd, 0);` | *(L1422)* |
| `function DragQueryFileW(AHDrop: Pointer; AIFile: UInt32; ALpszFile: Pointer; ACch: UInt32): UInt32;` | `Res := DragQueryFileW(AAHDrop, 0, AALpszFile, 0);` | *(L1423)* |
| `procedure DragFinish(AHDrop: Pointer);` | `DragFinish(AAHDrop);` | *(L1424)* |
| `procedure CoTaskMemFree(APv: Pointer);` | `CoTaskMemFree(AAPv);` | *(L1425)* |
| `function CoInitializeEx(AReserved: Pointer; ACoInit: UInt32): Int32;` | `Res := CoInitializeEx(AAReserved, 0);` | *(L1426)* |
| `procedure CoUninitialize();` | `CoUninitialize();` | *(L1427)* |
| `function CoCreateInstance(AClsId: Pointer; AOuter: Pointer; ACtx: UInt32; ARiid: Pointer; AOutObj: Pointer): Int32;` | `Res := CoCreateInstance(AAClsId, AAOuter, 0, AARiid, AAOutObj);` | *(L1428)* |
| `function EnumPrintersW(AFlags: UInt32; AName: Pointer; ALevel: UInt32; APrinterEnum: Pointer; ACbBuf: UInt32; APcbNeeded: PUInt32; APcReturned: PUInt32): Int32;` | `Res := EnumPrintersW(0, AAName, 0, AAPrinterEnum, 0, 0, 0);` | *(L1430)* |
| `function GetDefaultPrinterW(ABuf: Pointer; APcchBuf: PUInt32): Int32;` | `Res := GetDefaultPrinterW(AABuf, 0);` | *(L1432)* |
| `function TaskDialogIndirect(AConfigPtr: Pointer; ABtnPtr: Pointer; ARadioPtr: Pointer; AVerifPtr: Pointer): Int32;` | `Res := TaskDialogIndirect(AAConfigPtr, AABtnPtr, AARadioPtr, AAVerifPtr);` | *(L1433)* |
| `function HasTaskDialogIndirect(): Boolean;` | `Res := HasTaskDialogIndirect();` | *(L1434)* |
| `function DwmSetWindowAttribute(AHwnd: Pointer; AAttr: UInt32; AValPtr: Pointer; AValSize: UInt32): Int32;` | `Res := DwmSetWindowAttribute(AAHwnd, 0, AAValPtr, 0);` | Lazy-loaded Win10/11 Dark Mode helpers (dwmapi.dll + uxtheme.dll; zero static imports) *(L1437)* |
| `function SetWindowTheme(AHwnd: Pointer; ASubApp: Pointer; ASubIdList: Pointer): Int32;` | `Res := SetWindowTheme(AAHwnd, AASubApp, AASubIdList);` | *(L1439)* |
| `procedure ApplyWindowDarkTitleBar(AHwnd: Pointer; AEnable: Boolean);` | `ApplyWindowDarkTitleBar(AAHwnd, True);` | *(L1440)* |
| `procedure ApplyControlDarkTheme(AHwnd: Pointer; AEnable: Boolean);` | `ApplyControlDarkTheme(AAHwnd, True);` | *(L1441)* |
| `procedure SetHwndAccessibleName(AHwnd: Pointer; const AName: string);` | `SetHwndAccessibleName(AAHwnd, '...');` | *(L1442)* |
| `procedure SetHwndAccessibleRole(AHwnd: Pointer; ARoleId: Int32);` | `SetHwndAccessibleRole(AAHwnd, 0);` | *(L1443)* |
| `procedure ClearHwndAccessibleProps(AHwnd: Pointer);` | `ClearHwndAccessibleProps(AAHwnd);` | *(L1444)* |
| `function Utf8ToWide(const S: string): TWideBuf;` | `Res := Utf8ToWide('...');` | *(L1446)* |
| `function WideToUtf8(P: Pointer; ACount: Int): string;` | `Res := WideToUtf8(AP, 0);` | *(L1447)* |
| `function WidePtr(const W: TWideBuf): Pointer;` | `Res := WidePtr(AW);` | *(L1448)* |
| `function IntToStrTiny(V: Int64): string;` | `Res := IntToStrTiny(0);` | *(L1449)* |
| `function StrToIntTiny(const S: string; ADefault: Int64 = <default>): Int64;` | `Res := StrToIntTiny('...', 0);` | *(L1450)* |
| `function UpperAsciiStr(const S: string): string;` | `Res := UpperAsciiStr('...');` | *(L1451)* |
| `function CmdLineHasArg(const AFlag: string): Boolean;` | `Res := CmdLineHasArg('...');` | *(L1452)* |
| `function QueryComCtlMajorVersion(): UInt32;` | `Res := QueryComCtlMajorVersion();` | *(L1453)* |

---

## Unit `gui.classes`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.classes.pas`

> GUI Classes - Object Pascal Event Types, TComponent Ownership & String Collection Uses [Weak] FOwner to prevent ARC cycles.

### Cây kế thừa Class
```text
TObject
  `-- TComponent
TObject
  `-- TStringItems
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TNotifyEvent = procedure(Sender: TObject) of object;
  TCloseQueryEvent = procedure(Sender: TObject; var CanClose: Boolean) of object;
  TMouseButton = (mbLeft, mbRight, mbMiddle);
  TShiftStateItem = (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
  TShiftState = set of TShiftStateItem;
  TMouseEvent = procedure(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X: Int32; Y: Int32) of object;
  TMouseMoveEvent = procedure(Sender: TObject; Shift: TShiftState; X: Int32; Y: Int32) of object;
  TMouseWheelEvent = procedure(Sender: TObject; ADelta: Int32; AX: Int32; AY: Int32) of object;
  TKeyEvent = procedure(Sender: TObject; var Key: UInt16; Shift: TShiftState) of object;
```

#### class `TComponent` *(line 21)*

- **Kế thừa**: `TObject`

```pascal
  TComponent = class
    private FOwner: TComponent;
    private FComponents: array of gui.classes.TComponent;
    private FName: string;
    private FTag: Int64;
    protected procedure AddOwnedComponent(AComp: TComponent);
    protected procedure RemoveOwnedComponent(AComp: TComponent);
    public constructor Create(AOwner: TComponent); virtual;
    public procedure Destroy(); override;
    public function ComponentCount(): Int32;
    public function GetComponent(AIndex: Int32): TComponent;
    public property Owner: TComponent read FOwner;
    public property Name: string read FName write FName;
    public property Tag: Int64 read FTag write FTag;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Owner` | `TComponent` | `read` |  |
| `Name` | `string` | `read / write` |  |
| `Tag` | `Int64` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure AddOwnedComponent(AComp: TComponent);` | *(L28)* |
| `protected` | `procedure RemoveOwnedComponent(AComp: TComponent);` | *(L29)* |
| `public` | `constructor Create(AOwner: TComponent); virtual;` | *(L31)* |
| `public` | `procedure Destroy(); override;` | *(L32)* |
| `public` | `function ComponentCount(): Int32;` | *(L33)* |
| `public` | `function GetComponent(AIndex: Int32): TComponent;` | *(L34)* |

**Mẫu sử dụng (`TComponent`):**
```pascal
uses gui.classes;
var
  Obj: TComponent;
begin
  Obj := TComponent.Create(AAOwner);
  try
    Obj.Name := '...';
    Res := Obj.ComponentCount();
  finally
    Obj.Free();
  end;
end.
```

#### class `TStringItems` *(line 40)*

- **Kế thừa**: `TObject`

```pascal
  TStringItems = class
    private FItems: array of string;
    public function Add(const S: string): Int32; virtual;
    public procedure Clear(); virtual;
    public function Count(): Int32; virtual;
    public function GetString(AIndex: Int32): string; virtual;
    public procedure SetString(AIndex: Int32; const AValue: string); virtual;
    public property Strings[AIndex: Int32]: string read GetString write SetString; default;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Strings` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Add(const S: string): Int32; virtual;` | *(L44)* |
| `public` | `procedure Clear(); virtual;` | *(L45)* |
| `public` | `function Count(): Int32; virtual;` | *(L46)* |
| `public` | `function GetString(AIndex: Int32): string; virtual;` | *(L47)* |
| `public` | `procedure SetString(AIndex: Int32; const AValue: string); virtual;` | *(L48)* |

**Mẫu sử dụng (`TStringItems`):**
```pascal
uses gui.classes;
var
  Obj: TStringItems;
begin
  Obj := TStringItems.Create();
  try
    Obj.Strings := '...';
    Res := Obj.Add('...');
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.graphics`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 19 | **Vars**: 0 | **Routines**: 1 | **Source**: `gui.graphics.pas`
- **Uses**: `gui.win32,gui.classes`

> GUI Graphics - Object Pascal TColor, TFont, TPen, TBrush & TCanvas (HiDPI-aware GDI)

### Cây kế thừa Class
```text
TObject
  `-- TFont
TObject
  `-- TPen
TObject
  `-- TBrush
TObject
  `-- TCanvas
TObject
  `-- TBitmap
```

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `clBlack` | `0` |  |
| `clMaroon` | `128` |  |
| `clGreen` | `32768` |  |
| `clOlive` | `32896` |  |
| `clNavy` | `8388608` |  |
| `clPurple` | `8388736` |  |
| `clTeal` | `8421376` |  |
| `clGray` | `8421504` |  |
| `clSilver` | `12632256` |  |
| `clRed` | `255` |  |
| `clLime` | `65280` |  |
| `clYellow` | `65535` |  |
| `clBlue` | `16711680` |  |
| `clFuchsia` | `16711935` |  |
| `clAqua` | `16776960` |  |
| `clWhite` | `16777215` |  |
| `clBtnFace` | `15790320` |  |
| `clWindow` | `16777215` |  |
| `clHighlight` | `14120960` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TColor = UInt32;
  TFontStyle = (fsBold, fsItalic, fsUnderline, fsStrikeOut);
  TFontStyles = set of TFontStyle;
  TPenStyle = (psSolid, psDash, psDot);
```

#### class `TFont` *(line 44)*

- **Kế thừa**: `TObject`

```pascal
  TFont = class
    private FName: string;
    private FSize: Int32;
    private FStyle: TFontStyles;
    private FColor: TColor;
    private FHandle: Pointer;
    private FHandleDpi: UInt32;
    private FHandleStyle: TFontStyles;
    private FOnChange: TNotifyEvent;
    private procedure Changed();
    private procedure SetName(const AValue: string);
    private procedure SetSize(AValue: Int32);
    private procedure SetStyle(AValue: TFontStyles);
    private procedure SetColor(AValue: TColor);
    private function GetBold(): Boolean;
    private procedure SetBold(AValue: Boolean);
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Assign(ASource: TFont);
    public function CreateHandleForDpi(ADpi: UInt32): Pointer;
    public property Name: string read FName write SetName;
    public property Size: Int32 read FSize write SetSize;
    public property Style: TFontStyles read FStyle write FStyle;
    public property Bold: Boolean read GetBold write SetBold;
    public property Color: TColor read FColor write SetColor;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Name` | `string` | `read / write` |  |
| `Size` | `Int32` | `read / write` |  |
| `Style` | `TFontStyles` | `read / write` |  |
| `Bold` | `Boolean` | `read / write` |  |
| `Color` | `TColor` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Changed();` | *(L54)* |
| `private` | `procedure SetName(const AValue: string);` | *(L55)* |
| `private` | `procedure SetSize(AValue: Int32);` | *(L56)* |
| `private` | `procedure SetStyle(AValue: TFontStyles);` | *(L57)* |
| `private` | `procedure SetColor(AValue: TColor);` | *(L58)* |
| `private` | `function GetBold(): Boolean;` | *(L59)* |
| `private` | `procedure SetBold(AValue: Boolean);` | *(L60)* |
| `public` | `constructor Create();` | *(L62)* |
| `public` | `procedure Destroy(); override;` | *(L63)* |
| `public` | `procedure Assign(ASource: TFont);` | *(L64)* |
| `public` | `function CreateHandleForDpi(ADpi: UInt32): Pointer;` | *(L65)* |

**Mẫu sử dụng (`TFont`):**
```pascal
uses gui.graphics;
var
  Obj: TFont;
begin
  Obj := TFont.Create();
  try
    Obj.Name := '...';
    Obj.Assign(AASource);
  finally
    Obj.Free();
  end;
end.
```

#### class `TPen` *(line 74)*

- **Kế thừa**: `TObject`

```pascal
  TPen = class
    private FColor: TColor;
    private FWidth: Int32;
    private FStyle: TPenStyle;
    public constructor Create();
    public property Color: TColor read FColor write FColor;
    public property Width: Int32 read FWidth write FWidth;
    public property Style: TPenStyle read FStyle write FStyle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Color` | `TColor` | `read / write` |  |
| `Width` | `Int32` | `read / write` |  |
| `Style` | `TPenStyle` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L80)* |

**Mẫu sử dụng (`TPen`):**
```pascal
uses gui.graphics;
var
  Obj: TPen;
begin
  Obj := TPen.Create();
  try
    { Obj.Color: TColor }
  finally
    Obj.Free();
  end;
end.
```

#### class `TBrush` *(line 86)*

- **Kế thừa**: `TObject`

```pascal
  TBrush = class
    private FColor: TColor;
    public constructor Create();
    public property Color: TColor read FColor write FColor;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Color` | `TColor` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L90)* |

**Mẫu sử dụng (`TBrush`):**
```pascal
uses gui.graphics;
var
  Obj: TBrush;
begin
  Obj := TBrush.Create();
  try
    { Obj.Color: TColor }
  finally
    Obj.Free();
  end;
end.
```

#### class `TCanvas` *(line 96)*

- **Kế thừa**: `TObject`

```pascal
  TCanvas = class
    private FHandle: Pointer;
    private FPen: TPen;
    private FBrush: TBrush;
    private FFont: TFont;
    private FDpi: UInt32;
    private FCachedBrush: Pointer;
    private FCachedBrushColor: TColor;
    private FCachedPen: Pointer;
    private FCachedPenColor: TColor;
    private FCachedPenWidth: Int32;
    private FCachedPenStyle: TPenStyle;
    private function ScaleCoord(V: Int32): Int32;
    private function EnsureBrushHandle(): Pointer;
    private function EnsurePenHandle(AUseStyle: Boolean): Pointer;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Bind(AHdc: Pointer; ADpi: UInt32);
    public procedure FillRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32);
    public procedure Rectangle(AL: Int32; AT: Int32; AR: Int32; AB: Int32);
    public procedure RoundRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32; ARadiusX: Int32; ARadiusY: Int32);
    public procedure Ellipse(AL: Int32; AT: Int32; AR: Int32; AB: Int32);
    public procedure MoveTo(X: Int32; Y: Int32);
    public procedure LineTo(X: Int32; Y: Int32);
    public procedure TextOut(X: Int32; Y: Int32; const AText: string);
    public procedure TextRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32; const AText: string; AFormat: UInt32 = <default>);
    public procedure Draw(AX: Int32; AY: Int32; ABmp: TBitmap);
    public procedure StretchDraw(AL: Int32; AT: Int32; AR: Int32; AB: Int32; ABmp: TBitmap);
    public property Handle: Pointer read FHandle;
    public property Pen: TPen read FPen;
    public property Brush: TBrush read FBrush;
    public property Font: TFont read FFont;
    public property Dpi: UInt32 read FDpi;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Handle` | `Pointer` | `read` |  |
| `Pen` | `TPen` | `read` |  |
| `Brush` | `TBrush` | `read` |  |
| `Font` | `TFont` | `read` |  |
| `Dpi` | `UInt32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function ScaleCoord(V: Int32): Int32;` | *(L109)* |
| `private` | `function EnsureBrushHandle(): Pointer;` | *(L110)* |
| `private` | `function EnsurePenHandle(AUseStyle: Boolean): Pointer;` | *(L111)* |
| `public` | `constructor Create();` | *(L113)* |
| `public` | `procedure Destroy(); override;` | *(L114)* |
| `public` | `procedure Bind(AHdc: Pointer; ADpi: UInt32);` | *(L115)* |
| `public` | `procedure FillRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32);` | *(L116)* |
| `public` | `procedure Rectangle(AL: Int32; AT: Int32; AR: Int32; AB: Int32);` | *(L117)* |
| `public` | `procedure RoundRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32; ARadiusX: Int32; ARadiusY: Int32);` | *(L118)* |
| `public` | `procedure Ellipse(AL: Int32; AT: Int32; AR: Int32; AB: Int32);` | *(L119)* |
| `public` | `procedure MoveTo(X: Int32; Y: Int32);` | *(L120)* |
| `public` | `procedure LineTo(X: Int32; Y: Int32);` | *(L121)* |
| `public` | `procedure TextOut(X: Int32; Y: Int32; const AText: string);` | *(L122)* |
| `public` | `procedure TextRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32; const AText: string; AFormat: UInt32 = <default>);` | *(L123)* |
| `public` | `procedure Draw(AX: Int32; AY: Int32; ABmp: TBitmap);` | *(L124)* |
| `public` | `procedure StretchDraw(AL: Int32; AT: Int32; AR: Int32; AB: Int32; ABmp: TBitmap);` | *(L125)* |

**Mẫu sử dụng (`TCanvas`):**
```pascal
uses gui.graphics;
var
  Obj: TCanvas;
begin
  Obj := TCanvas.Create();
  try
    { Doc thuoc tinh: Obj.Handle (: Pointer) }
    Obj.Bind(AAHdc, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TBitmap` *(line 133)*

- **Kế thừa**: `TObject`

```pascal
  TBitmap = class
    private FWidth: Int32;
    private FHeight: Int32;
    private FHandle: Pointer;
    private FMemDc: Pointer;
    private FOldBmp: Pointer;
    private FBits: Pointer;
    private FCanvas: TCanvas;
    private procedure ReleaseObjects();
    public constructor Create();
    public procedure Destroy(); override;
    public procedure SetSize(AWidth: Int32; AHeight: Int32);
    public procedure Clear(AColor: TColor = <default>);
    public procedure SetPixel(AX: Int32; AY: Int32; AColor: TColor);
    public function GetPixel(AX: Int32; AY: Int32): TColor;
    public function LoadFromFile(const AFileName: string): Boolean;
    public function SaveToFile(const AFileName: string): Boolean;
    public property Width: Int32 read FWidth;
    public property Height: Int32 read FHeight;
    public property Handle: Pointer read FHandle;
    public property MemDc: Pointer read FMemDc;
    public property Bits: Pointer read FBits;
    public property Canvas: TCanvas read FCanvas;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Width` | `Int32` | `read` |  |
| `Height` | `Int32` | `read` |  |
| `Handle` | `Pointer` | `read` |  |
| `MemDc` | `Pointer` | `read` |  |
| `Bits` | `Pointer` | `read` |  |
| `Canvas` | `TCanvas` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure ReleaseObjects();` | *(L142)* |
| `public` | `constructor Create();` | *(L144)* |
| `public` | `procedure Destroy(); override;` | *(L145)* |
| `public` | `procedure SetSize(AWidth: Int32; AHeight: Int32);` | *(L146)* |
| `public` | `procedure Clear(AColor: TColor = <default>);` | *(L147)* |
| `public` | `procedure SetPixel(AX: Int32; AY: Int32; AColor: TColor);` | *(L148)* |
| `public` | `function GetPixel(AX: Int32; AY: Int32): TColor;` | *(L149)* |
| `public` | `function LoadFromFile(const AFileName: string): Boolean;` | *(L150)* |
| `public` | `function SaveToFile(const AFileName: string): Boolean;` | *(L151)* |

**Mẫu sử dụng (`TBitmap`):**
```pascal
uses gui.graphics;
var
  Obj: TBitmap;
begin
  Obj := TBitmap.Create();
  try
    { Doc thuoc tinh: Obj.Width (: Int32) }
    Obj.SetSize(0, 0);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function RGB(R: UInt8; G: UInt8; B: UInt8): TColor;` | `Res := RGB(0, 0, 0);` | *(L41)* |

---

## Unit `gui.controls`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 9 | **Vars**: 0 | **Routines**: 11 | **Source**: `gui.controls.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics`

> GUI Controls - Object Pascal Win32 GUI Hierarchy (TControl, TWinControl) Full Per-Monitor V2 HiDPI Scaling, TAlign/TAnchors Layout Engine, TCanvas Double-Buffering

### Cây kế thừa Class
```text
TObject
  `-- TSizeConstraints
TComponent
  `-- TControl
      `-- TWinControl
```

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `mrNone` | `0` |  |
| `mrOk` | `1` |  |
| `mrCancel` | `2` |  |
| `mrAbort` | `3` |  |
| `mrRetry` | `4` |  |
| `mrIgnore` | `5` |  |
| `mrYes` | `6` |  |
| `mrNo` | `7` |  |
| `mrAll` | `8` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TAlign = (alNone, alTop, alBottom, alLeft, alRight, alClient);
  TAnchorKind = (akLeft, akTop, akRight, akBottom);
  TAnchors = set of TAnchorKind;
  TCursor = (crDefault, crArrow, crIBeam, crWait, crCross, crHandPoint, crSizeAll, crNo, crSizeWE, crSizeNS);
  TDropFilesEvent = procedure(Sender: TObject; AFiles: TStringItems) of object;
  TAppNotifyHook = procedure(AEventKind: Int32);
  TAccessibleRole = (arNone, arWindow, arPanel, arButton, arCheckBox, arRadioButton, arText, arComboBox, arList, arListItem, arTree, arGrid, arTab, arSlider, arProgressBar, arToolbar, arStatusBar, arLink);
```

#### class `TSizeConstraints` *(line 43)*

- **Kế thừa**: `TObject`

```pascal
  TSizeConstraints = class
    private FMinWidth: Int32;
    private FMinHeight: Int32;
    private FMaxWidth: Int32;
    private FMaxHeight: Int32;
    public property MinWidth: Int32 read FMinWidth write FMinWidth;
    public property MinHeight: Int32 read FMinHeight write FMinHeight;
    public property MaxWidth: Int32 read FMaxWidth write FMaxWidth;
    public property MaxHeight: Int32 read FMaxHeight write FMaxHeight;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MinWidth` | `Int32` | `read / write` |  |
| `MinHeight` | `Int32` | `read / write` |  |
| `MaxWidth` | `Int32` | `read / write` |  |
| `MaxHeight` | `Int32` | `read / write` |  |

**Mẫu sử dụng (`TSizeConstraints`):**
```pascal
uses gui.controls;
var
  Obj: TSizeConstraints;
begin
  Obj := TSizeConstraints.Create();
  try
    Obj.MinWidth := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TControl` *(line 56)*

- **Kế thừa**: `TComponent`

```pascal
  TControl = class(TComponent)
    private FParent: TWinControl;
    private FLeft: Int32;
    private FTop: Int32;
    private FWidth: Int32;
    private FHeight: Int32;
    private FAlign: TAlign;
    private FAnchors: TAnchors;
    private FRightMargin: Int32;
    private FBottomMargin: Int32;
    private FVisible: Boolean;
    private FEnabled: Boolean;
    private FCaption: string;
    private FColor: TColor;
    private FFont: TFont;
    private FParentFont: Boolean;
    private FConstraints: TSizeConstraints;
    private FCursor: TCursor;
    private FCursorId: UInt64;
    private FHint: string;
    private FShowHint: Boolean;
    private FAccessibleName: string;
    private FAccessibleRole: TAccessibleRole;
    private FValidationError: string;
    private FOnClick: TNotifyEvent;
    private FOnResize: TNotifyEvent;
    private FOnMouseDown: TMouseEvent;
    private FOnMouseMove: TMouseMoveEvent;
    private FOnMouseUp: TMouseEvent;
    private FOnMouseLeave: TNotifyEvent;
    private procedure HandleFontChanged(Sender: TObject);
    private procedure SetCursor(AValue: TCursor);
    protected procedure SetParent(AValue: TWinControl); virtual;
    protected procedure SetLeft(AValue: Int32); virtual;
    protected procedure SetTop(AValue: Int32); virtual;
    protected procedure SetWidth(AValue: Int32); virtual;
    protected procedure SetHeight(AValue: Int32); virtual;
    protected procedure SetAlign(AValue: TAlign); virtual;
    protected procedure SetVisible(AValue: Boolean); virtual;
    protected procedure SetEnabled(AValue: Boolean); virtual;
    protected procedure SetCaption(const AValue: string); virtual;
    protected function GetCaption(): string; virtual;
    protected procedure SetColor(AValue: TColor); virtual;
    protected procedure SetHint(const AValue: string); virtual;
    protected procedure SetShowHint(AValue: Boolean); virtual;
    protected procedure SetAccessibleName(const AValue: string); virtual;
    protected procedure SetAccessibleRole(AValue: TAccessibleRole); virtual;
    protected procedure SyncHintToHandle(); virtual;
    protected procedure UpdateMargins(); virtual;
    protected procedure ApplyFontToHandle(); virtual;
    protected procedure UpdatePhysicalBounds(); virtual;
    protected procedure NotifyParentModalResult(ARes: Int32);
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); virtual;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); virtual;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); virtual;
    protected procedure DoMouseLeave(); virtual;
    protected procedure DoResize(); virtual;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function EffectiveDpi(): UInt32; virtual;
    public function ScaleValue(AValue: Int32): Int32;
    public function UnscaleValue(AValue: Int32): Int32;
    public procedure SyncLogicalBoundsFromPhysical(APhysL: Int32; APhysT: Int32; APhysW: Int32; APhysH: Int32);
    public function GetValidationValue(): string; virtual;
    public procedure SetValidationError(const AMsg: string); virtual;
    public procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); virtual;
    public procedure Invalidate(); virtual;
    public procedure Update(); virtual;
    public procedure Click(); virtual;
    public procedure BringToFront(); virtual;
    public procedure SendToBack(); virtual;
    public property Parent: TWinControl read FParent write SetParent;
    public property Left: Int32 read FLeft write SetLeft;
    public property Top: Int32 read FTop write SetTop;
    public property Width: Int32 read FWidth write SetWidth;
    public property Height: Int32 read FHeight write SetHeight;
    public property Align: TAlign read FAlign write SetAlign;
    public property Anchors: TAnchors read FAnchors write FAnchors;
    public property Visible: Boolean read FVisible write SetVisible;
    public property Enabled: Boolean read FEnabled write SetEnabled;
    public property Caption: string read GetCaption write SetCaption;
    public property Text: string read GetCaption write SetCaption;
    public property Color: TColor read FColor write SetColor;
    public property Font: TFont read FFont;
    public property ParentFont: Boolean read FParentFont write FParentFont;
    public property Constraints: TSizeConstraints read FConstraints;
    public property Cursor: TCursor read FCursor write SetCursor;
    public property CursorId: UInt64 read FCursorId write FCursorId;
    public property Hint: string read FHint write SetHint;
    public property ShowHint: Boolean read FShowHint write SetShowHint;
    public property AccessibleName: string read FAccessibleName write SetAccessibleName;
    public property AccessibleRole: TAccessibleRole read FAccessibleRole write SetAccessibleRole;
    public property ValidationError: string read FValidationError write SetValidationError;
    public property OnClick: TNotifyEvent read FOnClick write FOnClick;
    public property OnResize: TNotifyEvent read FOnResize write FOnResize;
    public property OnMouseDown: TMouseEvent read FOnMouseDown write FOnMouseDown;
    public property OnMouseMove: TMouseMoveEvent read FOnMouseMove write FOnMouseMove;
    public property OnMouseUp: TMouseEvent read FOnMouseUp write FOnMouseUp;
    public property OnMouseLeave: TNotifyEvent read FOnMouseLeave write FOnMouseLeave;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Parent` | `TWinControl` | `read / write` |  |
| `Left` | `Int32` | `read / write` |  |
| `Top` | `Int32` | `read / write` |  |
| `Width` | `Int32` | `read / write` |  |
| `Height` | `Int32` | `read / write` |  |
| `Align` | `TAlign` | `read / write` |  |
| `Anchors` | `TAnchors` | `read / write` |  |
| `Visible` | `Boolean` | `read / write` |  |
| `Enabled` | `Boolean` | `read / write` |  |
| `Caption` | `string` | `read / write` |  |
| `Text` | `string` | `read / write` |  |
| `Color` | `TColor` | `read / write` |  |
| `Font` | `TFont` | `read` |  |
| `ParentFont` | `Boolean` | `read / write` |  |
| `Constraints` | `TSizeConstraints` | `read` |  |
| `Cursor` | `TCursor` | `read / write` |  |
| `CursorId` | `UInt64` | `read / write` |  |
| `Hint` | `string` | `read / write` |  |
| `ShowHint` | `Boolean` | `read / write` |  |
| `AccessibleName` | `string` | `read / write` |  |
| `AccessibleRole` | `TAccessibleRole` | `read / write` |  |
| `ValidationError` | `string` | `read / write` |  |
| `OnClick` | `TNotifyEvent` | `read / write` |  |
| `OnResize` | `TNotifyEvent` | `read / write` |  |
| `OnMouseDown` | `TMouseEvent` | `read / write` |  |
| `OnMouseMove` | `TMouseMoveEvent` | `read / write` |  |
| `OnMouseUp` | `TMouseEvent` | `read / write` |  |
| `OnMouseLeave` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure HandleFontChanged(Sender: TObject);` | *(L87)* |
| `private` | `procedure SetCursor(AValue: TCursor);` | *(L88)* |
| `protected` | `procedure SetParent(AValue: TWinControl); virtual;` | *(L90)* |
| `protected` | `procedure SetLeft(AValue: Int32); virtual;` | *(L91)* |
| `protected` | `procedure SetTop(AValue: Int32); virtual;` | *(L92)* |
| `protected` | `procedure SetWidth(AValue: Int32); virtual;` | *(L93)* |
| `protected` | `procedure SetHeight(AValue: Int32); virtual;` | *(L94)* |
| `protected` | `procedure SetAlign(AValue: TAlign); virtual;` | *(L95)* |
| `protected` | `procedure SetVisible(AValue: Boolean); virtual;` | *(L96)* |
| `protected` | `procedure SetEnabled(AValue: Boolean); virtual;` | *(L97)* |
| `protected` | `procedure SetCaption(const AValue: string); virtual;` | *(L98)* |
| `protected` | `function GetCaption(): string; virtual;` | *(L99)* |
| `protected` | `procedure SetColor(AValue: TColor); virtual;` | *(L100)* |
| `protected` | `procedure SetHint(const AValue: string); virtual;` | *(L101)* |
| `protected` | `procedure SetShowHint(AValue: Boolean); virtual;` | *(L102)* |
| `protected` | `procedure SetAccessibleName(const AValue: string); virtual;` | *(L103)* |
| `protected` | `procedure SetAccessibleRole(AValue: TAccessibleRole); virtual;` | *(L104)* |
| `protected` | `procedure SyncHintToHandle(); virtual;` | *(L105)* |
| `protected` | `procedure UpdateMargins(); virtual;` | *(L106)* |
| `protected` | `procedure ApplyFontToHandle(); virtual;` | *(L107)* |
| `protected` | `procedure UpdatePhysicalBounds(); virtual;` | *(L108)* |
| `protected` | `procedure NotifyParentModalResult(ARes: Int32);` | *(L109)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); virtual;` | *(L110)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); virtual;` | *(L111)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); virtual;` | *(L112)* |
| `protected` | `procedure DoMouseLeave(); virtual;` | *(L113)* |
| `protected` | `procedure DoResize(); virtual;` | *(L114)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L116)* |
| `public` | `procedure Destroy(); override;` | *(L117)* |
| `public` | `function EffectiveDpi(): UInt32; virtual;` | *(L118)* |
| `public` | `function ScaleValue(AValue: Int32): Int32;` | *(L119)* |
| `public` | `function UnscaleValue(AValue: Int32): Int32;` | *(L120)* |
| `public` | `procedure SyncLogicalBoundsFromPhysical(APhysL: Int32; APhysT: Int32; APhysW: Int32; APhysH: Int32);` | *(L121)* |
| `public` | `function GetValidationValue(): string; virtual;` | *(L122)* |
| `public` | `procedure SetValidationError(const AMsg: string); virtual;` | *(L123)* |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); virtual;` | *(L124)* |
| `public` | `procedure Invalidate(); virtual;` | *(L125)* |
| `public` | `procedure Update(); virtual;` | *(L126)* |
| `public` | `procedure Click(); virtual;` | *(L127)* |
| `public` | `procedure BringToFront(); virtual;` | *(L128)* |
| `public` | `procedure SendToBack(); virtual;` | *(L129)* |

**Mẫu sử dụng (`TControl`):**
```pascal
uses gui.controls;
var
  Obj: TControl;
begin
  Obj := TControl.Create(AAOwner);
  try
    { Obj.Parent: TWinControl }
    Res := Obj.EffectiveDpi();
  finally
    Obj.Free();
  end;
end.
```

#### class `TWinControl` *(line 160)*

- **Kế thừa**: `TControl`

```pascal
  TWinControl = class(TControl)
    private FHandle: Pointer;
    private FControls: array of gui.controls.TControl;
    private FCurrentDpi: UInt32;
    private FDoubleBuffered: Boolean;
    private FCustomPaint: Boolean;
    private FTrackingLeave: Boolean;
    private FModalResult: Int32;
    private FCanvas: TCanvas;
    private FOnPaint: TNotifyEvent;
    private FOnKeyDown: TKeyEvent;
    private FOnMouseWheel: TMouseWheelEvent;
    private FAcceptDropFiles: Boolean;
    private FOnDropFiles: TDropFilesEvent;
    private FOldDropProc: Pointer;
    private FCreatingHandle: Boolean;
    private FSkipGdiErase: Boolean;
    private FRealigning: Boolean;
    private FTabStop: Boolean;
    private FTabStopSet: Boolean;
    private FTabOrder: Int32;
    private FFocused: Boolean;
    private FOnEnter: TNotifyEvent;
    private FOnExit: TNotifyEvent;
    private FOnDblClick: TNotifyEvent;
    private procedure InsertControl(ACtrl: TControl);
    private procedure RemoveControl(ACtrl: TControl);
    private procedure SetAcceptDropFiles(AValue: Boolean);
    private procedure SetTabStop(AValue: Boolean);
    private procedure SetTabOrder(AValue: Int32);
    private function GetFocused(): Boolean;
    private procedure ApplyTabStopStyle();
    private procedure SyncAccessibleToHandle();
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); virtual;
    protected procedure AfterCreateHandle(); virtual;
    protected procedure CreateHandle(); virtual;
    protected procedure RecreateFont();
    protected procedure ApplyFontToHandle(); override;
    protected procedure UpdatePhysicalBounds(); override;
    protected procedure SyncHintToHandle(); override;
    protected procedure SetParent(AValue: TWinControl); override;
    protected procedure SetVisible(AValue: Boolean); override;
    protected procedure SetEnabled(AValue: Boolean); override;
    protected procedure SetCaption(const AValue: string); override;
    protected function GetCaption(): string; override;
    protected procedure SetAccessibleName(const AValue: string); override;
    protected procedure SetAccessibleRole(AValue: TAccessibleRole); override;
    protected function GetClientWidth(): Int32; virtual;
    protected function GetClientHeight(): Int32; virtual;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); virtual;
    protected procedure HandleNotify(ANm: PNMHdr); virtual;
    protected function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; virtual;
    protected function HandleDrawItem(ADis: PDrawItemStruct): Boolean; virtual;
    protected function HandleMeasureItem(AMis: PMeasureItemStruct): Boolean; virtual;
    protected procedure HandleHScroll(); virtual;
    protected procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); virtual;
    protected procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); virtual;
    protected procedure HandleTimer(ATimerId: UInt64); virtual;
    protected procedure HandleContextMenu(AXScreen: Int32; AYScreen: Int32); virtual;
    protected procedure HandleKeyDown(AVKey: UInt16); virtual;
    protected procedure HandleChar(ACh: UInt16); virtual;
    protected procedure DoEnter(); virtual;
    protected procedure DoExit(); virtual;
    protected procedure DoDblClick(AX: Int32; AY: Int32); virtual;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); virtual;
    protected procedure HandleDropFiles(AHDrop: Pointer); virtual;
    protected procedure HandleCaptureChanged(); virtual;
    protected function HandleCloseQuery(): Boolean; virtual;
    protected procedure HandleDestroy(); virtual;
    protected procedure DoPaint(); virtual;
    protected procedure ChangeScale(ANewDpi: UInt32); virtual;
    protected procedure DoDpiChanged(ANewDpi: UInt32); virtual;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function EffectiveDpi(): UInt32; override;
    public function CanHandleMouseWheel(): Boolean; virtual;
    public function HandleNeeded(): Pointer;
    public function SetBoundsDeferred(var AHDwp: Pointer; ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32): Boolean;
    public procedure Realign(); virtual;
    public procedure SyncTabOrder();
    public procedure SetFocus(); virtual;
    public procedure Invalidate(); override;
    public procedure Update(); override;
    public procedure Refresh(); virtual;
    public procedure BringToFront(); override;
    public procedure SendToBack(); override;
    public function ControlCount(): Int32;
    public function GetControl(AIndex: Int32): TControl;
    protected property CustomPaint: Boolean read FCustomPaint write FCustomPaint;
    public property Handle: Pointer read HandleNeeded;
    public property CurrentDpi: UInt32 read FCurrentDpi write FCurrentDpi;
    public property ClientWidth: Int32 read GetClientWidth;
    public property ClientHeight: Int32 read GetClientHeight;
    public property DoubleBuffered: Boolean read FDoubleBuffered write FDoubleBuffered;
    public property ModalResult: Int32 read FModalResult write FModalResult;
    public property Canvas: TCanvas read FCanvas;
    public property OnPaint: TNotifyEvent read FOnPaint write FOnPaint;
    public property OnKeyDown: TKeyEvent read FOnKeyDown write FOnKeyDown;
    public property OnMouseWheel: TMouseWheelEvent read FOnMouseWheel write FOnMouseWheel;
    public property AcceptDropFiles: Boolean read FAcceptDropFiles write SetAcceptDropFiles;
    public property OnDropFiles: TDropFilesEvent read FOnDropFiles write FOnDropFiles;
    public property SkipGdiErase: Boolean read FSkipGdiErase write FSkipGdiErase;
    public property TabStop: Boolean read FTabStop write SetTabStop;
    public property TabOrder: Int32 read FTabOrder write SetTabOrder;
    public property Focused: Boolean read GetFocused;
    public property OnEnter: TNotifyEvent read FOnEnter write FOnEnter;
    public property OnExit: TNotifyEvent read FOnExit write FOnExit;
    public property OnDblClick: TNotifyEvent read FOnDblClick write FOnDblClick;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `CustomPaint` | `Boolean` | `read / write` |  |
| `Handle` | `Pointer` | `read` |  |
| `CurrentDpi` | `UInt32` | `read / write` |  |
| `ClientWidth` | `Int32` | `read` |  |
| `ClientHeight` | `Int32` | `read` |  |
| `DoubleBuffered` | `Boolean` | `read / write` |  |
| `ModalResult` | `Int32` | `read / write` |  |
| `Canvas` | `TCanvas` | `read` |  |
| `OnPaint` | `TNotifyEvent` | `read / write` |  |
| `OnKeyDown` | `TKeyEvent` | `read / write` |  |
| `OnMouseWheel` | `TMouseWheelEvent` | `read / write` |  |
| `AcceptDropFiles` | `Boolean` | `read / write` |  |
| `OnDropFiles` | `TDropFilesEvent` | `read / write` |  |
| `SkipGdiErase` | `Boolean` | `read / write` |  |
| `TabStop` | `Boolean` | `read / write` |  |
| `TabOrder` | `Int32` | `read / write` |  |
| `Focused` | `Boolean` | `read` |  |
| `OnEnter` | `TNotifyEvent` | `read / write` |  |
| `OnExit` | `TNotifyEvent` | `read / write` |  |
| `OnDblClick` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure InsertControl(ACtrl: TControl);` | *(L186)* |
| `private` | `procedure RemoveControl(ACtrl: TControl);` | *(L187)* |
| `private` | `procedure SetAcceptDropFiles(AValue: Boolean);` | *(L188)* |
| `private` | `procedure SetTabStop(AValue: Boolean);` | *(L189)* |
| `private` | `procedure SetTabOrder(AValue: Int32);` | *(L190)* |
| `private` | `function GetFocused(): Boolean;` | *(L191)* |
| `private` | `procedure ApplyTabStopStyle();` | *(L192)* |
| `private` | `procedure SyncAccessibleToHandle();` | *(L193)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); virtual;` | *(L195)* |
| `protected` | `procedure AfterCreateHandle(); virtual;` | *(L197)* |
| `protected` | `procedure CreateHandle(); virtual;` | *(L198)* |
| `protected` | `procedure RecreateFont();` | *(L199)* |
| `protected` | `procedure ApplyFontToHandle(); override;` | *(L200)* |
| `protected` | `procedure UpdatePhysicalBounds(); override;` | *(L201)* |
| `protected` | `procedure SyncHintToHandle(); override;` | *(L202)* |
| `protected` | `procedure SetParent(AValue: TWinControl); override;` | *(L203)* |
| `protected` | `procedure SetVisible(AValue: Boolean); override;` | *(L204)* |
| `protected` | `procedure SetEnabled(AValue: Boolean); override;` | *(L205)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L206)* |
| `protected` | `function GetCaption(): string; override;` | *(L207)* |
| `protected` | `procedure SetAccessibleName(const AValue: string); override;` | *(L208)* |
| `protected` | `procedure SetAccessibleRole(AValue: TAccessibleRole); override;` | *(L209)* |
| `protected` | `function GetClientWidth(): Int32; virtual;` | *(L210)* |
| `protected` | `function GetClientHeight(): Int32; virtual;` | *(L211)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); virtual;` | *(L212)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); virtual;` | *(L213)* |
| `protected` | `function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; virtual;` | *(L214)* |
| `protected` | `function HandleDrawItem(ADis: PDrawItemStruct): Boolean; virtual;` | *(L215)* |
| `protected` | `function HandleMeasureItem(AMis: PMeasureItemStruct): Boolean; virtual;` | *(L216)* |
| `protected` | `procedure HandleHScroll(); virtual;` | *(L217)* |
| `protected` | `procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); virtual;` | *(L218)* |
| `protected` | `procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); virtual;` | *(L219)* |
| `protected` | `procedure HandleTimer(ATimerId: UInt64); virtual;` | *(L220)* |
| `protected` | `procedure HandleContextMenu(AXScreen: Int32; AYScreen: Int32); virtual;` | *(L221)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); virtual;` | *(L222)* |
| `protected` | `procedure HandleChar(ACh: UInt16); virtual;` | *(L223)* |
| `protected` | `procedure DoEnter(); virtual;` | *(L224)* |
| `protected` | `procedure DoExit(); virtual;` | *(L225)* |
| `protected` | `procedure DoDblClick(AX: Int32; AY: Int32); virtual;` | *(L226)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); virtual;` | *(L227)* |
| `protected` | `procedure HandleDropFiles(AHDrop: Pointer); virtual;` | *(L228)* |
| `protected` | `procedure HandleCaptureChanged(); virtual;` | *(L229)* |
| `protected` | `function HandleCloseQuery(): Boolean; virtual;` | *(L230)* |
| `protected` | `procedure HandleDestroy(); virtual;` | *(L231)* |
| `protected` | `procedure DoPaint(); virtual;` | *(L232)* |
| `protected` | `procedure ChangeScale(ANewDpi: UInt32); virtual;` | *(L233)* |
| `protected` | `procedure DoDpiChanged(ANewDpi: UInt32); virtual;` | *(L234)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L237)* |
| `public` | `procedure Destroy(); override;` | *(L238)* |
| `public` | `function EffectiveDpi(): UInt32; override;` | *(L239)* |
| `public` | `function CanHandleMouseWheel(): Boolean; virtual;` | *(L240)* |
| `public` | `function HandleNeeded(): Pointer;` | *(L241)* |
| `public` | `function SetBoundsDeferred(var AHDwp: Pointer; ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32): Boolean;` | *(L242)* |
| `public` | `procedure Realign(); virtual;` | *(L243)* |
| `public` | `procedure SyncTabOrder();` | *(L244)* |
| `public` | `procedure SetFocus(); virtual;` | *(L245)* |
| `public` | `procedure Invalidate(); override;` | *(L246)* |
| `public` | `procedure Update(); override;` | *(L247)* |
| `public` | `procedure Refresh(); virtual;` | *(L248)* |
| `public` | `procedure BringToFront(); override;` | *(L249)* |
| `public` | `procedure SendToBack(); override;` | *(L250)* |
| `public` | `function ControlCount(): Int32;` | *(L251)* |
| `public` | `function GetControl(AIndex: Int32): TControl;` | *(L252)* |

**Mẫu sử dụng (`TWinControl`):**
```pascal
uses gui.controls;
var
  Obj: TWinControl;
begin
  Obj := TWinControl.Create(AAOwner);
  try
    Obj.CurrentDpi := 0;
    Res := Obj.EffectiveDpi();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function AccessibleRoleToMsaa(ARole: TAccessibleRole): Int32;` | `Res := AccessibleRoleToMsaa(AARole);` | *(L274)* |
| `procedure EnsureGuiInitialized();` | `EnsureGuiInitialized();` | *(L276)* |
| `procedure SetAppNotifyHook(AHook: TAppNotifyHook);` | `SetAppNotifyHook(AAHook);` | *(L277)* |
| `function FindWinControl(AHwnd: Pointer): TWinControl;` | `Res := FindWinControl(AAHwnd);` | *(L278)* |
| `function GetMainFormHwnd(): Pointer;` | `Res := GetMainFormHwnd();` | *(L279)* |
| `procedure SetMainFormHwnd(AHwnd: Pointer);` | `SetMainFormHwnd(AAHwnd);` | *(L280)* |
| `procedure IncOpenTopLevelForms();` | `IncOpenTopLevelForms();` | *(L281)* |
| `procedure DecOpenTopLevelForms();` | `DecOpenTopLevelForms();` | *(L282)* |
| `function GetOpenTopLevelForms(): Int32;` | `Res := GetOpenTopLevelForms();` | *(L283)* |
| `function LoadAppExeIcon(ASmall: Boolean): Pointer;` | `Res := LoadAppExeIcon(True);` | *(L284)* |
| `function DispatchMouseWheelMessage(var AMsg: TMsg): Boolean;` | `Res := DispatchMouseWheelMessage(OutAMsg);` | *(L285)* |

---

## Unit `gui.menus`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.menus.pas`
- **Uses**: `gui.win32,gui.classes`

> GUI Menus - Object Pascal TMenuItem, TMainMenu & TPopupMenu

### Cây kế thừa Class
```text
TComponent
  `-- TMenuItem
TComponent
  `-- TMainMenu
TComponent
  `-- TPopupMenu
```

#### class `TMenuItem` *(line 13)*

- **Kế thừa**: `TComponent`

```pascal
  TMenuItem = class(TComponent)
    private FCaption: string;
    private FChecked: Boolean;
    private FEnabled: Boolean;
    private FCommandId: UInt32;
    private FPopupHandle: Pointer;
    private FParentMenuHandle: Pointer;
    private FChildren: array of gui.menus.TMenuItem;
    private FOnClick: TNotifyEvent;
    private procedure SetChecked(AValue: Boolean);
    private procedure SetEnabled(AValue: Boolean);
    public constructor Create(AOwner: TComponent); override;
    public function AddItem(const ACaption: string; AOnClick: TNotifyEvent = <default>): TMenuItem;
    public function AddSubMenu(const ACaption: string): TMenuItem;
    public procedure AddSeparator();
    public function FindByCommand(ACmdId: UInt32): TMenuItem;
    public procedure Click();
    public property Caption: string read FCaption write FCaption;
    public property Checked: Boolean read FChecked write SetChecked;
    public property Enabled: Boolean read FEnabled write SetEnabled;
    public property CommandId: UInt32 read FCommandId;
    public property PopupHandle: Pointer read FPopupHandle;
    public property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Caption` | `string` | `read / write` |  |
| `Checked` | `Boolean` | `read / write` |  |
| `Enabled` | `Boolean` | `read / write` |  |
| `CommandId` | `UInt32` | `read` |  |
| `PopupHandle` | `Pointer` | `read` |  |
| `OnClick` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetChecked(AValue: Boolean);` | *(L23)* |
| `private` | `procedure SetEnabled(AValue: Boolean);` | *(L24)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L26)* |
| `public` | `function AddItem(const ACaption: string; AOnClick: TNotifyEvent = <default>): TMenuItem;` | *(L27)* |
| `public` | `function AddSubMenu(const ACaption: string): TMenuItem;` | *(L28)* |
| `public` | `procedure AddSeparator();` | *(L29)* |
| `public` | `function FindByCommand(ACmdId: UInt32): TMenuItem;` | *(L30)* |
| `public` | `procedure Click();` | *(L31)* |

**Mẫu sử dụng (`TMenuItem`):**
```pascal
uses gui.menus;
var
  Obj: TMenuItem;
begin
  Obj := TMenuItem.Create(AAOwner);
  try
    Obj.Caption := '...';
    Res := Obj.AddItem('...', AAOnClick);
  finally
    Obj.Free();
  end;
end.
```

#### class `TMainMenu` *(line 40)*

- **Kế thừa**: `TComponent`

```pascal
  TMainMenu = class(TComponent)
    private FHandle: Pointer;
    private FRootItems: array of gui.menus.TMenuItem;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddMenu(const ACaption: string): TMenuItem;
    public function FindByCommand(ACmdId: UInt32): TMenuItem;
    public function DispatchCommand(ACmdId: UInt32): Boolean;
    public property Handle: Pointer read FHandle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Handle` | `Pointer` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L45)* |
| `public` | `procedure Destroy(); override;` | *(L46)* |
| `public` | `function AddMenu(const ACaption: string): TMenuItem;` | *(L47)* |
| `public` | `function FindByCommand(ACmdId: UInt32): TMenuItem;` | *(L48)* |
| `public` | `function DispatchCommand(ACmdId: UInt32): Boolean;` | *(L49)* |

**Mẫu sử dụng (`TMainMenu`):**
```pascal
uses gui.menus;
var
  Obj: TMainMenu;
begin
  Obj := TMainMenu.Create(AAOwner);
  try
    { Doc thuoc tinh: Obj.Handle (: Pointer) }
    Res := Obj.AddMenu('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TPopupMenu` *(line 53)*

- **Kế thừa**: `TComponent`

```pascal
  TPopupMenu = class(TComponent)
    private FHandle: Pointer;
    private FRootItems: array of gui.menus.TMenuItem;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddItem(const ACaption: string; AOnClick: TNotifyEvent = <default>): TMenuItem;
    public procedure AddSeparator();
    public procedure Popup(AOwnerHwnd: Pointer; AX: Int32; AY: Int32);
    public function DispatchCommand(ACmdId: UInt32): Boolean;
    public property Handle: Pointer read FHandle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Handle` | `Pointer` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L58)* |
| `public` | `procedure Destroy(); override;` | *(L59)* |
| `public` | `function AddItem(const ACaption: string; AOnClick: TNotifyEvent = <default>): TMenuItem;` | *(L60)* |
| `public` | `procedure AddSeparator();` | *(L61)* |
| `public` | `procedure Popup(AOwnerHwnd: Pointer; AX: Int32; AY: Int32);` | *(L62)* |
| `public` | `function DispatchCommand(ACmdId: UInt32): Boolean;` | *(L63)* |

**Mẫu sử dụng (`TPopupMenu`):**
```pascal
uses gui.menus;
var
  Obj: TPopupMenu;
begin
  Obj := TPopupMenu.Create(AAOwner);
  try
    { Doc thuoc tinh: Obj.Handle (: Pointer) }
    Res := Obj.AddItem('...', AAOnClick);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.stdctrls`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.stdctrls.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.menus`

> GUI StdCtrls - Object Pascal Standard Controls: TLabel, TButton, TCheckBox, TRadioButton, TGroupBox, TEdit, TMemo, TListBox, TComboBox, TScrollBar, TStaticText

### Cây kế thừa Class
```text
TWinControl
  `-- TLabel
TWinControl
  `-- TButton
      |-- TSplitButton
      `-- TCommandLink
TWinControl
  `-- TCheckBox
TWinControl
  `-- TRadioButton
TWinControl
  `-- TGroupBox
TWinControl
  `-- TEdit
TWinControl
  `-- TMemo
TStringItems
  `-- TListBoxItems
TWinControl
  `-- TListBox
TStringItems
  `-- TComboBoxItems
TWinControl
  `-- TComboBox
TWinControl
  `-- TScrollBar
TWinControl
  `-- TStaticText
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TComboBoxStyle = (csDropDown, csSimple, csDropDownList);
  TScrollBarKind = (sbHorizontal, sbVertical);
  TStaticBorderStyle = (sbsNone, sbsSingle, sbsSunken);
```

#### class `TLabel` *(line 22)*

- **Kế thừa**: `TWinControl`

```pascal
  TLabel = class(TWinControl)
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L24)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L27)* |

**Mẫu sử dụng (`TLabel`):**
```pascal
uses gui.stdctrls;
var
  Obj: TLabel;
begin
  Obj := TLabel.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TButton` *(line 30)*

- **Kế thừa**: `TWinControl`

```pascal
  TButton = class(TWinControl)
    private FDefault: Boolean;
    private FCancel: Boolean;
    private FModalResult: Int32;
    private FElevationRequired: Boolean;
    private procedure SetDefault(AValue: Boolean);
    private procedure SetElevationRequired(AValue: Boolean);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Click(); override;
    public property Default: Boolean read FDefault write SetDefault;
    public property Cancel: Boolean read FCancel write FCancel;
    public property ModalResult: Int32 read FModalResult write FModalResult;
    public property ElevationRequired: Boolean read FElevationRequired write SetElevationRequired;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Default` | `Boolean` | `read / write` |  |
| `Cancel` | `Boolean` | `read / write` |  |
| `ModalResult` | `Int32` | `read / write` |  |
| `ElevationRequired` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetDefault(AValue: Boolean);` | *(L36)* |
| `private` | `procedure SetElevationRequired(AValue: Boolean);` | *(L37)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L39)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L41)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L42)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L44)* |
| `public` | `procedure Click(); override;` | *(L45)* |

**Mẫu sử dụng (`TButton`):**
```pascal
uses gui.stdctrls;
var
  Obj: TButton;
begin
  Obj := TButton.Create(AAOwner);
  try
    Obj.Default := True;
    Obj.Click();
  finally
    Obj.Free();
  end;
end.
```

#### class `TSplitButton` *(line 52)*

- **Kế thừa**: `TButton`

```pascal
  TSplitButton = class(TButton)
    private FDropDownMenu: TPopupMenu;
    private FOnDropDown: TNotifyEvent;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public property DropDownMenu: TPopupMenu read FDropDownMenu write FDropDownMenu;
    public property OnDropDown: TNotifyEvent read FOnDropDown write FOnDropDown;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `DropDownMenu` | `TPopupMenu` | `read / write` |  |
| `OnDropDown` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L57)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L59)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L61)* |

**Mẫu sử dụng (`TSplitButton`):**
```pascal
uses gui.stdctrls;
var
  Obj: TSplitButton;
begin
  Obj := TSplitButton.Create(AAOwner);
  try
    { Obj.DropDownMenu: TPopupMenu }
  finally
    Obj.Free();
  end;
end.
```

#### class `TCommandLink` *(line 66)*

- **Kế thừa**: `TButton`

```pascal
  TCommandLink = class(TButton)
    private FNote: string;
    private procedure SetNote(const AValue: string);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    public constructor Create(AOwner: TComponent); override;
    public property Note: string read FNote write SetNote;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Note` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetNote(const AValue: string);` | *(L69)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L71)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L73)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L75)* |

**Mẫu sử dụng (`TCommandLink`):**
```pascal
uses gui.stdctrls;
var
  Obj: TCommandLink;
begin
  Obj := TCommandLink.Create(AAOwner);
  try
    Obj.Note := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TCheckBox` *(line 79)*

- **Kế thừa**: `TWinControl`

```pascal
  TCheckBox = class(TWinControl)
    private FChecked: Boolean;
    private function GetChecked(): Boolean;
    private procedure SetChecked(AValue: Boolean);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public property Checked: Boolean read GetChecked write SetChecked;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Checked` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetChecked(): Boolean;` | *(L82)* |
| `private` | `procedure SetChecked(AValue: Boolean);` | *(L83)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L85)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L87)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L88)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L90)* |

**Mẫu sử dụng (`TCheckBox`):**
```pascal
uses gui.stdctrls;
var
  Obj: TCheckBox;
begin
  Obj := TCheckBox.Create(AAOwner);
  try
    Obj.Checked := True;
  finally
    Obj.Free();
  end;
end.
```

#### class `TRadioButton` *(line 94)*

- **Kế thừa**: `TWinControl`

```pascal
  TRadioButton = class(TWinControl)
    private FChecked: Boolean;
    private FGroupStart: Boolean;
    private function GetChecked(): Boolean;
    private procedure SetChecked(AValue: Boolean);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public property Checked: Boolean read GetChecked write SetChecked;
    public property GroupStart: Boolean read FGroupStart write FGroupStart;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Checked` | `Boolean` | `read / write` |  |
| `GroupStart` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetChecked(): Boolean;` | *(L98)* |
| `private` | `procedure SetChecked(AValue: Boolean);` | *(L99)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L101)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L103)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L104)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L106)* |

**Mẫu sử dụng (`TRadioButton`):**
```pascal
uses gui.stdctrls;
var
  Obj: TRadioButton;
begin
  Obj := TRadioButton.Create(AAOwner);
  try
    Obj.Checked := True;
  finally
    Obj.Free();
  end;
end.
```

#### class `TGroupBox` *(line 111)*

- **Kế thừa**: `TWinControl`

```pascal
  TGroupBox = class(TWinControl)
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L113)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L116)* |

**Mẫu sử dụng (`TGroupBox`):**
```pascal
uses gui.stdctrls;
var
  Obj: TGroupBox;
begin
  Obj := TGroupBox.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TEdit` *(line 119)*

- **Kế thừa**: `TWinControl`

```pascal
  TEdit = class(TWinControl)
    private FReadOnly: Boolean;
    private FMaxLength: Int32;
    private FPasswordChar: string;
    private FTextHint: string;
    private FOnChange: TNotifyEvent;
    private procedure SetReadOnly(AValue: Boolean);
    private procedure SetMaxLength(AValue: Int32);
    private procedure SetTextHint(const AValue: string);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public function GetValidationValue(): string; override;
    public procedure Clear();
    public procedure SelectAll();
    public property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    public property MaxLength: Int32 read FMaxLength write SetMaxLength;
    public property PasswordChar: string read FPasswordChar write FPasswordChar;
    public property TextHint: string read FTextHint write SetTextHint;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ReadOnly` | `Boolean` | `read / write` |  |
| `MaxLength` | `Int32` | `read / write` |  |
| `PasswordChar` | `string` | `read / write` |  |
| `TextHint` | `string` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetReadOnly(AValue: Boolean);` | *(L126)* |
| `private` | `procedure SetMaxLength(AValue: Int32);` | *(L127)* |
| `private` | `procedure SetTextHint(const AValue: string);` | *(L128)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L130)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L132)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L133)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L135)* |
| `public` | `function GetValidationValue(): string; override;` | *(L136)* |
| `public` | `procedure Clear();` | *(L137)* |
| `public` | `procedure SelectAll();` | *(L138)* |

**Mẫu sử dụng (`TEdit`):**
```pascal
uses gui.stdctrls;
var
  Obj: TEdit;
begin
  Obj := TEdit.Create(AAOwner);
  try
    Obj.ReadOnly := True;
    Res := Obj.GetValidationValue();
  finally
    Obj.Free();
  end;
end.
```

#### class `TMemo` *(line 146)*

- **Kế thừa**: `TWinControl`

```pascal
  TMemo = class(TWinControl)
    private FReadOnly: Boolean;
    private FWordWrap: Boolean;
    private FOnChange: TNotifyEvent;
    private procedure SetReadOnly(AValue: Boolean);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public function GetValidationValue(): string; override;
    public procedure Clear();
    public procedure Append(const ALine: string);
    public procedure SelectAll();
    public property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    public property WordWrap: Boolean read FWordWrap write FWordWrap;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ReadOnly` | `Boolean` | `read / write` |  |
| `WordWrap` | `Boolean` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetReadOnly(AValue: Boolean);` | *(L151)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L153)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L155)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L157)* |
| `public` | `function GetValidationValue(): string; override;` | *(L158)* |
| `public` | `procedure Clear();` | *(L159)* |
| `public` | `procedure Append(const ALine: string);` | *(L160)* |
| `public` | `procedure SelectAll();` | *(L161)* |

**Mẫu sử dụng (`TMemo`):**
```pascal
uses gui.stdctrls;
var
  Obj: TMemo;
begin
  Obj := TMemo.Create(AAOwner);
  try
    Obj.ReadOnly := True;
    Res := Obj.GetValidationValue();
  finally
    Obj.Free();
  end;
end.
```

#### class `TListBoxItems` *(line 168)*

- **Kế thừa**: `TStringItems`

```pascal
  TListBoxItems = class(TStringItems)
    private FListBox: TListBox;
    public constructor Create(AListBox: TListBox);
    public procedure SyncToHandle();
    public function Add(const S: string): Int32; override;
    public procedure Clear(); override;
    public function Count(): Int32; override;
    public function GetString(AIndex: Int32): string; override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AListBox: TListBox);` | *(L172)* |
| `public` | `procedure SyncToHandle();` | *(L173)* |
| `public` | `function Add(const S: string): Int32; override;` | *(L174)* |
| `public` | `procedure Clear(); override;` | *(L175)* |
| `public` | `function Count(): Int32; override;` | *(L176)* |
| `public` | `function GetString(AIndex: Int32): string; override;` | *(L177)* |

**Mẫu sử dụng (`TListBoxItems`):**
```pascal
uses gui.stdctrls;
var
  Obj: TListBoxItems;
begin
  Obj := TListBoxItems.Create(AAListBox);
  try
    Obj.SyncToHandle();
  finally
    Obj.Free();
  end;
end.
```

#### class `TListBox` *(line 180)*

- **Kế thừa**: `TWinControl`

```pascal
  TListBox = class(TWinControl)
    private FItems: TListBoxItems;
    private FMultiSelect: Boolean;
    private function GetItemIndex(): Int32;
    private procedure SetItemIndex(AValue: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function GetSelected(AIndex: Int32): Boolean;
    public procedure SetSelected(AIndex: Int32; AValue: Boolean);
    public property Items: TListBoxItems read FItems;
    public property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    public property MultiSelect: Boolean read FMultiSelect write FMultiSelect;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Items` | `TListBoxItems` | `read` |  |
| `ItemIndex` | `Int32` | `read / write` |  |
| `MultiSelect` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetItemIndex(): Int32;` | *(L184)* |
| `private` | `procedure SetItemIndex(AValue: Int32);` | *(L185)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L187)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L189)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L190)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L192)* |
| `public` | `procedure Destroy(); override;` | *(L193)* |
| `public` | `function GetSelected(AIndex: Int32): Boolean;` | *(L194)* |
| `public` | `procedure SetSelected(AIndex: Int32; AValue: Boolean);` | *(L195)* |

**Mẫu sử dụng (`TListBox`):**
```pascal
uses gui.stdctrls;
var
  Obj: TListBox;
begin
  Obj := TListBox.Create(AAOwner);
  try
    Obj.ItemIndex := 0;
    Res := Obj.GetSelected(0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TComboBoxItems` *(line 202)*

- **Kế thừa**: `TStringItems`

```pascal
  TComboBoxItems = class(TStringItems)
    private FComboBox: TComboBox;
    public constructor Create(AComboBox: TComboBox);
    public function Add(const S: string): Int32; override;
    public procedure Clear(); override;
    public function Count(): Int32; override;
    public function GetString(AIndex: Int32): string; override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AComboBox: TComboBox);` | *(L206)* |
| `public` | `function Add(const S: string): Int32; override;` | *(L207)* |
| `public` | `procedure Clear(); override;` | *(L208)* |
| `public` | `function Count(): Int32; override;` | *(L209)* |
| `public` | `function GetString(AIndex: Int32): string; override;` | *(L210)* |

**Mẫu sử dụng (`TComboBoxItems`):**
```pascal
uses gui.stdctrls;
var
  Obj: TComboBoxItems;
begin
  Obj := TComboBoxItems.Create(AAComboBox);
  try
    Res := Obj.Add('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TComboBox` *(line 213)*

- **Kế thừa**: `TWinControl`

```pascal
  TComboBox = class(TWinControl)
    private FItems: TComboBoxItems;
    private FPendingIndex: Int32;
    private FStyle: TComboBoxStyle;
    private FOnChange: TNotifyEvent;
    private function GetItemIndex(): Int32;
    private procedure SetItemIndex(AValue: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function GetValidationValue(): string; override;
    public property Items: TComboBoxItems read FItems;
    public property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    public property DropDownStyle: TComboBoxStyle read FStyle write FStyle;
    public property Style: TComboBoxStyle read FStyle write FStyle;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Items` | `TComboBoxItems` | `read` |  |
| `ItemIndex` | `Int32` | `read / write` |  |
| `DropDownStyle` | `TComboBoxStyle` | `read / write` |  |
| `Style` | `TComboBoxStyle` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetItemIndex(): Int32;` | *(L219)* |
| `private` | `procedure SetItemIndex(AValue: Int32);` | *(L220)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L222)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L224)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L225)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L227)* |
| `public` | `procedure Destroy(); override;` | *(L228)* |
| `public` | `function GetValidationValue(): string; override;` | *(L229)* |

**Mẫu sử dụng (`TComboBox`):**
```pascal
uses gui.stdctrls;
var
  Obj: TComboBox;
begin
  Obj := TComboBox.Create(AAOwner);
  try
    Obj.ItemIndex := 0;
    Res := Obj.GetValidationValue();
  finally
    Obj.Free();
  end;
end.
```

#### class `TScrollBar` *(line 237)*

- **Kế thừa**: `TWinControl`

```pascal
  TScrollBar = class(TWinControl)
    private FKind: TScrollBarKind;
    private FMin: Int32;
    private FMax: Int32;
    private FPosition: Int32;
    private FPageSize: Int32;
    private FSmallChange: Int32;
    private FLargeChange: Int32;
    private FOnChange: TNotifyEvent;
    private procedure SyncScrollInfo();
    private procedure SetKind(AValue: TScrollBarKind);
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private procedure SetPosition(AValue: Int32);
    private procedure SetPageSize(AValue: Int32);
    private procedure HandleScrollEvent(ACode: Int32; AThumbPos: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); override;
    protected procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); override;
    public constructor Create(AOwner: TComponent); override;
    public property Kind: TScrollBarKind read FKind write SetKind;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read FPosition write SetPosition;
    public property PageSize: Int32 read FPageSize write SetPageSize;
    public property SmallChange: Int32 read FSmallChange write FSmallChange;
    public property LargeChange: Int32 read FLargeChange write FLargeChange;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Kind` | `TScrollBarKind` | `read / write` |  |
| `Min` | `Int32` | `read / write` |  |
| `Max` | `Int32` | `read / write` |  |
| `Position` | `Int32` | `read / write` |  |
| `PageSize` | `Int32` | `read / write` |  |
| `SmallChange` | `Int32` | `read / write` |  |
| `LargeChange` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SyncScrollInfo();` | *(L247)* |
| `private` | `procedure SetKind(AValue: TScrollBarKind);` | *(L248)* |
| `private` | `procedure SetMin(AValue: Int32);` | *(L249)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L250)* |
| `private` | `procedure SetPosition(AValue: Int32);` | *(L251)* |
| `private` | `procedure SetPageSize(AValue: Int32);` | *(L252)* |
| `private` | `procedure HandleScrollEvent(ACode: Int32; AThumbPos: Int32);` | *(L253)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L255)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L257)* |
| `protected` | `procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); override;` | *(L258)* |
| `protected` | `procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); override;` | *(L259)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L261)* |

**Mẫu sử dụng (`TScrollBar`):**
```pascal
uses gui.stdctrls;
var
  Obj: TScrollBar;
begin
  Obj := TScrollBar.Create(AAOwner);
  try
    { Obj.Kind: TScrollBarKind }
  finally
    Obj.Free();
  end;
end.
```

#### class `TStaticText` *(line 272)*

- **Kế thừa**: `TWinControl`

```pascal
  TStaticText = class(TWinControl)
    private FBorderStyle: TStaticBorderStyle;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    public constructor Create(AOwner: TComponent); override;
    public property BorderStyle: TStaticBorderStyle read FBorderStyle write FBorderStyle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `BorderStyle` | `TStaticBorderStyle` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L276)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L279)* |

**Mẫu sử dụng (`TStaticText`):**
```pascal
uses gui.stdctrls;
var
  Obj: TStaticText;
begin
  Obj := TStaticText.Create(AAOwner);
  try
    { Obj.BorderStyle: TStaticBorderStyle }
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.buttons`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.buttons.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls`

> GUI Buttons - Object Pascal TBitBtn & TSpeedButton

### Cây kế thừa Class
```text
TButton
  `-- TBitBtn
TWinControl
  `-- TSpeedButton
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TBitBtnKind = (bkCustom, bkOK, bkCancel, bkHelp, bkYes, bkNo, bkClose, bkAbort, bkRetry, bkIgnore, bkAll);
```

#### class `TBitBtn` *(line 21)*

- **Kế thừa**: `TButton`

```pascal
  TBitBtn = class(TButton)
    private FKind: TBitBtnKind;
    private procedure SetKind(AValue: TBitBtnKind);
    public constructor Create(AOwner: TComponent); override;
    public property Kind: TBitBtnKind read FKind write SetKind;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Kind` | `TBitBtnKind` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetKind(AValue: TBitBtnKind);` | *(L24)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L26)* |

**Mẫu sử dụng (`TBitBtn`):**
```pascal
uses gui.buttons;
var
  Obj: TBitBtn;
begin
  Obj := TBitBtn.Create(AAOwner);
  try
    { Obj.Kind: TBitBtnKind }
  finally
    Obj.Free();
  end;
end.
```

#### class `TSpeedButton` *(line 30)*

- **Kế thừa**: `TWinControl`

```pascal
  TSpeedButton = class(TWinControl)
    private FFlat: Boolean;
    private FDown: Boolean;
    private FGroupIndex: Int32;
    private FAllowAllUp: Boolean;
    private FHover: Boolean;
    private FPressed: Boolean;
    private procedure SetFlat(AValue: Boolean);
    private procedure SetDown(AValue: Boolean);
    private procedure UncheckSiblingsInGroup();
    protected procedure SetCaption(const AValue: string); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseLeave(); override;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public property Flat: Boolean read FFlat write SetFlat;
    public property Down: Boolean read FDown write SetDown;
    public property GroupIndex: Int32 read FGroupIndex write FGroupIndex;
    public property AllowAllUp: Boolean read FAllowAllUp write FAllowAllUp;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Flat` | `Boolean` | `read / write` |  |
| `Down` | `Boolean` | `read / write` |  |
| `GroupIndex` | `Int32` | `read / write` |  |
| `AllowAllUp` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetFlat(AValue: Boolean);` | *(L38)* |
| `private` | `procedure SetDown(AValue: Boolean);` | *(L39)* |
| `private` | `procedure UncheckSiblingsInGroup();` | *(L40)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L42)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L43)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L44)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L45)* |
| `protected` | `procedure DoMouseLeave(); override;` | *(L46)* |
| `protected` | `procedure DoPaint(); override;` | *(L47)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L49)* |

**Mẫu sử dụng (`TSpeedButton`):**
```pascal
uses gui.buttons;
var
  Obj: TSpeedButton;
begin
  Obj := TSpeedButton.Create(AAOwner);
  try
    Obj.Flat := True;
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.extctrls`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.extctrls.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls`

> GUI ExtCtrls - Object Pascal Extended Controls: TPanel, TPaintBox, TTimer, TSplitter, TRadioGroup, TCheckListBox, TBevel, TShape, TLabeledEdit, TScrollBox, TImage

### Cây kế thừa Class
```text
TWinControl
  `-- TPanel
      |-- TStackPanel
      |-- TFlowPanel
      |-- TGridPanel
      |-- TCardPanel
      |-- TCollapsibleHeader
      `-- TCollapsiblePanel
TWinControl
  `-- TPaintBox
TComponent
  `-- TTimer
TWinControl
  `-- TSplitter
TWinControl
  `-- TRadioGroup
TWinControl
  `-- TCheckListBox
TWinControl
  `-- TBevel
TWinControl
  `-- TShape
TWinControl
  `-- TLabeledEdit
TWinControl
  `-- TScrollBox
TWinControl
  `-- TImage
TComboBox
  `-- TColorBox
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TBevelShape = (bsBox, bsFrame, bsTopLine, bsBottomLine, bsLeftLine, bsRightLine);
  TShapeType = (stRectangle, stSquare, stRoundRect, stRoundSquare, stEllipse, stCircle);
  TLabelPosition = (lpAbove, lpLeft);
  TStackOrientation = (soVertical, soHorizontal);
```

#### class `TPanel` *(line 22)*

- **Kế thừa**: `TWinControl`

```pascal
  TPanel = class(TWinControl)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L24)* |

**Mẫu sử dụng (`TPanel`):**
```pascal
uses gui.extctrls;
var
  Obj: TPanel;
begin
  Obj := TPanel.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TStackPanel` *(line 29)*

- **Kế thừa**: `TPanel`

```pascal
  TStackPanel = class(TPanel)
    private FOrientation: TStackOrientation;
    private FSpacing: Int32;
    private FPadLeft: Int32;
    private FPadTop: Int32;
    private FPadRight: Int32;
    private FPadBottom: Int32;
    private FStretchCrossAxis: Boolean;
    private procedure SetOrientation(AValue: TStackOrientation);
    private procedure SetSpacing(AValue: Int32);
    private procedure SetPadLeft(AValue: Int32);
    private procedure SetPadTop(AValue: Int32);
    private procedure SetPadRight(AValue: Int32);
    private procedure SetPadBottom(AValue: Int32);
    private procedure SetStretchCrossAxis(AValue: Boolean);
    public constructor Create(AOwner: TComponent); override;
    public procedure Realign(); override;
    public property Orientation: TStackOrientation read FOrientation write SetOrientation;
    public property Spacing: Int32 read FSpacing write SetSpacing;
    public property PadLeft: Int32 read FPadLeft write SetPadLeft;
    public property PadTop: Int32 read FPadTop write SetPadTop;
    public property PadRight: Int32 read FPadRight write SetPadRight;
    public property PadBottom: Int32 read FPadBottom write SetPadBottom;
    public property StretchCrossAxis: Boolean read FStretchCrossAxis write SetStretchCrossAxis;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Orientation` | `TStackOrientation` | `read / write` |  |
| `Spacing` | `Int32` | `read / write` |  |
| `PadLeft` | `Int32` | `read / write` |  |
| `PadTop` | `Int32` | `read / write` |  |
| `PadRight` | `Int32` | `read / write` |  |
| `PadBottom` | `Int32` | `read / write` |  |
| `StretchCrossAxis` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetOrientation(AValue: TStackOrientation);` | *(L38)* |
| `private` | `procedure SetSpacing(AValue: Int32);` | *(L39)* |
| `private` | `procedure SetPadLeft(AValue: Int32);` | *(L40)* |
| `private` | `procedure SetPadTop(AValue: Int32);` | *(L41)* |
| `private` | `procedure SetPadRight(AValue: Int32);` | *(L42)* |
| `private` | `procedure SetPadBottom(AValue: Int32);` | *(L43)* |
| `private` | `procedure SetStretchCrossAxis(AValue: Boolean);` | *(L44)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L46)* |
| `public` | `procedure Realign(); override;` | *(L47)* |

**Mẫu sử dụng (`TStackPanel`):**
```pascal
uses gui.extctrls;
var
  Obj: TStackPanel;
begin
  Obj := TStackPanel.Create(AAOwner);
  try
    { Obj.Orientation: TStackOrientation }
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFlowPanel` *(line 57)*

- **Kế thừa**: `TPanel`

```pascal
  TFlowPanel = class(TPanel)
    private FGapX: Int32;
    private FGapY: Int32;
    private FPadding: Int32;
    private FWrap: Boolean;
    private procedure SetGapX(AValue: Int32);
    private procedure SetGapY(AValue: Int32);
    private procedure SetPadding(AValue: Int32);
    private procedure SetWrap(AValue: Boolean);
    public constructor Create(AOwner: TComponent); override;
    public procedure Realign(); override;
    public property GapX: Int32 read FGapX write SetGapX;
    public property GapY: Int32 read FGapY write SetGapY;
    public property Padding: Int32 read FPadding write SetPadding;
    public property Wrap: Boolean read FWrap write SetWrap;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `GapX` | `Int32` | `read / write` |  |
| `GapY` | `Int32` | `read / write` |  |
| `Padding` | `Int32` | `read / write` |  |
| `Wrap` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetGapX(AValue: Int32);` | *(L63)* |
| `private` | `procedure SetGapY(AValue: Int32);` | *(L64)* |
| `private` | `procedure SetPadding(AValue: Int32);` | *(L65)* |
| `private` | `procedure SetWrap(AValue: Boolean);` | *(L66)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L68)* |
| `public` | `procedure Realign(); override;` | *(L69)* |

**Mẫu sử dụng (`TFlowPanel`):**
```pascal
uses gui.extctrls;
var
  Obj: TFlowPanel;
begin
  Obj := TFlowPanel.Create(AAOwner);
  try
    Obj.GapX := 0;
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TGridPanel` *(line 76)*

- **Kế thừa**: `TPanel`

```pascal
  TGridPanel = class(TPanel)
    private FColumns: Int32;
    private FRows: Int32;
    private FGapX: Int32;
    private FGapY: Int32;
    private FPadding: Int32;
    private procedure SetColumns(AValue: Int32);
    private procedure SetRows(AValue: Int32);
    private procedure SetGapX(AValue: Int32);
    private procedure SetGapY(AValue: Int32);
    private procedure SetPadding(AValue: Int32);
    public constructor Create(AOwner: TComponent); override;
    public procedure Realign(); override;
    public property Columns: Int32 read FColumns write SetColumns;
    public property Rows: Int32 read FRows write SetRows;
    public property GapX: Int32 read FGapX write SetGapX;
    public property GapY: Int32 read FGapY write SetGapY;
    public property Padding: Int32 read FPadding write SetPadding;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Columns` | `Int32` | `read / write` |  |
| `Rows` | `Int32` | `read / write` |  |
| `GapX` | `Int32` | `read / write` |  |
| `GapY` | `Int32` | `read / write` |  |
| `Padding` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetColumns(AValue: Int32);` | *(L83)* |
| `private` | `procedure SetRows(AValue: Int32);` | *(L84)* |
| `private` | `procedure SetGapX(AValue: Int32);` | *(L85)* |
| `private` | `procedure SetGapY(AValue: Int32);` | *(L86)* |
| `private` | `procedure SetPadding(AValue: Int32);` | *(L87)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L89)* |
| `public` | `procedure Realign(); override;` | *(L90)* |

**Mẫu sử dụng (`TGridPanel`):**
```pascal
uses gui.extctrls;
var
  Obj: TGridPanel;
begin
  Obj := TGridPanel.Create(AAOwner);
  try
    Obj.Columns := 0;
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TCardPanel` *(line 98)*

- **Kế thừa**: `TPanel`

```pascal
  TCardPanel = class(TPanel)
    private FCards: array of gui.extctrls.TPanel;
    private FActiveCardIndex: Int32;
    private FOnCardChange: TNotifyEvent;
    private procedure SetActiveCardIndex(AValue: Int32);
    private procedure SyncCardVisibility();
    public constructor Create(AOwner: TComponent); override;
    public function AddCard(const AName: string = <default>): TPanel;
    public function CardCount(): Int32;
    public function GetCard(AIndex: Int32): TPanel;
    public procedure NextCard();
    public procedure PrevCard();
    public property ActiveCardIndex: Int32 read FActiveCardIndex write SetActiveCardIndex;
    public property OnCardChange: TNotifyEvent read FOnCardChange write FOnCardChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ActiveCardIndex` | `Int32` | `read / write` |  |
| `OnCardChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetActiveCardIndex(AValue: Int32);` | *(L103)* |
| `private` | `procedure SyncCardVisibility();` | *(L104)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L106)* |
| `public` | `function AddCard(const AName: string = <default>): TPanel;` | *(L107)* |
| `public` | `function CardCount(): Int32;` | *(L108)* |
| `public` | `function GetCard(AIndex: Int32): TPanel;` | *(L109)* |
| `public` | `procedure NextCard();` | *(L110)* |
| `public` | `procedure PrevCard();` | *(L111)* |

**Mẫu sử dụng (`TCardPanel`):**
```pascal
uses gui.extctrls;
var
  Obj: TCardPanel;
begin
  Obj := TCardPanel.Create(AAOwner);
  try
    Obj.ActiveCardIndex := 0;
    Res := Obj.AddCard('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TCollapsibleHeader` *(line 118)*

- **Kế thừa**: `TPanel`

```pascal
  TCollapsibleHeader = class(TPanel)
    private FOwnerPanel: TCollapsiblePanel;
    protected procedure DoPaint(); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    public constructor CreateWithOwner(AOwner: TComponent; APanel: TCollapsiblePanel);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L122)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L123)* |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; APanel: TCollapsiblePanel);` | *(L125)* |

**Mẫu sử dụng (`TCollapsibleHeader`):**
```pascal
uses gui.extctrls;
var
  Obj: TCollapsibleHeader;
begin
  Obj := TCollapsibleHeader.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TCollapsiblePanel` *(line 128)*

- **Kế thừa**: `TPanel`

```pascal
  TCollapsiblePanel = class(TPanel)
    private FHeader: TCollapsibleHeader;
    private FBody: TPanel;
    private FExpanded: Boolean;
    private FHeaderHeight: Int32;
    private FExpandedHeight: Int32;
    private FHeaderColor: TColor;
    private FHeaderTextColor: TColor;
    private FOnToggle: TNotifyEvent;
    private procedure SetExpanded(AValue: Boolean);
    private procedure SetHeaderHeight(AValue: Int32);
    private procedure SetExpandedHeight(AValue: Int32);
    private procedure SetHeaderColor(AValue: TColor);
    private procedure SetHeaderTextColor(AValue: TColor);
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Toggle();
    public property Header: TCollapsibleHeader read FHeader;
    public property Body: TPanel read FBody;
    public property Expanded: Boolean read FExpanded write SetExpanded;
    public property HeaderHeight: Int32 read FHeaderHeight write SetHeaderHeight;
    public property ExpandedHeight: Int32 read FExpandedHeight write SetExpandedHeight;
    public property HeaderColor: TColor read FHeaderColor write SetHeaderColor;
    public property HeaderTextColor: TColor read FHeaderTextColor write SetHeaderTextColor;
    public property OnToggle: TNotifyEvent read FOnToggle write FOnToggle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Header` | `TCollapsibleHeader` | `read` |  |
| `Body` | `TPanel` | `read` |  |
| `Expanded` | `Boolean` | `read / write` |  |
| `HeaderHeight` | `Int32` | `read / write` |  |
| `ExpandedHeight` | `Int32` | `read / write` |  |
| `HeaderColor` | `TColor` | `read / write` |  |
| `HeaderTextColor` | `TColor` | `read / write` |  |
| `OnToggle` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetExpanded(AValue: Boolean);` | *(L138)* |
| `private` | `procedure SetHeaderHeight(AValue: Int32);` | *(L139)* |
| `private` | `procedure SetExpandedHeight(AValue: Int32);` | *(L140)* |
| `private` | `procedure SetHeaderColor(AValue: TColor);` | *(L141)* |
| `private` | `procedure SetHeaderTextColor(AValue: TColor);` | *(L142)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L144)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L146)* |
| `public` | `procedure Destroy(); override;` | *(L147)* |
| `public` | `procedure Toggle();` | *(L148)* |

**Mẫu sử dụng (`TCollapsiblePanel`):**
```pascal
uses gui.extctrls;
var
  Obj: TCollapsiblePanel;
begin
  Obj := TCollapsiblePanel.Create(AAOwner);
  try
    Obj.Expanded := True;
    Obj.Toggle();
  finally
    Obj.Free();
  end;
end.
```

#### class `TPaintBox` *(line 159)*

- **Kế thừa**: `TWinControl`

```pascal
  TPaintBox = class(TWinControl)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L161)* |

**Mẫu sử dụng (`TPaintBox`):**
```pascal
uses gui.extctrls;
var
  Obj: TPaintBox;
begin
  Obj := TPaintBox.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TTimer` *(line 164)*

- **Kế thừa**: `TComponent`

```pascal
  TTimer = class(TComponent)
    private FInterval: UInt32;
    private FEnabled: Boolean;
    private FInTick: Boolean;
    private FTimerHandleId: UInt64;
    private FOnTimer: TNotifyEvent;
    private procedure SetEnabled(AValue: Boolean);
    private procedure SetInterval(AValue: UInt32);
    private procedure UpdateTimer();
    private procedure FireTimer();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Interval: UInt32 read FInterval write SetInterval;
    public property Enabled: Boolean read FEnabled write SetEnabled;
    public property OnTimer: TNotifyEvent read FOnTimer write FOnTimer;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Interval` | `UInt32` | `read / write` |  |
| `Enabled` | `Boolean` | `read / write` |  |
| `OnTimer` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetEnabled(AValue: Boolean);` | *(L171)* |
| `private` | `procedure SetInterval(AValue: UInt32);` | *(L172)* |
| `private` | `procedure UpdateTimer();` | *(L173)* |
| `private` | `procedure FireTimer();` | *(L174)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L176)* |
| `public` | `procedure Destroy(); override;` | *(L177)* |

**Mẫu sử dụng (`TTimer`):**
```pascal
uses gui.extctrls;
var
  Obj: TTimer;
begin
  Obj := TTimer.Create(AAOwner);
  try
    Obj.Interval := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TSplitter` *(line 183)*

- **Kế thừa**: `TWinControl`

```pascal
  TSplitter = class(TWinControl)
    private FDragging: Boolean;
    private FDragStart: Int32;
    private FStartSize: Int32;
    private FTargetCtrl: TControl;
    private function FindTargetControl(): TControl;
    protected procedure SetAlign(AValue: TAlign); override;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseMove(AX: Int32; AY: Int32); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function FindTargetControl(): TControl;` | *(L189)* |
| `protected` | `procedure SetAlign(AValue: TAlign); override;` | *(L191)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L192)* |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` | *(L193)* |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L194)* |
| `protected` | `procedure DoPaint(); override;` | *(L195)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L197)* |

**Mẫu sử dụng (`TSplitter`):**
```pascal
uses gui.extctrls;
var
  Obj: TSplitter;
begin
  Obj := TSplitter.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TRadioGroup` *(line 200)*

- **Kế thừa**: `TWinControl`

```pascal
  TRadioGroup = class(TWinControl)
    private FItems: array of string;
    private FButtons: array of gui.stdctrls.TRadioButton;
    private FItemIndex: Int32;
    private FColumns: Int32;
    private procedure RelayoutRadios();
    private procedure HandleRadioClick(Sender: TObject);
    private procedure SetItemIndex(AValue: Int32);
    private procedure SetColumns(AValue: Int32);
    protected procedure SetCaption(const AValue: string); override;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;
    public procedure Realign(); override;
    public function AddItem(const AText: string): Int32;
    public procedure Clear();
    public function ItemCount(): Int32;
    public function GetItem(AIndex: Int32): string;
    public property ItemIndex: Int32 read FItemIndex write SetItemIndex;
    public property Columns: Int32 read FColumns write SetColumns;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ItemIndex` | `Int32` | `read / write` |  |
| `Columns` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure RelayoutRadios();` | *(L206)* |
| `private` | `procedure HandleRadioClick(Sender: TObject);` | *(L207)* |
| `private` | `procedure SetItemIndex(AValue: Int32);` | *(L208)* |
| `private` | `procedure SetColumns(AValue: Int32);` | *(L209)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L211)* |
| `protected` | `procedure DoPaint(); override;` | *(L212)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L214)* |
| `public` | `procedure Destroy(); override;` | *(L215)* |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;` | *(L216)* |
| `public` | `procedure Realign(); override;` | *(L217)* |
| `public` | `function AddItem(const AText: string): Int32;` | *(L218)* |
| `public` | `procedure Clear();` | *(L219)* |
| `public` | `function ItemCount(): Int32;` | *(L220)* |
| `public` | `function GetItem(AIndex: Int32): string;` | *(L221)* |

**Mẫu sử dụng (`TRadioGroup`):**
```pascal
uses gui.extctrls;
var
  Obj: TRadioGroup;
begin
  Obj := TRadioGroup.Create(AAOwner);
  try
    Obj.ItemIndex := 0;
    Obj.SetBounds(0, 0, 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TCheckListBox` *(line 226)*

- **Kế thừa**: `TWinControl`

```pascal
  TCheckListBox = class(TWinControl)
    private FInternalSync: Boolean;
    private FOnClickCheck: TNotifyEvent;
    private function GetItemCount(): Int32;
    private function GetItemIndex(): Int32;
    private procedure SetItemIndex(AValue: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public function AddItem(const AText: string; AChecked: Boolean = <default>): Int32;
    public procedure Clear();
    public function GetItem(AIndex: Int32): string;
    public function GetChecked(AIndex: Int32): Boolean;
    public procedure SetChecked(AIndex: Int32; AValue: Boolean);
    public property ItemCount: Int32 read GetItemCount;
    public property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    public property OnClickCheck: TNotifyEvent read FOnClickCheck write FOnClickCheck;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ItemCount` | `Int32` | `read` |  |
| `ItemIndex` | `Int32` | `read / write` |  |
| `OnClickCheck` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetItemCount(): Int32;` | *(L230)* |
| `private` | `function GetItemIndex(): Int32;` | *(L231)* |
| `private` | `procedure SetItemIndex(AValue: Int32);` | *(L232)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L234)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L236)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L237)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L239)* |
| `public` | `function AddItem(const AText: string; AChecked: Boolean = <default>): Int32;` | *(L240)* |
| `public` | `procedure Clear();` | *(L241)* |
| `public` | `function GetItem(AIndex: Int32): string;` | *(L242)* |
| `public` | `function GetChecked(AIndex: Int32): Boolean;` | *(L243)* |
| `public` | `procedure SetChecked(AIndex: Int32; AValue: Boolean);` | *(L244)* |

**Mẫu sử dụng (`TCheckListBox`):**
```pascal
uses gui.extctrls;
var
  Obj: TCheckListBox;
begin
  Obj := TCheckListBox.Create(AAOwner);
  try
    Obj.ItemIndex := 0;
    Res := Obj.AddItem('...', True);
  finally
    Obj.Free();
  end;
end.
```

#### class `TBevel` *(line 250)*

- **Kế thừa**: `TWinControl`

```pascal
  TBevel = class(TWinControl)
    private FShape: TBevelShape;
    private procedure SetShape(AValue: TBevelShape);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public property Shape: TBevelShape read FShape write SetShape;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Shape` | `TBevelShape` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetShape(AValue: TBevelShape);` | *(L253)* |
| `protected` | `procedure DoPaint(); override;` | *(L255)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L257)* |

**Mẫu sử dụng (`TBevel`):**
```pascal
uses gui.extctrls;
var
  Obj: TBevel;
begin
  Obj := TBevel.Create(AAOwner);
  try
    { Obj.Shape: TBevelShape }
  finally
    Obj.Free();
  end;
end.
```

#### class `TShape` *(line 261)*

- **Kế thừa**: `TWinControl`

```pascal
  TShape = class(TWinControl)
    private FShape: TShapeType;
    private FBrush: TBrush;
    private FPen: TPen;
    private procedure SetShape(AValue: TShapeType);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property Shape: TShapeType read FShape write SetShape;
    public property Brush: TBrush read FBrush;
    public property Pen: TPen read FPen;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Shape` | `TShapeType` | `read / write` |  |
| `Brush` | `TBrush` | `read` |  |
| `Pen` | `TPen` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetShape(AValue: TShapeType);` | *(L266)* |
| `protected` | `procedure DoPaint(); override;` | *(L268)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L270)* |
| `public` | `procedure Destroy(); override;` | *(L271)* |

**Mẫu sử dụng (`TShape`):**
```pascal
uses gui.extctrls;
var
  Obj: TShape;
begin
  Obj := TShape.Create(AAOwner);
  try
    { Obj.Shape: TShapeType }
  finally
    Obj.Free();
  end;
end.
```

#### class `TLabeledEdit` *(line 277)*

- **Kế thừa**: `TWinControl`

```pascal
  TLabeledEdit = class(TWinControl)
    private FLabel: TLabel;
    private FEdit: TEdit;
    private FLabelPosition: TLabelPosition;
    private FLabelSpacing: Int32;
    private FOnChange: TNotifyEvent;
    private procedure LayoutInner();
    private procedure HandleEditChange(Sender: TObject);
    private procedure SetLabelPosition(AValue: TLabelPosition);
    private procedure SetLabelSpacing(AValue: Int32);
    private function GetReadOnly(): Boolean;
    private procedure SetReadOnly(AValue: Boolean);
    protected procedure SetCaption(const AValue: string); override;
    protected function GetCaption(): string; override;
    public constructor Create(AOwner: TComponent); override;
    public procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;
    public procedure Realign(); override;
    public property EditLabel: TLabel read FLabel;
    public property Edit: TEdit read FEdit;
    public property LabelPosition: TLabelPosition read FLabelPosition write SetLabelPosition;
    public property LabelSpacing: Int32 read FLabelSpacing write SetLabelSpacing;
    public property ReadOnly: Boolean read GetReadOnly write SetReadOnly;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `EditLabel` | `TLabel` | `read` |  |
| `Edit` | `TEdit` | `read` |  |
| `LabelPosition` | `TLabelPosition` | `read / write` |  |
| `LabelSpacing` | `Int32` | `read / write` |  |
| `ReadOnly` | `Boolean` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure LayoutInner();` | *(L284)* |
| `private` | `procedure HandleEditChange(Sender: TObject);` | *(L285)* |
| `private` | `procedure SetLabelPosition(AValue: TLabelPosition);` | *(L286)* |
| `private` | `procedure SetLabelSpacing(AValue: Int32);` | *(L287)* |
| `private` | `function GetReadOnly(): Boolean;` | *(L288)* |
| `private` | `procedure SetReadOnly(AValue: Boolean);` | *(L289)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L291)* |
| `protected` | `function GetCaption(): string; override;` | *(L292)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L294)* |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;` | *(L295)* |
| `public` | `procedure Realign(); override;` | *(L296)* |

**Mẫu sử dụng (`TLabeledEdit`):**
```pascal
uses gui.extctrls;
var
  Obj: TLabeledEdit;
begin
  Obj := TLabeledEdit.Create(AAOwner);
  try
    { Obj.LabelPosition: TLabelPosition }
    Obj.SetBounds(0, 0, 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TScrollBox` *(line 305)*

- **Kế thừa**: `TWinControl`

```pascal
  TScrollBox = class(TWinControl)
    private FHorzPos: Int32;
    private FVertPos: Int32;
    private FHorzRange: Int32;
    private FVertRange: Int32;
    private procedure SyncScrollBars();
    private procedure ShiftChildren(ADx: Int32; ADy: Int32);
    private procedure SetHorzPos(AValue: Int32);
    private procedure SetVertPos(AValue: Int32);
    private procedure SetHorzRange(AValue: Int32);
    private procedure SetVertRange(AValue: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); override;
    protected procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    protected procedure DoResize(); override;
    public constructor Create(AOwner: TComponent); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public property HorzPosition: Int32 read FHorzPos write SetHorzPos;
    public property VertPosition: Int32 read FVertPos write SetVertPos;
    public property HorzRange: Int32 read FHorzRange write SetHorzRange;
    public property VertRange: Int32 read FVertRange write SetVertRange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `HorzPosition` | `Int32` | `read / write` |  |
| `VertPosition` | `Int32` | `read / write` |  |
| `HorzRange` | `Int32` | `read / write` |  |
| `VertRange` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SyncScrollBars();` | *(L311)* |
| `private` | `procedure ShiftChildren(ADx: Int32; ADy: Int32);` | *(L312)* |
| `private` | `procedure SetHorzPos(AValue: Int32);` | *(L313)* |
| `private` | `procedure SetVertPos(AValue: Int32);` | *(L314)* |
| `private` | `procedure SetHorzRange(AValue: Int32);` | *(L315)* |
| `private` | `procedure SetVertRange(AValue: Int32);` | *(L316)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L318)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L320)* |
| `protected` | `procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); override;` | *(L321)* |
| `protected` | `procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); override;` | *(L322)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L323)* |
| `protected` | `procedure DoResize(); override;` | *(L324)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L326)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L327)* |

**Mẫu sử dụng (`TScrollBox`):**
```pascal
uses gui.extctrls;
var
  Obj: TScrollBox;
begin
  Obj := TScrollBox.Create(AAOwner);
  try
    Obj.HorzPosition := 0;
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### class `TImage` *(line 334)*

- **Kế thừa**: `TWinControl`

```pascal
  TImage = class(TWinControl)
    private FBitmap: Pointer;
    private FPicture: TBitmap;
    private FImgW: Int32;
    private FImgH: Int32;
    private FStretch: Boolean;
    private FCenter: Boolean;
    private FProportional: Boolean;
    private procedure ClearBitmap();
    private procedure SetStretch(AValue: Boolean);
    private procedure SetCenter(AValue: Boolean);
    private procedure SetProportional(AValue: Boolean);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function LoadFromFile(const AFileName: string): Boolean;
    public procedure Clear();
    public property PictureWidth: Int32 read FImgW;
    public property PictureHeight: Int32 read FImgH;
    public property Bitmap: TBitmap read FPicture;
    public property Stretch: Boolean read FStretch write SetStretch;
    public property Center: Boolean read FCenter write SetCenter;
    public property Proportional: Boolean read FProportional write SetProportional;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `PictureWidth` | `Int32` | `read` |  |
| `PictureHeight` | `Int32` | `read` |  |
| `Bitmap` | `TBitmap` | `read` |  |
| `Stretch` | `Boolean` | `read / write` |  |
| `Center` | `Boolean` | `read / write` |  |
| `Proportional` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure ClearBitmap();` | *(L343)* |
| `private` | `procedure SetStretch(AValue: Boolean);` | *(L344)* |
| `private` | `procedure SetCenter(AValue: Boolean);` | *(L345)* |
| `private` | `procedure SetProportional(AValue: Boolean);` | *(L346)* |
| `protected` | `procedure DoPaint(); override;` | *(L348)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L350)* |
| `public` | `procedure Destroy(); override;` | *(L351)* |
| `public` | `function LoadFromFile(const AFileName: string): Boolean;` | *(L352)* |
| `public` | `procedure Clear();` | *(L353)* |

**Mẫu sử dụng (`TImage`):**
```pascal
uses gui.extctrls;
var
  Obj: TImage;
begin
  Obj := TImage.Create(AAOwner);
  try
    Obj.Stretch := True;
    Res := Obj.LoadFromFile('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TColorBox` *(line 362)*

- **Kế thừa**: `TComboBox`

```pascal
  TColorBox = class(TComboBox)
    private FColors: array of UInt32;
    private FColorNames: array of string;
    private FSelectedColor: TColor;
    private FAllowCustomColor: Boolean;
    private FCustomIndex: Int32;
    private FLastValidIndex: Int32;
    private FCustomColors: array[0..15] of UInt32;
    private procedure InitStandardColors();
    private procedure EnsureCustomEntry();
    private procedure SetAllowCustomColor(AValue: Boolean);
    private function GetSelected(): TColor;
    private procedure SetSelected(AValue: TColor);
    private function GetColorCount(): Int32;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    protected function HandleDrawItem(ADis: PDrawItemStruct): Boolean; override;
    protected procedure ChangeScale(ANewDpi: UInt32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddColor(const AName: string; AColor: TColor): Int32;
    public function GetColorAt(AIndex: Int32): TColor;
    public function SelectCustomColor(): Boolean;
    public property Selected: TColor read GetSelected write SetSelected;
    public property ColorCount: Int32 read GetColorCount;
    public property AllowCustomColor: Boolean read FAllowCustomColor write SetAllowCustomColor;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Selected` | `TColor` | `read / write` |  |
| `ColorCount` | `Int32` | `read` |  |
| `AllowCustomColor` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure InitStandardColors();` | *(L371)* |
| `private` | `procedure EnsureCustomEntry();` | *(L372)* |
| `private` | `procedure SetAllowCustomColor(AValue: Boolean);` | *(L373)* |
| `private` | `function GetSelected(): TColor;` | *(L374)* |
| `private` | `procedure SetSelected(AValue: TColor);` | *(L375)* |
| `private` | `function GetColorCount(): Int32;` | *(L376)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L378)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L380)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L381)* |
| `protected` | `function HandleDrawItem(ADis: PDrawItemStruct): Boolean; override;` | *(L382)* |
| `protected` | `procedure ChangeScale(ANewDpi: UInt32); override;` | *(L383)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L385)* |
| `public` | `procedure Destroy(); override;` | *(L386)* |
| `public` | `function AddColor(const AName: string; AColor: TColor): Int32;` | *(L387)* |
| `public` | `function GetColorAt(AIndex: Int32): TColor;` | *(L388)* |
| `public` | `function SelectCustomColor(): Boolean;` | *(L389)* |

**Mẫu sử dụng (`TColorBox`):**
```pascal
uses gui.extctrls;
var
  Obj: TColorBox;
begin
  Obj := TColorBox.Create(AAOwner);
  try
    { Obj.Selected: TColor }
    Res := Obj.AddColor('...', AAColor);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.actnlist`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.actnlist.pas`
- **Uses**: `gui.classes`

> GUI ActnList - Object Pascal TAction & TActionList

### Cây kế thừa Class
```text
TComponent
  `-- TAction
TComponent
  `-- TActionList
```

#### class `TAction` *(line 14)*

- **Kế thừa**: `TComponent`

```pascal
  TAction = class(TComponent)
    private FCaption: string;
    private FHint: string;
    private FEnabled: Boolean;
    private FChecked: Boolean;
    private FActionList: TActionList;
    private FOnExecute: TNotifyEvent;
    private FOnUpdate: TNotifyEvent;
    public constructor Create(AOwner: TComponent); override;
    public procedure Execute(); virtual;
    public procedure Update(); virtual;
    public property Caption: string read FCaption write FCaption;
    public property Hint: string read FHint write FHint;
    public property Enabled: Boolean read FEnabled write FEnabled;
    public property Checked: Boolean read FChecked write FChecked;
    public property ActionList: TActionList read FActionList write FActionList;
    public property OnExecute: TNotifyEvent read FOnExecute write FOnExecute;
    public property OnUpdate: TNotifyEvent read FOnUpdate write FOnUpdate;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Caption` | `string` | `read / write` |  |
| `Hint` | `string` | `read / write` |  |
| `Enabled` | `Boolean` | `read / write` |  |
| `Checked` | `Boolean` | `read / write` |  |
| `ActionList` | `TActionList` | `read / write` |  |
| `OnExecute` | `TNotifyEvent` | `read / write` |  |
| `OnUpdate` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L24)* |
| `public` | `procedure Execute(); virtual;` | *(L25)* |
| `public` | `procedure Update(); virtual;` | *(L26)* |

**Mẫu sử dụng (`TAction`):**
```pascal
uses gui.actnlist;
var
  Obj: TAction;
begin
  Obj := TAction.Create(AAOwner);
  try
    Obj.Caption := '...';
    Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TActionList` *(line 36)*

- **Kế thừa**: `TComponent`

```pascal
  TActionList = class(TComponent)
    private FActions: array of gui.actnlist.TAction;
    public procedure Destroy(); override;
    public function AddAction(const ACaption: string): TAction;
    public function ActionCount(): Int32;
    public function GetAction(AIndex: Int32): TAction;
    public function ExecuteAction(AIndex: Int32): Boolean;
    public procedure UpdateAll();
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Destroy(); override;` | *(L40)* |
| `public` | `function AddAction(const ACaption: string): TAction;` | *(L41)* |
| `public` | `function ActionCount(): Int32;` | *(L42)* |
| `public` | `function GetAction(AIndex: Int32): TAction;` | *(L43)* |
| `public` | `function ExecuteAction(AIndex: Int32): Boolean;` | *(L44)* |
| `public` | `procedure UpdateAll();` | *(L45)* |

**Mẫu sử dụng (`TActionList`):**
```pascal
uses gui.actnlist;
var
  Obj: TActionList;
begin
  Obj := TActionList.Create();
  try
    Res := Obj.AddAction('...');
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.grids`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 12 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.grids.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls`

> GUI Grids - Object Pascal TStringGrid (HiDPI Double-Buffered GDI Grid)

### Cây kế thừa Class
```text
TWinControl
  `-- TDrawGrid
      `-- TStringGrid
          `-- TValueListEditor
TEdit
  `-- TGridInplaceEdit
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TGridSelectCellEvent = procedure(Sender: TObject; ACol: Int32; ARow: Int32; var CanSelect: Boolean) of object;
  TGridDrawState = (gdSelected, gdFocused, gdFixed);
  TGridDrawStates = set of TGridDrawState;
  TDrawCellEvent = procedure(Sender: TObject; ACol: Int32; ARow: Int32; ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32; AState: TGridDrawStates) of object;
  TGridOption = (goEditing, goAlwaysShowEditor);
  TGridOptions = set of TGridOption;
  TSetEditEvent = procedure(Sender: TObject; ACol: Int32; ARow: Int32; const AValue: string) of object;
  TValidateCellEvent = procedure(Sender: TObject; ACol: Int32; ARow: Int32; const AKeyName: string; const AKeyValue: string; var AAccept: Boolean) of object;
```

#### class `TDrawGrid` *(line 29)*

- **Kế thừa**: `TWinControl`

```pascal
  TDrawGrid = class(TWinControl)
    private FColCount: Int32;
    private FRowCount: Int32;
    private FFixedCols: Int32;
    private FFixedRows: Int32;
    private FDefaultColWidth: Int32;
    private FDefaultRowHeight: Int32;
    private FCol: Int32;
    private FRow: Int32;
    private FTopRow: Int32;
    private FLeftCol: Int32;
    private FDefaultDrawing: Boolean;
    private FColWidths: array of Int32;
    private FRowHeights: array of Int32;
    private FOnSelectCell: TGridSelectCellEvent;
    private FOnDrawCell: TDrawCellEvent;
    private procedure SetColCount(AValue: Int32);
    private procedure SetRowCount(AValue: Int32);
    private procedure SetFixedCols(AValue: Int32);
    private procedure SetFixedRows(AValue: Int32);
    private procedure SetDefaultColWidth(AValue: Int32);
    private procedure SetDefaultRowHeight(AValue: Int32);
    private procedure SetCol(AValue: Int32);
    private procedure SetRow(AValue: Int32);
    private procedure SetTopRow(AValue: Int32);
    private procedure SetLeftCol(AValue: Int32);
    private procedure SetDefaultDrawing(AValue: Boolean);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure ResizeStorage(); virtual;
    protected procedure DrawCell(ACol: Int32; ARow: Int32; ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32; AState: TGridDrawStates); virtual;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function CanHandleMouseWheel(): Boolean; override;
    public function GetColWidth(ACol: Int32): Int32;
    public procedure SetColWidth(ACol: Int32; AWidth: Int32);
    public function GetRowHeight(ARow: Int32): Int32;
    public procedure SetRowHeight(ARow: Int32; AHeight: Int32);
    public function CellRect(ACol: Int32; ARow: Int32; out AL: Int32; out AT: Int32; out AR: Int32; out AB: Int32): Boolean;
    public procedure MouseToCell(AX: Int32; AY: Int32; out ACol: Int32; out ARow: Int32);
    public procedure MoveSel(ACol: Int32; ARow: Int32);
    public property ColCount: Int32 read FColCount write SetColCount;
    public property RowCount: Int32 read FRowCount write SetRowCount;
    public property FixedCols: Int32 read FFixedCols write SetFixedCols;
    public property FixedRows: Int32 read FFixedRows write SetFixedRows;
    public property DefaultColWidth: Int32 read FDefaultColWidth write SetDefaultColWidth;
    public property DefaultRowHeight: Int32 read FDefaultRowHeight write SetDefaultRowHeight;
    public property Col: Int32 read FCol write SetCol;
    public property Row: Int32 read FRow write SetRow;
    public property TopRow: Int32 read FTopRow write SetTopRow;
    public property LeftCol: Int32 read FLeftCol write SetLeftCol;
    public property DefaultDrawing: Boolean read FDefaultDrawing write SetDefaultDrawing;
    public property OnSelectCell: TGridSelectCellEvent read FOnSelectCell write FOnSelectCell;
    public property OnDrawCell: TDrawCellEvent read FOnDrawCell write FOnDrawCell;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ColCount` | `Int32` | `read / write` |  |
| `RowCount` | `Int32` | `read / write` |  |
| `FixedCols` | `Int32` | `read / write` |  |
| `FixedRows` | `Int32` | `read / write` |  |
| `DefaultColWidth` | `Int32` | `read / write` |  |
| `DefaultRowHeight` | `Int32` | `read / write` |  |
| `Col` | `Int32` | `read / write` |  |
| `Row` | `Int32` | `read / write` |  |
| `TopRow` | `Int32` | `read / write` |  |
| `LeftCol` | `Int32` | `read / write` |  |
| `DefaultDrawing` | `Boolean` | `read / write` |  |
| `OnSelectCell` | `TGridSelectCellEvent` | `read / write` |  |
| `OnDrawCell` | `TDrawCellEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetColCount(AValue: Int32);` | *(L46)* |
| `private` | `procedure SetRowCount(AValue: Int32);` | *(L47)* |
| `private` | `procedure SetFixedCols(AValue: Int32);` | *(L48)* |
| `private` | `procedure SetFixedRows(AValue: Int32);` | *(L49)* |
| `private` | `procedure SetDefaultColWidth(AValue: Int32);` | *(L50)* |
| `private` | `procedure SetDefaultRowHeight(AValue: Int32);` | *(L51)* |
| `private` | `procedure SetCol(AValue: Int32);` | *(L52)* |
| `private` | `procedure SetRow(AValue: Int32);` | *(L53)* |
| `private` | `procedure SetTopRow(AValue: Int32);` | *(L54)* |
| `private` | `procedure SetLeftCol(AValue: Int32);` | *(L55)* |
| `private` | `procedure SetDefaultDrawing(AValue: Boolean);` | *(L56)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L58)* |
| `protected` | `procedure ResizeStorage(); virtual;` | *(L60)* |
| `protected` | `procedure DrawCell(ACol: Int32; ARow: Int32; ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32; AState: TGridDrawStates); virtual;` | *(L61)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L63)* |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` | *(L64)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L65)* |
| `protected` | `procedure DoPaint(); override;` | *(L66)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L68)* |
| `public` | `procedure Destroy(); override;` | *(L69)* |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` | *(L70)* |
| `public` | `function GetColWidth(ACol: Int32): Int32;` | *(L71)* |
| `public` | `procedure SetColWidth(ACol: Int32; AWidth: Int32);` | *(L72)* |
| `public` | `function GetRowHeight(ARow: Int32): Int32;` | *(L73)* |
| `public` | `procedure SetRowHeight(ARow: Int32; AHeight: Int32);` | *(L74)* |
| `public` | `function CellRect(ACol: Int32; ARow: Int32; out AL: Int32; out AT: Int32; out AR: Int32; out AB: Int32): Boolean;` | *(L75)* |
| `public` | `procedure MouseToCell(AX: Int32; AY: Int32; out ACol: Int32; out ARow: Int32);` | *(L76)* |
| `public` | `procedure MoveSel(ACol: Int32; ARow: Int32);` | *(L77)* |

**Mẫu sử dụng (`TDrawGrid`):**
```pascal
uses gui.grids;
var
  Obj: TDrawGrid;
begin
  Obj := TDrawGrid.Create(AAOwner);
  try
    Obj.ColCount := 0;
    Res := Obj.CanHandleMouseWheel();
  finally
    Obj.Free();
  end;
end.
```

#### class `TGridInplaceEdit` *(line 95)*

- **Kế thừa**: `TEdit`

```pascal
  TGridInplaceEdit = class(TEdit)
    private FGrid: TStringGrid;
    private FOldProc: Pointer;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleDestroy(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor CreateWithGrid(AOwner: TComponent; AGrid: TStringGrid);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure AfterCreateHandle(); override;` | *(L100)* |
| `protected` | `procedure HandleDestroy(); override;` | *(L101)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L102)* |
| `public` | `constructor CreateWithGrid(AOwner: TComponent; AGrid: TStringGrid);` | *(L104)* |

**Mẫu sử dụng (`TGridInplaceEdit`):**
```pascal
uses gui.grids;
var
  Obj: TGridInplaceEdit;
begin
  Obj := TGridInplaceEdit.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TStringGrid` *(line 107)*

- **Kế thừa**: `TDrawGrid`

```pascal
  TStringGrid = class(TDrawGrid)
    private FRows: array of array of string;
    private FOptions: TGridOptions;
    private FEditor: TGridInplaceEdit;
    private FEditing: Boolean;
    private FClosingEditor: Boolean;
    private FEditCol: Int32;
    private FEditRow: Int32;
    private FOrigValue: string;
    private FOnSetEditText: TSetEditEvent;
    protected procedure ResizeStorage(); override;
    protected procedure DrawCell(ACol: Int32; ARow: Int32; ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32; AState: TGridDrawStates); override;
    protected function CanEditCell(ACol: Int32; ARow: Int32): Boolean; virtual;
    protected procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); virtual;
    protected procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    protected procedure DoDblClick(AX: Int32; AY: Int32); override;
    protected procedure HandleKeyDown(AVKey: UInt16); override;
    protected procedure HandleChar(ACh: UInt16); override;
    protected procedure DoResize(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function GetCell(ACol: Int32; ARow: Int32): string;
    public procedure SetCell(ACol: Int32; ARow: Int32; const AValue: string);
    public procedure ShowEditor();
    public procedure HideEditor(ACommit: Boolean);
    public property Options: TGridOptions read FOptions write FOptions;
    public property EditorMode: Boolean read FEditing;
    public property OnSetEditText: TSetEditEvent read FOnSetEditText write FOnSetEditText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Options` | `TGridOptions` | `read / write` |  |
| `EditorMode` | `Boolean` | `read` |  |
| `OnSetEditText` | `TSetEditEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure ResizeStorage(); override;` | *(L119)* |
| `protected` | `procedure DrawCell(ACol: Int32; ARow: Int32; ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32; AState: TGridDrawStates); override;` | *(L120)* |
| `protected` | `function CanEditCell(ACol: Int32; ARow: Int32): Boolean; virtual;` | *(L122)* |
| `protected` | `procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); virtual;` | *(L123)* |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` | *(L124)* |
| `protected` | `procedure DoDblClick(AX: Int32; AY: Int32); override;` | *(L125)* |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` | *(L126)* |
| `protected` | `procedure HandleChar(ACh: UInt16); override;` | *(L127)* |
| `protected` | `procedure DoResize(); override;` | *(L128)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L130)* |
| `public` | `procedure Destroy(); override;` | *(L131)* |
| `public` | `function GetCell(ACol: Int32; ARow: Int32): string;` | *(L132)* |
| `public` | `procedure SetCell(ACol: Int32; ARow: Int32; const AValue: string);` | *(L133)* |
| `public` | `procedure ShowEditor();` | *(L134)* |
| `public` | `procedure HideEditor(ACommit: Boolean);` | *(L135)* |

**Mẫu sử dụng (`TStringGrid`):**
```pascal
uses gui.grids;
var
  Obj: TStringGrid;
begin
  Obj := TStringGrid.Create(AAOwner);
  try
    { Obj.Options: TGridOptions }
    Res := Obj.GetCell(0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TValueListEditor` *(line 141)*

- **Kế thừa**: `TStringGrid`

```pascal
  TValueListEditor = class(TStringGrid)
    private FKeyTitle: string;
    private FValueTitle: string;
    private FKeyEditable: Boolean;
    private FOnValidate: TValidateCellEvent;
    private FOnStringsChange: TNotifyEvent;
    private procedure SetKeyTitle(const AValue: string);
    private procedure SetValueTitle(const AValue: string);
    protected function CanEditCell(ACol: Int32; ARow: Int32): Boolean; override;
    protected procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Clear();
    public function KeyCount(): Int32;
    public function InsertRow(const AKey: string; const AValue: string): Int32;
    public function FindRow(const AKey: string): Int32;
    public function GetKey(AIndex: Int32): string;
    public function GetValue(const AKey: string): string;
    public procedure SetValue(const AKey: string; const AValue: string);
    public procedure SetValueByRow(ARow: Int32; const AValue: string);
    public procedure DeleteRow(ARow: Int32);
    public property KeyTitle: string read FKeyTitle write SetKeyTitle;
    public property ValueTitle: string read FValueTitle write SetValueTitle;
    public property KeyEditable: Boolean read FKeyEditable write FKeyEditable;
    public property OnValidate: TValidateCellEvent read FOnValidate write FOnValidate;
    public property OnStringsChange: TNotifyEvent read FOnStringsChange write FOnStringsChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `KeyTitle` | `string` | `read / write` |  |
| `ValueTitle` | `string` | `read / write` |  |
| `KeyEditable` | `Boolean` | `read / write` |  |
| `OnValidate` | `TValidateCellEvent` | `read / write` |  |
| `OnStringsChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetKeyTitle(const AValue: string);` | *(L148)* |
| `private` | `procedure SetValueTitle(const AValue: string);` | *(L149)* |
| `protected` | `function CanEditCell(ACol: Int32; ARow: Int32): Boolean; override;` | *(L151)* |
| `protected` | `procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); override;` | *(L152)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L154)* |
| `public` | `procedure Clear();` | *(L155)* |
| `public` | `function KeyCount(): Int32;` | *(L156)* |
| `public` | `function InsertRow(const AKey: string; const AValue: string): Int32;` | *(L157)* |
| `public` | `function FindRow(const AKey: string): Int32;` | *(L158)* |
| `public` | `function GetKey(AIndex: Int32): string;` | *(L159)* |
| `public` | `function GetValue(const AKey: string): string;` | *(L160)* |
| `public` | `procedure SetValue(const AKey: string; const AValue: string);` | *(L161)* |
| `public` | `procedure SetValueByRow(ARow: Int32; const AValue: string);` | *(L162)* |
| `public` | `procedure DeleteRow(ARow: Int32);` | *(L163)* |

**Mẫu sử dụng (`TValueListEditor`):**
```pascal
uses gui.grids;
var
  Obj: TValueListEditor;
begin
  Obj := TValueListEditor.Create(AAOwner);
  try
    Obj.KeyTitle := '...';
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.comctrls`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 30 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.comctrls.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.buttons,gui.actnlist`

> GUI ComCtrls - Object Pascal Common Controls 6.0 Components: TPageControl, TTabSheet, TListView, TTreeView, TProgressBar, TTrackBar, TStatusBar, TToolBar, TToolButton, TUpDown, TSpinEdit, TDateTimePicker, TMonthCalendar, TRichEdit, THotKey, TLinkLabel

### Cây kế thừa Class
```text
TWinControl
  `-- TTabSheet
TWinControl
  `-- TPageControl
TWinControl
  `-- TListView
TWinControl
  `-- TTreeView
TWinControl
  `-- TProgressBar
TWinControl
  `-- TTrackBar
TWinControl
  `-- TStatusBar
TSpeedButton
  `-- TToolButton
TWinControl
  `-- TToolBar
TWinControl
  `-- TUpDown
TWinControl
  `-- TSpinEdit
TWinControl
  `-- TDateTimePicker
TWinControl
  `-- TMonthCalendar
TWinControl
  `-- TRichEdit
TWinControl
  `-- THotKey
TWinControl
  `-- TLinkLabel
TComponent
  `-- TImageList
TStringItems
  `-- TTabControlItems
TWinControl
  `-- TTabControl
TWinControl
  `-- THeaderControl
TComponent
  `-- TToolTip
TWinControl
  `-- TIPAddressEdit
TWinControl
  `-- TComboBoxEx
TWinControl
  `-- TReBar
TWinControl
  `-- TPager
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TToolButtonStyle = (tbsButton, tbsCheck, tbsSeparator);
  TDateTimeKind = (dtkDate, dtkTime);
  TLvColumnClickEvent = procedure(Sender: TObject; AColIndex: Int32) of object;
  TLvDataEvent = procedure(Sender: TObject; ARow: Int32; ACol: Int32; var AText: string; var AImageIdx: Int32) of object;
  TLvCustomDrawEvent = procedure(Sender: TObject; ARow: Int32; ACol: Int32; var ATextColor: TColor; var ABackColor: TColor; var AChanged: Boolean) of object;
```

#### class `TTabSheet` *(line 32)*

- **Kế thừa**: `TWinControl`

```pascal
  TTabSheet = class(TWinControl)
    private FPageControl: TPageControl;
    private FTabIndex: Int32;
    private procedure SetPageControl(AValue: TPageControl);
    protected procedure SetCaption(const AValue: string); override;
    public constructor Create(AOwner: TComponent); override;
    public property PageControl: TPageControl read FPageControl write SetPageControl;
    public property TabIndex: Int32 read FTabIndex;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `PageControl` | `TPageControl` | `read / write` |  |
| `TabIndex` | `Int32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetPageControl(AValue: TPageControl);` | *(L36)* |
| `protected` | `procedure SetCaption(const AValue: string); override;` | *(L38)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L40)* |

**Mẫu sử dụng (`TTabSheet`):**
```pascal
uses gui.comctrls;
var
  Obj: TTabSheet;
begin
  Obj := TTabSheet.Create(AAOwner);
  try
    { Obj.PageControl: TPageControl }
  finally
    Obj.Free();
  end;
end.
```

#### class `TPageControl` *(line 45)*

- **Kế thừa**: `TWinControl`

```pascal
  TPageControl = class(TWinControl)
    private FPages: array of gui.comctrls.TTabSheet;
    private FActivePageIndex: Int32;
    private FOnChange: TNotifyEvent;
    private procedure SyncPageBounds();
    private procedure ActivatePage(ASel: Int32);
    private function GetActivePage(): TTabSheet;
    private procedure SetActivePage(AValue: TTabSheet);
    private procedure SetActivePageIndex(AValue: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddPage(const ACaption: string): TTabSheet;
    public procedure InsertPage(ASheet: TTabSheet);
    public procedure RemovePage(AIndex: Int32);
    public function PageCount(): Int32;
    public function GetPage(AIndex: Int32): TTabSheet;
    public procedure Realign(); override;
    public property ActivePage: TTabSheet read GetActivePage write SetActivePage;
    public property ActivePageIndex: Int32 read FActivePageIndex write SetActivePageIndex;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ActivePage` | `TTabSheet` | `read / write` |  |
| `ActivePageIndex` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SyncPageBounds();` | *(L50)* |
| `private` | `procedure ActivatePage(ASel: Int32);` | *(L51)* |
| `private` | `function GetActivePage(): TTabSheet;` | *(L52)* |
| `private` | `procedure SetActivePage(AValue: TTabSheet);` | *(L53)* |
| `private` | `procedure SetActivePageIndex(AValue: Int32);` | *(L54)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L56)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L58)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L59)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L61)* |
| `public` | `procedure Destroy(); override;` | *(L62)* |
| `public` | `function AddPage(const ACaption: string): TTabSheet;` | *(L63)* |
| `public` | `procedure InsertPage(ASheet: TTabSheet);` | *(L64)* |
| `public` | `procedure RemovePage(AIndex: Int32);` | *(L65)* |
| `public` | `function PageCount(): Int32;` | *(L66)* |
| `public` | `function GetPage(AIndex: Int32): TTabSheet;` | *(L67)* |
| `public` | `procedure Realign(); override;` | *(L68)* |

**Mẫu sử dụng (`TPageControl`):**
```pascal
uses gui.comctrls;
var
  Obj: TPageControl;
begin
  Obj := TPageControl.Create(AAOwner);
  try
    { Obj.ActivePage: TTabSheet }
    Res := Obj.AddPage('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TListView` *(line 74)*

- **Kế thừa**: `TWinControl`

```pascal
  TListView = class(TWinControl)
    private FGridLines: Boolean;
    private FRowSelect: Boolean;
    private FCheckboxes: Boolean;
    private FOwnerData: Boolean;
    private FVirtualCount: Int32;
    private FSmallImages: TImageList;
    private FOnSelectItem: TNotifyEvent;
    private FOnDblClick: TNotifyEvent;
    private FOnColumnClick: TLvColumnClickEvent;
    private FOnData: TLvDataEvent;
    private FOnCustomDraw: TLvCustomDrawEvent;
    private function GetItemCount(): Int32;
    private procedure SetVirtualCountProp(AValue: Int32);
    private procedure SetOwnerData(AValue: Boolean);
    private function GetSelectedIndex(): Int32;
    private procedure SetSelectedIndex(ARow: Int32);
    private procedure SetSmallImages(AValue: TImageList);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    protected function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; override;
    public constructor Create(AOwner: TComponent); override;
    public procedure BeginUpdate();
    public procedure EndUpdate();
    public procedure AddColumn(AColIdx: Int32; const ACaption: string; AWidth: Int32);
    public procedure SetColumnCaption(AColIdx: Int32; const ACaption: string);
    public function AddRow(const AFirstColText: string): Int32;
    public function AddRowImage(const AFirstColText: string; AImageIdx: Int32): Int32;
    public procedure SetSubItem(ARow: Int32; ACol: Int32; const AText: string);
    public function GetSubItem(ARow: Int32; ACol: Int32): string;
    public procedure DeleteRow(ARow: Int32);
    public procedure EnsureVisible(ARow: Int32);
    public function GetTopIndex(): Int32;
    public function GetItemChecked(AIndex: Int32): Boolean;
    public procedure SetItemChecked(AIndex: Int32; AValue: Boolean);
    public procedure SetVirtualCount(ACount: Int32; ANoInvalidate: Boolean = <default>);
    public procedure SetSortColumn(ACol: Int32; AAscending: Boolean);
    public procedure SortByColumn(ACol: Int32; AAscending: Boolean; ANumeric: Boolean = <default>);
    public procedure Clear();
    public property ItemCount: Int32 read GetItemCount;
    public property OwnerData: Boolean read FOwnerData write SetOwnerData;
    public property VirtualCount: Int32 read FVirtualCount write SetVirtualCountProp;
    public property SelectedIndex: Int32 read GetSelectedIndex write SetSelectedIndex;
    public property GridLines: Boolean read FGridLines write FGridLines;
    public property RowSelect: Boolean read FRowSelect write FRowSelect;
    public property Checkboxes: Boolean read FCheckboxes write FCheckboxes;
    public property SmallImages: TImageList read FSmallImages write SetSmallImages;
    public property OnSelectItem: TNotifyEvent read FOnSelectItem write FOnSelectItem;
    public property OnDblClick: TNotifyEvent read FOnDblClick write FOnDblClick;
    public property OnColumnClick: TLvColumnClickEvent read FOnColumnClick write FOnColumnClick;
    public property OnData: TLvDataEvent read FOnData write FOnData;
    public property OnCustomDraw: TLvCustomDrawEvent read FOnCustomDraw write FOnCustomDraw;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ItemCount` | `Int32` | `read` |  |
| `OwnerData` | `Boolean` | `read / write` |  |
| `VirtualCount` | `Int32` | `read / write` |  |
| `SelectedIndex` | `Int32` | `read / write` |  |
| `GridLines` | `Boolean` | `read / write` |  |
| `RowSelect` | `Boolean` | `read / write` |  |
| `Checkboxes` | `Boolean` | `read / write` |  |
| `SmallImages` | `TImageList` | `read / write` |  |
| `OnSelectItem` | `TNotifyEvent` | `read / write` |  |
| `OnDblClick` | `TNotifyEvent` | `read / write` |  |
| `OnColumnClick` | `TLvColumnClickEvent` | `read / write` |  |
| `OnData` | `TLvDataEvent` | `read / write` |  |
| `OnCustomDraw` | `TLvCustomDrawEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetItemCount(): Int32;` | *(L87)* |
| `private` | `procedure SetVirtualCountProp(AValue: Int32);` | *(L88)* |
| `private` | `procedure SetOwnerData(AValue: Boolean);` | *(L89)* |
| `private` | `function GetSelectedIndex(): Int32;` | *(L90)* |
| `private` | `procedure SetSelectedIndex(ARow: Int32);` | *(L91)* |
| `private` | `procedure SetSmallImages(AValue: TImageList);` | *(L92)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L94)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L96)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L97)* |
| `protected` | `function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; override;` | *(L98)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L100)* |
| `public` | `procedure BeginUpdate();` | *(L101)* |
| `public` | `procedure EndUpdate();` | *(L102)* |
| `public` | `procedure AddColumn(AColIdx: Int32; const ACaption: string; AWidth: Int32);` | *(L103)* |
| `public` | `procedure SetColumnCaption(AColIdx: Int32; const ACaption: string);` | *(L104)* |
| `public` | `function AddRow(const AFirstColText: string): Int32;` | *(L105)* |
| `public` | `function AddRowImage(const AFirstColText: string; AImageIdx: Int32): Int32;` | *(L106)* |
| `public` | `procedure SetSubItem(ARow: Int32; ACol: Int32; const AText: string);` | *(L107)* |
| `public` | `function GetSubItem(ARow: Int32; ACol: Int32): string;` | *(L108)* |
| `public` | `procedure DeleteRow(ARow: Int32);` | *(L109)* |
| `public` | `procedure EnsureVisible(ARow: Int32);` | *(L110)* |
| `public` | `function GetTopIndex(): Int32;` | *(L111)* |
| `public` | `function GetItemChecked(AIndex: Int32): Boolean;` | *(L112)* |
| `public` | `procedure SetItemChecked(AIndex: Int32; AValue: Boolean);` | *(L113)* |
| `public` | `procedure SetVirtualCount(ACount: Int32; ANoInvalidate: Boolean = <default>);` | *(L114)* |
| `public` | `procedure SetSortColumn(ACol: Int32; AAscending: Boolean);` | *(L115)* |
| `public` | `procedure SortByColumn(ACol: Int32; AAscending: Boolean; ANumeric: Boolean = <default>);` | *(L116)* |
| `public` | `procedure Clear();` | *(L117)* |

**Mẫu sử dụng (`TListView`):**
```pascal
uses gui.comctrls;
var
  Obj: TListView;
begin
  Obj := TListView.Create(AAOwner);
  try
    Obj.OwnerData := True;
    Obj.BeginUpdate();
  finally
    Obj.Free();
  end;
end.
```

#### class `TTreeView` *(line 133)*

- **Kế thừa**: `TWinControl`

```pascal
  TTreeView = class(TWinControl)
    private FImages: TImageList;
    private FOnChange: TNotifyEvent;
    private FOnDblClick: TNotifyEvent;
    private function GetSelected(): Pointer;
    private procedure SetSelected(ANode: Pointer);
    private procedure SetImages(AValue: TImageList);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public function AddChild(AParentNode: Pointer; const AText: string): Pointer;
    public function AddChildImage(AParentNode: Pointer; const AText: string; AImageIdx: Int32): Pointer;
    public procedure Expand(ANode: Pointer);
    public procedure Clear();
    public function GetNodeText(ANode: Pointer): string;
    public property Selected: Pointer read GetSelected write SetSelected;
    public property Images: TImageList read FImages write SetImages;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
    public property OnDblClick: TNotifyEvent read FOnDblClick write FOnDblClick;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Selected` | `Pointer` | `read / write` |  |
| `Images` | `TImageList` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |
| `OnDblClick` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetSelected(): Pointer;` | *(L138)* |
| `private` | `procedure SetSelected(ANode: Pointer);` | *(L139)* |
| `private` | `procedure SetImages(AValue: TImageList);` | *(L140)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L142)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L144)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L145)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L147)* |
| `public` | `function AddChild(AParentNode: Pointer; const AText: string): Pointer;` | *(L148)* |
| `public` | `function AddChildImage(AParentNode: Pointer; const AText: string; AImageIdx: Int32): Pointer;` | *(L149)* |
| `public` | `procedure Expand(ANode: Pointer);` | *(L150)* |
| `public` | `procedure Clear();` | *(L151)* |
| `public` | `function GetNodeText(ANode: Pointer): string;` | *(L152)* |

**Mẫu sử dụng (`TTreeView`):**
```pascal
uses gui.comctrls;
var
  Obj: TTreeView;
begin
  Obj := TTreeView.Create(AAOwner);
  try
    { Obj.Selected: Pointer }
    Res := Obj.AddChild(AAParentNode, '...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TProgressBar` *(line 159)*

- **Kế thừa**: `TWinControl`

```pascal
  TProgressBar = class(TWinControl)
    private FMin: Int32;
    private FMax: Int32;
    private FPosition: Int32;
    private FMarquee: Boolean;
    private FMarqueeSpeed: Int32;
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private procedure SetPosition(AValue: Int32);
    private procedure SetMarquee(AValue: Boolean);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    public constructor Create(AOwner: TComponent); override;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read FPosition write SetPosition;
    public property Marquee: Boolean read FMarquee write SetMarquee;
    public property MarqueeSpeed: Int32 read FMarqueeSpeed write FMarqueeSpeed;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Min` | `Int32` | `read / write` |  |
| `Max` | `Int32` | `read / write` |  |
| `Position` | `Int32` | `read / write` |  |
| `Marquee` | `Boolean` | `read / write` |  |
| `MarqueeSpeed` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetMin(AValue: Int32);` | *(L166)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L167)* |
| `private` | `procedure SetPosition(AValue: Int32);` | *(L168)* |
| `private` | `procedure SetMarquee(AValue: Boolean);` | *(L169)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L171)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L173)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L175)* |

**Mẫu sử dụng (`TProgressBar`):**
```pascal
uses gui.comctrls;
var
  Obj: TProgressBar;
begin
  Obj := TProgressBar.Create(AAOwner);
  try
    Obj.Min := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TTrackBar` *(line 183)*

- **Kế thừa**: `TWinControl`

```pascal
  TTrackBar = class(TWinControl)
    private FMin: Int32;
    private FMax: Int32;
    private FPosition: Int32;
    private FOnChange: TNotifyEvent;
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private function GetPosition(): Int32;
    private procedure SetPosition(AValue: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleHScroll(); override;
    public constructor Create(AOwner: TComponent); override;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read GetPosition write SetPosition;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Min` | `Int32` | `read / write` |  |
| `Max` | `Int32` | `read / write` |  |
| `Position` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetMin(AValue: Int32);` | *(L189)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L190)* |
| `private` | `function GetPosition(): Int32;` | *(L191)* |
| `private` | `procedure SetPosition(AValue: Int32);` | *(L192)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L194)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L196)* |
| `protected` | `procedure HandleHScroll(); override;` | *(L197)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L199)* |

**Mẫu sử dụng (`TTrackBar`):**
```pascal
uses gui.comctrls;
var
  Obj: TTrackBar;
begin
  Obj := TTrackBar.Create(AAOwner);
  try
    Obj.Min := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TStatusBar` *(line 206)*

- **Kế thừa**: `TWinControl`

```pascal
  TStatusBar = class(TWinControl)
    private FSimpleText: string;
    private FPanelWidths: array of Int32;
    private FPanelTexts: array of string;
    private procedure SetSimpleText(const AValue: string);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Realign(); override;
    public procedure SetPanels(const ALogicalWidths: array of Int32);
    public procedure SetPanelText(APanelIdx: Int32; const AText: string);
    public property SimpleText: string read FSimpleText write SetSimpleText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `SimpleText` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetSimpleText(const AValue: string);` | *(L211)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L213)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L215)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L217)* |
| `public` | `procedure Realign(); override;` | *(L218)* |
| `public` | `procedure SetPanels(const ALogicalWidths: array of Int32);` | *(L219)* |
| `public` | `procedure SetPanelText(APanelIdx: Int32; const AText: string);` | *(L220)* |

**Mẫu sử dụng (`TStatusBar`):**
```pascal
uses gui.comctrls;
var
  Obj: TStatusBar;
begin
  Obj := TStatusBar.Create(AAOwner);
  try
    Obj.SimpleText := '...';
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TToolButton` *(line 224)*

- **Kế thừa**: `TSpeedButton`

```pascal
  TToolButton = class(TSpeedButton)
    private FStyle: TToolButtonStyle;
    private FAction: TAction;
    private procedure SetStyle(AValue: TToolButtonStyle);
    private procedure SetAction(AValue: TAction);
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Click(); override;
    public property Style: TToolButtonStyle read FStyle write SetStyle;
    public property Action: TAction read FAction write SetAction;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Style` | `TToolButtonStyle` | `read / write` |  |
| `Action` | `TAction` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetStyle(AValue: TToolButtonStyle);` | *(L228)* |
| `private` | `procedure SetAction(AValue: TAction);` | *(L229)* |
| `protected` | `procedure DoPaint(); override;` | *(L231)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L233)* |
| `public` | `procedure Click(); override;` | *(L234)* |

**Mẫu sử dụng (`TToolButton`):**
```pascal
uses gui.comctrls;
var
  Obj: TToolButton;
begin
  Obj := TToolButton.Create(AAOwner);
  try
    { Obj.Style: TToolButtonStyle }
    Obj.Click();
  finally
    Obj.Free();
  end;
end.
```

#### class `TToolBar` *(line 239)*

- **Kế thừa**: `TWinControl`

```pascal
  TToolBar = class(TWinControl)
    private FButtonWidth: Int32;
    private FButtonHeight: Int32;
    protected procedure DoPaint(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Realign(); override;
    public function AddButton(const ACaption: string; AOnClick: TNotifyEvent = <default>; AAction: TAction = <default>): TToolButton;
    public function AddSeparator(): TToolButton;
    public property ButtonWidth: Int32 read FButtonWidth write FButtonWidth;
    public property ButtonHeight: Int32 read FButtonHeight write FButtonHeight;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ButtonWidth` | `Int32` | `read / write` |  |
| `ButtonHeight` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L244)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L246)* |
| `public` | `procedure Realign(); override;` | *(L247)* |
| `public` | `function AddButton(const ACaption: string; AOnClick: TNotifyEvent = <default>; AAction: TAction = <default>): TToolButton;` | *(L248)* |
| `public` | `function AddSeparator(): TToolButton;` | *(L250)* |

**Mẫu sử dụng (`TToolBar`):**
```pascal
uses gui.comctrls;
var
  Obj: TToolBar;
begin
  Obj := TToolBar.Create(AAOwner);
  try
    Obj.ButtonWidth := 0;
    Obj.Realign();
  finally
    Obj.Free();
  end;
end.
```

#### class `TUpDown` *(line 255)*

- **Kế thừa**: `TWinControl`

```pascal
  TUpDown = class(TWinControl)
    private FMin: Int32;
    private FMax: Int32;
    private FPosition: Int32;
    private FAssociate: TWinControl;
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private function GetPosition(): Int32;
    private procedure SetPosition(AValue: Int32);
    private procedure SetAssociate(AValue: TWinControl);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    public constructor Create(AOwner: TComponent); override;
    public property Min: Int32 read FMin write SetMin;
    public property Max: Int32 read FMax write SetMax;
    public property Position: Int32 read GetPosition write SetPosition;
    public property Associate: TWinControl read FAssociate write SetAssociate;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Min` | `Int32` | `read / write` |  |
| `Max` | `Int32` | `read / write` |  |
| `Position` | `Int32` | `read / write` |  |
| `Associate` | `TWinControl` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetMin(AValue: Int32);` | *(L261)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L262)* |
| `private` | `function GetPosition(): Int32;` | *(L263)* |
| `private` | `procedure SetPosition(AValue: Int32);` | *(L264)* |
| `private` | `procedure SetAssociate(AValue: TWinControl);` | *(L265)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L267)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L269)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L271)* |

**Mẫu sử dụng (`TUpDown`):**
```pascal
uses gui.comctrls;
var
  Obj: TUpDown;
begin
  Obj := TUpDown.Create(AAOwner);
  try
    Obj.Min := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TSpinEdit` *(line 278)*

- **Kế thừa**: `TWinControl`

```pascal
  TSpinEdit = class(TWinControl)
    private FEdit: TEdit;
    private FUpDown: TUpDown;
    private FMin: Int32;
    private FMax: Int32;
    private FValue: Int32;
    private FOnChange: TNotifyEvent;
    private procedure LayoutInner();
    private procedure HandleEditChange(Sender: TObject);
    private procedure SetMin(AValue: Int32);
    private procedure SetMax(AValue: Int32);
    private function GetValue(): Int32;
    private procedure SetValue(AValue: Int32);
    public constructor Create(AOwner: TComponent); override;
    public procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;
    public procedure Realign(); override;
    public property MinValue: Int32 read FMin write SetMin;
    public property MaxValue: Int32 read FMax write SetMax;
    public property Value: Int32 read GetValue write SetValue;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MinValue` | `Int32` | `read / write` |  |
| `MaxValue` | `Int32` | `read / write` |  |
| `Value` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure LayoutInner();` | *(L286)* |
| `private` | `procedure HandleEditChange(Sender: TObject);` | *(L287)* |
| `private` | `procedure SetMin(AValue: Int32);` | *(L288)* |
| `private` | `procedure SetMax(AValue: Int32);` | *(L289)* |
| `private` | `function GetValue(): Int32;` | *(L290)* |
| `private` | `procedure SetValue(AValue: Int32);` | *(L291)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L293)* |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;` | *(L294)* |
| `public` | `procedure Realign(); override;` | *(L295)* |

**Mẫu sử dụng (`TSpinEdit`):**
```pascal
uses gui.comctrls;
var
  Obj: TSpinEdit;
begin
  Obj := TSpinEdit.Create(AAOwner);
  try
    Obj.MinValue := 0;
    Obj.SetBounds(0, 0, 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TDateTimePicker` *(line 302)*

- **Kế thừa**: `TWinControl`

```pascal
  TDateTimePicker = class(TWinControl)
    private FKind: TDateTimeKind;
    private FYear: UInt16;
    private FMonth: UInt16;
    private FDay: UInt16;
    private FHour: UInt16;
    private FMinute: UInt16;
    private FSecond: UInt16;
    private FOnChange: TNotifyEvent;
    private procedure SyncToHandle();
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure SetDate(AYear: UInt16; AMouth: UInt16; ADay: UInt16);
    public procedure GetDate(var AYear: UInt16; var AMonth: UInt16; var ADay: UInt16);
    public function GetDateText(): string;
    public property Kind: TDateTimeKind read FKind write FKind;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Kind` | `TDateTimeKind` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SyncToHandle();` | *(L312)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L314)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L316)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L317)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L319)* |
| `public` | `procedure SetDate(AYear: UInt16; AMouth: UInt16; ADay: UInt16);` | *(L320)* |
| `public` | `procedure GetDate(var AYear: UInt16; var AMonth: UInt16; var ADay: UInt16);` | *(L321)* |
| `public` | `function GetDateText(): string;` | *(L322)* |

**Mẫu sử dụng (`TDateTimePicker`):**
```pascal
uses gui.comctrls;
var
  Obj: TDateTimePicker;
begin
  Obj := TDateTimePicker.Create(AAOwner);
  try
    { Obj.Kind: TDateTimeKind }
    Obj.SetDate(0, 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TMonthCalendar` *(line 327)*

- **Kế thừa**: `TWinControl`

```pascal
  TMonthCalendar = class(TWinControl)
    private FYear: UInt16;
    private FMonth: UInt16;
    private FDay: UInt16;
    private FOnChange: TNotifyEvent;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure SetDate(AYear: UInt16; AMonth: UInt16; ADay: UInt16);
    public procedure GetDate(var AYear: UInt16; var AMonth: UInt16; var ADay: UInt16);
    public function GetDateText(): string;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L334)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L336)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L337)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L339)* |
| `public` | `procedure SetDate(AYear: UInt16; AMonth: UInt16; ADay: UInt16);` | *(L340)* |
| `public` | `procedure GetDate(var AYear: UInt16; var AMonth: UInt16; var ADay: UInt16);` | *(L341)* |
| `public` | `function GetDateText(): string;` | *(L342)* |

**Mẫu sử dụng (`TMonthCalendar`):**
```pascal
uses gui.comctrls;
var
  Obj: TMonthCalendar;
begin
  Obj := TMonthCalendar.Create(AAOwner);
  try
    { Obj.OnChange: TNotifyEvent }
    Obj.SetDate(0, 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TRichEdit` *(line 346)*

- **Kế thừa**: `TWinControl`

```pascal
  TRichEdit = class(TWinControl)
    private FReadOnly: Boolean;
    private FOnChange: TNotifyEvent;
    private procedure SetReadOnly(AValue: Boolean);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Clear();
    public procedure Append(const ALine: string);
    public procedure SetSelection(AStart: Int32; AEnd: Int32);
    public procedure SelectAll();
    public procedure SetSelFormat(ABold: Boolean; AItalic: Boolean; AColor: TColor; const AFace: string = <default>; APointSize: Int32 = <default>);
    public property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ReadOnly` | `Boolean` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetReadOnly(AValue: Boolean);` | *(L350)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L352)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L354)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L355)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L357)* |
| `public` | `procedure Clear();` | *(L358)* |
| `public` | `procedure Append(const ALine: string);` | *(L359)* |
| `public` | `procedure SetSelection(AStart: Int32; AEnd: Int32);` | *(L360)* |
| `public` | `procedure SelectAll();` | *(L361)* |
| `public` | `procedure SetSelFormat(ABold: Boolean; AItalic: Boolean; AColor: TColor; const AFace: string = <default>; APointSize: Int32 = <default>);` | *(L362)* |

**Mẫu sử dụng (`TRichEdit`):**
```pascal
uses gui.comctrls;
var
  Obj: TRichEdit;
begin
  Obj := TRichEdit.Create(AAOwner);
  try
    Obj.ReadOnly := True;
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

#### class `THotKey` *(line 368)*

- **Kế thừa**: `TWinControl`

```pascal
  THotKey = class(TWinControl)
    private FPendingKey: UInt16;
    private function GetHotKey(): UInt16;
    private procedure SetHotKey(AValue: UInt16);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    public constructor Create(AOwner: TComponent); override;
    public property HotKey: UInt16 read GetHotKey write SetHotKey;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `HotKey` | `UInt16` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetHotKey(): UInt16;` | *(L371)* |
| `private` | `procedure SetHotKey(AValue: UInt16);` | *(L372)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L374)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L376)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L378)* |

**Mẫu sử dụng (`THotKey`):**
```pascal
uses gui.comctrls;
var
  Obj: THotKey;
begin
  Obj := THotKey.Create(AAOwner);
  try
    Obj.HotKey := 0;
  finally
    Obj.Free();
  end;
end.
```

#### class `TLinkLabel` *(line 382)*

- **Kế thừa**: `TWinControl`

```pascal
  TLinkLabel = class(TWinControl)
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L384)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L386)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L388)* |

**Mẫu sử dụng (`TLinkLabel`):**
```pascal
uses gui.comctrls;
var
  Obj: TLinkLabel;
begin
  Obj := TLinkLabel.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TImageList` *(line 391)*

- **Kế thừa**: `TComponent`

```pascal
  TImageList = class(TComponent)
    private FHandle: Pointer;
    private FWidth: Int32;
    private FHeight: Int32;
    private procedure EnsureHandle();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddIcon(AHIcon: Pointer): Int32;
    public procedure Clear();
    public function Count(): Int32;
    public function Draw(ACanvas: TCanvas; AX: Int32; AY: Int32; AIndex: Int32): Boolean;
    public property Handle: Pointer read FHandle;
    public property Width: Int32 read FWidth write FWidth;
    public property Height: Int32 read FHeight write FHeight;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Handle` | `Pointer` | `read` |  |
| `Width` | `Int32` | `read / write` |  |
| `Height` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure EnsureHandle();` | *(L396)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L398)* |
| `public` | `procedure Destroy(); override;` | *(L399)* |
| `public` | `function AddIcon(AHIcon: Pointer): Int32;` | *(L400)* |
| `public` | `procedure Clear();` | *(L401)* |
| `public` | `function Count(): Int32;` | *(L402)* |
| `public` | `function Draw(ACanvas: TCanvas; AX: Int32; AY: Int32; AIndex: Int32): Boolean;` | *(L403)* |

**Mẫu sử dụng (`TImageList`):**
```pascal
uses gui.comctrls;
var
  Obj: TImageList;
begin
  Obj := TImageList.Create(AAOwner);
  try
    Obj.Width := 0;
    Res := Obj.AddIcon(AAHIcon);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTabControlItems` *(line 411)*

- **Kế thừa**: `TStringItems`

```pascal
  TTabControlItems = class(TStringItems)
    private FOwnerCtrl: TTabControl;
    public constructor Create(ACtrl: TTabControl);
    public function Add(const S: string): Int32; override;
    public procedure Clear(); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(ACtrl: TTabControl);` | *(L415)* |
| `public` | `function Add(const S: string): Int32; override;` | *(L416)* |
| `public` | `procedure Clear(); override;` | *(L417)* |

**Mẫu sử dụng (`TTabControlItems`):**
```pascal
uses gui.comctrls;
var
  Obj: TTabControlItems;
begin
  Obj := TTabControlItems.Create(AACtrl);
  try
    Res := Obj.Add('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TTabControl` *(line 420)*

- **Kế thừa**: `TWinControl`

```pascal
  TTabControl = class(TWinControl)
    private FTabs: TTabControlItems;
    private FTabIndex: Int32;
    private FOnChange: TNotifyEvent;
    private function GetTabIndex(): Int32;
    private procedure SetTabIndex(AValue: Int32);
    private procedure InsertWinTab(const ACaption: string);
    private procedure SyncTabs();
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddTab(const ACaption: string): Int32;
    public property Tabs: TTabControlItems read FTabs;
    public property TabIndex: Int32 read GetTabIndex write SetTabIndex;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Tabs` | `TTabControlItems` | `read` |  |
| `TabIndex` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetTabIndex(): Int32;` | *(L425)* |
| `private` | `procedure SetTabIndex(AValue: Int32);` | *(L426)* |
| `private` | `procedure InsertWinTab(const ACaption: string);` | *(L427)* |
| `private` | `procedure SyncTabs();` | *(L428)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L430)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L432)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L433)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L435)* |
| `public` | `procedure Destroy(); override;` | *(L436)* |
| `public` | `function AddTab(const ACaption: string): Int32;` | *(L437)* |

**Mẫu sử dụng (`TTabControl`):**
```pascal
uses gui.comctrls;
var
  Obj: TTabControl;
begin
  Obj := TTabControl.Create(AAOwner);
  try
    Obj.TabIndex := 0;
    Res := Obj.AddTab('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `THeaderControl` *(line 443)*

- **Kế thừa**: `TWinControl`

```pascal
  THeaderControl = class(TWinControl)
    private FCaptions: array of string;
    private FWidths: array of Int32;
    private FOnSectionClick: TNotifyEvent;
    private procedure InsertWinSection(const ACaption: string; AWidth: Int32; AIndex: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public function AddSection(const AText: string; AWidth: Int32 = <default>): Int32;
    public function SectionCount(): Int32;
    public function GetSectionText(AIndex: Int32): string;
    public property OnSectionClick: TNotifyEvent read FOnSectionClick write FOnSectionClick;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `OnSectionClick` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure InsertWinSection(const ACaption: string; AWidth: Int32; AIndex: Int32);` | *(L448)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L450)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L452)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L453)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L455)* |
| `public` | `function AddSection(const AText: string; AWidth: Int32 = <default>): Int32;` | *(L456)* |
| `public` | `function SectionCount(): Int32;` | *(L457)* |
| `public` | `function GetSectionText(AIndex: Int32): string;` | *(L458)* |

**Mẫu sử dụng (`THeaderControl`):**
```pascal
uses gui.comctrls;
var
  Obj: THeaderControl;
begin
  Obj := THeaderControl.Create(AAOwner);
  try
    { Obj.OnSectionClick: TNotifyEvent }
    Res := Obj.AddSection('...', 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TToolTip` *(line 462)*

- **Kế thừa**: `TComponent`

```pascal
  TToolTip = class(TComponent)
    private FHandle: Pointer;
    private FBalloon: Boolean;
    private FTitle: string;
    private FTitleIcon: Int32;
    private FMaxWidth: Int32;
    private FDelayMs: Int32;
    private procedure EnsureTooltipHandle();
    private procedure RecreateTooltipHandle();
    private procedure ApplySettings();
    private procedure SetBalloon(AValue: Boolean);
    private procedure SetMaxWidth(AValue: Int32);
    private procedure SetDelayMs(AValue: Int32);
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure Attach(AControl: TWinControl; const AText: string);
    public procedure Detach(AControl: TWinControl);
    public procedure UpdateText(AControl: TWinControl; const AText: string);
    public procedure SetTitle(const ATitle: string; AIcon: Int32 = <default>);
    public property Handle: Pointer read FHandle;
    public property Balloon: Boolean read FBalloon write SetBalloon;
    public property Title: string read FTitle;
    public property MaxWidth: Int32 read FMaxWidth write SetMaxWidth;
    public property DelayMs: Int32 read FDelayMs write SetDelayMs;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Handle` | `Pointer` | `read` |  |
| `Balloon` | `Boolean` | `read / write` |  |
| `Title` | `string` | `read` |  |
| `MaxWidth` | `Int32` | `read / write` |  |
| `DelayMs` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure EnsureTooltipHandle();` | *(L470)* |
| `private` | `procedure RecreateTooltipHandle();` | *(L471)* |
| `private` | `procedure ApplySettings();` | *(L472)* |
| `private` | `procedure SetBalloon(AValue: Boolean);` | *(L473)* |
| `private` | `procedure SetMaxWidth(AValue: Int32);` | *(L474)* |
| `private` | `procedure SetDelayMs(AValue: Int32);` | *(L475)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L477)* |
| `public` | `procedure Destroy(); override;` | *(L478)* |
| `public` | `procedure Attach(AControl: TWinControl; const AText: string);` | *(L479)* |
| `public` | `procedure Detach(AControl: TWinControl);` | *(L480)* |
| `public` | `procedure UpdateText(AControl: TWinControl; const AText: string);` | *(L481)* |
| `public` | `procedure SetTitle(const ATitle: string; AIcon: Int32 = <default>);` | *(L482)* |

**Mẫu sử dụng (`TToolTip`):**
```pascal
uses gui.comctrls;
var
  Obj: TToolTip;
begin
  Obj := TToolTip.Create(AAOwner);
  try
    Obj.Balloon := True;
    Obj.Attach(AAControl, '...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TIPAddressEdit` *(line 490)*

- **Kế thừa**: `TWinControl`

```pascal
  TIPAddressEdit = class(TWinControl)
    private FAddress: UInt32;
    private FOnChange: TNotifyEvent;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure SetAddressBytes(B1: UInt8; B2: UInt8; B3: UInt8; B4: UInt8);
    public function GetAddressBytes(out B1: UInt8; out B2: UInt8; out B3: UInt8; out B4: UInt8): Boolean;
    public function GetAddressStr(): string;
    public procedure Clear();
    public function IsBlank(): Boolean;
    public property Address: UInt32 read FAddress;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Address` | `UInt32` | `read` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L495)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L497)* |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` | *(L498)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L500)* |
| `public` | `procedure SetAddressBytes(B1: UInt8; B2: UInt8; B3: UInt8; B4: UInt8);` | *(L501)* |
| `public` | `function GetAddressBytes(out B1: UInt8; out B2: UInt8; out B3: UInt8; out B4: UInt8): Boolean;` | *(L502)* |
| `public` | `function GetAddressStr(): string;` | *(L503)* |
| `public` | `procedure Clear();` | *(L504)* |
| `public` | `function IsBlank(): Boolean;` | *(L505)* |

**Mẫu sử dụng (`TIPAddressEdit`):**
```pascal
uses gui.comctrls;
var
  Obj: TIPAddressEdit;
begin
  Obj := TIPAddressEdit.Create(AAOwner);
  try
    { Obj.OnChange: TNotifyEvent }
    Obj.SetAddressBytes(0, 0, 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TComboBoxEx` *(line 510)*

- **Kế thừa**: `TWinControl`

```pascal
  TComboBoxEx = class(TWinControl)
    private FImages: TImageList;
    private FItemIndex: Int32;
    private FPendingText: array of string;
    private FPendingImg: array of Int32;
    private FOnChange: TNotifyEvent;
    private function GetItemIndex(): Int32;
    private procedure SetItemIndex(AValue: Int32);
    private procedure SetImages(AValue: TImageList);
    private procedure InsertNativeItem(const AText: string; AImgIdx: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public function AddItem(const AText: string; AImageIndex: Int32 = <default>): Int32;
    public procedure Clear();
    public function ItemCount(): Int32;
    public property Images: TImageList read FImages write SetImages;
    public property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    public property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Images` | `TImageList` | `read / write` |  |
| `ItemIndex` | `Int32` | `read / write` |  |
| `OnChange` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetItemIndex(): Int32;` | *(L517)* |
| `private` | `procedure SetItemIndex(AValue: Int32);` | *(L518)* |
| `private` | `procedure SetImages(AValue: TImageList);` | *(L519)* |
| `private` | `procedure InsertNativeItem(const AText: string; AImgIdx: Int32);` | *(L520)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L522)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L524)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L525)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L527)* |
| `public` | `function AddItem(const AText: string; AImageIndex: Int32 = <default>): Int32;` | *(L528)* |
| `public` | `procedure Clear();` | *(L529)* |
| `public` | `function ItemCount(): Int32;` | *(L530)* |

**Mẫu sử dụng (`TComboBoxEx`):**
```pascal
uses gui.comctrls;
var
  Obj: TComboBoxEx;
begin
  Obj := TComboBoxEx.Create(AAOwner);
  try
    { Obj.Images: TImageList }
    Res := Obj.AddItem('...', 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TReBar` *(line 536)*

- **Kế thừa**: `TWinControl`

```pascal
  TReBar = class(TWinControl)
    private FBandTitles: array of string;
    private FBandCtrls: array of gui.controls.TWinControl;
    private FBandWidths: array of Int32;
    private procedure InsertNativeBand(const ATitle: string; ACtrl: TWinControl; AWidth: Int32);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    public constructor Create(AOwner: TComponent); override;
    public function AddBand(ACtrl: TWinControl; const ATitle: string = <default>; AWidth: Int32 = <default>): Int32;
    public function BandCount(): Int32;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure InsertNativeBand(const ATitle: string; ACtrl: TWinControl; AWidth: Int32);` | *(L541)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L543)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L545)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L547)* |
| `public` | `function AddBand(ACtrl: TWinControl; const ATitle: string = <default>; AWidth: Int32 = <default>): Int32;` | *(L548)* |
| `public` | `function BandCount(): Int32;` | *(L549)* |

**Mẫu sử dụng (`TReBar`):**
```pascal
uses gui.comctrls;
var
  Obj: TReBar;
begin
  Obj := TReBar.Create(AAOwner);
  try
    Res := Obj.AddBand(AACtrl, '...', 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TPager` *(line 552)*

- **Kế thừa**: `TWinControl`

```pascal
  TPager = class(TWinControl)
    private FChildCtrl: TWinControl;
    private FHorizontal: Boolean;
    private procedure SetChildCtrl(AValue: TWinControl);
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure RecalcSize();
    public property ChildControl: TWinControl read FChildCtrl write SetChildCtrl;
    public property Horizontal: Boolean read FHorizontal write FHorizontal;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ChildControl` | `TWinControl` | `read / write` |  |
| `Horizontal` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetChildCtrl(AValue: TWinControl);` | *(L556)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L558)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L560)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L562)* |
| `public` | `procedure RecalcSize();` | *(L563)* |

**Mẫu sử dụng (`TPager`):**
```pascal
uses gui.comctrls;
var
  Obj: TPager;
begin
  Obj := TPager.Create(AAOwner);
  try
    { Obj.ChildControl: TWinControl }
    Obj.RecalcSize();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.forms`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 0 | **Vars**: 2 | **Routines**: 2 | **Source**: `gui.forms.pas`
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.menus,gui.stdctrls,gui.buttons`

> GUI Forms - Object Pascal TForm & TApplication Per-Monitor V2 HiDPI Scaling, TMainMenu/TPopupMenu integration, Message Loop

### Cây kế thừa Class
```text
TObject
  `-- TScreen
TWinControl
  `-- TForm
TWinControl
  `-- TFrame
TComponent
  `-- TApplicationEvents
TObject
  `-- TAppEventSlot
TObject
  `-- TApplication
```

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `Application` | `TApplication` |  |
| `Screen` | `TScreen` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFormPosition = (poDesigned, poScreenCenter, poMainFormCenter, poDesktopCenter);
  TFormBorderStyle = (bsSizeable, bsDialog);
  TFormWindowState = (wsNormal, wsMinimized, wsMaximized);
  TPosition = TFormPosition;
  TBorderStyle = TFormBorderStyle;
  TWindowState = TFormWindowState;
  TFormStyle = (fsNormal, fsStayOnTop);
  TDropFilesEvent = gui.controls.TDropFilesEvent;
  TDpiChangedEvent = procedure(Sender: TObject; ANewDpi: UInt32) of object;
  TIdleEvent = procedure(Sender: TObject; var Done: Boolean) of object;
  TExceptionEvent = procedure(Sender: TObject; const AMessage: string) of object;
  TAppHintEvent = procedure(Sender: TObject; const AHint: string) of object;
```

#### class `TScreen` *(line 33)*

- **Kế thừa**: `TObject`

```pascal
  TScreen = class
    private function GetWidth(): Int32;
    private function GetHeight(): Int32;
    private function GetPixelsPerInch(): UInt32;
    public property Width: Int32 read GetWidth;
    public property Height: Int32 read GetHeight;
    public property PixelsPerInch: UInt32 read GetPixelsPerInch;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Width` | `Int32` | `read` |  |
| `Height` | `Int32` | `read` |  |
| `PixelsPerInch` | `UInt32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetWidth(): Int32;` | *(L35)* |
| `private` | `function GetHeight(): Int32;` | *(L36)* |
| `private` | `function GetPixelsPerInch(): UInt32;` | *(L37)* |

**Mẫu sử dụng (`TScreen`):**
```pascal
uses gui.forms;
var
  Obj: TScreen;
begin
  Obj := TScreen.Create();
  try
    { Doc thuoc tinh: Obj.Width (: Int32) }
  finally
    Obj.Free();
  end;
end.
```

#### class `TForm` *(line 44)*

- **Kế thừa**: `TWinControl`

```pascal
  TForm = class(TWinControl)
    private FPosition: TFormPosition;
    private FBorderStyle: TFormBorderStyle;
    private FWindowState: TFormWindowState;
    private FFormStyle: TFormStyle;
    private FKeyPreview: Boolean;
    private FAlphaBlend: Boolean;
    private FAlphaBlendValue: UInt8;
    private FDarkMode: Boolean;
    private FModalRunning: Boolean;
    private FShownOnce: Boolean;
    private FMenu: TMainMenu;
    private FPopupMenu: TPopupMenu;
    private FOnCreate: TNotifyEvent;
    private FOnClose: TNotifyEvent;
    private FOnCloseQuery: TCloseQueryEvent;
    private FOnDpiChanged: TDpiChangedEvent;
    private procedure SetMenu(AValue: TMainMenu);
    private procedure SetWindowState(AValue: TFormWindowState);
    private procedure SetFormStyle(AValue: TFormStyle);
    private procedure SetAlphaBlend(AValue: Boolean);
    private procedure SetAlphaBlendValue(AValue: UInt8);
    private procedure SyncAlphaBlend();
    private procedure SetDarkMode(AValue: Boolean);
    private procedure ApplyDarkModeRecursive(ACtrl: TWinControl; AEnable: Boolean);
    private procedure ApplyPositionAndClamp();
    private function GetPixelsPerInch(): UInt32;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    protected procedure HandleContextMenu(AXScreen: Int32; AYScreen: Int32); override;
    protected function HandleCloseQuery(): Boolean; override;
    protected procedure HandleDestroy(); override;
    protected procedure DoDpiChanged(ANewDpi: UInt32); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure DoCreate(); virtual;
    public procedure Show();
    public function ShowModal(): Int32;
    public procedure Hide();
    public procedure Close();
    public procedure TriggerMenuCommand(AItem: TMenuItem);
    public property Position: TFormPosition read FPosition write FPosition;
    public property BorderStyle: TFormBorderStyle read FBorderStyle write FBorderStyle;
    public property WindowState: TFormWindowState read FWindowState write SetWindowState;
    public property FormStyle: TFormStyle read FFormStyle write SetFormStyle;
    public property KeyPreview: Boolean read FKeyPreview write FKeyPreview;
    public property AlphaBlend: Boolean read FAlphaBlend write SetAlphaBlend;
    public property AlphaBlendValue: UInt8 read FAlphaBlendValue write SetAlphaBlendValue;
    public property DarkMode: Boolean read FDarkMode write SetDarkMode;
    public property Menu: TMainMenu read FMenu write SetMenu;
    public property PopupMenu: TPopupMenu read FPopupMenu write FPopupMenu;
    public property PixelsPerInch: UInt32 read GetPixelsPerInch;
    public property OnCreate: TNotifyEvent read FOnCreate write FOnCreate;
    public property OnClose: TNotifyEvent read FOnClose write FOnClose;
    public property OnCloseQuery: TCloseQueryEvent read FOnCloseQuery write FOnCloseQuery;
    public property OnDpiChanged: TDpiChangedEvent read FOnDpiChanged write FOnDpiChanged;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Position` | `TFormPosition` | `read / write` |  |
| `BorderStyle` | `TFormBorderStyle` | `read / write` |  |
| `WindowState` | `TFormWindowState` | `read / write` |  |
| `FormStyle` | `TFormStyle` | `read / write` |  |
| `KeyPreview` | `Boolean` | `read / write` |  |
| `AlphaBlend` | `Boolean` | `read / write` |  |
| `AlphaBlendValue` | `UInt8` | `read / write` |  |
| `DarkMode` | `Boolean` | `read / write` |  |
| `Menu` | `TMainMenu` | `read / write` |  |
| `PopupMenu` | `TPopupMenu` | `read / write` |  |
| `PixelsPerInch` | `UInt32` | `read` |  |
| `OnCreate` | `TNotifyEvent` | `read / write` |  |
| `OnClose` | `TNotifyEvent` | `read / write` |  |
| `OnCloseQuery` | `TCloseQueryEvent` | `read / write` |  |
| `OnDpiChanged` | `TDpiChangedEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetMenu(AValue: TMainMenu);` | *(L62)* |
| `private` | `procedure SetWindowState(AValue: TFormWindowState);` | *(L63)* |
| `private` | `procedure SetFormStyle(AValue: TFormStyle);` | *(L64)* |
| `private` | `procedure SetAlphaBlend(AValue: Boolean);` | *(L65)* |
| `private` | `procedure SetAlphaBlendValue(AValue: UInt8);` | *(L66)* |
| `private` | `procedure SyncAlphaBlend();` | *(L67)* |
| `private` | `procedure SetDarkMode(AValue: Boolean);` | *(L68)* |
| `private` | `procedure ApplyDarkModeRecursive(ACtrl: TWinControl; AEnable: Boolean);` | *(L69)* |
| `private` | `procedure ApplyPositionAndClamp();` | *(L70)* |
| `private` | `function GetPixelsPerInch(): UInt32;` | *(L71)* |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L73)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L75)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L76)* |
| `protected` | `procedure HandleContextMenu(AXScreen: Int32; AYScreen: Int32); override;` | *(L77)* |
| `protected` | `function HandleCloseQuery(): Boolean; override;` | *(L78)* |
| `protected` | `procedure HandleDestroy(); override;` | *(L79)* |
| `protected` | `procedure DoDpiChanged(ANewDpi: UInt32); override;` | *(L80)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L82)* |
| `public` | `procedure DoCreate(); virtual;` | *(L83)* |
| `public` | `procedure Show();` | *(L84)* |
| `public` | `function ShowModal(): Int32;` | *(L85)* |
| `public` | `procedure Hide();` | *(L86)* |
| `public` | `procedure Close();` | *(L87)* |
| `public` | `procedure TriggerMenuCommand(AItem: TMenuItem);` | *(L88)* |

**Mẫu sử dụng (`TForm`):**
```pascal
uses gui.forms;
var
  Obj: TForm;
begin
  Obj := TForm.Create(AAOwner);
  try
    { Obj.Position: TFormPosition }
    Obj.DoCreate();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFrame` *(line 106)*

- **Kế thừa**: `TWinControl`

```pascal
  TFrame = class(TWinControl)
    private FOnCreate: TNotifyEvent;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure DoCreate(); virtual;
    public property OnCreate: TNotifyEvent read FOnCreate write FOnCreate;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `OnCreate` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` | *(L110)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L113)* |
| `public` | `procedure DoCreate(); virtual;` | *(L114)* |

**Mẫu sử dụng (`TFrame`):**
```pascal
uses gui.forms;
var
  Obj: TFrame;
begin
  Obj := TFrame.Create(AAOwner);
  try
    { Obj.OnCreate: TNotifyEvent }
    Obj.DoCreate();
  finally
    Obj.Free();
  end;
end.
```

#### class `TApplicationEvents` *(line 118)*

- **Kế thừa**: `TComponent`

```pascal
  TApplicationEvents = class(TComponent)
    private FOnIdle: TIdleEvent;
    private FOnException: TExceptionEvent;
    private FOnActivate: TNotifyEvent;
    private FOnDeactivate: TNotifyEvent;
    private FOnMinimize: TNotifyEvent;
    private FOnRestore: TNotifyEvent;
    private FOnHint: TAppHintEvent;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public property OnIdle: TIdleEvent read FOnIdle write FOnIdle;
    public property OnException: TExceptionEvent read FOnException write FOnException;
    public property OnActivate: TNotifyEvent read FOnActivate write FOnActivate;
    public property OnDeactivate: TNotifyEvent read FOnDeactivate write FOnDeactivate;
    public property OnMinimize: TNotifyEvent read FOnMinimize write FOnMinimize;
    public property OnRestore: TNotifyEvent read FOnRestore write FOnRestore;
    public property OnHint: TAppHintEvent read FOnHint write FOnHint;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `OnIdle` | `TIdleEvent` | `read / write` |  |
| `OnException` | `TExceptionEvent` | `read / write` |  |
| `OnActivate` | `TNotifyEvent` | `read / write` |  |
| `OnDeactivate` | `TNotifyEvent` | `read / write` |  |
| `OnMinimize` | `TNotifyEvent` | `read / write` |  |
| `OnRestore` | `TNotifyEvent` | `read / write` |  |
| `OnHint` | `TAppHintEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L128)* |
| `public` | `procedure Destroy(); override;` | *(L129)* |

**Mẫu sử dụng (`TApplicationEvents`):**
```pascal
uses gui.forms;
var
  Obj: TApplicationEvents;
begin
  Obj := TApplicationEvents.Create(AAOwner);
  try
    { Obj.OnIdle: TIdleEvent }
  finally
    Obj.Free();
  end;
end.
```

#### class `TAppEventSlot` *(line 139)*

- **Kế thừa**: `TObject`

```pascal
  TAppEventSlot = class
    public Target: TApplicationEvents;
  end;
```

**Mẫu sử dụng (`TAppEventSlot`):**
```pascal
uses gui.forms;
var
  Obj: TAppEventSlot;
begin
  Obj := TAppEventSlot.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TApplication` *(line 144)*

- **Kế thừa**: `TObject`

```pascal
  TApplication = class
    private FMainForm: TForm;
    private FTitle: string;
    private FTerminated: Boolean;
    private FInitialized: Boolean;
    private FEventSlots: array of gui.forms.TAppEventSlot;
    private procedure RegisterEvents(AEv: TApplicationEvents);
    private procedure UnregisterEvents(AEv: TApplicationEvents);
    private function HasIdleHandlers(): Boolean;
    private function HasExceptionHandlers(): Boolean;
    private procedure DispatchNotifyEvent(AKind: Int32);
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Initialize();
    public procedure Run();
    public procedure Terminate();
    public procedure ProcessMessages();
    public procedure TriggerIdle();
    public procedure HandleException(ASender: TObject; const AMessage: string);
    public procedure NotifyHint(const AHint: string);
    public function ComCtlMajorVersion(): UInt32;
    public function ExeName(): string;
    public function MessageBox(const AText: string; const ACaption: string; AFlags: UInt32): Int32;
    public property MainForm: TForm read FMainForm write FMainForm;
    public property Title: string read FTitle write FTitle;
    public property Terminated: Boolean read FTerminated;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MainForm` | `TForm` | `read / write` |  |
| `Title` | `string` | `read / write` |  |
| `Terminated` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure RegisterEvents(AEv: TApplicationEvents);` | *(L151)* |
| `private` | `procedure UnregisterEvents(AEv: TApplicationEvents);` | *(L152)* |
| `private` | `function HasIdleHandlers(): Boolean;` | *(L153)* |
| `private` | `function HasExceptionHandlers(): Boolean;` | *(L154)* |
| `private` | `procedure DispatchNotifyEvent(AKind: Int32);` | *(L155)* |
| `public` | `constructor Create();` | *(L157)* |
| `public` | `procedure Destroy(); override;` | *(L158)* |
| `public` | `procedure Initialize();` | *(L159)* |
| `public` | `procedure Run();` | *(L160)* |
| `public` | `procedure Terminate();` | *(L161)* |
| `public` | `procedure ProcessMessages();` | *(L162)* |
| `public` | `procedure TriggerIdle();` | *(L163)* |
| `public` | `procedure HandleException(ASender: TObject; const AMessage: string);` | *(L164)* |
| `public` | `procedure NotifyHint(const AHint: string);` | *(L165)* |
| `public` | `function ComCtlMajorVersion(): UInt32;` | *(L166)* |
| `public` | `function ExeName(): string;` | *(L167)* |
| `public` | `function MessageBox(const AText: string; const ACaption: string; AFlags: UInt32): Int32;` | *(L168)* |

**Mẫu sử dụng (`TApplication`):**
```pascal
uses gui.forms;
var
  Obj: TApplication;
begin
  Obj := TApplication.Create();
  try
    { Obj.MainForm: TForm }
    Obj.Initialize();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function InputQuery(const ACaption: string; const APrompt: string; var AValue: string): Boolean;` | `Res := InputQuery('...', '...', OutAValue);` | *(L178)* |
| `function InputBox(const ACaption: string; const APrompt: string; const ADefault: string): string;` | `Res := InputBox('...', '...', '...');` | *(L179)* |

---

## Unit `gui.dialogs`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 0 | **Vars**: 1 | **Routines**: 3 | **Source**: `gui.dialogs.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls`

> GUI Dialogs & Clipboard - Object Pascal ShowMessage, MessageDlg, TOpenDialog, TSaveDialog, TColorDialog, TFontDialog, SelectDirectory & TClipboard

### Cây kế thừa Class
```text
TComponent
  `-- TCommonDialog
      |-- TOpenDialog
      |   |-- TSaveDialog
      |   |   `-- TSavePictureDialog
      |   `-- TOpenPictureDialog
      |-- TPrinterSetupDialog
      |-- TColorDialog
      |-- TFontDialog
      |-- TTaskDialog
      |-- TFindDialog
      |   `-- TReplaceDialog
      |-- TPrintDialog
      `-- TPageSetupDialog
TObject
  `-- TClipboard
```

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `Clipboard` | `TClipboard` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TMsgDlgType = (mtInformation, mtWarning, mtError, mtConfirmation);
  TMsgDlgBtn = (mbOk, mbCancel, mbYes, mbNo);
  TMsgDlgButtons = set of TMsgDlgBtn;
  TTaskDialogIcon = (tdiNone, tdiInformation, tdiWarning, tdiError, tdiShield);
  TTaskDialogBtn = (tdbOk, tdbYes, tdbNo, tdbCancel, tdbRetry, tdbClose);
  TTaskDialogButtons = set of TTaskDialogBtn;
  TFindOption = (frMatchCase, frWholeWord, frFindNext, frReplace, frReplaceAll);
  TFindOptions = set of TFindOption;
```

#### class `TCommonDialog` *(line 20)*

- **Kế thừa**: `TComponent`

```pascal
  TCommonDialog = class(TComponent)
    private FTitle: string;
    public function Execute(): Boolean; virtual;
    public property Title: string read FTitle write FTitle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Title` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Execute(): Boolean; virtual;` | *(L24)* |

**Mẫu sử dụng (`TCommonDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TCommonDialog;
begin
  Obj := TCommonDialog.Create();
  try
    Obj.Title := '...';
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TOpenDialog` *(line 28)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TOpenDialog = class(TCommonDialog)
    private FFileName: string;
    private FFilter: string;
    private FDefaultExt: string;
    public function Execute(): Boolean; override;
    public property FileName: string read FFileName write FFileName;
    public property Filter: string read FFilter write FFilter;
    public property DefaultExt: string read FDefaultExt write FDefaultExt;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `FileName` | `string` | `read / write` |  |
| `Filter` | `string` | `read / write` |  |
| `DefaultExt` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Execute(): Boolean; override;` | *(L34)* |

**Mẫu sử dụng (`TOpenDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TOpenDialog;
begin
  Obj := TOpenDialog.Create();
  try
    Obj.FileName := '...';
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TSaveDialog` *(line 40)*

- **Kế thừa**: `TOpenDialog`

```pascal
  TSaveDialog = class(TOpenDialog)
    public function Execute(): Boolean; override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Execute(): Boolean; override;` | *(L42)* |

**Mẫu sử dụng (`TSaveDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TSaveDialog;
begin
  Obj := TSaveDialog.Create();
  try
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TOpenPictureDialog` *(line 45)*

- **Kế thừa**: `TOpenDialog`

```pascal
  TOpenPictureDialog = class(TOpenDialog)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L47)* |

**Mẫu sử dụng (`TOpenPictureDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TOpenPictureDialog;
begin
  Obj := TOpenPictureDialog.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TSavePictureDialog` *(line 50)*

- **Kế thừa**: `TSaveDialog`

```pascal
  TSavePictureDialog = class(TSaveDialog)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L52)* |

**Mẫu sử dụng (`TSavePictureDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TSavePictureDialog;
begin
  Obj := TSavePictureDialog.Create(AAOwner);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TPrinterSetupDialog` *(line 55)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TPrinterSetupDialog = class(TCommonDialog)
    public function Execute(): Boolean; override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Execute(): Boolean; override;` | *(L57)* |

**Mẫu sử dụng (`TPrinterSetupDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TPrinterSetupDialog;
begin
  Obj := TPrinterSetupDialog.Create();
  try
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TColorDialog` *(line 60)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TColorDialog = class(TCommonDialog)
    private FColor: TColor;
    public function Execute(): Boolean; override;
    public property Color: TColor read FColor write FColor;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Color` | `TColor` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Execute(): Boolean; override;` | *(L64)* |

**Mẫu sử dụng (`TColorDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TColorDialog;
begin
  Obj := TColorDialog.Create();
  try
    { Obj.Color: TColor }
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFontDialog` *(line 68)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TFontDialog = class(TCommonDialog)
    private FFont: TFont;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function Execute(): Boolean; override;
    public property Font: TFont read FFont;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Font` | `TFont` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L72)* |
| `public` | `procedure Destroy(); override;` | *(L73)* |
| `public` | `function Execute(): Boolean; override;` | *(L74)* |

**Mẫu sử dụng (`TFontDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TFontDialog;
begin
  Obj := TFontDialog.Create(AAOwner);
  try
    { Doc thuoc tinh: Obj.Font (: TFont) }
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TClipboard` *(line 78)*

- **Kế thừa**: `TObject`

```pascal
  TClipboard = class
    private function GetAsText(): string;
    private procedure SetAsText(const AValue: string);
    public function HasText(): Boolean;
    public function HasFiles(): Boolean;
    public function GetFiles(AOutFiles: TStringItems): Boolean;
    public function SetFiles(AFiles: TStringItems): Boolean;
    public function HasBitmap(): Boolean;
    public function SetBitmap(ABmp: TBitmap): Boolean;
    public property AsText: string read GetAsText write SetAsText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `AsText` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetAsText(): string;` | *(L80)* |
| `private` | `procedure SetAsText(const AValue: string);` | *(L81)* |
| `public` | `function HasText(): Boolean;` | *(L83)* |
| `public` | `function HasFiles(): Boolean;` | *(L84)* |
| `public` | `function GetFiles(AOutFiles: TStringItems): Boolean;` | *(L85)* |
| `public` | `function SetFiles(AFiles: TStringItems): Boolean;` | *(L86)* |
| `public` | `function HasBitmap(): Boolean;` | *(L87)* |
| `public` | `function SetBitmap(ABmp: TBitmap): Boolean;` | *(L88)* |

**Mẫu sử dụng (`TClipboard`):**
```pascal
uses gui.dialogs;
var
  Obj: TClipboard;
begin
  Obj := TClipboard.Create();
  try
    Obj.AsText := '...';
    Res := Obj.HasText();
  finally
    Obj.Free();
  end;
end.
```

#### class `TTaskDialog` *(line 96)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TTaskDialog = class(TCommonDialog)
    private FMainInstruction: string;
    private FContent: string;
    private FExpandedInfo: string;
    private FFooter: string;
    private FMainIcon: TTaskDialogIcon;
    private FCommonButtons: TTaskDialogButtons;
    private FDefaultButton: Int32;
    private FModalResult: Int32;
    public constructor Create(AOwner: TComponent); override;
    public function Execute(): Boolean; override;
    public property MainInstruction: string read FMainInstruction write FMainInstruction;
    public property Content: string read FContent write FContent;
    public property ExpandedInfo: string read FExpandedInfo write FExpandedInfo;
    public property Footer: string read FFooter write FFooter;
    public property MainIcon: TTaskDialogIcon read FMainIcon write FMainIcon;
    public property CommonButtons: TTaskDialogButtons read FCommonButtons write FCommonButtons;
    public property DefaultButton: Int32 read FDefaultButton write FDefaultButton;
    public property ModalResult: Int32 read FModalResult;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MainInstruction` | `string` | `read / write` |  |
| `Content` | `string` | `read / write` |  |
| `ExpandedInfo` | `string` | `read / write` |  |
| `Footer` | `string` | `read / write` |  |
| `MainIcon` | `TTaskDialogIcon` | `read / write` |  |
| `CommonButtons` | `TTaskDialogButtons` | `read / write` |  |
| `DefaultButton` | `Int32` | `read / write` |  |
| `ModalResult` | `Int32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L107)* |
| `public` | `function Execute(): Boolean; override;` | *(L108)* |

**Mẫu sử dụng (`TTaskDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TTaskDialog;
begin
  Obj := TTaskDialog.Create(AAOwner);
  try
    Obj.MainInstruction := '...';
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFindDialog` *(line 122)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TFindDialog = class(TCommonDialog)
    private FFindText: string;
    private FMatchCase: Boolean;
    private FWholeWord: Boolean;
    private FOnFind: TNotifyEvent;
    public constructor Create(AOwner: TComponent); override;
    public function Execute(): Boolean; override;
    public property FindText: string read FFindText write FFindText;
    public property MatchCase: Boolean read FMatchCase write FMatchCase;
    public property WholeWord: Boolean read FWholeWord write FWholeWord;
    public property OnFind: TNotifyEvent read FOnFind write FOnFind;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `FindText` | `string` | `read / write` |  |
| `MatchCase` | `Boolean` | `read / write` |  |
| `WholeWord` | `Boolean` | `read / write` |  |
| `OnFind` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L129)* |
| `public` | `function Execute(): Boolean; override;` | *(L130)* |

**Mẫu sử dụng (`TFindDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TFindDialog;
begin
  Obj := TFindDialog.Create(AAOwner);
  try
    Obj.FindText := '...';
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TReplaceDialog` *(line 137)*

- **Kế thừa**: `TFindDialog`

```pascal
  TReplaceDialog = class(TFindDialog)
    private FReplaceText: string;
    private FReplaceAllClicked: Boolean;
    private FOnReplace: TNotifyEvent;
    public constructor Create(AOwner: TComponent); override;
    public function Execute(): Boolean; override;
    public property ReplaceText: string read FReplaceText write FReplaceText;
    public property ReplaceAllClicked: Boolean read FReplaceAllClicked;
    public property OnReplace: TNotifyEvent read FOnReplace write FOnReplace;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ReplaceText` | `string` | `read / write` |  |
| `ReplaceAllClicked` | `Boolean` | `read` |  |
| `OnReplace` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L143)* |
| `public` | `function Execute(): Boolean; override;` | *(L144)* |

**Mẫu sử dụng (`TReplaceDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TReplaceDialog;
begin
  Obj := TReplaceDialog.Create(AAOwner);
  try
    Obj.ReplaceText := '...';
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TPrintDialog` *(line 150)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TPrintDialog = class(TCommonDialog)
    private FFromPage: Int32;
    private FToPage: Int32;
    private FMinPage: Int32;
    private FMaxPage: Int32;
    private FCopies: Int32;
    private FPrintToFile: Boolean;
    private FPrinterDC: Pointer;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function Execute(): Boolean; override;
    public property FromPage: Int32 read FFromPage write FFromPage;
    public property ToPage: Int32 read FToPage write FToPage;
    public property MinPage: Int32 read FMinPage write FMinPage;
    public property MaxPage: Int32 read FMaxPage write FMaxPage;
    public property Copies: Int32 read FCopies write FCopies;
    public property PrintToFile: Boolean read FPrintToFile write FPrintToFile;
    public property PrinterDC: Pointer read FPrinterDC;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `FromPage` | `Int32` | `read / write` |  |
| `ToPage` | `Int32` | `read / write` |  |
| `MinPage` | `Int32` | `read / write` |  |
| `MaxPage` | `Int32` | `read / write` |  |
| `Copies` | `Int32` | `read / write` |  |
| `PrintToFile` | `Boolean` | `read / write` |  |
| `PrinterDC` | `Pointer` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L160)* |
| `public` | `procedure Destroy(); override;` | *(L161)* |
| `public` | `function Execute(): Boolean; override;` | *(L162)* |

**Mẫu sử dụng (`TPrintDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TPrintDialog;
begin
  Obj := TPrintDialog.Create(AAOwner);
  try
    Obj.FromPage := 0;
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

#### class `TPageSetupDialog` *(line 172)*

- **Kế thừa**: `TCommonDialog`

```pascal
  TPageSetupDialog = class(TCommonDialog)
    private FMarginLeft: Int32;
    private FMarginTop: Int32;
    private FMarginRight: Int32;
    private FMarginBottom: Int32;
    private FPaperWidth: Int32;
    private FPaperHeight: Int32;
    public constructor Create(AOwner: TComponent); override;
    public function Execute(): Boolean; override;
    public property MarginLeft: Int32 read FMarginLeft write FMarginLeft;
    public property MarginTop: Int32 read FMarginTop write FMarginTop;
    public property MarginRight: Int32 read FMarginRight write FMarginRight;
    public property MarginBottom: Int32 read FMarginBottom write FMarginBottom;
    public property PaperWidth: Int32 read FPaperWidth;
    public property PaperHeight: Int32 read FPaperHeight;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MarginLeft` | `Int32` | `read / write` |  |
| `MarginTop` | `Int32` | `read / write` |  |
| `MarginRight` | `Int32` | `read / write` |  |
| `MarginBottom` | `Int32` | `read / write` |  |
| `PaperWidth` | `Int32` | `read` |  |
| `PaperHeight` | `Int32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L181)* |
| `public` | `function Execute(): Boolean; override;` | *(L182)* |

**Mẫu sử dụng (`TPageSetupDialog`):**
```pascal
uses gui.dialogs;
var
  Obj: TPageSetupDialog;
begin
  Obj := TPageSetupDialog.Create(AAOwner);
  try
    Obj.MarginLeft := 0;
    Res := Obj.Execute();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure ShowMessage(const AMsg: string);` | `ShowMessage('...');` | *(L194)* |
| `function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType; AButtons: TMsgDlgButtons): Int32;` | `Res := MessageDlg('...', AADlgType, AAButtons);` | *(L195)* |
| `function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;` | `Res := SelectDirectory('...', OutADirectory);` | *(L197)* |

---

## Unit `gui.printers`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `gui.printers.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics`

> GUI Printers - Object Pascal TPrinter (GDI Print Engine & Lazy winspool.drv) Zero static winspool.drv imports: printer enumeration loads dynamically on demand.

### Cây kế thừa Class
```text
TObject
  `-- TPrinter
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TPrinterOrientation = (poPortrait, poLandscape);
```

#### class `TPrinter` *(line 17)*

- **Kế thừa**: `TObject`

```pascal
  TPrinter = class
    private FPrinters: TStringItems;
    private FPrinterIndex: Int32;
    private FTitle: string;
    private FOrientation: TPrinterOrientation;
    private FPrinting: Boolean;
    private FAborted: Boolean;
    private FPageNumber: Int32;
    private FPageWidth: Int32;
    private FPageHeight: Int32;
    private FDpiX: Int32;
    private FDpiY: Int32;
    private FPrinterDC: Pointer;
    private FOwnsDC: Boolean;
    private FCanvas: TCanvas;
    private procedure ClosePrinterDC();
    private procedure SetPrinterIndex(AValue: Int32);
    private procedure RefreshCapabilities();
    public constructor Create();
    public procedure Destroy(); override;
    public procedure RefreshPrinters();
    public procedure AttachDC(AHdc: Pointer; AOwnsDC: Boolean = <default>);
    public procedure BeginDoc();
    public procedure NewPage();
    public procedure EndDoc();
    public procedure Abort();
    public property Printers: TStringItems read FPrinters;
    public property PrinterIndex: Int32 read FPrinterIndex write SetPrinterIndex;
    public property Title: string read FTitle write FTitle;
    public property Orientation: TPrinterOrientation read FOrientation write FOrientation;
    public property Printing: Boolean read FPrinting;
    public property Aborted: Boolean read FAborted;
    public property PageNumber: Int32 read FPageNumber;
    public property PageWidth: Int32 read FPageWidth;
    public property PageHeight: Int32 read FPageHeight;
    public property DpiX: Int32 read FDpiX;
    public property DpiY: Int32 read FDpiY;
    public property Handle: Pointer read FPrinterDC;
    public property Canvas: TCanvas read FCanvas;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Printers` | `TStringItems` | `read` |  |
| `PrinterIndex` | `Int32` | `read / write` |  |
| `Title` | `string` | `read / write` |  |
| `Orientation` | `TPrinterOrientation` | `read / write` |  |
| `Printing` | `Boolean` | `read` |  |
| `Aborted` | `Boolean` | `read` |  |
| `PageNumber` | `Int32` | `read` |  |
| `PageWidth` | `Int32` | `read` |  |
| `PageHeight` | `Int32` | `read` |  |
| `DpiX` | `Int32` | `read` |  |
| `DpiY` | `Int32` | `read` |  |
| `Handle` | `Pointer` | `read` |  |
| `Canvas` | `TCanvas` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure ClosePrinterDC();` | *(L33)* |
| `private` | `procedure SetPrinterIndex(AValue: Int32);` | *(L34)* |
| `private` | `procedure RefreshCapabilities();` | *(L35)* |
| `public` | `constructor Create();` | *(L37)* |
| `public` | `procedure Destroy(); override;` | *(L38)* |
| `public` | `procedure RefreshPrinters();` | *(L39)* |
| `public` | `procedure AttachDC(AHdc: Pointer; AOwnsDC: Boolean = <default>);` | *(L40)* |
| `public` | `procedure BeginDoc();` | *(L41)* |
| `public` | `procedure NewPage();` | *(L42)* |
| `public` | `procedure EndDoc();` | *(L43)* |
| `public` | `procedure Abort();` | *(L44)* |

**Mẫu sử dụng (`TPrinter`):**
```pascal
uses gui.printers;
var
  Obj: TPrinter;
begin
  Obj := TPrinter.Create();
  try
    Obj.PrinterIndex := 0;
    Obj.RefreshPrinters();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Printer(): TPrinter;` | `Res := Printer();` | *(L60)* |
| `procedure ReleasePrinter();` | `ReleasePrinter();` | *(L61)* |

---

## Unit `gui.inifiles`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.inifiles.pas`
- **Uses**: `gui.win32,gui.classes`

> GUI IniFiles - Clean-Room Object Pascal INI Configuration File Classes Provides TCustomIniFile, TIniFile and TMemIniFile (UTF-8 without BOM).

### Cây kế thừa Class
```text
TObject
  `-- TCustomIniFile
      |-- TIniFile
      `-- TMemIniFile
```

#### record `TIniEntry` *(line 14)*

```pascal
  TIniEntry = record
    public Key: string;
    public Value: string;
  end;
```

#### record `TIniSection` *(line 19)*

```pascal
  TIniSection = record
    public Name: string;
    public Entries: array of gui.inifiles.TIniEntry;
  end;
```

#### class `TCustomIniFile` *(line 24)*

- **Kế thừa**: `TObject`

```pascal
  TCustomIniFile = class
    private FFileName: string;
    protected FSections: array of gui.inifiles.TIniSection;
    protected function FindSection(const ASection: string): Int;
    protected function EnsureSection(const ASection: string): Int;
    protected function FindKey(ASecIdx: Int; const AIdent: string): Int;
    protected procedure ParseContent(const AText: string);
    protected function RenderContent(): string;
    protected procedure LoadFromDisk();
    protected procedure SaveToDisk();
    public constructor Create(const AFileName: string); virtual;
    public function ReadString(const ASection: string; const AIdent: string; const ADefault: string): string; virtual;
    public procedure WriteString(const ASection: string; const AIdent: string; const AValue: string); virtual;
    public function ReadInteger(const ASection: string; const AIdent: string; ADefault: Int64): Int64; virtual;
    public procedure WriteInteger(const ASection: string; const AIdent: string; AValue: Int64); virtual;
    public function ReadBool(const ASection: string; const AIdent: string; ADefault: Boolean): Boolean; virtual;
    public procedure WriteBool(const ASection: string; const AIdent: string; AValue: Boolean); virtual;
    public function ReadFloat(const ASection: string; const AIdent: string; ADefault: Float64): Float64; virtual;
    public procedure WriteFloat(const ASection: string; const AIdent: string; AValue: Float64); virtual;
    public procedure ReadSection(const ASection: string; AStrings: TStringItems); virtual;
    public procedure ReadSections(AStrings: TStringItems); virtual;
    public procedure ReadSectionValues(const ASection: string; AStrings: TStringItems); virtual;
    public function SectionExists(const ASection: string): Boolean; virtual;
    public function ValueExists(const ASection: string; const AIdent: string): Boolean; virtual;
    public procedure DeleteKey(const ASection: string; const AIdent: string); virtual;
    public procedure EraseSection(const ASection: string); virtual;
    public procedure UpdateFile(); virtual;
    public property FileName: string read FFileName;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `FileName` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function FindSection(const ASection: string): Int;` | *(L29)* |
| `protected` | `function EnsureSection(const ASection: string): Int;` | *(L30)* |
| `protected` | `function FindKey(ASecIdx: Int; const AIdent: string): Int;` | *(L31)* |
| `protected` | `procedure ParseContent(const AText: string);` | *(L32)* |
| `protected` | `function RenderContent(): string;` | *(L33)* |
| `protected` | `procedure LoadFromDisk();` | *(L34)* |
| `protected` | `procedure SaveToDisk();` | *(L35)* |
| `public` | `constructor Create(const AFileName: string); virtual;` | *(L37)* |
| `public` | `function ReadString(const ASection: string; const AIdent: string; const ADefault: string): string; virtual;` | *(L38)* |
| `public` | `procedure WriteString(const ASection: string; const AIdent: string; const AValue: string); virtual;` | *(L39)* |
| `public` | `function ReadInteger(const ASection: string; const AIdent: string; ADefault: Int64): Int64; virtual;` | *(L40)* |
| `public` | `procedure WriteInteger(const ASection: string; const AIdent: string; AValue: Int64); virtual;` | *(L41)* |
| `public` | `function ReadBool(const ASection: string; const AIdent: string; ADefault: Boolean): Boolean; virtual;` | *(L42)* |
| `public` | `procedure WriteBool(const ASection: string; const AIdent: string; AValue: Boolean); virtual;` | *(L43)* |
| `public` | `function ReadFloat(const ASection: string; const AIdent: string; ADefault: Float64): Float64; virtual;` | *(L44)* |
| `public` | `procedure WriteFloat(const ASection: string; const AIdent: string; AValue: Float64); virtual;` | *(L45)* |
| `public` | `procedure ReadSection(const ASection: string; AStrings: TStringItems); virtual;` | *(L46)* |
| `public` | `procedure ReadSections(AStrings: TStringItems); virtual;` | *(L47)* |
| `public` | `procedure ReadSectionValues(const ASection: string; AStrings: TStringItems); virtual;` | *(L48)* |
| `public` | `function SectionExists(const ASection: string): Boolean; virtual;` | *(L49)* |
| `public` | `function ValueExists(const ASection: string; const AIdent: string): Boolean; virtual;` | *(L50)* |
| `public` | `procedure DeleteKey(const ASection: string; const AIdent: string); virtual;` | *(L51)* |
| `public` | `procedure EraseSection(const ASection: string); virtual;` | *(L52)* |
| `public` | `procedure UpdateFile(); virtual;` | *(L53)* |

**Mẫu sử dụng (`TCustomIniFile`):**
```pascal
uses gui.inifiles;
var
  Obj: TCustomIniFile;
begin
  Obj := TCustomIniFile.Create('...');
  try
    { Doc thuoc tinh: Obj.FileName (: string) }
    Res := Obj.ReadString('...', '...', '...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TIniFile` *(line 57)*

- **Kế thừa**: `TCustomIniFile`

```pascal
  TIniFile = class(TCustomIniFile)
    public constructor Create(const AFileName: string); override;
    public procedure WriteString(const ASection: string; const AIdent: string; const AValue: string); override;
    public procedure DeleteKey(const ASection: string; const AIdent: string); override;
    public procedure EraseSection(const ASection: string); override;
    public procedure UpdateFile(); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const AFileName: string); override;` | *(L59)* |
| `public` | `procedure WriteString(const ASection: string; const AIdent: string; const AValue: string); override;` | *(L60)* |
| `public` | `procedure DeleteKey(const ASection: string; const AIdent: string); override;` | *(L61)* |
| `public` | `procedure EraseSection(const ASection: string); override;` | *(L62)* |
| `public` | `procedure UpdateFile(); override;` | *(L63)* |

**Mẫu sử dụng (`TIniFile`):**
```pascal
uses gui.inifiles;
var
  Obj: TIniFile;
begin
  Obj := TIniFile.Create('...');
  try
    Obj.WriteString('...', '...', '...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TMemIniFile` *(line 66)*

- **Kế thừa**: `TCustomIniFile`

```pascal
  TMemIniFile = class(TCustomIniFile)
    public constructor Create(const AFileName: string); override;
    public procedure UpdateFile(); override;
    public procedure Clear();
    public procedure SetStrings(AList: TStringItems);
    public procedure GetStrings(AList: TStringItems);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const AFileName: string); override;` | *(L68)* |
| `public` | `procedure UpdateFile(); override;` | *(L69)* |
| `public` | `procedure Clear();` | *(L70)* |
| `public` | `procedure SetStrings(AList: TStringItems);` | *(L71)* |
| `public` | `procedure GetStrings(AList: TStringItems);` | *(L72)* |

**Mẫu sử dụng (`TMemIniFile`):**
```pascal
uses gui.inifiles;
var
  Obj: TMemIniFile;
begin
  Obj := TMemIniFile.Create('...');
  try
    Obj.UpdateFile();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.registry`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 13 | **Vars**: 4 | **Routines**: 0 | **Source**: `gui.registry.pas`
- **Uses**: `gui.win32,gui.classes`
- **External Libs**: `advapi32`

> GUI Registry - Clean-Room Windows Registry Access Wrapper (advapi32) Provides TRegistry using Unicode (W) Win32 Registry APIs.

### Cây kế thừa Class
```text
TObject
  `-- TRegistry
```

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `KEY_QUERY_VALUE` | `1` |  |
| `KEY_SET_VALUE` | `2` |  |
| `KEY_CREATE_SUB_KEY` | `4` |  |
| `KEY_ENUMERATE_SUB_KEYS` | `8` |  |
| `STANDARD_RIGHTS_READ` | `131072` |  |
| `KEY_READ` | `131097` |  |
| `KEY_WRITE` | `131078` |  |
| `KEY_ALL_ACCESS` | `983103` |  |
| `REG_NONE` | `0` |  |
| `REG_SZ` | `1` |  |
| `REG_EXPAND_SZ` | `2` |  |
| `REG_BINARY` | `3` |  |
| `REG_DWORD` | `4` |  |

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `HKEY_CLASSES_ROOT` | `Pointer` |  |
| `HKEY_CURRENT_USER` | `Pointer` |  |
| `HKEY_LOCAL_MACHINE` | `Pointer` |  |
| `HKEY_USERS` | `Pointer` |  |

#### class `TRegistry` *(line 36)*

- **Kế thừa**: `TObject`

```pascal
  TRegistry = class
    private FRootKey: Pointer;
    private FCurrentKey: Pointer;
    private FCurrentPath: string;
    private FAccess: UInt32;
    private FLastError: Int32;
    private procedure SetRootKey(AValue: Pointer);
    public constructor Create(AAccess: UInt32 = <default>);
    public procedure Destroy(); override;
    public function OpenKey(const AKey: string; ACanCreate: Boolean): Boolean;
    public function OpenKeyReadOnly(const AKey: string): Boolean;
    public procedure CloseKey();
    public function KeyExists(const AKey: string): Boolean;
    public function ValueExists(const AName: string): Boolean;
    public function ReadString(const AName: string): string;
    public procedure WriteString(const AName: string; const AValue: string);
    public function ReadInteger(const AName: string): Int32;
    public procedure WriteInteger(const AName: string; AValue: Int32);
    public function ReadBool(const AName: string): Boolean;
    public procedure WriteBool(const AName: string; AValue: Boolean);
    public function DeleteKey(const AKey: string): Boolean;
    public function DeleteValue(const AName: string): Boolean;
    public procedure GetKeyNames(AStrings: TStringItems);
    public procedure GetValueNames(AStrings: TStringItems);
    public property RootKey: Pointer read FRootKey write SetRootKey;
    public property CurrentKey: Pointer read FCurrentKey;
    public property CurrentPath: string read FCurrentPath;
    public property Access: UInt32 read FAccess write FAccess;
    public property LastError: Int32 read FLastError;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `RootKey` | `Pointer` | `read / write` |  |
| `CurrentKey` | `Pointer` | `read` |  |
| `CurrentPath` | `string` | `read` |  |
| `Access` | `UInt32` | `read / write` |  |
| `LastError` | `Int32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetRootKey(AValue: Pointer);` | *(L43)* |
| `public` | `constructor Create(AAccess: UInt32 = <default>);` | *(L45)* |
| `public` | `procedure Destroy(); override;` | *(L46)* |
| `public` | `function OpenKey(const AKey: string; ACanCreate: Boolean): Boolean;` | *(L47)* |
| `public` | `function OpenKeyReadOnly(const AKey: string): Boolean;` | *(L48)* |
| `public` | `procedure CloseKey();` | *(L49)* |
| `public` | `function KeyExists(const AKey: string): Boolean;` | *(L50)* |
| `public` | `function ValueExists(const AName: string): Boolean;` | *(L51)* |
| `public` | `function ReadString(const AName: string): string;` | *(L52)* |
| `public` | `procedure WriteString(const AName: string; const AValue: string);` | *(L53)* |
| `public` | `function ReadInteger(const AName: string): Int32;` | *(L54)* |
| `public` | `procedure WriteInteger(const AName: string; AValue: Int32);` | *(L55)* |
| `public` | `function ReadBool(const AName: string): Boolean;` | *(L56)* |
| `public` | `procedure WriteBool(const AName: string; AValue: Boolean);` | *(L57)* |
| `public` | `function DeleteKey(const AKey: string): Boolean;` | *(L58)* |
| `public` | `function DeleteValue(const AName: string): Boolean;` | *(L59)* |
| `public` | `procedure GetKeyNames(AStrings: TStringItems);` | *(L60)* |
| `public` | `procedure GetValueNames(AStrings: TStringItems);` | *(L61)* |

**Mẫu sử dụng (`TRegistry`):**
```pascal
uses gui.registry;
var
  Obj: TRegistry;
begin
  Obj := TRegistry.Create(0);
  try
    { Obj.RootKey: Pointer }
    Res := Obj.OpenKey('...', True);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.shell`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 12 | **Vars**: 0 | **Routines**: 1 | **Source**: `gui.shell.pas`
- **Uses**: `gui.win32,gui.classes,gui.controls`

> GUI Shell - Clean-Room Shell Utilities & System Tray Icon (shell32)

### Cây kế thừa Class
```text
TComponent
  `-- TTrayIcon
```

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `WM_TRAYICON` | `32769` |  |
| `NIM_ADD` | `0` |  |
| `NIM_MODIFY` | `1` |  |
| `NIM_DELETE` | `2` |  |
| `NIF_MESSAGE` | `1` |  |
| `NIF_ICON` | `2` |  |
| `NIF_TIP` | `4` |  |
| `NIF_INFO` | `16` |  |
| `NIIF_NONE` | `0` |  |
| `NIIF_INFO` | `1` |  |
| `NIIF_WARNING` | `2` |  |
| `NIIF_ERROR` | `3` |  |

#### record `TNotifyIconDataW` *(line 30)*

```pascal
  TNotifyIconDataW = record
    public CbSize: UInt32;
    public Pad0: UInt32;
    public Hwnd: Pointer;
    public UId: UInt32;
    public UFlags: UInt32;
    public UCallbackMessage: UInt32;
    public Pad1: UInt32;
    public HIcon: Pointer;
    public SzTip: array[0..127] of UInt16;
    public DwState: UInt32;
    public DwStateMask: UInt32;
    public SzInfo: array[0..255] of UInt16;
    public UTimeoutOrVersion: UInt32;
    public SzInfoTitle: array[0..63] of UInt16;
    public DwInfoFlags: UInt32;
    public GuidData0: UInt64;
    public GuidData1: UInt64;
    public HBalloonIcon: Pointer;
  end;
```

#### class `TTrayIcon` *(line 51)*

- **Kế thừa**: `TComponent`

```pascal
  TTrayIcon = class(TComponent)
    private FVisible: Boolean;
    private FAdded: Boolean;
    private FHint: string;
    private FBalloonTitle: string;
    private FBalloonHint: string;
    private FIconHandle: Pointer;
    private FId: UInt32;
    private procedure SetVisible(AValue: Boolean);
    private procedure SetHint(const AValue: string);
    private procedure FillNid(var ANid: TNotifyIconDataW; AFlags: UInt32);
    private procedure ApplyModify();
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public procedure ShowBalloonHint();
    public property Visible: Boolean read FVisible write SetVisible;
    public property Hint: string read FHint write SetHint;
    public property BalloonTitle: string read FBalloonTitle write FBalloonTitle;
    public property BalloonHint: string read FBalloonHint write FBalloonHint;
    public property IconHandle: Pointer read FIconHandle write FIconHandle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Visible` | `Boolean` | `read / write` |  |
| `Hint` | `string` | `read / write` |  |
| `BalloonTitle` | `string` | `read / write` |  |
| `BalloonHint` | `string` | `read / write` |  |
| `IconHandle` | `Pointer` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetVisible(AValue: Boolean);` | *(L60)* |
| `private` | `procedure SetHint(const AValue: string);` | *(L61)* |
| `private` | `procedure FillNid(var ANid: TNotifyIconDataW; AFlags: UInt32);` | *(L62)* |
| `private` | `procedure ApplyModify();` | *(L63)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L65)* |
| `public` | `procedure Destroy(); override;` | *(L66)* |
| `public` | `procedure ShowBalloonHint();` | *(L67)* |

**Mẫu sử dụng (`TTrayIcon`):**
```pascal
uses gui.shell;
var
  Obj: TTrayIcon;
begin
  Obj := TTrayIcon.Create(AAOwner);
  try
    Obj.Visible := True;
    Obj.ShowBalloonHint();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ShellOpen(const AFile: string; const AParams: string = <default>; const ADir: string = <default>): Boolean;` | `Res := ShellOpen('...', '...', '...');` | *(L75)* |

---

## Unit `gui.mask`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.mask.pas`
- **Uses**: `gui.win32,gui.classes,gui.stdctrls`

> GUI Mask - Clean-Room Masked Input Edit Control (TMaskEdit)

### Cây kế thừa Class
```text
TEdit
  `-- TMaskEdit
```

#### class `TMaskEdit` *(line 14)*

- **Kế thừa**: `TEdit`

```pascal
  TMaskEdit = class(TEdit)
    private FEditMask: string;
    private FMaskChar: string;
    private FUpdatingMask: Boolean;
    private procedure SetEditMask(const AValue: string);
    private procedure SetMaskChar(const AValue: string);
    private function EffectiveMaskChar(): Byte;
    private function ApplyMaskToText(const ARaw: string): string;
    protected procedure AfterCreateHandle(); override;
    protected procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    public constructor Create(AOwner: TComponent); override;
    public function IsMasked(): Boolean;
    public function ValidateEdit(): Boolean;
    public property EditMask: string read FEditMask write SetEditMask;
    public property MaskChar: string read FMaskChar write SetMaskChar;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `EditMask` | `string` | `read / write` |  |
| `MaskChar` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SetEditMask(const AValue: string);` | *(L19)* |
| `private` | `procedure SetMaskChar(const AValue: string);` | *(L20)* |
| `private` | `function EffectiveMaskChar(): Byte;` | *(L21)* |
| `private` | `function ApplyMaskToText(const ARaw: string): string;` | *(L22)* |
| `protected` | `procedure AfterCreateHandle(); override;` | *(L24)* |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` | *(L25)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L27)* |
| `public` | `function IsMasked(): Boolean;` | *(L28)* |
| `public` | `function ValidateEdit(): Boolean;` | *(L29)* |

**Mẫu sử dụng (`TMaskEdit`):**
```pascal
uses gui.mask;
var
  Obj: TMaskEdit;
begin
  Obj := TMaskEdit.Create(AAOwner);
  try
    Obj.EditMask := '...';
    Res := Obj.IsMasked();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui.validation`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `gui.validation.pas`
- **Uses**: `SysUtils,Text.Regex,gui.classes,gui.controls`

> GUI Validation System - Reusable non-intrusive form/control validation for libgui & FlatUI. Supports Required, MinLength, MaxLength, IntRange, FloatRange, Regex (via Text.Regex), and Custom rules.

### Cây kế thừa Class
```text
TObject
  `-- TValidationRule
TComponent
  `-- TValidator
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TValidationRuleKind = (vrRequired, vrMinLength, vrMaxLength, vrIntRange, vrFloatRange, vrRegex, vrCustom);
  TCustomValidateCallback = function(ASender: TObject; AControl: TControl; const AValue: string; out AErrorMsg: string): Boolean of object;
  TValidationChangedEvent = procedure(ASender: TObject; AControl: TControl; AIsValid: Boolean; const AErrorMsg: string) of object;
```

#### class `TValidationRule` *(line 32)*

- **Kế thừa**: `TObject`

```pascal
  TValidationRule = class
    private FTarget: TControl;
    private FErrorLabel: TControl;
    private FKind: TValidationRuleKind;
    private FErrorMessage: string;
    private FMinInt: Int64;
    private FMaxInt: Int64;
    private FMinFloat: Float64;
    private FMaxFloat: Float64;
    private FPattern: string;
    private FIgnoreCase: Boolean;
    private FOnCustomValidate: TCustomValidateCallback;
    public constructor Create();
    public procedure Destroy(); override;
    public function Evaluate(ASender: TObject; const AValue: string; out AErr: string): Boolean;
    public property Target: TControl read FTarget write FTarget;
    public property ErrorLabel: TControl read FErrorLabel write FErrorLabel;
    public property Kind: TValidationRuleKind read FKind write FKind;
    public property ErrorMessage: string read FErrorMessage write FErrorMessage;
    public property MinInt: Int64 read FMinInt write FMinInt;
    public property MaxInt: Int64 read FMaxInt write FMaxInt;
    public property MinFloat: Float64 read FMinFloat write FMinFloat;
    public property MaxFloat: Float64 read FMaxFloat write FMaxFloat;
    public property Pattern: string read FPattern write FPattern;
    public property IgnoreCase: Boolean read FIgnoreCase write FIgnoreCase;
    public property OnCustomValidate: TCustomValidateCallback read FOnCustomValidate write FOnCustomValidate;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Target` | `TControl` | `read / write` |  |
| `ErrorLabel` | `TControl` | `read / write` |  |
| `Kind` | `TValidationRuleKind` | `read / write` |  |
| `ErrorMessage` | `string` | `read / write` |  |
| `MinInt` | `Int64` | `read / write` |  |
| `MaxInt` | `Int64` | `read / write` |  |
| `MinFloat` | `Float64` | `read / write` |  |
| `MaxFloat` | `Float64` | `read / write` |  |
| `Pattern` | `string` | `read / write` |  |
| `IgnoreCase` | `Boolean` | `read / write` |  |
| `OnCustomValidate` | `TCustomValidateCallback` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L46)* |
| `public` | `procedure Destroy(); override;` | *(L47)* |
| `public` | `function Evaluate(ASender: TObject; const AValue: string; out AErr: string): Boolean;` | *(L48)* |

**Mẫu sử dụng (`TValidationRule`):**
```pascal
uses gui.validation;
var
  Obj: TValidationRule;
begin
  Obj := TValidationRule.Create();
  try
    { Obj.Target: TControl }
    Res := Obj.Evaluate(AASender, '...', OutAErr);
  finally
    Obj.Free();
  end;
end.
```

#### class `TValidator` *(line 62)*

- **Kế thừa**: `TComponent`

```pascal
  TValidator = class(TComponent)
    private FRules: array of gui.validation.TValidationRule;
    private FLastError: string;
    private FFirstInvalidControl: TControl;
    private FOnValidationChanged: TValidationChangedEvent;
    private procedure ApplyControlError(ACtrl: TControl; const AErr: string);
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function AddRule(ARule: TValidationRule): TValidationRule;
    public function AddRequired(ACtrl: TControl; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;
    public function AddMinLength(ACtrl: TControl; AMinLen: Int32; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;
    public function AddMaxLength(ACtrl: TControl; AMaxLen: Int32; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;
    public function AddIntRange(ACtrl: TControl; AMinVal: Int64; AMaxVal: Int64; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;
    public function AddFloatRange(ACtrl: TControl; AMinVal: Float64; AMaxVal: Float64; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;
    public function AddRegex(ACtrl: TControl; const APattern: string; const AMsg: string = <default>; AIgnoreCase: Boolean = <default>; AErrLabel: TControl = <default>): TValidationRule;
    public function AddCustom(ACtrl: TControl; ACallback: TCustomValidateCallback; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;
    public procedure ClearRules();
    public function RuleCount(): Int32;
    public function ValidateControl(ACtrl: TControl): Boolean;
    public function ValidateAll(AFocusFirstInvalid: Boolean = <default>): Boolean;
    public procedure ClearErrors();
    public property LastError: string read FLastError;
    public property FirstInvalidControl: TControl read FFirstInvalidControl;
    public property OnValidationChanged: TValidationChangedEvent read FOnValidationChanged write FOnValidationChanged;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `LastError` | `string` | `read` |  |
| `FirstInvalidControl` | `TControl` | `read` |  |
| `OnValidationChanged` | `TValidationChangedEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure ApplyControlError(ACtrl: TControl; const AErr: string);` | *(L68)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L70)* |
| `public` | `procedure Destroy(); override;` | *(L71)* |
| `public` | `function AddRule(ARule: TValidationRule): TValidationRule;` | *(L72)* |
| `public` | `function AddRequired(ACtrl: TControl; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` | *(L73)* |
| `public` | `function AddMinLength(ACtrl: TControl; AMinLen: Int32; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` | *(L75)* |
| `public` | `function AddMaxLength(ACtrl: TControl; AMaxLen: Int32; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` | *(L77)* |
| `public` | `function AddIntRange(ACtrl: TControl; AMinVal: Int64; AMaxVal: Int64; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` | *(L79)* |
| `public` | `function AddFloatRange(ACtrl: TControl; AMinVal: Float64; AMaxVal: Float64; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` | *(L81)* |
| `public` | `function AddRegex(ACtrl: TControl; const APattern: string; const AMsg: string = <default>; AIgnoreCase: Boolean = <default>; AErrLabel: TControl = <default>): TValidationRule;` | *(L83)* |
| `public` | `function AddCustom(ACtrl: TControl; ACallback: TCustomValidateCallback; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` | *(L86)* |
| `public` | `procedure ClearRules();` | *(L88)* |
| `public` | `function RuleCount(): Int32;` | *(L89)* |
| `public` | `function ValidateControl(ACtrl: TControl): Boolean;` | *(L90)* |
| `public` | `function ValidateAll(AFocusFirstInvalid: Boolean = <default>): Boolean;` | *(L91)* |
| `public` | `procedure ClearErrors();` | *(L92)* |

**Mẫu sử dụng (`TValidator`):**
```pascal
uses gui.validation;
var
  Obj: TValidator;
begin
  Obj := TValidator.Create(AAOwner);
  try
    { Obj.OnValidationChanged: TValidationChangedEvent }
    Res := Obj.AddRule(AARule);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `gui`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `gui.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.menus,gui.stdctrls,gui.buttons,gui.extctrls,gui.actnlist,gui.grids,gui.comctrls,gui.dialogs,gui.forms,gui.printers,gui.inifiles,gui.registry,gui.shell,gui.mask,gui.validation`

> GUI Umbrella Unit - GUI-Style Object Pascal Class Library for Blaise

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GuiVersion(): string;` | `Res := GuiVersion();` | *(L29)* |

---

## Unit `gui.d2d`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `gui.d2d.pas`
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls`

> GUI Direct2D + DirectWrite + WIC (Opt-in Hardware/WARP Rendering for Windows x64) Zero static imports: dynamically loads d2d1.dll, dwrite.dll, and ole32/WIC on demand.

### Cây kế thừa Class
```text
TObject
  `-- TD2DImage
TObject
  `-- TD2DOffscreenBitmap
TObject
  `-- TD2DCanvas
TWinControl
  `-- TD2DPaintBox
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TD2DTextAlign = (dtaLeft, dtaCenter, dtaRight);
  TD2DVertAlign = (dvaTop, dvaMiddle, dvaBottom);
  TD2DDashStyle = (ddsSolid, ddsDash, ddsDot);
```

#### record `TD2DColor` *(line 16)*

```pascal
  TD2DColor = record
    public R: Float32;
    public G: Float32;
    public B: Float32;
    public A: Float32;
  end;
```

#### record `TD2DPoint` *(line 20)*

```pascal
  TD2DPoint = record
    public X: Float32;
    public Y: Float32;
  end;
```

#### record `TD2DRect` *(line 24)*

```pascal
  TD2DRect = record
    public Left: Float32;
    public Top: Float32;
    public Right: Float32;
    public Bottom: Float32;
  end;
```

#### record `TD2DRoundedRect` *(line 28)*

```pascal
  TD2DRoundedRect = record
    public Rect: TD2DRect;
    public RadiusX: Float32;
    public RadiusY: Float32;
  end;
```

#### record `TD2DEllipse` *(line 33)*

```pascal
  TD2DEllipse = record
    public PointX: Float32;
    public PointY: Float32;
    public RadiusX: Float32;
    public RadiusY: Float32;
  end;
```

#### record `TD2DGradientStop` *(line 38)*

```pascal
  TD2DGradientStop = record
    public Position: Float32;
    public Color: TD2DColor;
  end;
```

#### record `TD2DMatrix3x2` *(line 43)*

```pascal
  TD2DMatrix3x2 = record
    public M11: Float32;
    public M12: Float32;
    public M21: Float32;
    public M22: Float32;
    public DX: Float32;
    public DY: Float32;
  end;
```

#### record `TD2DRadialGradProps` *(line 49)*

```pascal
  TD2DRadialGradProps = record
    public CenterX: Float32;
    public CenterY: Float32;
    public OriginX: Float32;
    public OriginY: Float32;
    public RadiusX: Float32;
    public RadiusY: Float32;
  end;
```

#### record `TD2DSizeF` *(line 55)*

```pascal
  TD2DSizeF = record
    public Width: Float32;
    public Height: Float32;
  end;
```

#### record `TDWriteTextMetrics` *(line 59)*

```pascal
  TDWriteTextMetrics = record
    public Left: Float32;
    public Top: Float32;
    public Width: Float32;
    public WidthInclTrailing: Float32;
    public Height: Float32;
    public LayoutWidth: Float32;
    public LayoutHeight: Float32;
    public MaxBidiDepth: UInt32;
    public LineCount: UInt32;
  end;
```

#### class `TD2DImage` *(line 71)*

- **Kế thừa**: `TObject`

```pascal
  TD2DImage = class
    private FBitmap: Pointer;
    private FWidth: UInt32;
    private FHeight: UInt32;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure ReleaseResources();
    public function Valid(): Boolean;
    public property Width: UInt32 read FWidth;
    public property Height: UInt32 read FHeight;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Width` | `UInt32` | `read` |  |
| `Height` | `UInt32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L77)* |
| `public` | `procedure Destroy(); override;` | *(L78)* |
| `public` | `procedure ReleaseResources();` | *(L79)* |
| `public` | `function Valid(): Boolean;` | *(L80)* |

**Mẫu sử dụng (`TD2DImage`):**
```pascal
uses gui.d2d;
var
  Obj: TD2DImage;
begin
  Obj := TD2DImage.Create();
  try
    { Doc thuoc tinh: Obj.Width (: UInt32) }
    Obj.ReleaseResources();
  finally
    Obj.Free();
  end;
end.
```

#### class `TD2DOffscreenBitmap` *(line 85)*

- **Kế thừa**: `TObject`

```pascal
  TD2DOffscreenBitmap = class
    private FBmpTarget: Pointer;
    private FWidth: Float32;
    private FHeight: Float32;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure ReleaseResources();
    public function Valid(): Boolean;
    public function BeginDraw(): Boolean;
    public procedure EndDraw();
    public procedure Clear(const AColor: TD2DColor);
    public property TargetPtr: Pointer read FBmpTarget;
    public property Width: Float32 read FWidth;
    public property Height: Float32 read FHeight;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `TargetPtr` | `Pointer` | `read` |  |
| `Width` | `Float32` | `read` |  |
| `Height` | `Float32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L91)* |
| `public` | `procedure Destroy(); override;` | *(L92)* |
| `public` | `procedure ReleaseResources();` | *(L93)* |
| `public` | `function Valid(): Boolean;` | *(L94)* |
| `public` | `function BeginDraw(): Boolean;` | *(L95)* |
| `public` | `procedure EndDraw();` | *(L96)* |
| `public` | `procedure Clear(const AColor: TD2DColor);` | *(L97)* |

**Mẫu sử dụng (`TD2DOffscreenBitmap`):**
```pascal
uses gui.d2d;
var
  Obj: TD2DOffscreenBitmap;
begin
  Obj := TD2DOffscreenBitmap.Create();
  try
    { Doc thuoc tinh: Obj.TargetPtr (: Pointer) }
    Obj.ReleaseResources();
  finally
    Obj.Free();
  end;
end.
```

#### record `TDWriteCacheEntry` *(line 103)*

```pascal
  TDWriteCacheEntry = record
    public Fmt: Pointer;
    public FontName: string;
    public FontSizePt: Float32;
    public Bold: Boolean;
    public Italic: Boolean;
    public HAlign: TD2DTextAlign;
    public VAlign: TD2DVertAlign;
    public WordWrap: Boolean;
  end;
```

#### class `TD2DCanvas` *(line 114)*

- **Kế thừa**: `TObject`

```pascal
  TD2DCanvas = class
    private FRenderTarget: Pointer;
    private FSolidBrush: Pointer;
    private FStrokeDash: Pointer;
    private FStrokeDot: Pointer;
    private FTargetHwnd: Pointer;
    private FLastW: UInt32;
    private FLastH: UInt32;
    private FLastDpi: UInt32;
    private FDrawing: Boolean;
    private FTextCache: array[0..31] of gui.d2d.TDWriteCacheEntry;
    private FTextCacheCursor: Int32;
    private FLastBrushColor: TD2DColor;
    private FHasBrushColor: Boolean;
    private function EnsureTarget(AHwnd: Pointer; ADpi: UInt32; APixW: UInt32; APixH: UInt32): Boolean;
    private function PrepareBrush(const AColor: TD2DColor): Pointer;
    private function GetStrokeStyle(ADash: TD2DDashStyle): Pointer;
    private function GetOrCreateTextFormat(const AFontName: string; AFontSizePt: Float32; ABold: Boolean; AItalic: Boolean; AHAlign: TD2DTextAlign; AVAlign: TD2DVertAlign; AWordWrap: Boolean): Pointer;
    private procedure ClearTextFormatCache();
    public constructor Create();
    public procedure Destroy(); override;
    public procedure ReleaseResources();
    public function HasTarget(): Boolean;
    public procedure Resize(APixW: UInt32; APixH: UInt32);
    public function BeginPaint(AHwnd: Pointer; ADpi: UInt32; APixW: UInt32; APixH: UInt32): Boolean;
    public procedure EndPaint();
    public procedure Clear(const AColor: TD2DColor);
    public procedure PushClip(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32);
    public procedure PopClip();
    public procedure FillRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor);
    public procedure DrawRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);
    public procedure FillRoundRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; ARadiusX: Float32; ARadiusY: Float32; const AColor: TD2DColor);
    public procedure DrawRoundRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; ARadiusX: Float32; ARadiusY: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);
    public procedure FillEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const AColor: TD2DColor);
    public procedure DrawEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);
    public procedure DrawLine(AX1: Float32; AY1: Float32; AX2: Float32; AY2: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>; ADash: TD2DDashStyle = <default>);
    public procedure DrawPolyline(const APts: array of TD2DPoint; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>; ADash: TD2DDashStyle = <default>);
    public procedure FillPolygon(const APts: array of TD2DPoint; const AColor: TD2DColor);
    public procedure FillLinearGradientRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AStartColor: TD2DColor; const AEndColor: TD2DColor; AVertical: Boolean = <default>);
    public procedure FillRadialGradientEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const ACenterColor: TD2DColor; const AEdgeColor: TD2DColor);
    public procedure FillRadialGradientRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const ACenterColor: TD2DColor; const AEdgeColor: TD2DColor);
    public procedure SetTransform(const AMat: TD2DMatrix3x2);
    public procedure ResetTransform();
    public procedure SetTranslate(ADx: Float32; ADy: Float32);
    public procedure SetScale(ASx: Float32; ASy: Float32; ACx: Float32 = <default>; ACy: Float32 = <default>);
    public procedure SetRotate(AAngleDeg: Float32; ACx: Float32 = <default>; ACy: Float32 = <default>);
    public function MeasureText(const AText: string; AMaxW: Float32; AMaxH: Float32; out AOutW: Float32; out AOutH: Float32; const AFontName: string = <default>; AFontSizePt: Float32 = <default>; ABold: Boolean = <default>; AItalic: Boolean = <default>; AWordWrap: Boolean = <default>): Boolean;
    public procedure DrawText(const AText: string; ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor; const AFontName: string = <default>; AFontSizePt: Float32 = <default>; ABold: Boolean = <default>; AItalic: Boolean = <default>; AHAlign: TD2DTextAlign = <default>; AVAlign: TD2DVertAlign = <default>; AWordWrap: Boolean = <default>);
    public function LoadImageFromFile(const AFilePath: string): TD2DImage;
    public procedure DrawImage(AImg: TD2DImage; ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; AOpacity: Float32 = <default>);
    public procedure DrawImageRect(AImg: TD2DImage; ASrcL: Float32; ASrcT: Float32; ASrcR: Float32; ASrcB: Float32; ADstL: Float32; ADstT: Float32; ADstR: Float32; ADstB: Float32; AOpacity: Float32 = <default>);
    public function CreateOffscreen(AWidth: Float32; AHeight: Float32): TD2DOffscreenBitmap;
    public procedure DrawOffscreenBitmap(AOff: TD2DOffscreenBitmap; ADstL: Float32; ADstT: Float32; ADstR: Float32; ADstB: Float32; AOpacity: Float32 = <default>);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function EnsureTarget(AHwnd: Pointer; ADpi: UInt32; APixW: UInt32; APixH: UInt32): Boolean;` | *(L129)* |
| `private` | `function PrepareBrush(const AColor: TD2DColor): Pointer;` | *(L130)* |
| `private` | `function GetStrokeStyle(ADash: TD2DDashStyle): Pointer;` | *(L131)* |
| `private` | `function GetOrCreateTextFormat(const AFontName: string; AFontSizePt: Float32; ABold: Boolean; AItalic: Boolean; AHAlign: TD2DTextAlign; AVAlign: TD2DVertAlign; AWordWrap: Boolean): Pointer;` | *(L132)* |
| `private` | `procedure ClearTextFormatCache();` | *(L135)* |
| `public` | `constructor Create();` | *(L137)* |
| `public` | `procedure Destroy(); override;` | *(L138)* |
| `public` | `procedure ReleaseResources();` | *(L139)* |
| `public` | `function HasTarget(): Boolean;` | *(L140)* |
| `public` | `procedure Resize(APixW: UInt32; APixH: UInt32);` | *(L141)* |
| `public` | `function BeginPaint(AHwnd: Pointer; ADpi: UInt32; APixW: UInt32; APixH: UInt32): Boolean;` | *(L142)* |
| `public` | `procedure EndPaint();` | *(L143)* |
| `public` | `procedure Clear(const AColor: TD2DColor);` | *(L144)* |
| `public` | `procedure PushClip(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32);` | *(L145)* |
| `public` | `procedure PopClip();` | *(L146)* |
| `public` | `procedure FillRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor);` | *(L147)* |
| `public` | `procedure DrawRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);` | *(L148)* |
| `public` | `procedure FillRoundRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; ARadiusX: Float32; ARadiusY: Float32; const AColor: TD2DColor);` | *(L150)* |
| `public` | `procedure DrawRoundRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; ARadiusX: Float32; ARadiusY: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);` | *(L152)* |
| `public` | `procedure FillEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const AColor: TD2DColor);` | *(L154)* |
| `public` | `procedure DrawEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);` | *(L155)* |
| `public` | `procedure DrawLine(AX1: Float32; AY1: Float32; AX2: Float32; AY2: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>; ADash: TD2DDashStyle = <default>);` | *(L157)* |
| `public` | `procedure DrawPolyline(const APts: array of TD2DPoint; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>; ADash: TD2DDashStyle = <default>);` | *(L159)* |
| `public` | `procedure FillPolygon(const APts: array of TD2DPoint; const AColor: TD2DColor);` | *(L161)* |
| `public` | `procedure FillLinearGradientRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AStartColor: TD2DColor; const AEndColor: TD2DColor; AVertical: Boolean = <default>);` | *(L162)* |
| `public` | `procedure FillRadialGradientEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const ACenterColor: TD2DColor; const AEdgeColor: TD2DColor);` | *(L164)* |
| `public` | `procedure FillRadialGradientRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const ACenterColor: TD2DColor; const AEdgeColor: TD2DColor);` | *(L166)* |
| `public` | `procedure SetTransform(const AMat: TD2DMatrix3x2);` | *(L168)* |
| `public` | `procedure ResetTransform();` | *(L169)* |
| `public` | `procedure SetTranslate(ADx: Float32; ADy: Float32);` | *(L170)* |
| `public` | `procedure SetScale(ASx: Float32; ASy: Float32; ACx: Float32 = <default>; ACy: Float32 = <default>);` | *(L171)* |
| `public` | `procedure SetRotate(AAngleDeg: Float32; ACx: Float32 = <default>; ACy: Float32 = <default>);` | *(L172)* |
| `public` | `function MeasureText(const AText: string; AMaxW: Float32; AMaxH: Float32; out AOutW: Float32; out AOutH: Float32; const AFontName: string = <default>; AFontSizePt: Float32 = <default>; ABold: Boolean = <default>; AItalic: Boolean = <default>; AWordWrap: Boolean = <default>): Boolean;` | *(L173)* |
| `public` | `procedure DrawText(const AText: string; ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor; const AFontName: string = <default>; AFontSizePt: Float32 = <default>; ABold: Boolean = <default>; AItalic: Boolean = <default>; AHAlign: TD2DTextAlign = <default>; AVAlign: TD2DVertAlign = <default>; AWordWrap: Boolean = <default>);` | *(L177)* |
| `public` | `function LoadImageFromFile(const AFilePath: string): TD2DImage;` | *(L182)* |
| `public` | `procedure DrawImage(AImg: TD2DImage; ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; AOpacity: Float32 = <default>);` | *(L183)* |
| `public` | `procedure DrawImageRect(AImg: TD2DImage; ASrcL: Float32; ASrcT: Float32; ASrcR: Float32; ASrcB: Float32; ADstL: Float32; ADstT: Float32; ADstR: Float32; ADstB: Float32; AOpacity: Float32 = <default>);` | *(L185)* |
| `public` | `function CreateOffscreen(AWidth: Float32; AHeight: Float32): TD2DOffscreenBitmap;` | *(L188)* |
| `public` | `procedure DrawOffscreenBitmap(AOff: TD2DOffscreenBitmap; ADstL: Float32; ADstT: Float32; ADstR: Float32; ADstB: Float32; AOpacity: Float32 = <default>);` | *(L189)* |

**Mẫu sử dụng (`TD2DCanvas`):**
```pascal
uses gui.d2d;
var
  Obj: TD2DCanvas;
begin
  Obj := TD2DCanvas.Create();
  try
    Obj.ReleaseResources();
  finally
    Obj.Free();
  end;
end.
```

#### class `TD2DPaintBox` *(line 193)*

- **Kế thừa**: `TWinControl`

```pascal
  TD2DPaintBox = class(TWinControl)
    private FD2D: TD2DCanvas;
    private FOnD2DPaint: TNotifyEvent;
    protected procedure DoPaint(); override;
    protected procedure DoResize(); override;
    protected procedure DoEnter(); override;
    protected procedure DoExit(); override;
    protected procedure ChangeScale(ANewDpi: UInt32); override;
    protected procedure HandleDestroy(); override;
    public constructor Create(AOwner: TComponent); override;
    public procedure Destroy(); override;
    public function IsAvailable(): Boolean;
    public property D2D: TD2DCanvas read FD2D;
    public property OnPaint: TNotifyEvent read FOnD2DPaint write FOnD2DPaint;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `D2D` | `TD2DCanvas` | `read` |  |
| `OnPaint` | `TNotifyEvent` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure DoPaint(); override;` | *(L198)* |
| `protected` | `procedure DoResize(); override;` | *(L199)* |
| `protected` | `procedure DoEnter(); override;` | *(L200)* |
| `protected` | `procedure DoExit(); override;` | *(L201)* |
| `protected` | `procedure ChangeScale(ANewDpi: UInt32); override;` | *(L202)* |
| `protected` | `procedure HandleDestroy(); override;` | *(L203)* |
| `public` | `constructor Create(AOwner: TComponent); override;` | *(L205)* |
| `public` | `procedure Destroy(); override;` | *(L206)* |
| `public` | `function IsAvailable(): Boolean;` | *(L207)* |

**Mẫu sử dụng (`TD2DPaintBox`):**
```pascal
uses gui.d2d;
var
  Obj: TD2DPaintBox;
begin
  Obj := TD2DPaintBox.Create(AAOwner);
  try
    { Obj.OnPaint: TNotifyEvent }
    Res := Obj.IsAvailable();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function IsDirect2DAvailable(): Boolean;` | `Res := IsDirect2DAvailable();` | *(L212)* |
| `function D2DRGB(R: UInt8; G: UInt8; B: UInt8): TD2DColor;` | `Res := D2DRGB(0, 0, 0);` | *(L213)* |
| `function D2DRGBA(R: UInt8; G: UInt8; B: UInt8; A: UInt8): TD2DColor;` | `Res := D2DRGBA(0, 0, 0, 0);` | *(L214)* |
| `function D2DPt(X: Float32; Y: Float32): TD2DPoint;` | `Res := D2DPt(1.0, 1.0);` | *(L215)* |
| `function ColorToD2D(AColor: TColor; AAlpha: Float32 = <default>): TD2DColor;` | `Res := ColorToD2D(AAColor, 1.0);` | *(L216)* |

