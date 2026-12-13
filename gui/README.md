# GUI 0.4.0 — Thư viện GUI phong cách Object Pascal cho Blaise (ComCtl 6 + PerMonitorV2 HiDPI)

**GUI** (`0.4.0`) là bộ thư viện GUI Windows thuần kích thước siêu nhỏ, thiết kế theo hệ thống class/object và API của **Object Pascal Win32 GUI**, biên dịch thành thư viện tĩnh `libgui.a`.

## Kiến trúc hướng đối tượng theo Object Pascal
- [src/gui.win32.pas](src/gui.win32.pas): Binding Win32 x86-64 an toàn ABI, `QueryComCtlMajorVersion()`, hỗ trợ HiDPI (`GetDpiForWindow`, `GetDpiForSystem`, `MulDiv`), struct ToolTips, ScrollInfo, CharFormat, ChooseFont, SHBrowseForFolder.
- [src/gui.classes.pas](src/gui.classes.pas): `TComponent` (quản lý sở hữu Owner), `TNotifyEvent`, `TMouseEvent`, `TKeyEvent`, `TCloseQueryEvent`, `TStringItems`.
- [src/gui.graphics.pas](src/gui.graphics.pas): `TColor`, `TFont` (co giãn theo DPI), `TPen`, `TBrush`, `TCanvas` (hỗ trợ `DoubleBuffered`).
- [src/gui.controls.pas](src/gui.controls.pas): `TControl`, `TWinControl`, `TAlign`, `TAnchors`, `TSizeConstraints`, `Hint`/`ShowHint` (ToolTips), `OnMouseLeave`, `BringToFront`/`SendToBack`, `ModalResult` (`mrNone..mrNo`), `WM_DPICHANGED` và `Realign`.
- [src/gui.menus.pas](src/gui.menus.pas): `TMenuItem`, `TMainMenu`, `TPopupMenu`.
- [src/gui.stdctrls.pas](src/gui.stdctrls.pas): `TLabel`, `TButton` (`ModalResult`), `TCheckBox`, `TRadioButton`, `TGroupBox`, `TEdit`, `TMemo` (`Append`, `SelectAll`), `TListBox` (`MultiSelect`, `GetSelected`/`SetSelected`), `TComboBox` (`DropDownStyle`), `TScrollBar`, `TStaticText`.
- [src/gui.buttons.pas](src/gui.buttons.pas): `TBitBtn` (`bkOK`, `bkCancel`, ...), `TSpeedButton` (`Flat`, `Down`, `GroupIndex`, `AllowAllUp`).
- [src/gui.extctrls.pas](src/gui.extctrls.pas): `TPanel`, `TPaintBox`, `TTimer`, `TSplitter`, `TRadioGroup`, `TCheckListBox`, `TBevel`, `TShape`, `TLabeledEdit`, `TScrollBox`, `TImage` (`.bmp`).
- [src/gui.actnlist.pas](src/gui.actnlist.pas): `TAction`, `TActionList`.
- [src/gui.grids.pas](src/gui.grids.pas): `TStringGrid` (lưới HiDPI vẽ đệm kép, chọn ô bằng chuột và phím mũi tên).
- [src/gui.comctrls.pas](src/gui.comctrls.pas): `TPageControl`, `TTabSheet`, `TListView` (`Checkboxes`), `TTreeView`, `TProgressBar`, `TTrackBar`, `TStatusBar`, `TToolBar`, `TToolButton`, `TUpDown`, `TSpinEdit`, `TDateTimePicker`, `TMonthCalendar`, `TRichEdit`, `THotKey`, `TLinkLabel`.
- [src/gui.dialogs.pas](src/gui.dialogs.pas): `ShowMessage`, `MessageDlg`, `TOpenDialog`, `TSaveDialog`, `TColorDialog`, `TFontDialog`, `SelectDirectory`, `Clipboard`.
- [src/gui.forms.pas](src/gui.forms.pas): `TForm` (`ShowModal`, `WindowState`, `AlphaBlend`), `TScreen`, `TApplication`, `InputQuery`, `InputBox`.

## Tối ưu dung lượng (`-Os`) & Common Controls 6.0 / HiDPI
- Biên dịch ứng dụng GUI với `pascal --gui -Os --icon assets/gui_app.ico` (hoặc `blaise --gui -Os`) để tự động nhúng `.rsrc` Icon + Manifest (`Microsoft.Windows.Common-Controls v6.0.0.0` + `PerMonitorV2 HiDPI`) cùng dung lượng file thực thi tối ưu.
