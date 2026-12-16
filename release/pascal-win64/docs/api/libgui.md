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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 58 | **Consts**: 482 | **Vars**: 0 | **Routines**: 169
- **External Libs**: `kernel32,user32,gdi32,comctl32`

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `CS_HREDRAW` | `2` |
| `CS_VREDRAW` | `1` |
| `CS_DBLCLKS` | `8` |
| `CW_USEDEFAULT` | `-2147483648` |
| `WS_OVERLAPPED` | `0` |
| `WS_POPUP` | `2147483648` |
| `WS_CHILD` | `1073741824` |
| `WS_VISIBLE` | `268435456` |
| `WS_DISABLED` | `134217728` |
| `WS_CLIPSIBLINGS` | `67108864` |
| `WS_CLIPCHILDREN` | `33554432` |
| `WS_MAXIMIZEBOX` | `65536` |
| `WS_MINIMIZEBOX` | `131072` |
| `WS_TABSTOP` | `65536` |
| `WS_GROUP` | `131072` |
| `WS_THICKFRAME` | `262144` |
| `WS_SYSMENU` | `524288` |
| `WS_BORDER` | `8388608` |
| `WS_DLGFRAME` | `4194304` |
| `WS_CAPTION` | `12582912` |
| `WS_VSCROLL` | `2097152` |
| `WS_HSCROLL` | `1048576` |
| `WS_OVERLAPPEDWINDOW` | `13565952` |
| `WS_DIALOGWINDOW` | `13107200` |
| `WS_EX_CLIENTEDGE` | `512` |
| `WS_EX_STATICEDGE` | `131072` |
| `WS_EX_CONTROLPARENT` | `65536` |
| `WS_EX_LAYERED` | `524288` |
| `LWA_ALPHA` | `2` |
| `GWL_EXSTYLE` | `-20` |
| `GWLP_WNDPROC` | `-4` |
| `SS_LEFT` | `0` |
| `SS_SUNKEN` | `4096` |
| `SS_ETCHEDHORZ` | `16` |
| `SS_ETCHEDVERT` | `17` |
| `SS_ETCHEDFRAME` | `18` |
| `SS_NOPREFIX` | `128` |
| `SBS_HORZ` | `0` |
| `SBS_VERT` | `1` |
| `SIF_RANGE` | `1` |
| `SIF_PAGE` | `2` |
| `SIF_POS` | `4` |
| `SIF_TRACKPOS` | `16` |
| `SIF_ALL` | `23` |
| `SB_HORZ` | `0` |
| `SB_VERT` | `1` |
| `SB_CTL` | `2` |
| `SB_LINEUP` | `0` |
| `SB_LINEDOWN` | `1` |
| `SB_PAGEUP` | `2` |
| `SB_PAGEDOWN` | `3` |
| `SB_THUMBPOSITION` | `4` |
| `SB_THUMBTRACK` | `5` |
| `LBS_MULTIPLESEL` | `8` |
| `LBS_EXTENDEDSEL` | `2048` |
| `LB_SETSEL` | `389` |
| `LB_GETSEL` | `391` |
| `CBS_DROPDOWN` | `2` |
| `CBS_DROPDOWNLIST` | `3` |
| `CBS_OWNERDRAWFIXED` | `16` |
| `CBS_HASSTRINGS` | `512` |
| `ODS_SELECTED` | `1` |
| `ODS_FOCUS` | `16` |
| `SIZE_RESTORED` | `0` |
| `SIZE_MINIMIZED` | `1` |
| `SIZE_MAXIMIZED` | `2` |
| `SW_HIDE` | `0` |
| `SW_SHOWNORMAL` | `1` |
| `SW_MAXIMIZE` | `3` |
| `SW_SHOW` | `5` |
| `SW_MINIMIZE` | `6` |
| `SW_RESTORE` | `9` |
| `HWND_TOP` | `0` |
| `HWND_BOTTOM` | `1` |
| `WM_DESTROY` | `2` |
| `WM_SIZE` | `5` |
| `WM_SETFOCUS` | `7` |
| `WM_KILLFOCUS` | `8` |
| `WM_SETREDRAW` | `11` |
| `WM_PAINT` | `15` |
| `WM_CLOSE` | `16` |
| `WM_QUIT` | `18` |
| `WM_ERASEBKGND` | `20` |
| `WM_ACTIVATEAPP` | `28` |
| `WM_GETMINMAXINFO` | `36` |
| `WM_DRAWITEM` | `43` |
| `WM_MEASUREITEM` | `44` |
| `WM_SETFONT` | `48` |
| `WM_NOTIFY` | `78` |
| `WM_CONTEXTMENU` | `123` |
| `WM_SETICON` | `128` |
| `WM_KEYDOWN` | `256` |
| `WM_CHAR` | `258` |
| `WM_COMMAND` | `273` |
| `WM_TIMER` | `275` |
| `WM_HSCROLL` | `276` |
| `WM_VSCROLL` | `277` |
| `WM_SETCURSOR` | `32` |
| `WM_MOUSEMOVE` | `512` |
| `WM_LBUTTONDOWN` | `513` |
| `WM_LBUTTONUP` | `514` |
| `WM_LBUTTONDBLCLK` | `515` |
| `WM_RBUTTONDOWN` | `516` |
| `WM_RBUTTONUP` | `517` |
| `WM_MBUTTONDOWN` | `519` |
| `WM_MBUTTONUP` | `520` |
| `WM_MOUSELEAVE` | `675` |
| `WM_DROPFILES` | `563` |
| `WM_DPICHANGED` | `736` |
| `TME_LEAVE` | `2` |
| `TTS_ALWAYSTIP` | `1` |
| `TTS_NOPREFIX` | `2` |
| `TTF_IDISHWND` | `1` |
| `TTF_SUBCLASS` | `16` |
| `TTM_ACTIVATE` | `1025` |
| `TTM_ADDTOOLW` | `1074` |
| `TTM_UPDATETIPTEXTW` | `1081` |
| `UDS_SETBUDDYINT` | `2` |
| `UDS_ALIGNRIGHT` | `4` |
| `UDS_ARROWKEYS` | `32` |
| `UDS_NOTHOUSANDS` | `128` |
| `UDM_SETRANGE32` | `1135` |
| `UDM_GETPOS32` | `1138` |
| `UDM_SETPOS32` | `1137` |
| `UDM_SETBUDDY` | `1129` |
| `DTS_SHORTDATEFORMAT` | `0` |
| `DTS_TIMEFORMAT` | `9` |
| `DTM_GETSYSTEMTIME` | `4097` |
| `DTM_SETSYSTEMTIME` | `4098` |
| `GDT_VALID` | `0` |
| `DTN_DATETIMECHANGE` | `4294966537` |
| `MCM_GETCURSEL` | `4097` |
| `MCM_SETCURSEL` | `4098` |
| `MCN_SELCHANGE` | `4294966542` |
| `HKM_SETHOTKEY` | `1025` |
| `HKM_GETHOTKEY` | `1026` |
| `EM_SETCHARFORMAT` | `1092` |
| `SCF_SELECTION` | `1` |
| `CFM_BOLD` | `1` |
| `CFM_ITALIC` | `2` |
| `CFM_COLOR` | `1073741824` |
| `CFM_SIZE` | `2147483648` |
| `CFM_FACE` | `536870912` |
| `CFE_BOLD` | `1` |
| `CFE_ITALIC` | `2` |
| `LVS_LIST` | `3` |
| `LVS_EX_CHECKBOXES` | `4` |
| `LVM_GETITEMSTATE` | `4140` |
| `LVIS_STATEIMAGEMASK` | `61440` |
| `CF_SCREENFONTS` | `1` |
| `CF_INITTOLOGFONTSTRUCT` | `64` |
| `CF_EFFECTS` | `256` |
| `BIF_RETURNONLYFSDIRS` | `1` |
| `BIF_NEWDIALOGSTYLE` | `64` |
| `IMAGE_BITMAP` | `0` |
| `LR_LOADFROMFILE` | `16` |
| `HALFTONE` | `4` |
| `BI_RGB` | `0` |
| `DIB_RGB_COLORS` | `0` |
| `HTCLIENT` | `1` |
| `GWL_STYLE` | `-16` |
| `CBS_SIMPLE` | `1` |
| `PBS_MARQUEE` | `8` |
| `LVSIL_SMALL` | `1` |
| `TVSIL_NORMAL` | `0` |
| `SWP_NOSIZE` | `1` |
| `SWP_NOMOVE` | `2` |
| `SWP_NOZORDER` | `4` |
| `SWP_NOACTIVATE` | `16` |
| `SM_CXSCREEN` | `0` |
| `SM_CYSCREEN` | `1` |
| `BS_PUSHBUTTON` | `0` |
| `BS_DEFPUSHBUTTON` | `1` |
| `BS_NOTIFY` | `16384` |
| `BS_AUTOCHECKBOX` | `3` |
| `BS_AUTORADIOBUTTON` | `9` |
| `BS_GROUPBOX` | `7` |
| `ES_LEFT` | `0` |
| `ES_MULTILINE` | `4` |
| `ES_PASSWORD` | `32` |
| `ES_AUTOHSCROLL` | `128` |
| `ES_AUTOVSCROLL` | `64` |
| `ES_READONLY` | `2048` |
| `ES_WANTRETURN` | `4096` |
| `LBS_NOTIFY` | `1` |
| `LBS_NOINTEGRALHEIGHT` | `256` |
| `TBS_AUTOTICKS` | `1` |
| `TBS_HORZ` | `0` |
| `SBARS_SIZEGRIP` | `256` |
| `BN_CLICKED` | `0` |
| `BN_SETFOCUS` | `6` |
| `BN_KILLFOCUS` | `7` |
| `EN_SETFOCUS` | `256` |
| `EN_KILLFOCUS` | `512` |
| `EN_CHANGE` | `768` |
| `LBN_SELCHANGE` | `1` |
| `LBN_SETFOCUS` | `4` |
| `LBN_KILLFOCUS` | `5` |
| `CBN_SELCHANGE` | `1` |
| `CBN_SETFOCUS` | `3` |
| `CBN_KILLFOCUS` | `4` |
| `GW_HWNDNEXT` | `2` |
| `OBJID_CLIENT` | `4294967292` |
| `CHILDID_SELF` | `0` |
| `BM_GETCHECK` | `240` |
| `BM_SETCHECK` | `241` |
| `BM_CLICK` | `245` |
| `BST_UNCHECKED` | `0` |
| `BST_CHECKED` | `1` |
| `EM_SETSEL` | `177` |
| `EM_REPLACESEL` | `194` |
| `EM_SETLIMITTEXT` | `197` |
| `EM_SETREADONLY` | `207` |
| `LB_ADDSTRING` | `384` |
| `LB_RESETCONTENT` | `388` |
| `LB_SETCURSEL` | `390` |
| `LB_GETCURSEL` | `392` |
| `LB_GETTEXT` | `393` |
| `LB_GETTEXTLEN` | `394` |
| `LB_GETCOUNT` | `395` |
| `CB_ADDSTRING` | `323` |
| `CB_RESETCONTENT` | `331` |
| `CB_GETCOUNT` | `326` |
| `CB_GETCURSEL` | `327` |
| `CB_GETLBTEXT` | `328` |
| `CB_GETLBTEXTLEN` | `329` |
| `CB_SETCURSEL` | `334` |
| `WM_USER` | `1024` |
| `PBM_SETRANGE32` | `1030` |
| `PBM_SETPOS` | `1026` |
| `PBM_SETMARQUEE` | `1034` |
| `TBM_GETPOS` | `1024` |
| `TBM_SETPOS` | `1029` |
| `TBM_SETRANGEMIN` | `1031` |
| `TBM_SETRANGEMAX` | `1032` |
| `SB_SETPARTS` | `1028` |
| `SB_SETTEXTW` | `1035` |
| `TCS_TABS` | `0` |
| `TCIF_TEXT` | `1` |
| `TCM_GETITEMCOUNT` | `4868` |
| `TCM_DELETEITEM` | `4872` |
| `TCM_GETCURSEL` | `4875` |
| `TCM_SETCURSEL` | `4876` |
| `TCM_ADJUSTRECT` | `4904` |
| `TCM_SETITEMW` | `4925` |
| `TCM_INSERTITEMW` | `4926` |
| `TCN_SELCHANGE` | `4294966745` |
| `NM_DBLCLK` | `4294967293` |
| `LVS_REPORT` | `1` |
| `LVS_SINGLESEL` | `4` |
| `LVS_SHOWSELALWAYS` | `8` |
| `LVS_OWNERDATA` | `4096` |
| `LVS_EX_GRIDLINES` | `1` |
| `LVS_EX_FULLROWSELECT` | `32` |
| `LVS_EX_DOUBLEBUFFER` | `65536` |
| `LVSICF_NOINVALIDATEALL` | `1` |
| `LVSICF_NOSCROLL` | `2` |
| `LVCF_FMT` | `1` |
| `LVCF_WIDTH` | `2` |
| `LVCF_TEXT` | `4` |
| `LVCF_SUBITEM` | `8` |
| `LVCFMT_LEFT` | `0` |
| `LVIF_TEXT` | `1` |
| `LVIF_IMAGE` | `2` |
| `LVIF_STATE` | `8` |
| `LVIS_SELECTED` | `2` |
| `LVIS_FOCUSED` | `1` |
| `LVNI_SELECTED` | `2` |
| `LVM_FIRST` | `4096` |
| `LVM_SETIMAGELIST` | `4099` |
| `LVM_GETITEMCOUNT` | `4100` |
| `LVM_DELETEITEM` | `4104` |
| `LVM_DELETEALLITEMS` | `4105` |
| `LVM_GETNEXTITEM` | `4108` |
| `LVM_ENSUREVISIBLE` | `4115` |
| `LVM_GETHEADER` | `4127` |
| `LVM_GETTOPINDEX` | `4135` |
| `LVM_SETITEMSTATE` | `4139` |
| `LVM_SETITEMCOUNT` | `4143` |
| `LVM_SORTITEMS` | `4144` |
| `LVM_SETEXTENDEDLISTVIEWSTYLE` | `4150` |
| `LVM_INSERTITEMW` | `4173` |
| `LVM_SETCOLUMNW` | `4192` |
| `LVM_INSERTCOLUMNW` | `4193` |
| `LVM_GETITEMTEXTW` | `4211` |
| `LVM_SETITEMTEXTW` | `4212` |
| `LVN_ITEMCHANGED` | `4294967195` |
| `LVN_COLUMNCLICK` | `4294967188` |
| `LVN_GETDISPINFOW` | `4294967119` |
| `NM_CUSTOMDRAW` | `4294967284` |
| `CDDS_PREPAINT` | `1` |
| `CDDS_ITEM` | `65536` |
| `CDDS_ITEMPREPAINT` | `65537` |
| `CDDS_SUBITEM` | `131072` |
| `CDRF_DODEFAULT` | `0` |
| `CDRF_NEWFONT` | `2` |
| `CDRF_NOTIFYITEMDRAW` | `32` |
| `CDRF_NOTIFYSUBITEMDRAW` | `32` |
| `TVS_HASBUTTONS` | `1` |
| `TVS_HASLINES` | `2` |
| `TVS_LINESATROOT` | `4` |
| `TVS_SHOWSELALWAYS` | `32` |
| `TVIF_TEXT` | `1` |
| `TVIF_IMAGE` | `2` |
| `TVIF_HANDLE` | `16` |
| `TVIF_SELECTEDIMAGE` | `32` |
| `TVE_EXPAND` | `2` |
| `TVGN_CARET` | `9` |
| `TVI_ROOT_VAL` | `-65536` |
| `TVI_LAST_VAL` | `-65534` |
| `TV_FIRST` | `4352` |
| `TVM_DELETEITEM` | `4353` |
| `TVM_EXPAND` | `4354` |
| `TVM_SETIMAGELIST` | `4361` |
| `TVM_GETNEXTITEM` | `4362` |
| `TVM_SELECTITEM` | `4363` |
| `TVM_INSERTITEMW` | `4402` |
| `TVM_GETITEMW` | `4414` |
| `TVN_SELCHANGEDW` | `4294966845` |
| `MF_STRING` | `0` |
| `MF_GRAYED` | `1` |
| `MF_DISABLED` | `2` |
| `MF_CHECKED` | `8` |
| `MF_POPUP` | `16` |
| `MF_SEPARATOR` | `2048` |
| `MF_BYCOMMAND` | `0` |
| `TPM_LEFTALIGN` | `0` |
| `TPM_RIGHTBUTTON` | `2` |
| `CF_DIB` | `8` |
| `CF_UNICODETEXT` | `13` |
| `CF_HDROP` | `15` |
| `GMEM_MOVEABLE` | `2` |
| `GMEM_ZEROINIT` | `64` |
| `GHND` | `66` |
| `TDCBF_OK_BUTTON` | `1` |
| `TDCBF_YES_BUTTON` | `2` |
| `TDCBF_NO_BUTTON` | `4` |
| `TDCBF_CANCEL_BUTTON` | `8` |
| `TDCBF_RETRY_BUTTON` | `16` |
| `TDCBF_CLOSE_BUTTON` | `32` |
| `TD_WARNING_ICON` | `65535` |
| `TD_ERROR_ICON` | `65534` |
| `TD_INFORMATION_ICON` | `65533` |
| `TD_SHIELD_ICON` | `65532` |
| `OFN_OVERWRITEPROMPT` | `2` |
| `OFN_PATHMUSTEXIST` | `2048` |
| `OFN_FILEMUSTEXIST` | `4096` |
| `OFN_NOCHANGEDIR` | `8` |
| `CC_RGBINIT` | `1` |
| `CC_FULLOPEN` | `2` |
| `COLOR_BTNFACE` | `15` |
| `COLOR_WINDOW` | `5` |
| `IDC_ARROW` | `32512` |
| `IDC_IBEAM` | `32513` |
| `IDC_WAIT` | `32514` |
| `IDC_CROSS` | `32515` |
| `IDC_SIZEWE` | `32644` |
| `IDC_SIZENS` | `32645` |
| `IDC_SIZEALL` | `32646` |
| `IDC_NO` | `32648` |
| `IDC_HAND` | `32649` |
| `IDI_APPLICATION` | `32512` |
| `ICON_SMALL` | `0` |
| `ICON_BIG` | `1` |
| `IMAGE_ICON` | `1` |
| `LR_DEFAULTSIZE` | `64` |
| `LR_SHARED` | `32768` |
| `DI_NORMAL` | `3` |
| `SM_CXICON` | `11` |
| `SM_CYICON` | `12` |
| `SM_CXSMICON` | `49` |
| `SM_CYSMICON` | `50` |
| `DEFAULT_GUI_FONT` | `17` |
| `TRANSPARENT` | `1` |
| `PS_SOLID` | `0` |
| `PS_DASH` | `1` |
| `PS_DOT` | `2` |
| `SRCCOPY` | `13369376` |
| `DT_LEFT` | `0` |
| `DT_CENTER` | `1` |
| `DT_VCENTER` | `4` |
| `DT_SINGLELINE` | `32` |
| `DT_NOPREFIX` | `2048` |
| `MB_OK` | `0` |
| `MB_OKCANCEL` | `1` |
| `MB_YESNO` | `4` |
| `MB_YESNOCANCEL` | `3` |
| `MB_ICONERROR` | `16` |
| `MB_ICONQUESTION` | `32` |
| `MB_ICONWARNING` | `48` |
| `MB_ICONINFORMATION` | `64` |
| `IDOK` | `1` |
| `IDCANCEL` | `2` |
| `IDYES` | `6` |
| `IDNO` | `7` |
| `ICC_WIN95_CLASSES` | `255` |
| `ICC_ANIMATE_CLASS` | `128` |
| `ICC_DATE_CLASSES` | `256` |
| `ICC_USEREX_CLASSES` | `512` |
| `ICC_COOL_CLASSES` | `1024` |
| `ICC_INTERNET_CLASSES` | `2048` |
| `ICC_PAGESCROLLER_CLASS` | `4096` |
| `ICC_STANDARD_CLASSES` | `16384` |
| `ICC_LINK_CLASS` | `32768` |
| `WM_CAPTURECHANGED` | `533` |
| `SPI_GETWORKAREA` | `48` |
| `GA_ROOT` | `2` |
| `WM_MOUSEWHEEL` | `522` |
| `EM_SETCUEBANNER` | `5377` |
| `BS_SPLITBUTTON` | `12` |
| `BS_COMMANDLINK` | `14` |
| `BCM_SETNOTE` | `5641` |
| `BCM_SETSHIELD` | `5644` |
| `BCN_DROPDOWN` | `4294966048` |
| `IPM_CLEARADDRESS` | `1124` |
| `IPM_SETADDRESS` | `1125` |
| `IPM_GETADDRESS` | `1126` |
| `IPM_ISBLANK` | `1129` |
| `IPN_FIELDCHANGED` | `4294966436` |
| `CBEM_SETIMAGELIST` | `1026` |
| `CBEM_INSERTITEMW` | `1035` |
| `CBEIF_TEXT` | `1` |
| `CBEIF_IMAGE` | `2` |
| `CBEIF_SELECTEDIMAGE` | `4` |
| `CBEIF_INDENT` | `16` |
| `RBS_VARHEIGHT` | `512` |
| `RBS_BANDBORDERS` | `1024` |
| `RB_INSERTBANDW` | `1034` |
| `RBBIM_STYLE` | `1` |
| `RBBIM_TEXT` | `4` |
| `RBBIM_CHILD` | `16` |
| `RBBIM_CHILDSIZE` | `32` |
| `RBBIM_SIZE` | `64` |
| `RBBS_GRIPPERALWAYS` | `128` |
| `PGS_VERT` | `0` |
| `PGS_HORZ` | `1` |
| `PGM_SETCHILD` | `5121` |
| `PGM_RECALCSIZE` | `5122` |
| `PD_RETURNDC` | `256` |
| `PD_NOSELECTION` | `4` |
| `PD_NOPAGENUMS` | `8` |
| `PD_PRINTSETUP` | `64` |
| `PD_RETURNDEFAULT` | `1024` |
| `HORZRES` | `8` |
| `VERTRES` | `10` |
| `LOGPIXELSX` | `88` |
| `LOGPIXELSY` | `90` |
| `PHYSICALWIDTH` | `110` |
| `PHYSICALHEIGHT` | `111` |
| `PHYSICALOFFSETX` | `112` |
| `PHYSICALOFFSETY` | `113` |
| `PRINTER_ENUM_LOCAL` | `2` |
| `PRINTER_ENUM_CONNECTIONS` | `4` |
| `PSD_RETURNDEFAULT` | `1024` |
| `PSD_INTHOUSANDTHSOFINCHES` | `4` |
| `PSD_INHUNDREDTHSOFMILLIMETERS` | `8` |
| `NM_CLICK` | `4294967294` |
| `DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2` | `-4` |
| `HDI_WIDTH` | `1` |
| `HDI_TEXT` | `2` |
| `HDI_FORMAT` | `4` |
| `HDF_LEFT` | `0` |
| `HDF_SORTDOWN` | `512` |
| `HDF_SORTUP` | `1024` |
| `HDS_BUTTONS` | `2` |
| `HDM_FIRST` | `4608` |
| `HDM_GETITEMCOUNT` | `4608` |
| `HDM_INSERTITEMW` | `4618` |
| `HDM_GETITEMW` | `4619` |
| `HDM_SETITEMW` | `4620` |
| `HDN_ITEMCLICKW` | `4294966976` |
| `ILC_MASK` | `1` |
| `ILC_COLOR32` | `32` |
| `ILD_NORMAL` | `0` |
| `GENERIC_READ` | `2147483648` |
| `GENERIC_WRITE` | `1073741824` |
| `FILE_SHARE_READ` | `1` |
| `CREATE_ALWAYS` | `2` |
| `OPEN_EXISTING` | `3` |
| `FILE_ATTRIBUTE_NORMAL` | `128` |
| `HWND_TOPMOST_VAL` | `-1` |
| `HWND_NOTOPMOST_VAL` | `-2` |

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

