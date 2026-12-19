# Tham chiếu Thư viện GUI (`libgui.a`) & Thư viện chuẩn (`libstdlib.a`)

Tài liệu tóm tắt danh sách unit & class có sẵn trong bộ thư viện biên dịch sẵn ở `lib\`. Dùng `bin\libinfo.exe` để xem chi tiết từng tham số phương thức theo thời gian thực.

---

## 1. Thư viện GUI Clean-Room Win32 (`lib\libgui.a` — 19 unit)

Thư viện được viết thuần Object Pascal bởi **Nguyễn Đức Thịnh (`dr.nguyenducthinh@gmail.com`)**, không sao chép mã nguồn bên thứ ba, tự động kích hoạt **Common Controls 6** và **HiDPI Per-Monitor V2**, hoàn toàn độc lập với `libstdlib.a` để giữ kích thước `.exe` nhỏ nhất:

| Unit | Thành phần chính |
|---|---|
| `gui.win32` | Win32 `W` APIs (`user32`, `gdi32`, `comctl32`, `DeferWindowPos`), tải lười `comdlg32`/`shell32`/`ole32`/`dwmapi`/`uxtheme`, preallocated buffer cho `Utf8ToWide`/`WideToUtf8` |
| `gui.classes` | `TComponent` (ownership + `[Weak]` tránh chu trình ARC), `TStringItems`, event types (`TNotifyEvent`, `TMouseEvent`, `TKeyEvent`, `TCloseQueryEvent`) |
| `gui.graphics` | `TColor`, `TFont`, `TPen`, `TBrush`, `TCanvas` (cached `HPEN`/`HBRUSH`, `Draw`, `StretchDraw`), **`TBitmap`** (DIBSection 32-bit, `SetSize`, `Clear`, `SetPixel`/`GetPixel`, BMP 24/32-bit `LoadFromFile`/`SaveToFile`) |
| `gui.controls` | `TControl`, `TWinControl`, bảng băm HWND O(1), **`Realign` dùng `BeginDeferWindowPos`**, `HandleNotifyResult`, **`DoDpiChanged`**, `OnMouseWheel`/`DoMouseWheel`, `TCursor`, `Refresh`, `TAlign`, `TAnchors`, `TSizeConstraints`, double buffering |
| `gui.forms` | `TForm` (`DarkMode`, `AcceptDropFiles`, `OnDropFiles`, **`OnDpiChanged`**, `Position`, `BorderStyle`, `WindowState`, `FormStyle`, `AlphaBlend`, `PixelsPerInch`), `TScreen`, `TApplication`, `InputQuery`, `InputBox` |
| `gui.stdctrls` | `TLabel`, `TButton` (`Default`/`Cancel`/`ElevationRequired`), **`TSplitButton`**, **`TCommandLink`**, `TCheckBox`, `TRadioButton`, `TGroupBox`, `TEdit` (`MaxLength`, `SelectAll`, **`TextHint`**), `TMemo`, `TListBox`, `TComboBox`, `TScrollBar`, `TStaticText` |
| `gui.buttons` | `TBitBtn` (`bkOK`, `bkCancel`...), `TSpeedButton` |
| `gui.extctrls` | `TPanel`, **`TStackPanel`**, **`TFlowPanel`**, **`TGridPanel`**, **`TCardPanel`**, **`TCollapsiblePanel`**, `TPaintBox`, `TTimer`, `TSplitter`, `TRadioGroup`, `TCheckListBox`, `TBevel`, `TShape`, `TLabeledEdit`, `TScrollBox` (cuộn lăn chuột), `TImage` |
| `gui.menus` | `TMenuItem`, `TMainMenu`, `TPopupMenu` |
| `gui.actnlist` | `TAction`, `TActionList` |
| `gui.grids` | `TStringGrid`, **`TValueListEditor`** (`KeyTitle`, `ValueTitle`, `InsertRow`, `FindRow`, `GetValue`, `SetValue`, `DeleteRow`) |
| `gui.comctrls` | `TPageControl`, `TTabSheet`, `TTabControl`, `THeaderControl`, `TImageList`, `TListView` (**`OwnerData`/`OnData`**, **`SetSortColumn`**, **`SortByColumn`**, **`OnCustomDraw`**, `SmallImages`), `TTreeView`, `TProgressBar`, `TTrackBar`, `TStatusBar`, `TToolBar`, `TToolButton`, **`TToolTip`**, `TUpDown`, `TSpinEdit`, `TDateTimePicker`, `TMonthCalendar`, `TRichEdit`, `THotKey`, `TLinkLabel`, **`TIPAddressEdit`**, **`TComboBoxEx`**, **`TReBar`**, **`TPager`** |
| `gui.dialogs` | `ShowMessage`, `MessageDlg`, **`TTaskDialog`**, **`SelectDirectory` (`IFileOpenDialog` + fallback)**, `TOpenDialog`, `TSaveDialog`, `TColorDialog`, `TFontDialog`, `TFindDialog`, `TReplaceDialog`, **`TPrintDialog`**, **`TPageSetupDialog`**, **`TClipboard`** (`HasText`/`AsText`/`HasFiles`/`GetFiles`/`SetFiles`/`HasBitmap`/`SetBitmap`) |
| `gui.d2d` | **`TD2DCanvas`**, **`TD2DPaintBox`**, **`TD2DImage`**, **`TD2DOffscreenBitmap`** (Direct2D + DirectWrite + WIC tải lười: linear/radial gradient, `SetTransform`/`SetRotate`/`SetScale`, `MeasureText`, `DrawImageRect`, `PushClip`/`PopClip`) |
| `gui.inifiles` | `TCustomIniFile`, `TIniFile`, `TMemIniFile` (UTF-8, `ReadString`/`Integer`/`Bool`/`Float`, `ReadSection`...) |
| `gui.registry` | `TRegistry` (`HKEY_CURRENT_USER`, `HKEY_LOCAL_MACHINE`...) |
| `gui.shell` | `ShellOpen`, `TTrayIcon` |
| `gui.mask` | `TMaskEdit` (`EditMask`, `MaskChar`, `ValidateEdit`) |
| `gui` | Umbrella unit tổng hợp + `GuiVersion()` |

---

## 2. Thư viện chuẩn (`lib\libstdlib.a` — 67 unit Windows)

- **Nền tảng & Cổ điển**: `SysUtils`, `Classes`, `StrUtils`, `Math`, `DateUtils`, `Contnrs`, `ClassicPascalTypes`, `Streams`, `Process`, `Platform.Info`, `Uuid`.
- **Generics & Đồng thời**: `Generics.Collections` (`TList<T>`, `TStack<T>`, `TQueue<T>`, `TDictionary<K,V>`, `TOrderedDictionary<K,V>`, **`THashSet<T>`**, **`TPriorityQueue<T>`**), `Generics.Defaults`, `Functional`, **`Sync.ThreadPool`** (`TThreadPool`, `ParallelFor`).
- **Hệ thống tệp & Tiến trình**: `IO.Files` (`ListDirectory`...), `IO.Process`, `IO.Watch`.
- **Định dạng dữ liệu, CSDL, Nén & Bảo mật**: **`Data.Csv`** (RFC 4180), **`Data.Sqlite`** (tải lười `sqlite3.dll`), `Json.*` (`Parser`, `Reader`, `Types`, `Writer`), `Xml.*`, `Toml.*`, `Compression.Checksums` (**`Crc32` slicing-by-8**, **`Adler32UpdateBuf`**), `Compression.Deflate`, `Compression.Gzip`, `Compression.Zip`, `Encoding.Base64`, `Encoding.Utf16`, `Text.Regex`, `Numerics.Decimal`, `Numerics.Money`, `Security.Crypto` (`Sha1`/`Sha256`/`Sha512`/`Md5`, `HmacSha256`, **`HmacSha512`**, **`Pbkdf2HmacSha256`**, **`HkdfSha256`**, **`ChaCha20Poly1305Encrypt`/`Decrypt`**, **`RandomBytes`/`RandomHex`** via lazy `bcrypt.dll`).
- **Mạng & Bất đồng bộ (Async)**: `Net.Uri`, `Net.Sockets`, `Net.Tcp`, `Net.Tls`, **`Net.Tls.SChannel`** (tải lười `secur32.dll`), `Net.Http.Client`, `Net.Http.Client.Tls`, `Net.Http.Server`, `Net.WebSockets`, `Net.WebSocket.Client`, `Net.WebSocket.Server`, `Net.Smtp`, `Net.Pop3`, `Net.Imap`, `Net.Ftp`, `Net.Ftp.Server`, `Net.Nntp`, `Net.Nntp.Server`, `Net.Mail.Reply`, `async.io`, `async.fibers`, `async.reactor`, `async.reactor.poll`, `async.sync`, `async.deque`.
- **Kiểm thử (Unit Testing)**: `blaise.testing`, `blaise.testing.runner.text`.

> Xem thêm tài liệu chi tiết: [ARCHITECTURE_AND_DESIGN.md](ARCHITECTURE_AND_DESIGN.md) và [RUNTIME_STDLIB_GUI_USER_GUIDE.md](RUNTIME_STDLIB_GUI_USER_GUIDE.md).

---

## 3. Thư viện Runtime cốt lõi (`lib\librtl*.a`)

| File | Vai trò |
|---|---|
| `librtl.a` | 23 unit runtime cốt lõi: `runtime.mem` (allocator 64KB arena + binary search `SizeClassIndex`, bộ đếm `SRWLock` khi `--debug`), `runtime.str` (zero-realloc `_StringAppend` 2x cho local & global, SSE2 `_SseDiff16`/`_SseFindPair16`/`_SseAsciiSameText16`, UTF-8 case folding, bảng `DIGIT_PAIRS`), `runtime.weak`, `runtime.arc`, `runtime.exc`, `runtime.math`, `runtime.cstub` (SSE2 64B `memcpy`/`memset`/`memmove` + SSE2 16B `memcmp`/`strlen`), `rtl.platform.windows`... |
| `librtl_start.a` | Khởi động đầy đủ (`runtime.start.windows`): thiết lập VEH handler, UTF-8 console codepage, tham số dòng lệnh UTF-8 |
| `librtl_start_min.a` | Khởi động tối giản (`runtime.start.minimal.windows`): tự động chọn khi dùng `-Os` / `-Oz` / `--minimal-startup` |

---

## 4. Hệ sinh thái UI mở rộng (`libcoreui.a`, `libflatui.a`, `lib2dui.a`)

Tự động được `blaise.cfg` liên kết sẵn khi dùng `pascal.exe` hoặc `pbuild.exe`:

| Thư viện | Unit | Thành phần & Chức năng chính |
|---|---|---|
| `lib\libcoreui.a` | `ui.theme` | `TUiThemeKind` (`utLight`, `utDark`, `utNord`, `utHighContrast`, **`utOfficeColorful`**, **`utOfficeDarkGray`**, **`utOfficeBlack`**, **`utOfficeWhite`**), `TUiThemeManager`, **`UiResolveParentBg`**, `UiBlendColor`/`UiColorToD2D` |
| `lib\libcoreui.a` | `ui.layout` | `TUiEdges` (`UiEdges`/`UiEdgesHV`/`UiEdgesLTRB`), `TUiStackLayout`, **`TUiFlexLayout`**, `TUiGridLayout` (**`SetColumnSpecs`/`SetRowSpecs`/`PlaceCell` spans**), `TUiWrapLayout`, **`TUiDockLayout`**, **`TUiFormLayout`**, **`TUiSplitLayout`**, **`TUiScrollLayout`** |
| `lib\libcoreui.a` | `ui.animate` | `TUiTween`, **`TUiColorTween`**, `TEasingKind` (`ekLinear`..`ekEaseInOutCubic`/`ekEaseOutExpo`/`ekEaseOutBounce`), `UiEase`, `UiLerpColor` |
| `lib\libcoreui.a` | `ui.widgets` | **`TUiDivider`**, **`TUiSectionHeader`**, **`TUiKpiTile`**, **`TUiEmptyState`** (Direct2D) |
| `lib\libflatui.a` | `flat.controls` | Direct2D/DirectWrite + **`TFlatIcon`** (32 vector glyph): `TFlatButton` (8 variant), `TFlatSwitch`, `TFlatCard` (2-layer shadow), `TFlatBadge`, `TFlatProgressBar`, `TFlatRingProgress`, `TFlatSearchBox`, **`TFlatSlider`**, **`TFlatExpander`** |
| `lib\libflatui.a` | `flat.nav` | Direct2D: `TFlatNavBar`, `TFlatTabBar`, **`TFlatBreadcrumb`**, **`TFlatStepper`**, `TFlatToast` |
| `lib\libflatui.a` | `flat.ribbon` | Direct2D Office 2019: **`TFlatRibbon`** (File tab, tabs, collapse, nhóm large/small button, toggle), **`TFlatCommandBar`**, **`TFlatStatusStrip`** |
| `lib\lib2dui.a` | `ui2d.charts` | `TLineChart`, `TBarChart`, `TPieChart` (Pie & Donut), `TGaugeControl`, `TSparkline` (`OuterBackgroundColor`, `ShowShadow`, `PushClip` bo góc sắc nét) |
| `lib\lib2dui.a` | `ui2d.scene` | `TCanvas2DScene` (Pan kéo chuột, **Zoom lăn chuột quanh con trỏ**, `HitTest`, node hình học, bo góc chuẩn) |
| `lib\libdb.a` | `db.core` | `TField` (`AsString`/`AsInteger`/`AsInt64`/`AsFloat`/`AsBoolean`), `TDataLink`, `TDataSet`, `TDataSource` |
| `lib\libdb.a` | `db.mem` | `TMemDataset` (lọc `Filtered`, sắp xếp `SortByField`, `Locate`, `Required`, CSV `Data.Csv`, SQLite `Data.Sqlite`) |
| `lib\libdb.a` | `db.controls` | `TDBEdit`, `TDBComboBox`, `TDBGrid` (in-place edit + bấm header sort), `TDBNavigator` (10 nút tự đồng bộ state) |
| `lib\libdb.a` | `db` | Umbrella unit tổng hợp (`DbVersion()`) |

---

## 5. Tài liệu chuẩn & Công cụ định dạng (`CODING_STYLE.md`, `pasfmt.exe`)

- [Quy chuẩn Coding Style & Hợp đồng ARC [Weak]](CODING_STYLE.md)
- Công cụ kiểm tra & sửa tự động `bin\pasfmt.exe`: `--check`, `--fix`, `--strict`, `--max-line=N`

> Xem toàn bộ chữ ký hàm, bảng thuộc tính và mẫu code từng lớp tại [Website Javadoc HTML](../html/index.html) hoặc [api/INDEX.md](api/INDEX.md) (sinh trực tiếp bởi `libinfo`).
