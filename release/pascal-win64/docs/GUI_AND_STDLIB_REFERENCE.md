# Tham chiếu Thư viện GUI (`libgui.a`) & Thư viện chuẩn (`libstdlib.a`)

Tài liệu tóm tắt danh sách unit & class có sẵn trong bộ thư viện biên dịch sẵn ở `lib\`. Dùng `bin\libinfo.exe` để xem chi tiết từng tham số phương thức theo thời gian thực.

---

## 1. Thư viện GUI Clean-Room Win32 (`lib\libgui.a` v0.6.0 — 18 unit)

Thư viện được viết thuần Object Pascal bởi **Nguyễn Đức Thịnh (`dr.nguyenducthinh@gmail.com`)**, không sao chép mã nguồn bên thứ ba, tự động kích hoạt **Common Controls 6** và **HiDPI Per-Monitor V2**, hoàn toàn độc lập với `libstdlib.a` để giữ kích thước `.exe` nhỏ nhất:

| Unit | Thành phần chính |
|---|---|
| `gui.win32` | Win32 `W` APIs (`user32`, `gdi32`, `comctl32`, `comdlg32`, `shell32`, `kernel32`), bộ tối ưu preallocated buffer cho `Utf8ToWide`/`WideToUtf8`/`IntToStrTiny`/`UpperAsciiStr` |
| `gui.classes` | `TComponent` (ownership + `[Weak]` tránh chu trình ARC), `TStringItems`, event types (`TNotifyEvent`, `TMouseEvent`, `TKeyEvent`, `TCloseQueryEvent`) |
| `gui.graphics` | `TColor`, `TFont`, `TPen`, `TBrush`, `TCanvas` (cached `HPEN`/`HBRUSH`, `Draw`, `StretchDraw`), **`TBitmap`** (DIBSection 32-bit, `SetSize`, `Clear`, `SetPixel`/`GetPixel`, BMP 24/32-bit `LoadFromFile`/`SaveToFile`) |
| `gui.controls` | `TControl`, `TWinControl`, bảng băm HWND O(1) (`RegisterWinControl`/`FindWinControl`), **`TCursor`** (`WM_SETCURSOR`), **`Refresh`**, `TAlign`, `TAnchors`, `TSizeConstraints`, DPI scaling, double buffering |
| `gui.forms` | `TForm` (`Position`, `BorderStyle`, `WindowState`, `FormStyle`, `KeyPreview`, `AlphaBlend`, `PixelsPerInch`, `Show`, `ShowModal`), `TScreen`, `TApplication` (`Initialize`, `Run`, `Terminate`, `ProcessMessages`, `ExeName`, `MessageBox`), `InputQuery`, `InputBox` |
| `gui.stdctrls` | `TLabel`, `TButton` (`Default` đồng bộ live style, `Cancel`), `TCheckBox`, `TRadioButton`, `TGroupBox`, `TEdit` (**`MaxLength`**, **`SelectAll`**), `TMemo`, `TListBox`, `TComboBox` (**`csSimple`**, `csDropDown`, `csDropDownList`), `TScrollBar`, `TStaticText` |
| `gui.buttons` | `TBitBtn` (`bkOK`, `bkCancel`...), `TSpeedButton` |
| `gui.extctrls` | `TPanel`, `TPaintBox`, `TTimer`, `TSplitter`, `TRadioGroup`, `TCheckListBox`, `TBevel`, `TShape`, `TLabeledEdit`, `TScrollBox`, `TImage` |
| `gui.menus` | `TMenuItem`, `TMainMenu`, `TPopupMenu` |
| `gui.actnlist` | `TAction`, `TActionList` |
| `gui.grids` | `TStringGrid`, **`TValueListEditor`** (`KeyTitle`, `ValueTitle`, `InsertRow`, `FindRow`, `GetValue`, `SetValue`, `DeleteRow`) |
| `gui.comctrls` | `TPageControl`, `TTabSheet`, `TTabControl`, `THeaderControl`, `TImageList`, `TListView` (**`SmallImages`**, **`AddRowImage`**), `TTreeView` (**`Images`**, **`AddChildImage`**), `TProgressBar` (**`Marquee`**, **`MarqueeSpeed`**), `TTrackBar`, `TStatusBar` (cache đa panel `SetPanels`/`SetPanelText`), `TToolBar`, `TToolButton`, `TUpDown`, `TSpinEdit`, `TDateTimePicker`, `TMonthCalendar`, `TRichEdit`, `THotKey`, `TLinkLabel` |
| `gui.dialogs` | `ShowMessage`, `MessageDlg`, `SelectDirectory`, `TOpenDialog`, `TSaveDialog`, `TColorDialog`, `TFontDialog`, `TFindDialog`, `TReplaceDialog`, `TClipboard` (`Clipboard`) |
| `gui.inifiles` | `TCustomIniFile`, `TIniFile`, `TMemIniFile` (hỗ trợ UTF-8, `ReadString`/`Integer`/`Bool`/`Float`, `ReadSection`...) |
| `gui.registry` | `TRegistry` (`HKEY_CURRENT_USER`, `HKEY_LOCAL_MACHINE`..., đọc/ghi chuỗi, DWORD, enum key/value) |
| `gui.shell` | `ShellOpen`, `TTrayIcon` (system tray icon + `ShowBalloonHint`) |
| `gui.mask` | `TMaskEdit` (`EditMask`, `MaskChar`, `ValidateEdit`) |
| `gui` | Umbrella unit tổng hợp 17 unit trên + `GuiVersion()` |

---

## 2. Thư viện chuẩn (`lib\libstdlib.a` — 64 unit Windows)

- **Nền tảng & Cổ điển**: `SysUtils`, `Classes`, `StrUtils`, `Math`, `DateUtils`, `Contnrs`, `ClassicPascalTypes`, `Streams`, `Process`, `Platform.Info`, `Uuid`.
- **Generics & Functional**: `Generics.Collections`, `Generics.Defaults`, `Functional`.
- **Hệ thống tệp & Tiến trình**: `IO.Files` (`ListDirectory`...), `IO.Process`, `IO.Watch`.
- **Định dạng dữ liệu & Nén**: `Json.*` (`Parser`, `Reader`, `Types`, `Writer`), `Xml.*`, `Toml.*`, `Compression.Checksums`, `Compression.Deflate`, `Compression.Gzip`, `Compression.Zip`, `Encoding.Base64`, `Encoding.Utf16`, `Text.Regex`, `Numerics.Decimal`, `Numerics.Money`, `Security.Crypto`.
- **Mạng & Bất đồng bộ (Async)**: `Net.Uri`, `Net.Sockets`, `Net.Tcp`, `Net.Tls`, `Net.Http.Client`, `Net.Http.Server`, `Net.WebSockets`, `Net.WebSocket.Client`, `Net.WebSocket.Server`, `Net.Smtp`, `Net.Pop3`, `Net.Imap`, `Net.Ftp`, `Net.Ftp.Server`, `Net.Nntp`, `Net.Nntp.Server`, `Net.Mail.Reply`, `async.io`, `async.fibers`, `async.reactor`, `async.reactor.poll`, `async.sync`, `async.deque`.
- **Kiểm thử (Unit Testing)**: `blaise.testing`, `blaise.testing.runner.text`.

---

## 3. Thư viện Runtime cốt lõi (`lib\librtl*.a`)

| File | Vai trò |
|---|---|
| `librtl.a` | 23 unit runtime cốt lõi: `runtime.mem` (allocator 64KB arena + binary search `SizeClassIndex`), `runtime.str` (zero-realloc `_StringAppend` tăng trưởng 2x, `_StringSameText` fast path), `runtime.weak` (lock-free fast path khi chưa có slot yếu), `runtime.arc`, `runtime.exc`, `runtime.math`, `runtime.cstub` (QWORD memory ops), `rtl.platform.windows`... |
| `librtl_start.a` | Khởi động đầy đủ (`runtime.start.windows`): thiết lập VEH handler, UTF-8 console codepage, tham số dòng lệnh UTF-8 |
| `librtl_start_min.a` | Khởi động tối giản (`runtime.start.minimal.windows`): tự động chọn khi dùng `-Os` / `-Oz` / `--minimal-startup` |