#### record `TWndClassExW`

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

#### record `TMsg`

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

#### record `TRect`

```pascal
  TRect = record
    public Left: Int32;
    public Top: Int32;
    public Right: Int32;
    public Bottom: Int32;
  end;
```

#### record `TPoint`

```pascal
  TPoint = record
    public X: Int32;
    public Y: Int32;
  end;
```

#### record `TMinMaxInfo`

```pascal
  TMinMaxInfo = record
    public Reserved: TPoint;
    public MaxSize: TPoint;
    public MaxPosition: TPoint;
    public MinTrackSize: TPoint;
    public MaxTrackSize: TPoint;
  end;
```

#### record `TPaintStruct`

```pascal
  TPaintStruct = record
    public Hdc: Pointer;
    public Rest: array[0..63] of Byte;
  end;
```

#### record `TInitCommonControlsEx`

```pascal
  TInitCommonControlsEx = record
    public Size: UInt32;
    public ICC: UInt32;
  end;
```

#### record `TDllVersionInfo`

```pascal
  TDllVersionInfo = record
    public CbSize: UInt32;
    public DwMajorVersion: UInt32;
    public DwMinorVersion: UInt32;
    public DwBuildNumber: UInt32;
    public DwPlatformID: UInt32;
  end;
```

#### record `TNMHdr`

```pascal
  TNMHdr = record
    public HwndFrom: Pointer;
    public IdFrom: UInt64;
    public Code: UInt32;
    public Pad: UInt32;
  end;
```

#### record `TNMListView`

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

#### record `TTCItemW`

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

#### record `TLVColumnW`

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

#### record `TLVItemW`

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

#### record `TNMLVDispInfoW`

```pascal
  TNMLVDispInfoW = record
    public Hdr: TNMHdr;
    public Item: TLVItemW;
  end;
```

#### record `TTVItemW`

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

#### record `TTVInsertStructW`

```pascal
  TTVInsertStructW = record
    public HParent: Pointer;
    public HInsertAfter: Pointer;
    public Item: TTVItemW;
  end;
```

#### record `THdItemW`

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

#### record `TDrawItemStruct`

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

#### record `TMeasureItemStruct`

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

#### record `TDocInfoW`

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

#### record `TPrinterInfo4W`

```pascal
  TPrinterInfo4W = record
    public PPrinterName: Pointer;
    public PServerName: Pointer;
    public Attributes: UInt32;
    public Pad0: UInt32;
  end;
```

#### record `TOpenFileNameW`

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

#### record `TChooseColorW`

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

#### record `TToolInfoW`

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

#### record `TComboBoxExItemW`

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

#### record `TReBarBandInfoW`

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

#### record `TPrintDlgW`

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

#### record `TPageSetupDlgW`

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

#### record `TScrollInfo`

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

#### record `TSystemTime`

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

#### record `TCharFormatW`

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

#### record `TLogFontW`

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

#### record `TChooseFontW`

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

#### record `TBrowseInfoW`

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

#### record `TTrackMouseEvent`

```pascal
  TTrackMouseEvent = record
    public CbSize: UInt32;
    public DwFlags: UInt32;
    public HwndTrack: Pointer;
    public DwHoverTime: UInt32;
    public Pad0: UInt32;
  end;
```

#### record `TNMLVCustomDraw`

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

#### record `TDropFilesHeader`

```pascal
  TDropFilesHeader = record
    public PFiles: UInt32;
    public PtX: Int32;
    public PtY: Int32;
    public FNC: Int32;
    public FWide: Int32;
  end;
```

#### record `TBitmapInfoHeaderDIB`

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

#### record `TTaskDialogConfig`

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

#### record `TBitmapRec`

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

#### record `TBitmapInfoHeader`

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GetModuleHandleW(AName: Pointer): Pointer; cdecl; external 'kernel32' name 'GetModuleHandleW';` | `Res := GetModuleHandleW(AAName);` |
| `function GetModuleFileNameW(AModule: Pointer; ABuf: Pointer; ASize: UInt32): UInt32; cdecl; external 'kernel32' name 'GetModuleFileNameW';` | `Res := GetModuleFileNameW(AAModule, AABuf, 0);` |
| `function CreateFileW(AFileName: Pointer; AAccess: UInt32; AShare: UInt32; ASec: Pointer; ADisp: UInt32; AFlags: UInt32; ATmpl: Pointer): Pointer; cdecl; external 'kernel32' name 'CreateFileW';` | `Res := CreateFileW(AAFileName, 0, 0, AASec, 0, 0, AATmpl);` |
| `function ReadFile(AHFile: Pointer; ABuf: Pointer; ANBytes: UInt32; AReadPtr: Pointer; AOverlapped: Pointer): Int32; cdecl; external 'kernel32' name 'ReadFile';` | `Res := ReadFile(AAHFile, AABuf, 0, AAReadPtr, AAOverlapped);` |
| `function WriteFile(AHFile: Pointer; ABuf: Pointer; ANBytes: UInt32; AWrittenPtr: Pointer; AOverlapped: Pointer): Int32; cdecl; external 'kernel32' name 'WriteFile';` | `Res := WriteFile(AAHFile, AABuf, 0, AAWrittenPtr, AAOverlapped);` |
| `function GetFileSize(AHFile: Pointer; AHighPtr: Pointer): UInt32; cdecl; external 'kernel32' name 'GetFileSize';` | `Res := GetFileSize(AAHFile, AAHighPtr);` |
| `function CloseHandle(AHObj: Pointer): Int32; cdecl; external 'kernel32' name 'CloseHandle';` | `Res := CloseHandle(AAHObj);` |
| `function LoadLibraryW(AName: Pointer): Pointer; cdecl; external 'kernel32' name 'LoadLibraryW';` | `Res := LoadLibraryW(AAName);` |
| `function GetProcAddress(AModule: Pointer; AName: Pointer): Pointer; cdecl; external 'kernel32' name 'GetProcAddress';` | `Res := GetProcAddress(AAModule, AAName);` |
| `function GetCommandLineW(): Pointer; cdecl; external 'kernel32' name 'GetCommandLineW';` | `Res := GetCommandLineW();` |
| `function MulDiv(ANumber: Int32; ANumerator: Int32; ADenominator: Int32): Int32; cdecl; external 'kernel32' name 'MulDiv';` | `Res := MulDiv(0, 0, 0);` |
| `procedure Win32ExitProcess(ACode: UInt32); external 'kernel32' name 'ExitProcess';` | `Win32ExitProcess(0);` |
| `function GlobalAlloc(AFlags: UInt32; ABytes: UInt64): Pointer; cdecl; external 'kernel32' name 'GlobalAlloc';` | `Res := GlobalAlloc(0, 0);` |
| `function GlobalLock(AMem: Pointer): Pointer; cdecl; external 'kernel32' name 'GlobalLock';` | `Res := GlobalLock(AAMem);` |
| `function GlobalUnlock(AMem: Pointer): Int32; cdecl; external 'kernel32' name 'GlobalUnlock';` | `Res := GlobalUnlock(AAMem);` |
| `function RegisterClassExW(AClassPtr: Pointer): UInt16; cdecl; external 'user32' name 'RegisterClassExW';` | `Res := RegisterClassExW(AAClassPtr);` |
| `function CreateWindowExW(AExStyle: UInt32; AClassName: Pointer; AWindowName: Pointer; AStyle: UInt32; AX: Int32; AY: Int32; AWidth: Int32; AHeight: Int32; AParent: Pointer; AMenu: Pointer; AInstance: Pointer; AParam: Pointer): Pointer; cdecl; external 'user32' name 'CreateWindowExW';` | `Res := CreateWindowExW(0, AAClassName, AAWindowName, 0, 0, 0, 0, 0, AAParent, AAMenu, AAInstance, AAParam);` |
| `function DefWindowProcW(AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int64; cdecl; external 'user32' name 'DefWindowProcW';` | `Res := DefWindowProcW(AAHwnd, 0, 0, 0);` |
| `function DestroyWindow(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'DestroyWindow';` | `Res := DestroyWindow(AAHwnd);` |
| `function ShowWindow(AHwnd: Pointer; ACmd: Int32): Int32; cdecl; external 'user32' name 'ShowWindow';` | `Res := ShowWindow(AAHwnd, 0);` |
| `function UpdateWindow(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'UpdateWindow';` | `Res := UpdateWindow(AAHwnd);` |
| `function MoveWindow(AHwnd: Pointer; AX: Int32; AY: Int32; AW: Int32; AH: Int32; ARedraw: Int32): Int32; cdecl; external 'user32' name 'MoveWindow';` | `Res := MoveWindow(AAHwnd, 0, 0, 0, 0, 0);` |
| `function SetWindowPos(AHwnd: Pointer; AAfter: Pointer; AX: Int32; AY: Int32; ACx: Int32; ACy: Int32; AFlags: UInt32): Int32; cdecl; external 'user32' name 'SetWindowPos';` | `Res := SetWindowPos(AAHwnd, AAAfter, 0, 0, 0, 0, 0);` |
| `function BeginDeferWindowPos(ANumWindows: Int32): Pointer; cdecl; external 'user32' name 'BeginDeferWindowPos';` | `Res := BeginDeferWindowPos(0);` |
| `function DeferWindowPos(AWinPosInfo: Pointer; AHwnd: Pointer; AHwndInsertAfter: Pointer; AX: Int32; AY: Int32; ACx: Int32; ACy: Int32; AFlags: UInt32): Pointer; cdecl; external 'user32' name 'DeferWindowPos';` | `Res := DeferWindowPos(AAWinPosInfo, AAHwnd, AAHwndInsertAfter, 0, 0, 0, 0, 0);` |
| `function EndDeferWindowPos(AWinPosInfo: Pointer): Int32; cdecl; external 'user32' name 'EndDeferWindowPos';` | `Res := EndDeferWindowPos(AAWinPosInfo);` |
| `function GetSystemMetrics(AIndex: Int32): Int32; cdecl; external 'user32' name 'GetSystemMetrics';` | `Res := GetSystemMetrics(0);` |
| `function GetWindowRect(AHwnd: Pointer; ARectPtr: Pointer): Int32; cdecl; external 'user32' name 'GetWindowRect';` | `Res := GetWindowRect(AAHwnd, AARectPtr);` |
| `function SetWindowTextW(AHwnd: Pointer; AText: Pointer): Int32; cdecl; external 'user32' name 'SetWindowTextW';` | `Res := SetWindowTextW(AAHwnd, AAText);` |
| `function GetWindowTextLengthW(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'GetWindowTextLengthW';` | `Res := GetWindowTextLengthW(AAHwnd);` |
| `function GetWindowTextW(AHwnd: Pointer; ABuf: Pointer; AMaxCount: Int32): Int32; cdecl; external 'user32' name 'GetWindowTextW';` | `Res := GetWindowTextW(AAHwnd, AABuf, 0);` |
| `function GetClientRect(AHwnd: Pointer; ARectPtr: Pointer): Int32; cdecl; external 'user32' name 'GetClientRect';` | `Res := GetClientRect(AAHwnd, AARectPtr);` |
| `function InvalidateRect(AHwnd: Pointer; ARect: Pointer; AErase: Int32): Int32; cdecl; external 'user32' name 'InvalidateRect';` | `Res := InvalidateRect(AAHwnd, AARect, 0);` |
| `function BeginPaint(AHwnd: Pointer; APaintPtr: Pointer): Pointer; cdecl; external 'user32' name 'BeginPaint';` | `Res := BeginPaint(AAHwnd, AAPaintPtr);` |
| `function EndPaint(AHwnd: Pointer; APaintPtr: Pointer): Int32; cdecl; external 'user32' name 'EndPaint';` | `Res := EndPaint(AAHwnd, AAPaintPtr);` |
| `procedure PostQuitMessage(AExitCode: Int32); cdecl; external 'user32' name 'PostQuitMessage';` | `PostQuitMessage(0);` |
| `function PostMessageW(AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int32; cdecl; external 'user32' name 'PostMessageW';` | `Res := PostMessageW(AAHwnd, 0, 0, 0);` |
| `function GetMessageW(AMsgPtr: Pointer; AHwnd: Pointer; AMin: UInt32; AMax: UInt32): Int32; cdecl; external 'user32' name 'GetMessageW';` | `Res := GetMessageW(AAMsgPtr, AAHwnd, 0, 0);` |
| `function PeekMessageW(AMsgPtr: Pointer; AHwnd: Pointer; AMin: UInt32; AMax: UInt32; ARemove: UInt32): Int32; cdecl; external 'user32' name 'PeekMessageW';` | `Res := PeekMessageW(AAMsgPtr, AAHwnd, 0, 0, 0);` |
| `function TranslateMessage(AMsgPtr: Pointer): Int32; cdecl; external 'user32' name 'TranslateMessage';` | `Res := TranslateMessage(AAMsgPtr);` |
| `function DispatchMessageW(AMsgPtr: Pointer): Int64; cdecl; external 'user32' name 'DispatchMessageW';` | `Res := DispatchMessageW(AAMsgPtr);` |
| `function CallWindowProcW(APrevProc: Pointer; AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int64; cdecl; external 'user32' name 'CallWindowProcW';` | `Res := CallWindowProcW(AAPrevProc, AAHwnd, 0, 0, 0);` |
| `function WaitMessage(): Int32; cdecl; external 'user32' name 'WaitMessage';` | `Res := WaitMessage();` |
| `function IsDialogMessageW(ADlg: Pointer; AMsgPtr: Pointer): Int32; cdecl; external 'user32' name 'IsDialogMessageW';` | `Res := IsDialogMessageW(AADlg, AAMsgPtr);` |
| `function SendMessageW(AHwnd: Pointer; AMsg: UInt32; AWParam: UInt64; ALParam: Int64): Int64; cdecl; external 'user32' name 'SendMessageW';` | `Res := SendMessageW(AAHwnd, 0, 0, 0);` |
| `function EnableWindow(AHwnd: Pointer; AEnable: Int32): Int32; cdecl; external 'user32' name 'EnableWindow';` | `Res := EnableWindow(AAHwnd, 0);` |
| `function MessageBoxW(AHwnd: Pointer; AText: Pointer; ACaption: Pointer; AType: UInt32): Int32; cdecl; external 'user32' name 'MessageBoxW';` | `Res := MessageBoxW(AAHwnd, AAText, AACaption, 0);` |
| `function SetTimer(AHwnd: Pointer; AId: UInt64; AElapseMs: UInt32; AFunc: Pointer): UInt64; cdecl; external 'user32' name 'SetTimer';` | `Res := SetTimer(AAHwnd, 0, 0, AAFunc);` |
| `function KillTimer(AHwnd: Pointer; AId: UInt64): Int32; cdecl; external 'user32' name 'KillTimer';` | `Res := KillTimer(AAHwnd, 0);` |
| `function LoadCursorW(AInst: Pointer; AName: UInt64): Pointer; cdecl; external 'user32' name 'LoadCursorW';` | `Res := LoadCursorW(AAInst, 0);` |
| `function Win32SetCursor(ACursor: Pointer): Pointer; cdecl; external 'user32' name 'SetCursor';` | `Res := Win32SetCursor(AACursor);` |
| `function LoadIconW(AInst: Pointer; AName: UInt64): Pointer; cdecl; external 'user32' name 'LoadIconW';` | `Res := LoadIconW(AAInst, 0);` |
| `function SetFocus(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'SetFocus';` | `Res := SetFocus(AAHwnd);` |
| `function GetFocus(): Pointer; cdecl; external 'user32' name 'GetFocus';` | `Res := GetFocus();` |
| `function GetWindow(AHwnd: Pointer; AUCmd: UInt32): Pointer; cdecl; external 'user32' name 'GetWindow';` | `Res := GetWindow(AAHwnd, 0);` |
| `function SetCapture(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'SetCapture';` | `Res := SetCapture(AAHwnd);` |
| `function ReleaseCapture(): Int32; cdecl; external 'user32' name 'ReleaseCapture';` | `Res := ReleaseCapture();` |
| `function WindowFromPointPacked(APointPacked: UInt64): Pointer; cdecl; external 'user32' name 'WindowFromPoint';` | `Res := WindowFromPointPacked(0);` |
| `function ScreenToClient(AHwnd: Pointer; APointPtr: Pointer): Int32; cdecl; external 'user32' name 'ScreenToClient';` | `Res := ScreenToClient(AAHwnd, AAPointPtr);` |
| `function GetParent(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'GetParent';` | `Res := GetParent(AAHwnd);` |
| `function GetAncestor(AHwnd: Pointer; AGaFlags: UInt32): Pointer; cdecl; external 'user32' name 'GetAncestor';` | `Res := GetAncestor(AAHwnd, 0);` |
| `function IsChild(AHwndParent: Pointer; AHwnd: Pointer): Int32; cdecl; external 'user32' name 'IsChild';` | `Res := IsChild(AAHwndParent, AAHwnd);` |
| `function SystemParametersInfoW(AUiAction: UInt32; AUiParam: UInt32; APvParam: Pointer; AFWinIni: UInt32): Int32; cdecl; external 'user32' name 'SystemParametersInfoW';` | `Res := SystemParametersInfoW(0, 0, AAPvParam, 0);` |
| `function GetCursorPos(APointPtr: Pointer): Int32; cdecl; external 'user32' name 'GetCursorPos';` | `Res := GetCursorPos(AAPointPtr);` |
| `function ClientToScreen(AHwnd: Pointer; APointPtr: Pointer): Int32; cdecl; external 'user32' name 'ClientToScreen';` | `Res := ClientToScreen(AAHwnd, AAPointPtr);` |
| `function GetSysColorBrush(AIndex: Int32): Pointer; cdecl; external 'user32' name 'GetSysColorBrush';` | `Res := GetSysColorBrush(0);` |
| `function FillRect(AHdc: Pointer; ARectPtr: Pointer; ABrush: Pointer): Int32; cdecl; external 'user32' name 'FillRect';` | `Res := FillRect(AAHdc, AARectPtr, AABrush);` |
| `function DrawTextW(AHdc: Pointer; AText: Pointer; ACount: Int32; ARectPtr: Pointer; AFormat: UInt32): Int32; cdecl; external 'user32' name 'DrawTextW';` | `Res := DrawTextW(AAHdc, AAText, 0, AARectPtr, 0);` |
| `function SetProcessDpiAwarenessContext(AContext: Int64): Int32; cdecl; external 'user32' name 'SetProcessDpiAwarenessContext';` | `Res := SetProcessDpiAwarenessContext(0);` |
| `function GetDpiForWindow(AHwnd: Pointer): UInt32; cdecl; external 'user32' name 'GetDpiForWindow';` | `Res := GetDpiForWindow(AAHwnd);` |
| `function GetDpiForSystem(): UInt32; cdecl; external 'user32' name 'GetDpiForSystem';` | `Res := GetDpiForSystem();` |
| `function AdjustWindowRectExForDpi(ARectPtr: Pointer; AStyle: UInt32; AMenu: Int32; AExStyle: UInt32; ADpi: UInt32): Int32; cdecl; external 'user32' name 'AdjustWindowRectExForDpi';` | `Res := AdjustWindowRectExForDpi(AARectPtr, 0, 0, 0, 0);` |
| `function GetWindowLongPtrW(AHwnd: Pointer; AIdx: Int32): Int64; cdecl; external 'user32' name 'GetWindowLongPtrW';` | `Res := GetWindowLongPtrW(AAHwnd, 0);` |
| `function SetWindowLongPtrW(AHwnd: Pointer; AIdx: Int32; AVal: Int64): Int64; cdecl; external 'user32' name 'SetWindowLongPtrW';` | `Res := SetWindowLongPtrW(AAHwnd, 0, 0);` |
| `function SetLayeredWindowAttributes(AHwnd: Pointer; AKey: UInt32; AAlpha: UInt8; AFlags: UInt32): Int32; cdecl; external 'user32' name 'SetLayeredWindowAttributes';` | `Res := SetLayeredWindowAttributes(AAHwnd, 0, 0, 0);` |
| `function SetScrollInfo(AHwnd: Pointer; ABar: Int32; ASiPtr: Pointer; ARedraw: Int32): Int32; cdecl; external 'user32' name 'SetScrollInfo';` | `Res := SetScrollInfo(AAHwnd, 0, AASiPtr, 0);` |
| `function GetScrollInfo(AHwnd: Pointer; ABar: Int32; ASiPtr: Pointer): Int32; cdecl; external 'user32' name 'GetScrollInfo';` | `Res := GetScrollInfo(AAHwnd, 0, AASiPtr);` |
| `function TrackMouseEvent(ATmePtr: Pointer): Int32; cdecl; external 'user32' name 'TrackMouseEvent';` | `Res := TrackMouseEvent(AATmePtr);` |
| `function LoadImageW(AInst: Pointer; AName: Pointer; AType: UInt32; ACx: Int32; ACy: Int32; AFuLoad: UInt32): Pointer; cdecl; external 'user32' name 'LoadImageW';` | `Res := LoadImageW(AAInst, AAName, 0, 0, 0, 0);` |
| `function DrawIconEx(AHdc: Pointer; AX: Int32; AY: Int32; AHIcon: Pointer; ACx: Int32; ACy: Int32; AStep: UInt32; AHbr: Pointer; AFlags: UInt32): Int32; cdecl; external 'user32' name 'DrawIconEx';` | `Res := DrawIconEx(AAHdc, 0, 0, AAHIcon, 0, 0, 0, AAHbr, 0);` |
| `function GetDC(AHwnd: Pointer): Pointer; cdecl; external 'user32' name 'GetDC';` | `Res := GetDC(AAHwnd);` |
| `function ReleaseDC(AHwnd: Pointer; AHdc: Pointer): Int32; cdecl; external 'user32' name 'ReleaseDC';` | `Res := ReleaseDC(AAHwnd, AAHdc);` |
| `function CreateMenu(): Pointer; cdecl; external 'user32' name 'CreateMenu';` | `Res := CreateMenu();` |
| `function CreatePopupMenu(): Pointer; cdecl; external 'user32' name 'CreatePopupMenu';` | `Res := CreatePopupMenu();` |
| `function AppendMenuW(AMenu: Pointer; AFlags: UInt32; AId: UInt64; AText: Pointer): Int32; cdecl; external 'user32' name 'AppendMenuW';` | `Res := AppendMenuW(AAMenu, 0, 0, AAText);` |
| `function SetMenu(AHwnd: Pointer; AMenu: Pointer): Int32; cdecl; external 'user32' name 'SetMenu';` | `Res := SetMenu(AAHwnd, AAMenu);` |
| `function DestroyMenu(AMenu: Pointer): Int32; cdecl; external 'user32' name 'DestroyMenu';` | `Res := DestroyMenu(AAMenu);` |
| `function EnableMenuItem(AMenu: Pointer; AItem: UInt32; AEnable: UInt32): Int32; cdecl; external 'user32' name 'EnableMenuItem';` | `Res := EnableMenuItem(AAMenu, 0, 0);` |
| `function CheckMenuItem(AMenu: Pointer; AItem: UInt32; ACheck: UInt32): UInt32; cdecl; external 'user32' name 'CheckMenuItem';` | `Res := CheckMenuItem(AAMenu, 0, 0);` |
| `function TrackPopupMenu(AMenu: Pointer; AFlags: UInt32; AX: Int32; AY: Int32; AReserved: Int32; AHwnd: Pointer; ARectPtr: Pointer): Int32; cdecl; external 'user32' name 'TrackPopupMenu';` | `Res := TrackPopupMenu(AAMenu, 0, 0, 0, 0, AAHwnd, AARectPtr);` |
| `function OpenClipboard(AHwnd: Pointer): Int32; cdecl; external 'user32' name 'OpenClipboard';` | `Res := OpenClipboard(AAHwnd);` |
| `function CloseClipboard(): Int32; cdecl; external 'user32' name 'CloseClipboard';` | `Res := CloseClipboard();` |
| `function EmptyClipboard(): Int32; cdecl; external 'user32' name 'EmptyClipboard';` | `Res := EmptyClipboard();` |
| `function GetClipboardData(AFormat: UInt32): Pointer; cdecl; external 'user32' name 'GetClipboardData';` | `Res := GetClipboardData(0);` |
| `function SetClipboardData(AFormat: UInt32; AMem: Pointer): Pointer; cdecl; external 'user32' name 'SetClipboardData';` | `Res := SetClipboardData(0, AAMem);` |
| `function IsClipboardFormatAvailable(AFormat: UInt32): Int32; cdecl; external 'user32' name 'IsClipboardFormatAvailable';` | `Res := IsClipboardFormatAvailable(0);` |
| `function CreateFontW(AH: Int32; AW: Int32; AEscape: Int32; AOrient: Int32; AWeight: Int32; AItalic: UInt32; AUnderline: UInt32; AStrikeOut: UInt32; ACharSet: UInt32; AOutPrec: UInt32; AClipPrec: UInt32; AQuality: UInt32; APitchAndFamily: UInt32; AFaceName: Pointer): Pointer; cdecl; external 'gdi32' name 'CreateFontW';` | `Res := CreateFontW(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, AAFaceName);` |
| `function CreateSolidBrush(AColor: UInt32): Pointer; cdecl; external 'gdi32' name 'CreateSolidBrush';` | `Res := CreateSolidBrush(0);` |
| `function CreatePen(AStyle: Int32; AWidth: Int32; AColor: UInt32): Pointer; cdecl; external 'gdi32' name 'CreatePen';` | `Res := CreatePen(0, 0, 0);` |
| `function SelectObject(AHdc: Pointer; AObj: Pointer): Pointer; cdecl; external 'gdi32' name 'SelectObject';` | `Res := SelectObject(AAHdc, AAObj);` |
| `function DeleteObject(AObj: Pointer): Int32; cdecl; external 'gdi32' name 'DeleteObject';` | `Res := DeleteObject(AAObj);` |
| `function CreateCompatibleDC(AHdc: Pointer): Pointer; cdecl; external 'gdi32' name 'CreateCompatibleDC';` | `Res := CreateCompatibleDC(AAHdc);` |
| `function CreateCompatibleBitmap(AHdc: Pointer; AW: Int32; AH: Int32): Pointer; cdecl; external 'gdi32' name 'CreateCompatibleBitmap';` | `Res := CreateCompatibleBitmap(AAHdc, 0, 0);` |
| `function DeleteDC(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'DeleteDC';` | `Res := DeleteDC(AAHdc);` |
| `function BitBlt(ADst: Pointer; AX: Int32; AY: Int32; AW: Int32; AH: Int32; ASrc: Pointer; ASX: Int32; ASY: Int32; ARop: UInt32): Int32; cdecl; external 'gdi32' name 'BitBlt';` | `Res := BitBlt(AADst, 0, 0, 0, 0, AASrc, 0, 0, 0);` |
| `function StretchBlt(ADst: Pointer; AX: Int32; AY: Int32; AW: Int32; AH: Int32; ASrc: Pointer; ASX: Int32; ASY: Int32; ASW: Int32; ASH: Int32; ARop: UInt32): Int32; cdecl; external 'gdi32' name 'StretchBlt';` | `Res := StretchBlt(AADst, 0, 0, 0, 0, AASrc, 0, 0, 0, 0, 0);` |
| `function SetStretchBltMode(AHdc: Pointer; AMode: Int32): Int32; cdecl; external 'gdi32' name 'SetStretchBltMode';` | `Res := SetStretchBltMode(AAHdc, 0);` |
| `function GetObjectW(AH: Pointer; ACb: Int32; APv: Pointer): Int32; cdecl; external 'gdi32' name 'GetObjectW';` | `Res := GetObjectW(AAH, 0, AAPv);` |
| `function SetBkMode(AHdc: Pointer; AMode: Int32): Int32; cdecl; external 'gdi32' name 'SetBkMode';` | `Res := SetBkMode(AAHdc, 0);` |
| `function SetTextColor(AHdc: Pointer; AColor: UInt32): UInt32; cdecl; external 'gdi32' name 'SetTextColor';` | `Res := SetTextColor(AAHdc, 0);` |
| `function Rectangle(AHdc: Pointer; AL: Int32; AT: Int32; AR: Int32; AB: Int32): Int32; cdecl; external 'gdi32' name 'Rectangle';` | `Res := Rectangle(AAHdc, 0, 0, 0, 0);` |
| `function RoundRect(AHdc: Pointer; AL: Int32; AT: Int32; AR: Int32; AB: Int32; AW: Int32; AH: Int32): Int32; cdecl; external 'gdi32' name 'RoundRect';` | `Res := RoundRect(AAHdc, 0, 0, 0, 0, 0, 0);` |
| `function Ellipse(AHdc: Pointer; AL: Int32; AT: Int32; AR: Int32; AB: Int32): Int32; cdecl; external 'gdi32' name 'Ellipse';` | `Res := Ellipse(AAHdc, 0, 0, 0, 0);` |
| `function MoveToEx(AHdc: Pointer; AX: Int32; AY: Int32; APrev: Pointer): Int32; cdecl; external 'gdi32' name 'MoveToEx';` | `Res := MoveToEx(AAHdc, 0, 0, AAPrev);` |
| `function LineTo(AHdc: Pointer; AX: Int32; AY: Int32): Int32; cdecl; external 'gdi32' name 'LineTo';` | `Res := LineTo(AAHdc, 0, 0);` |
| `function GetStockObject(AIndex: Int32): Pointer; cdecl; external 'gdi32' name 'GetStockObject';` | `Res := GetStockObject(0);` |
| `function CreateDIBSection(AHdc: Pointer; ABmiPtr: Pointer; AUsage: UInt32; ABitsPtrOut: Pointer; ASec: Pointer; AOff: UInt32): Pointer; cdecl; external 'gdi32' name 'CreateDIBSection';` | `Res := CreateDIBSection(AAHdc, AABmiPtr, 0, AABitsPtrOut, AASec, 0);` |
| `function GetDIBits(AHdc: Pointer; AHbmp: Pointer; AStart: UInt32; ALines: UInt32; ABits: Pointer; ABmiPtr: Pointer; AUsage: UInt32): Int32; cdecl; external 'gdi32' name 'GetDIBits';` | `Res := GetDIBits(AAHdc, AAHbmp, 0, 0, AABits, AABmiPtr, 0);` |
| `function SetPixel(AHdc: Pointer; AX: Int32; AY: Int32; AColor: UInt32): UInt32; cdecl; external 'gdi32' name 'SetPixel';` | `Res := SetPixel(AAHdc, 0, 0, 0);` |
| `function GetPixel(AHdc: Pointer; AX: Int32; AY: Int32): UInt32; cdecl; external 'gdi32' name 'GetPixel';` | `Res := GetPixel(AAHdc, 0, 0);` |
| `function CreateDCW(ADriver: Pointer; ADevice: Pointer; APort: Pointer; ADevMode: Pointer): Pointer; cdecl; external 'gdi32' name 'CreateDCW';` | `Res := CreateDCW(AADriver, AADevice, AAPort, AADevMode);` |
| `function GetDeviceCaps(AHdc: Pointer; AIndex: Int32): Int32; cdecl; external 'gdi32' name 'GetDeviceCaps';` | `Res := GetDeviceCaps(AAHdc, 0);` |
| `function StartDocW(AHdc: Pointer; ADocInfo: Pointer): Int32; cdecl; external 'gdi32' name 'StartDocW';` | `Res := StartDocW(AAHdc, AADocInfo);` |
| `function EndDoc(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'EndDoc';` | `Res := EndDoc(AAHdc);` |
| `function AbortDoc(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'AbortDoc';` | `Res := AbortDoc(AAHdc);` |
| `function StartPage(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'StartPage';` | `Res := StartPage(AAHdc);` |
| `function EndPage(AHdc: Pointer): Int32; cdecl; external 'gdi32' name 'EndPage';` | `Res := EndPage(AAHdc);` |
| `function InitCommonControlsEx(AIccPtr: Pointer): Int32; cdecl; external 'comctl32' name 'InitCommonControlsEx';` | `Res := InitCommonControlsEx(AAIccPtr);` |
| `function ImageList_Create(ACx: Int32; ACy: Int32; AFlags: UInt32; ACInitial: Int32; ACGrow: Int32): Pointer; cdecl; external 'comctl32' name 'ImageList_Create';` | `Res := ImageList_Create(0, 0, 0, 0, 0);` |
| `function ImageList_Destroy(AHiml: Pointer): Int32; cdecl; external 'comctl32' name 'ImageList_Destroy';` | `Res := ImageList_Destroy(AAHiml);` |
| `function ImageList_GetImageCount(AHiml: Pointer): Int32; cdecl; external 'comctl32' name 'ImageList_GetImageCount';` | `Res := ImageList_GetImageCount(AAHiml);` |
| `function ImageList_ReplaceIcon(AHiml: Pointer; AIndex: Int32; AHIcon: Pointer): Int32; cdecl; external 'comctl32' name 'ImageList_ReplaceIcon';` | `Res := ImageList_ReplaceIcon(AAHiml, 0, AAHIcon);` |
| `function ImageList_Remove(AHiml: Pointer; AIndex: Int32): Int32; cdecl; external 'comctl32' name 'ImageList_Remove';` | `Res := ImageList_Remove(AAHiml, 0);` |
| `function ImageList_Draw(AHiml: Pointer; AIndex: Int32; AHdc: Pointer; AX: Int32; AY: Int32; AStyle: UInt32): Int32; cdecl; external 'comctl32' name 'ImageList_Draw';` | `Res := ImageList_Draw(AAHiml, 0, AAHdc, 0, 0, 0);` |
| `function GetOpenFileNameW(AOfnPtr: Pointer): Int32;` | `Res := GetOpenFileNameW(AAOfnPtr);` |
| `function GetSaveFileNameW(AOfnPtr: Pointer): Int32;` | `Res := GetSaveFileNameW(AAOfnPtr);` |
| `function ChooseColorW(ACcPtr: Pointer): Int32;` | `Res := ChooseColorW(AACcPtr);` |
| `function ChooseFontW(ACfPtr: Pointer): Int32;` | `Res := ChooseFontW(AACfPtr);` |
| `function PrintDlgW(APdPtr: Pointer): Int32;` | `Res := PrintDlgW(AAPdPtr);` |
| `function PageSetupDlgW(APsdPtr: Pointer): Int32;` | `Res := PageSetupDlgW(AAPsdPtr);` |
| `function ShellExecuteW(AHwnd: Pointer; AOp: Pointer; AFile: Pointer; AParams: Pointer; ADir: Pointer; AShow: Int32): Pointer;` | `Res := ShellExecuteW(AAHwnd, AAOp, AAFile, AAParams, AADir, 0);` |
| `function SHBrowseForFolderW(ABiPtr: Pointer): Pointer;` | `Res := SHBrowseForFolderW(AABiPtr);` |
| `function SHGetPathFromIDListW(APidl: Pointer; APathPtr: Pointer): Int32;` | `Res := SHGetPathFromIDListW(AAPidl, AAPathPtr);` |
| `procedure DragAcceptFiles(AHwnd: Pointer; FAccept: Int32);` | `DragAcceptFiles(AAHwnd, 0);` |
| `function DragQueryFileW(AHDrop: Pointer; AIFile: UInt32; ALpszFile: Pointer; ACch: UInt32): UInt32;` | `Res := DragQueryFileW(AAHDrop, 0, AALpszFile, 0);` |
| `procedure DragFinish(AHDrop: Pointer);` | `DragFinish(AAHDrop);` |
| `procedure CoTaskMemFree(APv: Pointer);` | `CoTaskMemFree(AAPv);` |
| `function CoInitializeEx(AReserved: Pointer; ACoInit: UInt32): Int32;` | `Res := CoInitializeEx(AAReserved, 0);` |
| `procedure CoUninitialize();` | `CoUninitialize();` |
| `function CoCreateInstance(AClsId: Pointer; AOuter: Pointer; ACtx: UInt32; ARiid: Pointer; AOutObj: Pointer): Int32;` | `Res := CoCreateInstance(AAClsId, AAOuter, 0, AARiid, AAOutObj);` |
| `function EnumPrintersW(AFlags: UInt32; AName: Pointer; ALevel: UInt32; APrinterEnum: Pointer; ACbBuf: UInt32; APcbNeeded: PUInt32; APcReturned: PUInt32): Int32;` | `Res := EnumPrintersW(0, AAName, 0, AAPrinterEnum, 0, 0, 0);` |
| `function GetDefaultPrinterW(ABuf: Pointer; APcchBuf: PUInt32): Int32;` | `Res := GetDefaultPrinterW(AABuf, 0);` |
| `function TaskDialogIndirect(AConfigPtr: Pointer; ABtnPtr: Pointer; ARadioPtr: Pointer; AVerifPtr: Pointer): Int32;` | `Res := TaskDialogIndirect(AAConfigPtr, AABtnPtr, AARadioPtr, AAVerifPtr);` |
| `function HasTaskDialogIndirect(): Boolean;` | `Res := HasTaskDialogIndirect();` |
| `function DwmSetWindowAttribute(AHwnd: Pointer; AAttr: UInt32; AValPtr: Pointer; AValSize: UInt32): Int32;` | `Res := DwmSetWindowAttribute(AAHwnd, 0, AAValPtr, 0);` |
| `function SetWindowTheme(AHwnd: Pointer; ASubApp: Pointer; ASubIdList: Pointer): Int32;` | `Res := SetWindowTheme(AAHwnd, AASubApp, AASubIdList);` |
| `procedure ApplyWindowDarkTitleBar(AHwnd: Pointer; AEnable: Boolean);` | `ApplyWindowDarkTitleBar(AAHwnd, True);` |
| `procedure ApplyControlDarkTheme(AHwnd: Pointer; AEnable: Boolean);` | `ApplyControlDarkTheme(AAHwnd, True);` |
| `procedure SetHwndAccessibleName(AHwnd: Pointer; const AName: string);` | `SetHwndAccessibleName(AAHwnd, '...');` |
| `procedure SetHwndAccessibleRole(AHwnd: Pointer; ARoleId: Int32);` | `SetHwndAccessibleRole(AAHwnd, 0);` |
| `procedure ClearHwndAccessibleProps(AHwnd: Pointer);` | `ClearHwndAccessibleProps(AAHwnd);` |
| `function Utf8ToWide(const S: string): TWideBuf;` | `Res := Utf8ToWide('...');` |
| `function WideToUtf8(P: Pointer; ACount: Int): string;` | `Res := WideToUtf8(AP, 0);` |
| `function WidePtr(const W: TWideBuf): Pointer;` | `Res := WidePtr(AW);` |
| `function IntToStrTiny(V: Int64): string;` | `Res := IntToStrTiny(0);` |
| `function StrToIntTiny(const S: string; ADefault: Int64 = <default>): Int64;` | `Res := StrToIntTiny('...', 0);` |
| `function UpperAsciiStr(const S: string): string;` | `Res := UpperAsciiStr('...');` |
| `function CmdLineHasArg(const AFlag: string): Boolean;` | `Res := CmdLineHasArg('...');` |
| `function QueryComCtlMajorVersion(): UInt32;` | `Res := QueryComCtlMajorVersion();` |

---

## Unit `gui.classes`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0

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

#### class `TComponent`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Owner` | `TComponent` | `read` |
| `Name` | `string` | `read / write` |
| `Tag` | `Int64` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure AddOwnedComponent(AComp: TComponent);` |
| `protected` | `procedure RemoveOwnedComponent(AComp: TComponent);` |
| `public` | `constructor Create(AOwner: TComponent); virtual;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function ComponentCount(): Int32;` |
| `public` | `function GetComponent(AIndex: Int32): TComponent;` |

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

#### class `TStringItems`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Strings` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Add(const S: string): Int32; virtual;` |
| `public` | `procedure Clear(); virtual;` |
| `public` | `function Count(): Int32; virtual;` |
| `public` | `function GetString(AIndex: Int32): string; virtual;` |
| `public` | `procedure SetString(AIndex: Int32; const AValue: string); virtual;` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 19 | **Vars**: 0 | **Routines**: 1
- **Uses**: `gui.win32,gui.classes`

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
| Tên | Giá trị |
|---|---|
| `clBlack` | `0` |
| `clMaroon` | `128` |
| `clGreen` | `32768` |
| `clOlive` | `32896` |
| `clNavy` | `8388608` |
| `clPurple` | `8388736` |
| `clTeal` | `8421376` |
| `clGray` | `8421504` |
| `clSilver` | `12632256` |
| `clRed` | `255` |
| `clLime` | `65280` |
| `clYellow` | `65535` |
| `clBlue` | `16711680` |
| `clFuchsia` | `16711935` |
| `clAqua` | `16776960` |
| `clWhite` | `16777215` |
| `clBtnFace` | `15790320` |
| `clWindow` | `16777215` |
| `clHighlight` | `14120960` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TColor = UInt32;
  TFontStyle = (fsBold, fsItalic, fsUnderline, fsStrikeOut);
  TFontStyles = set of TFontStyle;
  TPenStyle = (psSolid, psDash, psDot);
```

#### class `TFont`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Name` | `string` | `read / write` |
| `Size` | `Int32` | `read / write` |
| `Style` | `TFontStyles` | `read / write` |
| `Bold` | `Boolean` | `read / write` |
| `Color` | `TColor` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Changed();` |
| `private` | `procedure SetName(const AValue: string);` |
| `private` | `procedure SetSize(AValue: Int32);` |
| `private` | `procedure SetStyle(AValue: TFontStyles);` |
| `private` | `procedure SetColor(AValue: TColor);` |
| `private` | `function GetBold(): Boolean;` |
| `private` | `procedure SetBold(AValue: Boolean);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Assign(ASource: TFont);` |
| `public` | `function CreateHandleForDpi(ADpi: UInt32): Pointer;` |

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

#### class `TPen`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Color` | `TColor` | `read / write` |
| `Width` | `Int32` | `read / write` |
| `Style` | `TPenStyle` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |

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

#### class `TBrush`

- **Kế thừa**: `TObject`

```pascal
  TBrush = class
    private FColor: TColor;
    public constructor Create();
    public property Color: TColor read FColor write FColor;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Color` | `TColor` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |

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

#### class `TCanvas`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Handle` | `Pointer` | `read` |
| `Pen` | `TPen` | `read` |
| `Brush` | `TBrush` | `read` |
| `Font` | `TFont` | `read` |
| `Dpi` | `UInt32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function ScaleCoord(V: Int32): Int32;` |
| `private` | `function EnsureBrushHandle(): Pointer;` |
| `private` | `function EnsurePenHandle(AUseStyle: Boolean): Pointer;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Bind(AHdc: Pointer; ADpi: UInt32);` |
| `public` | `procedure FillRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32);` |
| `public` | `procedure Rectangle(AL: Int32; AT: Int32; AR: Int32; AB: Int32);` |
| `public` | `procedure RoundRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32; ARadiusX: Int32; ARadiusY: Int32);` |
| `public` | `procedure Ellipse(AL: Int32; AT: Int32; AR: Int32; AB: Int32);` |
| `public` | `procedure MoveTo(X: Int32; Y: Int32);` |
| `public` | `procedure LineTo(X: Int32; Y: Int32);` |
| `public` | `procedure TextOut(X: Int32; Y: Int32; const AText: string);` |
| `public` | `procedure TextRect(AL: Int32; AT: Int32; AR: Int32; AB: Int32; const AText: string; AFormat: UInt32 = <default>);` |
| `public` | `procedure Draw(AX: Int32; AY: Int32; ABmp: TBitmap);` |
| `public` | `procedure StretchDraw(AL: Int32; AT: Int32; AR: Int32; AB: Int32; ABmp: TBitmap);` |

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

#### class `TBitmap`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Width` | `Int32` | `read` |
| `Height` | `Int32` | `read` |
| `Handle` | `Pointer` | `read` |
| `MemDc` | `Pointer` | `read` |
| `Bits` | `Pointer` | `read` |
| `Canvas` | `TCanvas` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure ReleaseObjects();` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure SetSize(AWidth: Int32; AHeight: Int32);` |
| `public` | `procedure Clear(AColor: TColor = <default>);` |
| `public` | `procedure SetPixel(AX: Int32; AY: Int32; AColor: TColor);` |
| `public` | `function GetPixel(AX: Int32; AY: Int32): TColor;` |
| `public` | `function LoadFromFile(const AFileName: string): Boolean;` |
| `public` | `function SaveToFile(const AFileName: string): Boolean;` |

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function RGB(R: UInt8; G: UInt8; B: UInt8): TColor;` | `Res := RGB(0, 0, 0);` |

---

## Unit `gui.controls`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 9 | **Vars**: 0 | **Routines**: 11
- **Uses**: `gui.win32,gui.classes,gui.graphics`

### Cây kế thừa Class
```text
TObject
  `-- TSizeConstraints
TComponent
  `-- TControl
      `-- TWinControl
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `mrNone` | `0` |
| `mrOk` | `1` |
| `mrCancel` | `2` |
| `mrAbort` | `3` |
| `mrRetry` | `4` |
| `mrIgnore` | `5` |
| `mrYes` | `6` |
| `mrNo` | `7` |
| `mrAll` | `8` |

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

#### class `TSizeConstraints`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `MinWidth` | `Int32` | `read / write` |
| `MinHeight` | `Int32` | `read / write` |
| `MaxWidth` | `Int32` | `read / write` |
| `MaxHeight` | `Int32` | `read / write` |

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

#### class `TControl`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Parent` | `TWinControl` | `read / write` |
| `Left` | `Int32` | `read / write` |
| `Top` | `Int32` | `read / write` |
| `Width` | `Int32` | `read / write` |
| `Height` | `Int32` | `read / write` |
| `Align` | `TAlign` | `read / write` |
| `Anchors` | `TAnchors` | `read / write` |
| `Visible` | `Boolean` | `read / write` |
| `Enabled` | `Boolean` | `read / write` |
| `Caption` | `string` | `read / write` |
| `Text` | `string` | `read / write` |
| `Color` | `TColor` | `read / write` |
| `Font` | `TFont` | `read` |
| `ParentFont` | `Boolean` | `read / write` |
| `Constraints` | `TSizeConstraints` | `read` |
| `Cursor` | `TCursor` | `read / write` |
| `CursorId` | `UInt64` | `read / write` |
| `Hint` | `string` | `read / write` |
| `ShowHint` | `Boolean` | `read / write` |
| `AccessibleName` | `string` | `read / write` |
| `AccessibleRole` | `TAccessibleRole` | `read / write` |
| `ValidationError` | `string` | `read / write` |
| `OnClick` | `TNotifyEvent` | `read / write` |
| `OnResize` | `TNotifyEvent` | `read / write` |
| `OnMouseDown` | `TMouseEvent` | `read / write` |
| `OnMouseMove` | `TMouseMoveEvent` | `read / write` |
| `OnMouseUp` | `TMouseEvent` | `read / write` |
| `OnMouseLeave` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure HandleFontChanged(Sender: TObject);` |
| `private` | `procedure SetCursor(AValue: TCursor);` |
| `protected` | `procedure SetParent(AValue: TWinControl); virtual;` |
| `protected` | `procedure SetLeft(AValue: Int32); virtual;` |
| `protected` | `procedure SetTop(AValue: Int32); virtual;` |
| `protected` | `procedure SetWidth(AValue: Int32); virtual;` |
| `protected` | `procedure SetHeight(AValue: Int32); virtual;` |
| `protected` | `procedure SetAlign(AValue: TAlign); virtual;` |
| `protected` | `procedure SetVisible(AValue: Boolean); virtual;` |
| `protected` | `procedure SetEnabled(AValue: Boolean); virtual;` |
| `protected` | `procedure SetCaption(const AValue: string); virtual;` |
| `protected` | `function GetCaption(): string; virtual;` |
| `protected` | `procedure SetColor(AValue: TColor); virtual;` |
| `protected` | `procedure SetHint(const AValue: string); virtual;` |
| `protected` | `procedure SetShowHint(AValue: Boolean); virtual;` |
| `protected` | `procedure SetAccessibleName(const AValue: string); virtual;` |
| `protected` | `procedure SetAccessibleRole(AValue: TAccessibleRole); virtual;` |
| `protected` | `procedure SyncHintToHandle(); virtual;` |
| `protected` | `procedure UpdateMargins(); virtual;` |
| `protected` | `procedure ApplyFontToHandle(); virtual;` |
| `protected` | `procedure UpdatePhysicalBounds(); virtual;` |
| `protected` | `procedure NotifyParentModalResult(ARes: Int32);` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); virtual;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); virtual;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); virtual;` |
| `protected` | `procedure DoMouseLeave(); virtual;` |
| `protected` | `procedure DoResize(); virtual;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function EffectiveDpi(): UInt32; virtual;` |
| `public` | `function ScaleValue(AValue: Int32): Int32;` |
| `public` | `function UnscaleValue(AValue: Int32): Int32;` |
| `public` | `procedure SyncLogicalBoundsFromPhysical(APhysL: Int32; APhysT: Int32; APhysW: Int32; APhysH: Int32);` |
| `public` | `function GetValidationValue(): string; virtual;` |
| `public` | `procedure SetValidationError(const AMsg: string); virtual;` |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); virtual;` |
| `public` | `procedure Invalidate(); virtual;` |
| `public` | `procedure Update(); virtual;` |
| `public` | `procedure Click(); virtual;` |
| `public` | `procedure BringToFront(); virtual;` |
| `public` | `procedure SendToBack(); virtual;` |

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

#### class `TWinControl`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `CustomPaint` | `Boolean` | `read / write` |
| `Handle` | `Pointer` | `read` |
| `CurrentDpi` | `UInt32` | `read / write` |
| `ClientWidth` | `Int32` | `read` |
| `ClientHeight` | `Int32` | `read` |
| `DoubleBuffered` | `Boolean` | `read / write` |
| `ModalResult` | `Int32` | `read / write` |
| `Canvas` | `TCanvas` | `read` |
| `OnPaint` | `TNotifyEvent` | `read / write` |
| `OnKeyDown` | `TKeyEvent` | `read / write` |
| `OnMouseWheel` | `TMouseWheelEvent` | `read / write` |
| `AcceptDropFiles` | `Boolean` | `read / write` |
| `OnDropFiles` | `TDropFilesEvent` | `read / write` |
| `SkipGdiErase` | `Boolean` | `read / write` |
| `TabStop` | `Boolean` | `read / write` |
| `TabOrder` | `Int32` | `read / write` |
| `Focused` | `Boolean` | `read` |
| `OnEnter` | `TNotifyEvent` | `read / write` |
| `OnExit` | `TNotifyEvent` | `read / write` |
| `OnDblClick` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure InsertControl(ACtrl: TControl);` |
| `private` | `procedure RemoveControl(ACtrl: TControl);` |
| `private` | `procedure SetAcceptDropFiles(AValue: Boolean);` |
| `private` | `procedure SetTabStop(AValue: Boolean);` |
| `private` | `procedure SetTabOrder(AValue: Int32);` |
| `private` | `function GetFocused(): Boolean;` |
| `private` | `procedure ApplyTabStopStyle();` |
| `private` | `procedure SyncAccessibleToHandle();` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); virtual;` |
| `protected` | `procedure AfterCreateHandle(); virtual;` |
| `protected` | `procedure CreateHandle(); virtual;` |
| `protected` | `procedure RecreateFont();` |
| `protected` | `procedure ApplyFontToHandle(); override;` |
| `protected` | `procedure UpdatePhysicalBounds(); override;` |
| `protected` | `procedure SyncHintToHandle(); override;` |
| `protected` | `procedure SetParent(AValue: TWinControl); override;` |
| `protected` | `procedure SetVisible(AValue: Boolean); override;` |
| `protected` | `procedure SetEnabled(AValue: Boolean); override;` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `protected` | `function GetCaption(): string; override;` |
| `protected` | `procedure SetAccessibleName(const AValue: string); override;` |
| `protected` | `procedure SetAccessibleRole(AValue: TAccessibleRole); override;` |
| `protected` | `function GetClientWidth(): Int32; virtual;` |
| `protected` | `function GetClientHeight(): Int32; virtual;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); virtual;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); virtual;` |
| `protected` | `function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; virtual;` |
| `protected` | `function HandleDrawItem(ADis: PDrawItemStruct): Boolean; virtual;` |
| `protected` | `function HandleMeasureItem(AMis: PMeasureItemStruct): Boolean; virtual;` |
| `protected` | `procedure HandleHScroll(); virtual;` |
| `protected` | `procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); virtual;` |
| `protected` | `procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); virtual;` |
| `protected` | `procedure HandleTimer(ATimerId: UInt64); virtual;` |
| `protected` | `procedure HandleContextMenu(AXScreen: Int32; AYScreen: Int32); virtual;` |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); virtual;` |
| `protected` | `procedure HandleChar(ACh: UInt16); virtual;` |
| `protected` | `procedure DoEnter(); virtual;` |
| `protected` | `procedure DoExit(); virtual;` |
| `protected` | `procedure DoDblClick(AX: Int32; AY: Int32); virtual;` |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); virtual;` |
| `protected` | `procedure HandleDropFiles(AHDrop: Pointer); virtual;` |
| `protected` | `procedure HandleCaptureChanged(); virtual;` |
| `protected` | `function HandleCloseQuery(): Boolean; virtual;` |
| `protected` | `procedure HandleDestroy(); virtual;` |
| `protected` | `procedure DoPaint(); virtual;` |
| `protected` | `procedure ChangeScale(ANewDpi: UInt32); virtual;` |
| `protected` | `procedure DoDpiChanged(ANewDpi: UInt32); virtual;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function EffectiveDpi(): UInt32; override;` |
| `public` | `function CanHandleMouseWheel(): Boolean; virtual;` |
| `public` | `function HandleNeeded(): Pointer;` |
| `public` | `function SetBoundsDeferred(var AHDwp: Pointer; ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32): Boolean;` |
| `public` | `procedure Realign(); virtual;` |
| `public` | `procedure SyncTabOrder();` |
| `public` | `procedure SetFocus(); virtual;` |
| `public` | `procedure Invalidate(); override;` |
| `public` | `procedure Update(); override;` |
| `public` | `procedure Refresh(); virtual;` |
| `public` | `procedure BringToFront(); override;` |
| `public` | `procedure SendToBack(); override;` |
| `public` | `function ControlCount(): Int32;` |
| `public` | `function GetControl(AIndex: Int32): TControl;` |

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function AccessibleRoleToMsaa(ARole: TAccessibleRole): Int32;` | `Res := AccessibleRoleToMsaa(AARole);` |
| `procedure EnsureGuiInitialized();` | `EnsureGuiInitialized();` |
| `procedure SetAppNotifyHook(AHook: TAppNotifyHook);` | `SetAppNotifyHook(AAHook);` |
| `function FindWinControl(AHwnd: Pointer): TWinControl;` | `Res := FindWinControl(AAHwnd);` |
| `function GetMainFormHwnd(): Pointer;` | `Res := GetMainFormHwnd();` |
| `procedure SetMainFormHwnd(AHwnd: Pointer);` | `SetMainFormHwnd(AAHwnd);` |
| `procedure IncOpenTopLevelForms();` | `IncOpenTopLevelForms();` |
| `procedure DecOpenTopLevelForms();` | `DecOpenTopLevelForms();` |
| `function GetOpenTopLevelForms(): Int32;` | `Res := GetOpenTopLevelForms();` |
| `function LoadAppExeIcon(ASmall: Boolean): Pointer;` | `Res := LoadAppExeIcon(True);` |
| `function DispatchMouseWheelMessage(var AMsg: TMsg): Boolean;` | `Res := DispatchMouseWheelMessage(OutAMsg);` |

---

## Unit `gui.menus`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes`

### Cây kế thừa Class
```text
TComponent
  `-- TMenuItem
TComponent
  `-- TMainMenu
TComponent
  `-- TPopupMenu
```

#### class `TMenuItem`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Caption` | `string` | `read / write` |
| `Checked` | `Boolean` | `read / write` |
| `Enabled` | `Boolean` | `read / write` |
| `CommandId` | `UInt32` | `read` |
| `PopupHandle` | `Pointer` | `read` |
| `OnClick` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetChecked(AValue: Boolean);` |
| `private` | `procedure SetEnabled(AValue: Boolean);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function AddItem(const ACaption: string; AOnClick: TNotifyEvent = <default>): TMenuItem;` |
| `public` | `function AddSubMenu(const ACaption: string): TMenuItem;` |
| `public` | `procedure AddSeparator();` |
| `public` | `function FindByCommand(ACmdId: UInt32): TMenuItem;` |
| `public` | `procedure Click();` |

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

#### class `TMainMenu`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Handle` | `Pointer` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddMenu(const ACaption: string): TMenuItem;` |
| `public` | `function FindByCommand(ACmdId: UInt32): TMenuItem;` |
| `public` | `function DispatchCommand(ACmdId: UInt32): Boolean;` |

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

#### class `TPopupMenu`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Handle` | `Pointer` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddItem(const ACaption: string; AOnClick: TNotifyEvent = <default>): TMenuItem;` |
| `public` | `procedure AddSeparator();` |
| `public` | `procedure Popup(AOwnerHwnd: Pointer; AX: Int32; AY: Int32);` |
| `public` | `function DispatchCommand(ACmdId: UInt32): Boolean;` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.menus`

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

#### class `TLabel`

- **Kế thừa**: `TWinControl`

```pascal
  TLabel = class(TWinControl)
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TButton`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Default` | `Boolean` | `read / write` |
| `Cancel` | `Boolean` | `read / write` |
| `ModalResult` | `Int32` | `read / write` |
| `ElevationRequired` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetDefault(AValue: Boolean);` |
| `private` | `procedure SetElevationRequired(AValue: Boolean);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Click(); override;` |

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

#### class `TSplitButton`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `DropDownMenu` | `TPopupMenu` | `read / write` |
| `OnDropDown` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TCommandLink`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Note` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetNote(const AValue: string);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TCheckBox`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Checked` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetChecked(): Boolean;` |
| `private` | `procedure SetChecked(AValue: Boolean);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TRadioButton`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Checked` | `Boolean` | `read / write` |
| `GroupStart` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetChecked(): Boolean;` |
| `private` | `procedure SetChecked(AValue: Boolean);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TGroupBox`

- **Kế thừa**: `TWinControl`

```pascal
  TGroupBox = class(TWinControl)
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TEdit`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ReadOnly` | `Boolean` | `read / write` |
| `MaxLength` | `Int32` | `read / write` |
| `PasswordChar` | `string` | `read / write` |
| `TextHint` | `string` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetReadOnly(AValue: Boolean);` |
| `private` | `procedure SetMaxLength(AValue: Int32);` |
| `private` | `procedure SetTextHint(const AValue: string);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function GetValidationValue(): string; override;` |
| `public` | `procedure Clear();` |
| `public` | `procedure SelectAll();` |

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

#### class `TMemo`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ReadOnly` | `Boolean` | `read / write` |
| `WordWrap` | `Boolean` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetReadOnly(AValue: Boolean);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function GetValidationValue(): string; override;` |
| `public` | `procedure Clear();` |
| `public` | `procedure Append(const ALine: string);` |
| `public` | `procedure SelectAll();` |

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

#### class `TListBoxItems`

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

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AListBox: TListBox);` |
| `public` | `procedure SyncToHandle();` |
| `public` | `function Add(const S: string): Int32; override;` |
| `public` | `procedure Clear(); override;` |
| `public` | `function Count(): Int32; override;` |
| `public` | `function GetString(AIndex: Int32): string; override;` |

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

#### class `TListBox`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Items` | `TListBoxItems` | `read` |
| `ItemIndex` | `Int32` | `read / write` |
| `MultiSelect` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetItemIndex(): Int32;` |
| `private` | `procedure SetItemIndex(AValue: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function GetSelected(AIndex: Int32): Boolean;` |
| `public` | `procedure SetSelected(AIndex: Int32; AValue: Boolean);` |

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

#### class `TComboBoxItems`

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

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AComboBox: TComboBox);` |
| `public` | `function Add(const S: string): Int32; override;` |
| `public` | `procedure Clear(); override;` |
| `public` | `function Count(): Int32; override;` |
| `public` | `function GetString(AIndex: Int32): string; override;` |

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

#### class `TComboBox`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Items` | `TComboBoxItems` | `read` |
| `ItemIndex` | `Int32` | `read / write` |
| `DropDownStyle` | `TComboBoxStyle` | `read / write` |
| `Style` | `TComboBoxStyle` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetItemIndex(): Int32;` |
| `private` | `procedure SetItemIndex(AValue: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function GetValidationValue(): string; override;` |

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

#### class `TScrollBar`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Kind` | `TScrollBarKind` | `read / write` |
| `Min` | `Int32` | `read / write` |
| `Max` | `Int32` | `read / write` |
| `Position` | `Int32` | `read / write` |
| `PageSize` | `Int32` | `read / write` |
| `SmallChange` | `Int32` | `read / write` |
| `LargeChange` | `Int32` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SyncScrollInfo();` |
| `private` | `procedure SetKind(AValue: TScrollBarKind);` |
| `private` | `procedure SetMin(AValue: Int32);` |
| `private` | `procedure SetMax(AValue: Int32);` |
| `private` | `procedure SetPosition(AValue: Int32);` |
| `private` | `procedure SetPageSize(AValue: Int32);` |
| `private` | `procedure HandleScrollEvent(ACode: Int32; AThumbPos: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); override;` |
| `protected` | `procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TStaticText`

- **Kế thừa**: `TWinControl`

```pascal
  TStaticText = class(TWinControl)
    private FBorderStyle: TStaticBorderStyle;
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    public constructor Create(AOwner: TComponent); override;
    public property BorderStyle: TStaticBorderStyle read FBorderStyle write FBorderStyle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `BorderStyle` | `TStaticBorderStyle` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls`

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

#### class `TBitBtn`

- **Kế thừa**: `TButton`

```pascal
  TBitBtn = class(TButton)
    private FKind: TBitBtnKind;
    private procedure SetKind(AValue: TBitBtnKind);
    public constructor Create(AOwner: TComponent); override;
    public property Kind: TBitBtnKind read FKind write SetKind;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Kind` | `TBitBtnKind` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetKind(AValue: TBitBtnKind);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TSpeedButton`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Flat` | `Boolean` | `read / write` |
| `Down` | `Boolean` | `read / write` |
| `GroupIndex` | `Int32` | `read / write` |
| `AllowAllUp` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetFlat(AValue: Boolean);` |
| `private` | `procedure SetDown(AValue: Boolean);` |
| `private` | `procedure UncheckSiblingsInGroup();` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseLeave(); override;` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls`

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

#### class `TPanel`

- **Kế thừa**: `TWinControl`

```pascal
  TPanel = class(TWinControl)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TStackPanel`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Orientation` | `TStackOrientation` | `read / write` |
| `Spacing` | `Int32` | `read / write` |
| `PadLeft` | `Int32` | `read / write` |
| `PadTop` | `Int32` | `read / write` |
| `PadRight` | `Int32` | `read / write` |
| `PadBottom` | `Int32` | `read / write` |
| `StretchCrossAxis` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetOrientation(AValue: TStackOrientation);` |
| `private` | `procedure SetSpacing(AValue: Int32);` |
| `private` | `procedure SetPadLeft(AValue: Int32);` |
| `private` | `procedure SetPadTop(AValue: Int32);` |
| `private` | `procedure SetPadRight(AValue: Int32);` |
| `private` | `procedure SetPadBottom(AValue: Int32);` |
| `private` | `procedure SetStretchCrossAxis(AValue: Boolean);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Realign(); override;` |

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

#### class `TFlowPanel`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `GapX` | `Int32` | `read / write` |
| `GapY` | `Int32` | `read / write` |
| `Padding` | `Int32` | `read / write` |
| `Wrap` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetGapX(AValue: Int32);` |
| `private` | `procedure SetGapY(AValue: Int32);` |
| `private` | `procedure SetPadding(AValue: Int32);` |
| `private` | `procedure SetWrap(AValue: Boolean);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Realign(); override;` |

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

#### class `TGridPanel`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Columns` | `Int32` | `read / write` |
| `Rows` | `Int32` | `read / write` |
| `GapX` | `Int32` | `read / write` |
| `GapY` | `Int32` | `read / write` |
| `Padding` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetColumns(AValue: Int32);` |
| `private` | `procedure SetRows(AValue: Int32);` |
| `private` | `procedure SetGapX(AValue: Int32);` |
| `private` | `procedure SetGapY(AValue: Int32);` |
| `private` | `procedure SetPadding(AValue: Int32);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Realign(); override;` |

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

#### class `TCardPanel`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ActiveCardIndex` | `Int32` | `read / write` |
| `OnCardChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetActiveCardIndex(AValue: Int32);` |
| `private` | `procedure SyncCardVisibility();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function AddCard(const AName: string = <default>): TPanel;` |
| `public` | `function CardCount(): Int32;` |
| `public` | `function GetCard(AIndex: Int32): TPanel;` |
| `public` | `procedure NextCard();` |
| `public` | `procedure PrevCard();` |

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

#### class `TCollapsibleHeader`

- **Kế thừa**: `TPanel`

```pascal
  TCollapsibleHeader = class(TPanel)
    private FOwnerPanel: TCollapsiblePanel;
    protected procedure DoPaint(); override;
    protected procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;
    public constructor CreateWithOwner(AOwner: TComponent; APanel: TCollapsiblePanel);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `public` | `constructor CreateWithOwner(AOwner: TComponent; APanel: TCollapsiblePanel);` |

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

#### class `TCollapsiblePanel`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Header` | `TCollapsibleHeader` | `read` |
| `Body` | `TPanel` | `read` |
| `Expanded` | `Boolean` | `read / write` |
| `HeaderHeight` | `Int32` | `read / write` |
| `ExpandedHeight` | `Int32` | `read / write` |
| `HeaderColor` | `TColor` | `read / write` |
| `HeaderTextColor` | `TColor` | `read / write` |
| `OnToggle` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetExpanded(AValue: Boolean);` |
| `private` | `procedure SetHeaderHeight(AValue: Int32);` |
| `private` | `procedure SetExpandedHeight(AValue: Int32);` |
| `private` | `procedure SetHeaderColor(AValue: TColor);` |
| `private` | `procedure SetHeaderTextColor(AValue: TColor);` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Toggle();` |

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

#### class `TPaintBox`

- **Kế thừa**: `TWinControl`

```pascal
  TPaintBox = class(TWinControl)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TTimer`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Interval` | `UInt32` | `read / write` |
| `Enabled` | `Boolean` | `read / write` |
| `OnTimer` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetEnabled(AValue: Boolean);` |
| `private` | `procedure SetInterval(AValue: UInt32);` |
| `private` | `procedure UpdateTimer();` |
| `private` | `procedure FireTimer();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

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

#### class `TSplitter`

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

| Phạm vi | Phương thức |
|---|---|
| `private` | `function FindTargetControl(): TControl;` |
| `protected` | `procedure SetAlign(AValue: TAlign); override;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseMove(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseUp(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TRadioGroup`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ItemIndex` | `Int32` | `read / write` |
| `Columns` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure RelayoutRadios();` |
| `private` | `procedure HandleRadioClick(Sender: TObject);` |
| `private` | `procedure SetItemIndex(AValue: Int32);` |
| `private` | `procedure SetColumns(AValue: Int32);` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;` |
| `public` | `procedure Realign(); override;` |
| `public` | `function AddItem(const AText: string): Int32;` |
| `public` | `procedure Clear();` |
| `public` | `function ItemCount(): Int32;` |
| `public` | `function GetItem(AIndex: Int32): string;` |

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

#### class `TCheckListBox`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ItemCount` | `Int32` | `read` |
| `ItemIndex` | `Int32` | `read / write` |
| `OnClickCheck` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetItemCount(): Int32;` |
| `private` | `function GetItemIndex(): Int32;` |
| `private` | `procedure SetItemIndex(AValue: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function AddItem(const AText: string; AChecked: Boolean = <default>): Int32;` |
| `public` | `procedure Clear();` |
| `public` | `function GetItem(AIndex: Int32): string;` |
| `public` | `function GetChecked(AIndex: Int32): Boolean;` |
| `public` | `procedure SetChecked(AIndex: Int32; AValue: Boolean);` |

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

#### class `TBevel`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Shape` | `TBevelShape` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetShape(AValue: TBevelShape);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TShape`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Shape` | `TShapeType` | `read / write` |
| `Brush` | `TBrush` | `read` |
| `Pen` | `TPen` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetShape(AValue: TShapeType);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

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

#### class `TLabeledEdit`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `EditLabel` | `TLabel` | `read` |
| `Edit` | `TEdit` | `read` |
| `LabelPosition` | `TLabelPosition` | `read / write` |
| `LabelSpacing` | `Int32` | `read / write` |
| `ReadOnly` | `Boolean` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure LayoutInner();` |
| `private` | `procedure HandleEditChange(Sender: TObject);` |
| `private` | `procedure SetLabelPosition(AValue: TLabelPosition);` |
| `private` | `procedure SetLabelSpacing(AValue: Int32);` |
| `private` | `function GetReadOnly(): Boolean;` |
| `private` | `procedure SetReadOnly(AValue: Boolean);` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `protected` | `function GetCaption(): string; override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;` |
| `public` | `procedure Realign(); override;` |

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

#### class `TScrollBox`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `HorzPosition` | `Int32` | `read / write` |
| `VertPosition` | `Int32` | `read / write` |
| `HorzRange` | `Int32` | `read / write` |
| `VertRange` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SyncScrollBars();` |
| `private` | `procedure ShiftChildren(ADx: Int32; ADy: Int32);` |
| `private` | `procedure SetHorzPos(AValue: Int32);` |
| `private` | `procedure SetVertPos(AValue: Int32);` |
| `private` | `procedure SetHorzRange(AValue: Int32);` |
| `private` | `procedure SetVertRange(AValue: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleHScrollCode(ACode: Int32; AThumbPos: Int32); override;` |
| `protected` | `procedure HandleVScrollCode(ACode: Int32; AThumbPos: Int32); override;` |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoResize(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` |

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

#### class `TImage`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `PictureWidth` | `Int32` | `read` |
| `PictureHeight` | `Int32` | `read` |
| `Bitmap` | `TBitmap` | `read` |
| `Stretch` | `Boolean` | `read / write` |
| `Center` | `Boolean` | `read / write` |
| `Proportional` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure ClearBitmap();` |
| `private` | `procedure SetStretch(AValue: Boolean);` |
| `private` | `procedure SetCenter(AValue: Boolean);` |
| `private` | `procedure SetProportional(AValue: Boolean);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function LoadFromFile(const AFileName: string): Boolean;` |
| `public` | `procedure Clear();` |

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

#### class `TColorBox`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Selected` | `TColor` | `read / write` |
| `ColorCount` | `Int32` | `read` |
| `AllowCustomColor` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure InitStandardColors();` |
| `private` | `procedure EnsureCustomEntry();` |
| `private` | `procedure SetAllowCustomColor(AValue: Boolean);` |
| `private` | `function GetSelected(): TColor;` |
| `private` | `procedure SetSelected(AValue: TColor);` |
| `private` | `function GetColorCount(): Int32;` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `protected` | `function HandleDrawItem(ADis: PDrawItemStruct): Boolean; override;` |
| `protected` | `procedure ChangeScale(ANewDpi: UInt32); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddColor(const AName: string; AColor: TColor): Int32;` |
| `public` | `function GetColorAt(AIndex: Int32): TColor;` |
| `public` | `function SelectCustomColor(): Boolean;` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.classes`

### Cây kế thừa Class
```text
TComponent
  `-- TAction
TComponent
  `-- TActionList
```

#### class `TAction`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Caption` | `string` | `read / write` |
| `Hint` | `string` | `read / write` |
| `Enabled` | `Boolean` | `read / write` |
| `Checked` | `Boolean` | `read / write` |
| `ActionList` | `TActionList` | `read / write` |
| `OnExecute` | `TNotifyEvent` | `read / write` |
| `OnUpdate` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Execute(); virtual;` |
| `public` | `procedure Update(); virtual;` |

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

#### class `TActionList`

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

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddAction(const ACaption: string): TAction;` |
| `public` | `function ActionCount(): Int32;` |
| `public` | `function GetAction(AIndex: Int32): TAction;` |
| `public` | `function ExecuteAction(AIndex: Int32): Boolean;` |
| `public` | `procedure UpdateAll();` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 12 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls`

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

#### class `TDrawGrid`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ColCount` | `Int32` | `read / write` |
| `RowCount` | `Int32` | `read / write` |
| `FixedCols` | `Int32` | `read / write` |
| `FixedRows` | `Int32` | `read / write` |
| `DefaultColWidth` | `Int32` | `read / write` |
| `DefaultRowHeight` | `Int32` | `read / write` |
| `Col` | `Int32` | `read / write` |
| `Row` | `Int32` | `read / write` |
| `TopRow` | `Int32` | `read / write` |
| `LeftCol` | `Int32` | `read / write` |
| `DefaultDrawing` | `Boolean` | `read / write` |
| `OnSelectCell` | `TGridSelectCellEvent` | `read / write` |
| `OnDrawCell` | `TDrawCellEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetColCount(AValue: Int32);` |
| `private` | `procedure SetRowCount(AValue: Int32);` |
| `private` | `procedure SetFixedCols(AValue: Int32);` |
| `private` | `procedure SetFixedRows(AValue: Int32);` |
| `private` | `procedure SetDefaultColWidth(AValue: Int32);` |
| `private` | `procedure SetDefaultRowHeight(AValue: Int32);` |
| `private` | `procedure SetCol(AValue: Int32);` |
| `private` | `procedure SetRow(AValue: Int32);` |
| `private` | `procedure SetTopRow(AValue: Int32);` |
| `private` | `procedure SetLeftCol(AValue: Int32);` |
| `private` | `procedure SetDefaultDrawing(AValue: Boolean);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure ResizeStorage(); virtual;` |
| `protected` | `procedure DrawCell(ACol: Int32; ARow: Int32; ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32; AState: TGridDrawStates); virtual;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoMouseWheel(ADelta: Int32; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function CanHandleMouseWheel(): Boolean; override;` |
| `public` | `function GetColWidth(ACol: Int32): Int32;` |
| `public` | `procedure SetColWidth(ACol: Int32; AWidth: Int32);` |
| `public` | `function GetRowHeight(ARow: Int32): Int32;` |
| `public` | `procedure SetRowHeight(ARow: Int32; AHeight: Int32);` |
| `public` | `function CellRect(ACol: Int32; ARow: Int32; out AL: Int32; out AT: Int32; out AR: Int32; out AB: Int32): Boolean;` |
| `public` | `procedure MouseToCell(AX: Int32; AY: Int32; out ACol: Int32; out ARow: Int32);` |
| `public` | `procedure MoveSel(ACol: Int32; ARow: Int32);` |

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

#### class `TGridInplaceEdit`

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

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleDestroy(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor CreateWithGrid(AOwner: TComponent; AGrid: TStringGrid);` |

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

#### class `TStringGrid`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Options` | `TGridOptions` | `read / write` |
| `EditorMode` | `Boolean` | `read` |
| `OnSetEditText` | `TSetEditEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure ResizeStorage(); override;` |
| `protected` | `procedure DrawCell(ACol: Int32; ARow: Int32; ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32; AState: TGridDrawStates); override;` |
| `protected` | `function CanEditCell(ACol: Int32; ARow: Int32): Boolean; virtual;` |
| `protected` | `procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); virtual;` |
| `protected` | `procedure DoMouseDown(AButton: TMouseButton; AX: Int32; AY: Int32); override;` |
| `protected` | `procedure DoDblClick(AX: Int32; AY: Int32); override;` |
| `protected` | `procedure HandleKeyDown(AVKey: UInt16); override;` |
| `protected` | `procedure HandleChar(ACh: UInt16); override;` |
| `protected` | `procedure DoResize(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function GetCell(ACol: Int32; ARow: Int32): string;` |
| `public` | `procedure SetCell(ACol: Int32; ARow: Int32; const AValue: string);` |
| `public` | `procedure ShowEditor();` |
| `public` | `procedure HideEditor(ACommit: Boolean);` |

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

#### class `TValueListEditor`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `KeyTitle` | `string` | `read / write` |
| `ValueTitle` | `string` | `read / write` |
| `KeyEditable` | `Boolean` | `read / write` |
| `OnValidate` | `TValidateCellEvent` | `read / write` |
| `OnStringsChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetKeyTitle(const AValue: string);` |
| `private` | `procedure SetValueTitle(const AValue: string);` |
| `protected` | `function CanEditCell(ACol: Int32; ARow: Int32): Boolean; override;` |
| `protected` | `procedure CommitEdit(ACol: Int32; ARow: Int32; const ANewValue: string); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Clear();` |
| `public` | `function KeyCount(): Int32;` |
| `public` | `function InsertRow(const AKey: string; const AValue: string): Int32;` |
| `public` | `function FindRow(const AKey: string): Int32;` |
| `public` | `function GetKey(AIndex: Int32): string;` |
| `public` | `function GetValue(const AKey: string): string;` |
| `public` | `procedure SetValue(const AKey: string; const AValue: string);` |
| `public` | `procedure SetValueByRow(ARow: Int32; const AValue: string);` |
| `public` | `procedure DeleteRow(ARow: Int32);` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 30 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.stdctrls,gui.buttons,gui.actnlist`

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

#### class `TTabSheet`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `PageControl` | `TPageControl` | `read / write` |
| `TabIndex` | `Int32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetPageControl(AValue: TPageControl);` |
| `protected` | `procedure SetCaption(const AValue: string); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TPageControl`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ActivePage` | `TTabSheet` | `read / write` |
| `ActivePageIndex` | `Int32` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SyncPageBounds();` |
| `private` | `procedure ActivatePage(ASel: Int32);` |
| `private` | `function GetActivePage(): TTabSheet;` |
| `private` | `procedure SetActivePage(AValue: TTabSheet);` |
| `private` | `procedure SetActivePageIndex(AValue: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddPage(const ACaption: string): TTabSheet;` |
| `public` | `procedure InsertPage(ASheet: TTabSheet);` |
| `public` | `procedure RemovePage(AIndex: Int32);` |
| `public` | `function PageCount(): Int32;` |
| `public` | `function GetPage(AIndex: Int32): TTabSheet;` |
| `public` | `procedure Realign(); override;` |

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

#### class `TListView`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ItemCount` | `Int32` | `read` |
| `OwnerData` | `Boolean` | `read / write` |
| `VirtualCount` | `Int32` | `read / write` |
| `SelectedIndex` | `Int32` | `read / write` |
| `GridLines` | `Boolean` | `read / write` |
| `RowSelect` | `Boolean` | `read / write` |
| `Checkboxes` | `Boolean` | `read / write` |
| `SmallImages` | `TImageList` | `read / write` |
| `OnSelectItem` | `TNotifyEvent` | `read / write` |
| `OnDblClick` | `TNotifyEvent` | `read / write` |
| `OnColumnClick` | `TLvColumnClickEvent` | `read / write` |
| `OnData` | `TLvDataEvent` | `read / write` |
| `OnCustomDraw` | `TLvCustomDrawEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetItemCount(): Int32;` |
| `private` | `procedure SetVirtualCountProp(AValue: Int32);` |
| `private` | `procedure SetOwnerData(AValue: Boolean);` |
| `private` | `function GetSelectedIndex(): Int32;` |
| `private` | `procedure SetSelectedIndex(ARow: Int32);` |
| `private` | `procedure SetSmallImages(AValue: TImageList);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `protected` | `function HandleNotifyResult(ANm: PNMHdr; var AHandled: Boolean): Int64; override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure BeginUpdate();` |
| `public` | `procedure EndUpdate();` |
| `public` | `procedure AddColumn(AColIdx: Int32; const ACaption: string; AWidth: Int32);` |
| `public` | `procedure SetColumnCaption(AColIdx: Int32; const ACaption: string);` |
| `public` | `function AddRow(const AFirstColText: string): Int32;` |
| `public` | `function AddRowImage(const AFirstColText: string; AImageIdx: Int32): Int32;` |
| `public` | `procedure SetSubItem(ARow: Int32; ACol: Int32; const AText: string);` |
| `public` | `function GetSubItem(ARow: Int32; ACol: Int32): string;` |
| `public` | `procedure DeleteRow(ARow: Int32);` |
| `public` | `procedure EnsureVisible(ARow: Int32);` |
| `public` | `function GetTopIndex(): Int32;` |
| `public` | `function GetItemChecked(AIndex: Int32): Boolean;` |
| `public` | `procedure SetItemChecked(AIndex: Int32; AValue: Boolean);` |
| `public` | `procedure SetVirtualCount(ACount: Int32; ANoInvalidate: Boolean = <default>);` |
| `public` | `procedure SetSortColumn(ACol: Int32; AAscending: Boolean);` |
| `public` | `procedure SortByColumn(ACol: Int32; AAscending: Boolean; ANumeric: Boolean = <default>);` |
| `public` | `procedure Clear();` |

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

#### class `TTreeView`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Selected` | `Pointer` | `read / write` |
| `Images` | `TImageList` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |
| `OnDblClick` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetSelected(): Pointer;` |
| `private` | `procedure SetSelected(ANode: Pointer);` |
| `private` | `procedure SetImages(AValue: TImageList);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function AddChild(AParentNode: Pointer; const AText: string): Pointer;` |
| `public` | `function AddChildImage(AParentNode: Pointer; const AText: string; AImageIdx: Int32): Pointer;` |
| `public` | `procedure Expand(ANode: Pointer);` |
| `public` | `procedure Clear();` |
| `public` | `function GetNodeText(ANode: Pointer): string;` |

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

#### class `TProgressBar`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Min` | `Int32` | `read / write` |
| `Max` | `Int32` | `read / write` |
| `Position` | `Int32` | `read / write` |
| `Marquee` | `Boolean` | `read / write` |
| `MarqueeSpeed` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetMin(AValue: Int32);` |
| `private` | `procedure SetMax(AValue: Int32);` |
| `private` | `procedure SetPosition(AValue: Int32);` |
| `private` | `procedure SetMarquee(AValue: Boolean);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TTrackBar`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Min` | `Int32` | `read / write` |
| `Max` | `Int32` | `read / write` |
| `Position` | `Int32` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetMin(AValue: Int32);` |
| `private` | `procedure SetMax(AValue: Int32);` |
| `private` | `function GetPosition(): Int32;` |
| `private` | `procedure SetPosition(AValue: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleHScroll(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TStatusBar`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `SimpleText` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetSimpleText(const AValue: string);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Realign(); override;` |
| `public` | `procedure SetPanels(const ALogicalWidths: array of Int32);` |
| `public` | `procedure SetPanelText(APanelIdx: Int32; const AText: string);` |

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

#### class `TToolButton`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Style` | `TToolButtonStyle` | `read / write` |
| `Action` | `TAction` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetStyle(AValue: TToolButtonStyle);` |
| `private` | `procedure SetAction(AValue: TAction);` |
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Click(); override;` |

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

#### class `TToolBar`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ButtonWidth` | `Int32` | `read / write` |
| `ButtonHeight` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure DoPaint(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Realign(); override;` |
| `public` | `function AddButton(const ACaption: string; AOnClick: TNotifyEvent = <default>; AAction: TAction = <default>): TToolButton;` |
| `public` | `function AddSeparator(): TToolButton;` |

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

#### class `TUpDown`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Min` | `Int32` | `read / write` |
| `Max` | `Int32` | `read / write` |
| `Position` | `Int32` | `read / write` |
| `Associate` | `TWinControl` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetMin(AValue: Int32);` |
| `private` | `procedure SetMax(AValue: Int32);` |
| `private` | `function GetPosition(): Int32;` |
| `private` | `procedure SetPosition(AValue: Int32);` |
| `private` | `procedure SetAssociate(AValue: TWinControl);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TSpinEdit`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `MinValue` | `Int32` | `read / write` |
| `MaxValue` | `Int32` | `read / write` |
| `Value` | `Int32` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure LayoutInner();` |
| `private` | `procedure HandleEditChange(Sender: TObject);` |
| `private` | `procedure SetMin(AValue: Int32);` |
| `private` | `procedure SetMax(AValue: Int32);` |
| `private` | `function GetValue(): Int32;` |
| `private` | `procedure SetValue(AValue: Int32);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetBounds(ALeft: Int32; ATop: Int32; AWidth: Int32; AHeight: Int32); override;` |
| `public` | `procedure Realign(); override;` |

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

#### class `TDateTimePicker`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Kind` | `TDateTimeKind` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SyncToHandle();` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetDate(AYear: UInt16; AMouth: UInt16; ADay: UInt16);` |
| `public` | `procedure GetDate(var AYear: UInt16; var AMonth: UInt16; var ADay: UInt16);` |
| `public` | `function GetDateText(): string;` |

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

#### class `TMonthCalendar`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetDate(AYear: UInt16; AMonth: UInt16; ADay: UInt16);` |
| `public` | `procedure GetDate(var AYear: UInt16; var AMonth: UInt16; var ADay: UInt16);` |
| `public` | `function GetDateText(): string;` |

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

#### class `TRichEdit`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ReadOnly` | `Boolean` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetReadOnly(AValue: Boolean);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Clear();` |
| `public` | `procedure Append(const ALine: string);` |
| `public` | `procedure SetSelection(AStart: Int32; AEnd: Int32);` |
| `public` | `procedure SelectAll();` |
| `public` | `procedure SetSelFormat(ABold: Boolean; AItalic: Boolean; AColor: TColor; const AFace: string = <default>; APointSize: Int32 = <default>);` |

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

#### class `THotKey`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `HotKey` | `UInt16` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetHotKey(): UInt16;` |
| `private` | `procedure SetHotKey(AValue: UInt16);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TLinkLabel`

- **Kế thừa**: `TWinControl`

```pascal
  TLinkLabel = class(TWinControl)
    protected procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;
    protected procedure HandleNotify(ANm: PNMHdr); override;
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TImageList`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Handle` | `Pointer` | `read` |
| `Width` | `Int32` | `read / write` |
| `Height` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure EnsureHandle();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddIcon(AHIcon: Pointer): Int32;` |
| `public` | `procedure Clear();` |
| `public` | `function Count(): Int32;` |
| `public` | `function Draw(ACanvas: TCanvas; AX: Int32; AY: Int32; AIndex: Int32): Boolean;` |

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

#### class `TTabControlItems`

- **Kế thừa**: `TStringItems`

```pascal
  TTabControlItems = class(TStringItems)
    private FOwnerCtrl: TTabControl;
    public constructor Create(ACtrl: TTabControl);
    public function Add(const S: string): Int32; override;
    public procedure Clear(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(ACtrl: TTabControl);` |
| `public` | `function Add(const S: string): Int32; override;` |
| `public` | `procedure Clear(); override;` |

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

#### class `TTabControl`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Tabs` | `TTabControlItems` | `read` |
| `TabIndex` | `Int32` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetTabIndex(): Int32;` |
| `private` | `procedure SetTabIndex(AValue: Int32);` |
| `private` | `procedure InsertWinTab(const ACaption: string);` |
| `private` | `procedure SyncTabs();` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddTab(const ACaption: string): Int32;` |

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

#### class `THeaderControl`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `OnSectionClick` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure InsertWinSection(const ACaption: string; AWidth: Int32; AIndex: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function AddSection(const AText: string; AWidth: Int32 = <default>): Int32;` |
| `public` | `function SectionCount(): Int32;` |
| `public` | `function GetSectionText(AIndex: Int32): string;` |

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

#### class `TToolTip`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Handle` | `Pointer` | `read` |
| `Balloon` | `Boolean` | `read / write` |
| `Title` | `string` | `read` |
| `MaxWidth` | `Int32` | `read / write` |
| `DelayMs` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure EnsureTooltipHandle();` |
| `private` | `procedure RecreateTooltipHandle();` |
| `private` | `procedure ApplySettings();` |
| `private` | `procedure SetBalloon(AValue: Boolean);` |
| `private` | `procedure SetMaxWidth(AValue: Int32);` |
| `private` | `procedure SetDelayMs(AValue: Int32);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Attach(AControl: TWinControl; const AText: string);` |
| `public` | `procedure Detach(AControl: TWinControl);` |
| `public` | `procedure UpdateText(AControl: TWinControl; const AText: string);` |
| `public` | `procedure SetTitle(const ATitle: string; AIcon: Int32 = <default>);` |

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

#### class `TIPAddressEdit`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Address` | `UInt32` | `read` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleNotify(ANm: PNMHdr); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure SetAddressBytes(B1: UInt8; B2: UInt8; B3: UInt8; B4: UInt8);` |
| `public` | `function GetAddressBytes(out B1: UInt8; out B2: UInt8; out B3: UInt8; out B4: UInt8): Boolean;` |
| `public` | `function GetAddressStr(): string;` |
| `public` | `procedure Clear();` |
| `public` | `function IsBlank(): Boolean;` |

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

#### class `TComboBoxEx`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Images` | `TImageList` | `read / write` |
| `ItemIndex` | `Int32` | `read / write` |
| `OnChange` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetItemIndex(): Int32;` |
| `private` | `procedure SetItemIndex(AValue: Int32);` |
| `private` | `procedure SetImages(AValue: TImageList);` |
| `private` | `procedure InsertNativeItem(const AText: string; AImgIdx: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function AddItem(const AText: string; AImageIndex: Int32 = <default>): Int32;` |
| `public` | `procedure Clear();` |
| `public` | `function ItemCount(): Int32;` |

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

#### class `TReBar`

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

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure InsertNativeBand(const ATitle: string; ACtrl: TWinControl; AWidth: Int32);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function AddBand(ACtrl: TWinControl; const ATitle: string = <default>; AWidth: Int32 = <default>): Int32;` |
| `public` | `function BandCount(): Int32;` |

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

#### class `TPager`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ChildControl` | `TWinControl` | `read / write` |
| `Horizontal` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetChildCtrl(AValue: TWinControl);` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure RecalcSize();` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 0 | **Vars**: 2 | **Routines**: 2
- **Uses**: `SysUtils,gui.win32,gui.classes,gui.graphics,gui.controls,gui.menus,gui.stdctrls,gui.buttons`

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
| Tên | Kiểu |
|---|---|
| `Application` | `TApplication` |
| `Screen` | `TScreen` |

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

#### class `TScreen`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Width` | `Int32` | `read` |
| `Height` | `Int32` | `read` |
| `PixelsPerInch` | `UInt32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetWidth(): Int32;` |
| `private` | `function GetHeight(): Int32;` |
| `private` | `function GetPixelsPerInch(): UInt32;` |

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

#### class `TForm`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Position` | `TFormPosition` | `read / write` |
| `BorderStyle` | `TFormBorderStyle` | `read / write` |
| `WindowState` | `TFormWindowState` | `read / write` |
| `FormStyle` | `TFormStyle` | `read / write` |
| `KeyPreview` | `Boolean` | `read / write` |
| `AlphaBlend` | `Boolean` | `read / write` |
| `AlphaBlendValue` | `UInt8` | `read / write` |
| `DarkMode` | `Boolean` | `read / write` |
| `Menu` | `TMainMenu` | `read / write` |
| `PopupMenu` | `TPopupMenu` | `read / write` |
| `PixelsPerInch` | `UInt32` | `read` |
| `OnCreate` | `TNotifyEvent` | `read / write` |
| `OnClose` | `TNotifyEvent` | `read / write` |
| `OnCloseQuery` | `TCloseQueryEvent` | `read / write` |
| `OnDpiChanged` | `TDpiChangedEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetMenu(AValue: TMainMenu);` |
| `private` | `procedure SetWindowState(AValue: TFormWindowState);` |
| `private` | `procedure SetFormStyle(AValue: TFormStyle);` |
| `private` | `procedure SetAlphaBlend(AValue: Boolean);` |
| `private` | `procedure SetAlphaBlendValue(AValue: UInt8);` |
| `private` | `procedure SyncAlphaBlend();` |
| `private` | `procedure SetDarkMode(AValue: Boolean);` |
| `private` | `procedure ApplyDarkModeRecursive(ACtrl: TWinControl; AEnable: Boolean);` |
| `private` | `procedure ApplyPositionAndClamp();` |
| `private` | `function GetPixelsPerInch(): UInt32;` |
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `protected` | `procedure HandleContextMenu(AXScreen: Int32; AYScreen: Int32); override;` |
| `protected` | `function HandleCloseQuery(): Boolean; override;` |
| `protected` | `procedure HandleDestroy(); override;` |
| `protected` | `procedure DoDpiChanged(ANewDpi: UInt32); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure DoCreate(); virtual;` |
| `public` | `procedure Show();` |
| `public` | `function ShowModal(): Int32;` |
| `public` | `procedure Hide();` |
| `public` | `procedure Close();` |
| `public` | `procedure TriggerMenuCommand(AItem: TMenuItem);` |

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

#### class `TFrame`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `OnCreate` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure GetWindowParams(var AClassName: string; var AExStyle: UInt32; var AStyle: UInt32; var AParentHwnd: Pointer); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure DoCreate(); virtual;` |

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

#### class `TApplicationEvents`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `OnIdle` | `TIdleEvent` | `read / write` |
| `OnException` | `TExceptionEvent` | `read / write` |
| `OnActivate` | `TNotifyEvent` | `read / write` |
| `OnDeactivate` | `TNotifyEvent` | `read / write` |
| `OnMinimize` | `TNotifyEvent` | `read / write` |
| `OnRestore` | `TNotifyEvent` | `read / write` |
| `OnHint` | `TAppHintEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |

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

#### class `TAppEventSlot`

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

#### class `TApplication`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `MainForm` | `TForm` | `read / write` |
| `Title` | `string` | `read / write` |
| `Terminated` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure RegisterEvents(AEv: TApplicationEvents);` |
| `private` | `procedure UnregisterEvents(AEv: TApplicationEvents);` |
| `private` | `function HasIdleHandlers(): Boolean;` |
| `private` | `function HasExceptionHandlers(): Boolean;` |
| `private` | `procedure DispatchNotifyEvent(AKind: Int32);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Initialize();` |
| `public` | `procedure Run();` |
| `public` | `procedure Terminate();` |
| `public` | `procedure ProcessMessages();` |
| `public` | `procedure TriggerIdle();` |
| `public` | `procedure HandleException(ASender: TObject; const AMessage: string);` |
| `public` | `procedure NotifyHint(const AHint: string);` |
| `public` | `function ComCtlMajorVersion(): UInt32;` |
| `public` | `function ExeName(): string;` |
| `public` | `function MessageBox(const AText: string; const ACaption: string; AFlags: UInt32): Int32;` |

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function InputQuery(const ACaption: string; const APrompt: string; var AValue: string): Boolean;` | `Res := InputQuery('...', '...', OutAValue);` |
| `function InputBox(const ACaption: string; const APrompt: string; const ADefault: string): string;` | `Res := InputBox('...', '...', '...');` |

---

## Unit `gui.dialogs`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 0 | **Vars**: 1 | **Routines**: 3
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls`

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
| Tên | Kiểu |
|---|---|
| `Clipboard` | `TClipboard` |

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

#### class `TCommonDialog`

- **Kế thừa**: `TComponent`

```pascal
  TCommonDialog = class(TComponent)
    private FTitle: string;
    public function Execute(): Boolean; virtual;
    public property Title: string read FTitle write FTitle;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Title` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Execute(): Boolean; virtual;` |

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

#### class `TOpenDialog`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `FileName` | `string` | `read / write` |
| `Filter` | `string` | `read / write` |
| `DefaultExt` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TSaveDialog`

- **Kế thừa**: `TOpenDialog`

```pascal
  TSaveDialog = class(TOpenDialog)
    public function Execute(): Boolean; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TOpenPictureDialog`

- **Kế thừa**: `TOpenDialog`

```pascal
  TOpenPictureDialog = class(TOpenDialog)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TSavePictureDialog`

- **Kế thừa**: `TSaveDialog`

```pascal
  TSavePictureDialog = class(TSaveDialog)
    public constructor Create(AOwner: TComponent); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |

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

#### class `TPrinterSetupDialog`

- **Kế thừa**: `TCommonDialog`

```pascal
  TPrinterSetupDialog = class(TCommonDialog)
    public function Execute(): Boolean; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TColorDialog`

- **Kế thừa**: `TCommonDialog`

```pascal
  TColorDialog = class(TCommonDialog)
    private FColor: TColor;
    public function Execute(): Boolean; override;
    public property Color: TColor read FColor write FColor;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Color` | `TColor` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TFontDialog`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Font` | `TFont` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TClipboard`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `AsText` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetAsText(): string;` |
| `private` | `procedure SetAsText(const AValue: string);` |
| `public` | `function HasText(): Boolean;` |
| `public` | `function HasFiles(): Boolean;` |
| `public` | `function GetFiles(AOutFiles: TStringItems): Boolean;` |
| `public` | `function SetFiles(AFiles: TStringItems): Boolean;` |
| `public` | `function HasBitmap(): Boolean;` |
| `public` | `function SetBitmap(ABmp: TBitmap): Boolean;` |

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

#### class `TTaskDialog`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `MainInstruction` | `string` | `read / write` |
| `Content` | `string` | `read / write` |
| `ExpandedInfo` | `string` | `read / write` |
| `Footer` | `string` | `read / write` |
| `MainIcon` | `TTaskDialogIcon` | `read / write` |
| `CommonButtons` | `TTaskDialogButtons` | `read / write` |
| `DefaultButton` | `Int32` | `read / write` |
| `ModalResult` | `Int32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TFindDialog`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `FindText` | `string` | `read / write` |
| `MatchCase` | `Boolean` | `read / write` |
| `WholeWord` | `Boolean` | `read / write` |
| `OnFind` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TReplaceDialog`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ReplaceText` | `string` | `read / write` |
| `ReplaceAllClicked` | `Boolean` | `read` |
| `OnReplace` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TPrintDialog`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `FromPage` | `Int32` | `read / write` |
| `ToPage` | `Int32` | `read / write` |
| `MinPage` | `Int32` | `read / write` |
| `MaxPage` | `Int32` | `read / write` |
| `Copies` | `Int32` | `read / write` |
| `PrintToFile` | `Boolean` | `read / write` |
| `PrinterDC` | `Pointer` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Execute(): Boolean; override;` |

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

#### class `TPageSetupDialog`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `MarginLeft` | `Int32` | `read / write` |
| `MarginTop` | `Int32` | `read / write` |
| `MarginRight` | `Int32` | `read / write` |
| `MarginBottom` | `Int32` | `read / write` |
| `PaperWidth` | `Int32` | `read` |
| `PaperHeight` | `Int32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function Execute(): Boolean; override;` |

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure ShowMessage(const AMsg: string);` | `ShowMessage('...');` |
| `function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType; AButtons: TMsgDlgButtons): Int32;` | `Res := MessageDlg('...', AADlgType, AAButtons);` |
| `function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;` | `Res := SelectDirectory('...', OutADirectory);` |

---

## Unit `gui.printers`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2
- **Uses**: `gui.win32,gui.classes,gui.graphics`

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

#### class `TPrinter`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Printers` | `TStringItems` | `read` |
| `PrinterIndex` | `Int32` | `read / write` |
| `Title` | `string` | `read / write` |
| `Orientation` | `TPrinterOrientation` | `read / write` |
| `Printing` | `Boolean` | `read` |
| `Aborted` | `Boolean` | `read` |
| `PageNumber` | `Int32` | `read` |
| `PageWidth` | `Int32` | `read` |
| `PageHeight` | `Int32` | `read` |
| `DpiX` | `Int32` | `read` |
| `DpiY` | `Int32` | `read` |
| `Handle` | `Pointer` | `read` |
| `Canvas` | `TCanvas` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure ClosePrinterDC();` |
| `private` | `procedure SetPrinterIndex(AValue: Int32);` |
| `private` | `procedure RefreshCapabilities();` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure RefreshPrinters();` |
| `public` | `procedure AttachDC(AHdc: Pointer; AOwnsDC: Boolean = <default>);` |
| `public` | `procedure BeginDoc();` |
| `public` | `procedure NewPage();` |
| `public` | `procedure EndDoc();` |
| `public` | `procedure Abort();` |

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function Printer(): TPrinter;` | `Res := Printer();` |
| `procedure ReleasePrinter();` | `ReleasePrinter();` |

---

## Unit `gui.inifiles`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes`

### Cây kế thừa Class
```text
TObject
  `-- TCustomIniFile
      |-- TIniFile
      `-- TMemIniFile
```

#### record `TIniEntry`

```pascal
  TIniEntry = record
    public Key: string;
    public Value: string;
  end;
```

#### record `TIniSection`

```pascal
  TIniSection = record
    public Name: string;
    public Entries: array of gui.inifiles.TIniEntry;
  end;
```

#### class `TCustomIniFile`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `FileName` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function FindSection(const ASection: string): Int;` |
| `protected` | `function EnsureSection(const ASection: string): Int;` |
| `protected` | `function FindKey(ASecIdx: Int; const AIdent: string): Int;` |
| `protected` | `procedure ParseContent(const AText: string);` |
| `protected` | `function RenderContent(): string;` |
| `protected` | `procedure LoadFromDisk();` |
| `protected` | `procedure SaveToDisk();` |
| `public` | `constructor Create(const AFileName: string); virtual;` |
| `public` | `function ReadString(const ASection: string; const AIdent: string; const ADefault: string): string; virtual;` |
| `public` | `procedure WriteString(const ASection: string; const AIdent: string; const AValue: string); virtual;` |
| `public` | `function ReadInteger(const ASection: string; const AIdent: string; ADefault: Int64): Int64; virtual;` |
| `public` | `procedure WriteInteger(const ASection: string; const AIdent: string; AValue: Int64); virtual;` |
| `public` | `function ReadBool(const ASection: string; const AIdent: string; ADefault: Boolean): Boolean; virtual;` |
| `public` | `procedure WriteBool(const ASection: string; const AIdent: string; AValue: Boolean); virtual;` |
| `public` | `function ReadFloat(const ASection: string; const AIdent: string; ADefault: Float64): Float64; virtual;` |
| `public` | `procedure WriteFloat(const ASection: string; const AIdent: string; AValue: Float64); virtual;` |
| `public` | `procedure ReadSection(const ASection: string; AStrings: TStringItems); virtual;` |
| `public` | `procedure ReadSections(AStrings: TStringItems); virtual;` |
| `public` | `procedure ReadSectionValues(const ASection: string; AStrings: TStringItems); virtual;` |
| `public` | `function SectionExists(const ASection: string): Boolean; virtual;` |
| `public` | `function ValueExists(const ASection: string; const AIdent: string): Boolean; virtual;` |
| `public` | `procedure DeleteKey(const ASection: string; const AIdent: string); virtual;` |
| `public` | `procedure EraseSection(const ASection: string); virtual;` |
| `public` | `procedure UpdateFile(); virtual;` |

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

#### class `TIniFile`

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

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const AFileName: string); override;` |
| `public` | `procedure WriteString(const ASection: string; const AIdent: string; const AValue: string); override;` |
| `public` | `procedure DeleteKey(const ASection: string; const AIdent: string); override;` |
| `public` | `procedure EraseSection(const ASection: string); override;` |
| `public` | `procedure UpdateFile(); override;` |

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

#### class `TMemIniFile`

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

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const AFileName: string); override;` |
| `public` | `procedure UpdateFile(); override;` |
| `public` | `procedure Clear();` |
| `public` | `procedure SetStrings(AList: TStringItems);` |
| `public` | `procedure GetStrings(AList: TStringItems);` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 13 | **Vars**: 4 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes`
- **External Libs**: `advapi32`

### Cây kế thừa Class
```text
TObject
  `-- TRegistry
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `KEY_QUERY_VALUE` | `1` |
| `KEY_SET_VALUE` | `2` |
| `KEY_CREATE_SUB_KEY` | `4` |
| `KEY_ENUMERATE_SUB_KEYS` | `8` |
| `STANDARD_RIGHTS_READ` | `131072` |
| `KEY_READ` | `131097` |
| `KEY_WRITE` | `131078` |
| `KEY_ALL_ACCESS` | `983103` |
| `REG_NONE` | `0` |
| `REG_SZ` | `1` |
| `REG_EXPAND_SZ` | `2` |
| `REG_BINARY` | `3` |
| `REG_DWORD` | `4` |

### Biến toàn cục (`var`)
| Tên | Kiểu |
|---|---|
| `HKEY_CLASSES_ROOT` | `Pointer` |
| `HKEY_CURRENT_USER` | `Pointer` |
| `HKEY_LOCAL_MACHINE` | `Pointer` |
| `HKEY_USERS` | `Pointer` |

#### class `TRegistry`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `RootKey` | `Pointer` | `read / write` |
| `CurrentKey` | `Pointer` | `read` |
| `CurrentPath` | `string` | `read` |
| `Access` | `UInt32` | `read / write` |
| `LastError` | `Int32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetRootKey(AValue: Pointer);` |
| `public` | `constructor Create(AAccess: UInt32 = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function OpenKey(const AKey: string; ACanCreate: Boolean): Boolean;` |
| `public` | `function OpenKeyReadOnly(const AKey: string): Boolean;` |
| `public` | `procedure CloseKey();` |
| `public` | `function KeyExists(const AKey: string): Boolean;` |
| `public` | `function ValueExists(const AName: string): Boolean;` |
| `public` | `function ReadString(const AName: string): string;` |
| `public` | `procedure WriteString(const AName: string; const AValue: string);` |
| `public` | `function ReadInteger(const AName: string): Int32;` |
| `public` | `procedure WriteInteger(const AName: string; AValue: Int32);` |
| `public` | `function ReadBool(const AName: string): Boolean;` |
| `public` | `procedure WriteBool(const AName: string; AValue: Boolean);` |
| `public` | `function DeleteKey(const AKey: string): Boolean;` |
| `public` | `function DeleteValue(const AName: string): Boolean;` |
| `public` | `procedure GetKeyNames(AStrings: TStringItems);` |
| `public` | `procedure GetValueNames(AStrings: TStringItems);` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 12 | **Vars**: 0 | **Routines**: 1
- **Uses**: `gui.win32,gui.classes,gui.controls`

### Cây kế thừa Class
```text
TComponent
  `-- TTrayIcon
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `WM_TRAYICON` | `32769` |
| `NIM_ADD` | `0` |
| `NIM_MODIFY` | `1` |
| `NIM_DELETE` | `2` |
| `NIF_MESSAGE` | `1` |
| `NIF_ICON` | `2` |
| `NIF_TIP` | `4` |
| `NIF_INFO` | `16` |
| `NIIF_NONE` | `0` |
| `NIIF_INFO` | `1` |
| `NIIF_WARNING` | `2` |
| `NIIF_ERROR` | `3` |

#### record `TNotifyIconDataW`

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

#### class `TTrayIcon`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Visible` | `Boolean` | `read / write` |
| `Hint` | `string` | `read / write` |
| `BalloonTitle` | `string` | `read / write` |
| `BalloonHint` | `string` | `read / write` |
| `IconHandle` | `Pointer` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetVisible(AValue: Boolean);` |
| `private` | `procedure SetHint(const AValue: string);` |
| `private` | `procedure FillNid(var ANid: TNotifyIconDataW; AFlags: UInt32);` |
| `private` | `procedure ApplyModify();` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ShowBalloonHint();` |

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function ShellOpen(const AFile: string; const AParams: string = <default>; const ADir: string = <default>): Boolean;` | `Res := ShellOpen('...', '...', '...');` |

---

## Unit `gui.mask`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `gui.win32,gui.classes,gui.stdctrls`

### Cây kế thừa Class
```text
TEdit
  `-- TMaskEdit
```

#### class `TMaskEdit`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `EditMask` | `string` | `read / write` |
| `MaskChar` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SetEditMask(const AValue: string);` |
| `private` | `procedure SetMaskChar(const AValue: string);` |
| `private` | `function EffectiveMaskChar(): Byte;` |
| `private` | `function ApplyMaskToText(const ARaw: string): string;` |
| `protected` | `procedure AfterCreateHandle(); override;` |
| `protected` | `procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `function IsMasked(): Boolean;` |
| `public` | `function ValidateEdit(): Boolean;` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Text.Regex,gui.classes,gui.controls`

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

#### class `TValidationRule`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Target` | `TControl` | `read / write` |
| `ErrorLabel` | `TControl` | `read / write` |
| `Kind` | `TValidationRuleKind` | `read / write` |
| `ErrorMessage` | `string` | `read / write` |
| `MinInt` | `Int64` | `read / write` |
| `MaxInt` | `Int64` | `read / write` |
| `MinFloat` | `Float64` | `read / write` |
| `MaxFloat` | `Float64` | `read / write` |
| `Pattern` | `string` | `read / write` |
| `IgnoreCase` | `Boolean` | `read / write` |
| `OnCustomValidate` | `TCustomValidateCallback` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Evaluate(ASender: TObject; const AValue: string; out AErr: string): Boolean;` |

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

#### class `TValidator`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `LastError` | `string` | `read` |
| `FirstInvalidControl` | `TControl` | `read` |
| `OnValidationChanged` | `TValidationChangedEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure ApplyControlError(ACtrl: TControl; const AErr: string);` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function AddRule(ARule: TValidationRule): TValidationRule;` |
| `public` | `function AddRequired(ACtrl: TControl; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` |
| `public` | `function AddMinLength(ACtrl: TControl; AMinLen: Int32; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` |
| `public` | `function AddMaxLength(ACtrl: TControl; AMaxLen: Int32; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` |
| `public` | `function AddIntRange(ACtrl: TControl; AMinVal: Int64; AMaxVal: Int64; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` |
| `public` | `function AddFloatRange(ACtrl: TControl; AMinVal: Float64; AMaxVal: Float64; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` |
| `public` | `function AddRegex(ACtrl: TControl; const APattern: string; const AMsg: string = <default>; AIgnoreCase: Boolean = <default>; AErrLabel: TControl = <default>): TValidationRule;` |
| `public` | `function AddCustom(ACtrl: TControl; ACallback: TCustomValidateCallback; const AMsg: string = <default>; AErrLabel: TControl = <default>): TValidationRule;` |
| `public` | `procedure ClearRules();` |
| `public` | `function RuleCount(): Int32;` |
| `public` | `function ValidateControl(ACtrl: TControl): Boolean;` |
| `public` | `function ValidateAll(AFocusFirstInvalid: Boolean = <default>): Boolean;` |
| `public` | `procedure ClearErrors();` |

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

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls,gui.menus,gui.stdctrls,gui.buttons,gui.extctrls,gui.actnlist,gui.grids,gui.comctrls,gui.dialogs,gui.forms,gui.printers,gui.inifiles,gui.registry,gui.shell,gui.mask,gui.validation`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GuiVersion(): string;` | `Res := GuiVersion();` |

---

## Unit `gui.d2d`

- **Archive / Object**: `libgui.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5
- **Uses**: `gui.win32,gui.classes,gui.graphics,gui.controls`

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

#### record `TD2DColor`

```pascal
  TD2DColor = record
    public R: Float32;
    public G: Float32;
    public B: Float32;
    public A: Float32;
  end;
```

#### record `TD2DPoint`

```pascal
  TD2DPoint = record
    public X: Float32;
    public Y: Float32;
  end;
```

#### record `TD2DRect`

```pascal
  TD2DRect = record
    public Left: Float32;
    public Top: Float32;
    public Right: Float32;
    public Bottom: Float32;
  end;
```

#### record `TD2DRoundedRect`

```pascal
  TD2DRoundedRect = record
    public Rect: TD2DRect;
    public RadiusX: Float32;
    public RadiusY: Float32;
  end;
```

#### record `TD2DEllipse`

```pascal
  TD2DEllipse = record
    public PointX: Float32;
    public PointY: Float32;
    public RadiusX: Float32;
    public RadiusY: Float32;
  end;
```

#### record `TD2DGradientStop`

```pascal
  TD2DGradientStop = record
    public Position: Float32;
    public Color: TD2DColor;
  end;
```

#### record `TD2DMatrix3x2`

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

#### record `TD2DRadialGradProps`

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

#### record `TD2DSizeF`

```pascal
  TD2DSizeF = record
    public Width: Float32;
    public Height: Float32;
  end;
```

#### record `TDWriteTextMetrics`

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

#### class `TD2DImage`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Width` | `UInt32` | `read` |
| `Height` | `UInt32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ReleaseResources();` |
| `public` | `function Valid(): Boolean;` |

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

#### class `TD2DOffscreenBitmap`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `TargetPtr` | `Pointer` | `read` |
| `Width` | `Float32` | `read` |
| `Height` | `Float32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ReleaseResources();` |
| `public` | `function Valid(): Boolean;` |
| `public` | `function BeginDraw(): Boolean;` |
| `public` | `procedure EndDraw();` |
| `public` | `procedure Clear(const AColor: TD2DColor);` |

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

#### record `TDWriteCacheEntry`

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

#### class `TD2DCanvas`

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

| Phạm vi | Phương thức |
|---|---|
| `private` | `function EnsureTarget(AHwnd: Pointer; ADpi: UInt32; APixW: UInt32; APixH: UInt32): Boolean;` |
| `private` | `function PrepareBrush(const AColor: TD2DColor): Pointer;` |
| `private` | `function GetStrokeStyle(ADash: TD2DDashStyle): Pointer;` |
| `private` | `function GetOrCreateTextFormat(const AFontName: string; AFontSizePt: Float32; ABold: Boolean; AItalic: Boolean; AHAlign: TD2DTextAlign; AVAlign: TD2DVertAlign; AWordWrap: Boolean): Pointer;` |
| `private` | `procedure ClearTextFormatCache();` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ReleaseResources();` |
| `public` | `function HasTarget(): Boolean;` |
| `public` | `procedure Resize(APixW: UInt32; APixH: UInt32);` |
| `public` | `function BeginPaint(AHwnd: Pointer; ADpi: UInt32; APixW: UInt32; APixH: UInt32): Boolean;` |
| `public` | `procedure EndPaint();` |
| `public` | `procedure Clear(const AColor: TD2DColor);` |
| `public` | `procedure PushClip(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32);` |
| `public` | `procedure PopClip();` |
| `public` | `procedure FillRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor);` |
| `public` | `procedure DrawRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);` |
| `public` | `procedure FillRoundRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; ARadiusX: Float32; ARadiusY: Float32; const AColor: TD2DColor);` |
| `public` | `procedure DrawRoundRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; ARadiusX: Float32; ARadiusY: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);` |
| `public` | `procedure FillEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const AColor: TD2DColor);` |
| `public` | `procedure DrawEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>);` |
| `public` | `procedure DrawLine(AX1: Float32; AY1: Float32; AX2: Float32; AY2: Float32; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>; ADash: TD2DDashStyle = <default>);` |
| `public` | `procedure DrawPolyline(const APts: array of TD2DPoint; const AColor: TD2DColor; AStrokeWidth: Float32 = <default>; ADash: TD2DDashStyle = <default>);` |
| `public` | `procedure FillPolygon(const APts: array of TD2DPoint; const AColor: TD2DColor);` |
| `public` | `procedure FillLinearGradientRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AStartColor: TD2DColor; const AEndColor: TD2DColor; AVertical: Boolean = <default>);` |
| `public` | `procedure FillRadialGradientEllipse(ACx: Float32; ACy: Float32; ARx: Float32; ARy: Float32; const ACenterColor: TD2DColor; const AEdgeColor: TD2DColor);` |
| `public` | `procedure FillRadialGradientRect(ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const ACenterColor: TD2DColor; const AEdgeColor: TD2DColor);` |
| `public` | `procedure SetTransform(const AMat: TD2DMatrix3x2);` |
| `public` | `procedure ResetTransform();` |
| `public` | `procedure SetTranslate(ADx: Float32; ADy: Float32);` |
| `public` | `procedure SetScale(ASx: Float32; ASy: Float32; ACx: Float32 = <default>; ACy: Float32 = <default>);` |
| `public` | `procedure SetRotate(AAngleDeg: Float32; ACx: Float32 = <default>; ACy: Float32 = <default>);` |
| `public` | `function MeasureText(const AText: string; AMaxW: Float32; AMaxH: Float32; out AOutW: Float32; out AOutH: Float32; const AFontName: string = <default>; AFontSizePt: Float32 = <default>; ABold: Boolean = <default>; AItalic: Boolean = <default>; AWordWrap: Boolean = <default>): Boolean;` |
| `public` | `procedure DrawText(const AText: string; ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; const AColor: TD2DColor; const AFontName: string = <default>; AFontSizePt: Float32 = <default>; ABold: Boolean = <default>; AItalic: Boolean = <default>; AHAlign: TD2DTextAlign = <default>; AVAlign: TD2DVertAlign = <default>; AWordWrap: Boolean = <default>);` |
| `public` | `function LoadImageFromFile(const AFilePath: string): TD2DImage;` |
| `public` | `procedure DrawImage(AImg: TD2DImage; ALeft: Float32; ATop: Float32; ARight: Float32; ABottom: Float32; AOpacity: Float32 = <default>);` |
| `public` | `procedure DrawImageRect(AImg: TD2DImage; ASrcL: Float32; ASrcT: Float32; ASrcR: Float32; ASrcB: Float32; ADstL: Float32; ADstT: Float32; ADstR: Float32; ADstB: Float32; AOpacity: Float32 = <default>);` |
| `public` | `function CreateOffscreen(AWidth: Float32; AHeight: Float32): TD2DOffscreenBitmap;` |
| `public` | `procedure DrawOffscreenBitmap(AOff: TD2DOffscreenBitmap; ADstL: Float32; ADstT: Float32; ADstR: Float32; ADstB: Float32; AOpacity: Float32 = <default>);` |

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

#### class `TD2DPaintBox`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `D2D` | `TD2DCanvas` | `read` |
| `OnPaint` | `TNotifyEvent` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure DoPaint(); override;` |
| `protected` | `procedure DoResize(); override;` |
| `protected` | `procedure DoEnter(); override;` |
| `protected` | `procedure DoExit(); override;` |
| `protected` | `procedure ChangeScale(ANewDpi: UInt32); override;` |
| `protected` | `procedure HandleDestroy(); override;` |
| `public` | `constructor Create(AOwner: TComponent); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function IsAvailable(): Boolean;` |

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
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function IsDirect2DAvailable(): Boolean;` | `Res := IsDirect2DAvailable();` |
| `function D2DRGB(R: UInt8; G: UInt8; B: UInt8): TD2DColor;` | `Res := D2DRGB(0, 0, 0);` |
| `function D2DRGBA(R: UInt8; G: UInt8; B: UInt8; A: UInt8): TD2DColor;` | `Res := D2DRGBA(0, 0, 0, 0);` |
| `function D2DPt(X: Float32; Y: Float32): TD2DPoint;` | `Res := D2DPt(1.0, 1.0);` |
| `function ColorToD2D(AColor: TColor; AAlpha: Float32 = <default>): TD2DColor;` | `Res := ColorToD2D(AAColor, 1.0);` |

