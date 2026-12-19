# Tổng quan Dự án & Hệ sinh thái Pascal Windows x64 SDK

**Tác giả SDK, Thư viện & Công cụ Win64**: **Nguyễn Đức Thịnh** (`dr.nguyenducthinh@gmail.com`)  
**Nền tảng trình biên dịch**: **Blaise Object Pascal** — Copyright (c) 2026 Graeme Geldenhuys (Apache-2.0)  
**Mục tiêu kiến trúc**: Windows x86-64 (`windows-x86_64`, source-free SDK)

---

## 1. Dự án đang có những gì? (Bản đồ toàn hệ thống)

```text
pascal-win64/
├── bin/
│   ├── pascal.exe           Trình biên dịch gốc Win64-only (-d WIN64_ONLY -Oz) + Assembler/Linker PE nội bộ
│   ├── blaise.cfg           Cấu hình trung tâm trỏ rtl-lib=../lib, debug-lib=../lib-debug, docs-dir=../docs, docs-html=../docs/html, lib=*.a
│   ├── pbuild.exe           Quản lý dự án (project.ini), [target:*], -j song song, .hash cache, manifest JSON, fmt/lint/debug/docs (kèm icon riêng)
│   ├── libinfo.exe          Tra cứu API (--search-tsv, --unit tự đọc blaise.cfg, --doc-html, --explain, Markdown & Javadoc HTML)
│   ├── frm2pas.exe          Biên dịch Form .frm -> *_ui.pas (TForm/TFrame, layout khai báo & đa thư viện UI)
│   ├── rcc.exe              Biên dịch kịch bản tài nguyên .rc -> .res (STRINGTABLE, ICON, VERSIONINFO, RCDATA)
│   ├── pascal_ide.exe       IDE Win64 gọn nhẹ (8 menu, 54 Tabler icon đa phân giải HiDPI, Scintilla/Lexilla, SDK API Code + HTML Docs viewer, DAP)
│   ├── pdr.exe / pdr-dap.exe / opdf_dump.exe   Bộ gỡ lỗi OPDF CLI/DAP (disasm x64, watchpoint, @arc/@heap) & inspect .exe/.o/.a
│   └── assets/              Icon ngữ cảnh mặc định (app_gui.ico, app_console.ico, ...)
├── lib/                     11 thư viện tĩnh Release (-Oz, nhúng metadata .blaise.iface)
│   ├── librtl_start.a       Startup chuẩn Win64 (VEH fault handler + console UTF-8)
│   ├── librtl_start_min.a   Startup tối giản (-Os / -Oz / minimal)
│   ├── librtl.a             23 unit lõi (Bộ nhớ, Chuỗi SSE2, ARC/[Weak], Exception/Unwind, Win32 Syscall)
│   ├── libstdlib.a          Unit chuẩn (Collections, I/O, JSON/TOML/XML/CSV, SQLite, ThreadPool, Crypto, HTTP/WebSocket/TLS, Sync/Async)
│   ├── libnet_mail.a        Giao thức Email & Truyền file (FTP/FTPS server/client, IMAP, POP3, SMTP, NNTP)
│   ├── libgui.a             21 unit Win32 GUI gốc (ComCtl6 mở rộng, PerMonitorV2 HiDPI, WIC PNG/JPG/ICO, TPrinter, Direct2D/DirectWrite)
│   ├── libcoreui.a          4 unit nền tảng UI & Layout đáp ứng (Theme Office 2019, 8 bộ Layout, Easing Tween, Widgets)
│   ├── libflatui.a          7 unit Direct2D Office 2019 UI (64 vector icons, Ribbon QAT, Zoom Strip, Inputs, Overlays & Data Lists)
│   ├── lib2dui.a            2 unit đồ họa & biểu đồ Direct2D (Line/Bar/Pie/Donut/Gauge/Sparkline + Scene 2D Pan/Wheel Zoom)
│   ├── libdb.a              5 unit Tầng Dữ liệu & Data-Aware Controls (EDatabaseError, TMemDataset, TSqliteDataset, TDataSource, TDBGrid, TDBNavigator, TDBEdit, TDBComboBox)
│   └── libdelphi.a          43 unit tương thích Delphi 7 & Delphi 2010/XE (Forms, Vcl.Forms, Controls, StdCtrls, ComCtrls, Dialogs, Data.DB, DBCtrls, DBGrids...)
├── lib-debug/               11 thư viện Debug (-O0 --debug --debug-opdf -d DEBUG) phục vụ debug chuyên sâu (tự dùng khi pbuild debug / --debug)
├── docs/
│   ├── PROJECT_OVERVIEW.md            (Tài liệu này) Bản đồ tổng thể & lộ trình nắm bắt dự án
│   ├── LANGUAGE_GUIDE.md              Cú pháp Object Pascal (chuỗi 0-based UTF-8, ARC, Generics, Closures, {$R})
│   ├── DELPHI_MIGRATION_GUIDE.md      Chuyển đổi từ Delphi 7 sang Pascal Win64
│   ├── TOOLS_AND_PBUILD_GUIDE.md      Hướng dẫn pascal.exe, pbuild, libinfo, frm2pas, rcc, IDE & debugger
│   ├── RUNTIME_STDLIB_GUI_USER_GUIDE.md  Sổ tay lập trình thực hành Runtime, Stdlib, GUI & Direct2D
│   ├── GUI_AND_STDLIB_REFERENCE.md    Tóm tắt chi tiết toàn bộ unit GUI & Stdlib
│   ├── ARCHITECTURE_AND_DESIGN.md     Kiến trúc nội bộ trình biên dịch, phân tầng UI & tối ưu hiệu năng
│   ├── api/                           Tài liệu API Markdown + mẫu sử dụng do libinfo xuất tự động (*.md)
│   └── html/                          Website Javadoc HTML offline (index.html, hierarchy.html, SVG đồ thị)
├── examples/                36 dự án mẫu (mỗi thư mục đều có build.bat riêng) phủ từ Hello World đến libgui, libcoreui, libflatui, libdb, debug & Delphi compat
└── tests/                   Bộ kiểm thử ngôn ngữ, ARC 0-leak, GUI stress, benchmark (-O0..-Oz) & upstream Blaise
```

---

## 2. Phân tầng thư viện đồ họa (4 tầng rõ ràng)

| Thư viện | Vai trò & Mục đích sử dụng | Thành phần nổi bật |
|---|---|---|
| [`libgui.a`](api/libgui.md) | **Nền tảng Win32 ComCtl6 gốc & Direct2D lõi**. Nhẹ, chuẩn HiDPI, O(1) HWND lookup. | `TForm`, `TFrame`, `TApplicationEvents`, `TDrawGrid`, `TColorBox`, `TPrinter` (`gui.printers`), `TPrinterSetupDialog`/`TOpenPictureDialog`, `TButton` (`ElevationRequired`), `TSplitButton`, `TCommandLink`, `TIPAddressEdit`, `TComboBoxEx`, `TReBar`, `TPager`, `TEdit.TextHint`, `TPrintDialog`/`TPageSetupDialog`, `TListView` (`OwnerData`), `TValueListEditor`, `TCardPanel`, `TCollapsiblePanel`, `TToolTip`, `TD2DPaintBox`, `TBitmap`/`TImage` (BMP + PNG/JPG/ICO qua WIC). |
| [`libcoreui.a`](api/libcoreui.md) | **Hạ tầng giao diện, Layout đáp ứng & Widgets**. Không phụ thuộc tọa độ cứng theo màn hình. | `ui.theme` (`TUiThemeManager` kèm Office 2019 Colorful/DarkGray/Black/White, `UiResolveParentBg`), `ui.layout` (`TUiStackLayout`, `TUiFlexLayout`, `TUiGridLayout` weights+spans, `TUiDockLayout`, `TUiFormLayout`, `TUiSplitLayout`, `TUiScrollLayout`, `TUiWrapLayout`), `ui.animate` (`TUiTween`, `TUiColorTween`), `ui.widgets` (`TUiDivider`, `TUiSectionHeader`, `TUiKpiTile`, `TUiEmptyState`). |
| [`libflatui.a`](api/libflatui.md) | **Component Direct2D / DirectWrite phong cách Office 2019 (6 units)**, 64 vector icons, điều khiển bàn phím & tween. | `flat.controls` (`TFlatButton`, `TFlatSwitch`, `TFlatCard`, `TFlatSlider`, `TFlatExpander`, `TFlatBadge`, `TFlatProgressBar`, `TFlatRingProgress`, `TFlatSearchBox`), `flat.nav` (`TFlatNavBar`, `TFlatTabBar`, `TFlatBreadcrumb`, `TFlatStepper`, `TFlatToast`), `flat.ribbon` (`TFlatRibbon` + QAT/`HoverHint`, `TFlatCommandBar`, `TFlatStatusStrip` + Zoom Slider), `flat.inputs` (`TFlatTextBox`, `TFlatCheckBox` 3-state, `TFlatRadioButton`, `TFlatComboBox`, `TFlatSpinBox`, `TFlatSegmentedControl`, `TFlatColorSwatch`), `flat.overlays` (`TFlatInfoBar`, `TFlatPopupMenu`, `TFlatChipBar`, `TFlatAvatar`), `flat.lists` (`TFlatDataGrid`, `TFlatListBox`, `TFlatTreeView`). |
| [`lib2dui.a`](api/lib2dui.md) | **Đồ họa 2D & Biểu đồ Direct2D** sạch góc bo & đổ bóng (`PushClip`/`UiResolveParentBg`). | `ui2d.charts` (`TLineChart`, `TBarChart`, `TPieChart` Pie/Donut, `TGaugeControl`, `TSparkline`), `ui2d.scene` (`TCanvas2DScene` pan chuột, zoom lăn chuột quanh con trỏ, `HitTest`). |

---

## 3. Vai trò & Phối hợp giữa các công cụ

- **`pascal.exe`**: Trình biên dịch lõi (không phụ thuộc ngoài Win64). Đọc cấu hình trung tâm `bin\blaise.cfg` (`rtl-lib=../lib`, `debug-lib=../lib-debug`, `docs-dir=../docs`, `docs-html=../docs/html`, `lib=`) nên toàn bộ chuỗi công cụ (`pascal.exe`, `pbuild.exe`, `libinfo.exe`, `pascal_ide.exe`) đều dùng đường dẫn tương đối theo gói release, đảm bảo tính di động sang máy khác mà không phụ thuộc vị trí cây mã nguồn dev. Tự động gọi `frm2pas.exe` khi gặp `{$R *.frm}` hoặc `--frm`, và `rcc.exe` khi gặp `{$R *.rc}` hoặc `--rc`.
- **`libinfo.exe v1.3.0` (Độc lập + Tích hợp IDE)**: Đọc metadata `.blaise.iface` nhúng trong `.a`/`.o`, đồng thời tự động phủ `DOCS` từ `debug-lib` trong `blaise.cfg` (`--debug-lib-dir`) để hiển thị **doc comment** và **số dòng khai báo** mà không tăng dung lượng thư viện release (`lib\*.a`). Hỗ trợ tra cứu `--search` / `--search-tsv`, tự quét SDK với `--unit <UnitName>` (không cần truyền thủ công `.a`), xuất trang HTML đơn lẻ `--doc-html <UnitName>` cho IDE, giải thích lỗi `--explain`, xuất Markdown/Text (`--export-md`, `--export-txt`) và website Javadoc HTML offline (`--export-html`).
- **`frm2pas.exe v1.4.2` (Độc lập + Tích hợp ngầm)**: Chuyển file giao diện `.frm` sang Pascal mạnh kiểu `*_ui.pas` kế thừa **`TForm`** hoặc **`TFrame`** ở thời điểm biên dịch (zero RTTI overhead). Tự quét loại control trong `.frm` để sinh đúng danh sách `uses` (tự thêm `gui.d2d`, `ui.theme`/`ui.layout`, cả 6 unit `flat.*`, `ui2d.*` khi cần), hỗ trợ `Items = (...)` (`TFlatComboBox`, `TFlatSegmentedControl`, `TFlatChipBar`, `TFlatListBox`, `TFlatTreeView`), sự kiện bảng/cây (`OnSelectRow`, `OnCellClick`, `OnSort`) và thuộc tính layout khai báo (`Dock`, `Flex`, `FixedSize`, `ColumnSpecs`/`GridCol`/`ColSpan`, `FormLabel`, `Slot`, `TUiSpacer`). Được cả `pascal.exe` lẫn `pbuild.exe` và `pascal_ide.exe` tự động gọi.
- **`pbuild.exe` (CLI v2.3.0) + Project Options GUI (trong `pascal_ide.exe`)**:
  - Hỗ trợ incremental cache theo content hash (`.hash` cho `.rc` kèm asset tham chiếu & `.frm`), đa mục tiêu `[target:<name>]` (`targets=`, `deps=target:<other>`), build song song đa luồng (`-j N` / `--jobs N`), build đồng thời nhiều chế độ (`--modes=minimal,tiny` / `--all-modes`), và xuất compile database JSON (`pbuild manifest` -> `compile_commands.json`).
  - Lệnh `pbuild gui [thư_mục | project.ini]` (hoặc `pascal_ide.exe --project-options` hay menu *Dự án -> Cấu hình Dự án Trực quan* trong IDE) mở hộp thoại 4 tab cấu hình đầy đủ `project.ini`.

---

## 4. Danh sách 36 Dự án mẫu (`examples/` — mỗi dự án đều có `build.bat` riêng) & Lộ trình học nhanh

| STT | Thư mục | Chủ đề & Công nghệ minh họa |
|---|---|---|
| 01 | `01_hello` | Console tối giản (`-Oz` vài KB, icon mặc định `app_console.ico`). |
| 02 | `02_generics_stdlib` | Generics `TList<T>`, `TStringBuilder`, `libstdlib.a`. |
| 03 | `03_gui_frm_demo` | GUI dùng `{$APPTYPE GUI}`, `{$R *.frm}`, `{$R *.rc}` & kiểm thử `--test`. |
| 04 | `04_gui_showcase` | Bộ control chuẩn Win32 ComCtl6 & HiDPI scaling. |
| 05 | `05_debug_demo` | Gỡ lỗi OPDF với `pbuild debug` + kịch bản `debug.pdr`. |
| 06 | `06_multi_form_res` | Đa form `.frm` và đa resource `.rc` (`STRINGTABLE` tách block). |
| 07 | `07_lib_and_dll` | Chuỗi phụ thuộc **`deps=`**: build tự động `.o` + `.a` + `.dll` + `.exe`. |
| 08 | `08_directives_and_desktop` | Chỉ thị nhúng resource từ cả `.a` phụ thuộc, `TIniFile`, `TRegistry`, `TMaskEdit`. |
| 09 | `09_canvas_and_editors` | `TBitmap`, `TCanvas` cache, `TValueListEditor`, `TStatusBar`, `TListView`, `TCursor`, `TReplaceDialog`. |
| 10 | `10_task_manager` | Windows Task Manager hoàn chỉnh (Telemetry live, đồ thị CPU/RAM/Disk/Net, SCM Services, Startup). |
| 11 | `11_d2d_demo` | Lập trình trực tiếp Direct2D + DirectWrite (`gui.d2d`, `TD2DPaintBox`, nạp động DLL). |
| 12 | `12_flatui_dashboard` | **Studio Office 2019 Direct2D**: `TFlatRibbon`, `TFlatNavBar`, `TFlatBreadcrumb`, `TFlatStepper`, `TFlatSlider`, `TFlatExpander`, `TFlatStatusStrip`, `TUiKpiTile` kết hợp `TUiDockLayout` / `TUiSplitLayout` / `TUiGridLayout` / `TUiFormLayout`. |
| 13 | `13_charts_2dui_demo` | **Biểu đồ & Đồ họa 2D**: `TLineChart`, `TBarChart`, `TPieChart` (Donut), `TGaugeControl`, `TSparkline`, và `TCanvas2DScene` Pan/Wheel Zoom/HitTest dùng `TUiDockLayout` + `TUiGridLayout`. |
| 14 | `14_gui_layouts_and_libinfo` | `TCardPanel`, `TCollapsiblePanel`, `TToolTip` Balloon, `TColorDialog`/`TFontDialog`, kèm nút gọi trực tiếp `libinfo --export-md`. |
| 15 | `15_win32_native_controls` | `TSplitButton`, `TCommandLink`, `TIPAddressEdit`, `TComboBoxEx`, `TReBar`, `TPager`, `TEdit.TextHint`, `TButton.ElevationRequired`, `TPrintDialog`/`TPageSetupDialog`, `TUiFormLayout`/`TUiScrollLayout`. |
| 16 | `16_frm_declarative_layout` | **`.frm` Declarative Layout (`frm2pas v1.3.0`)**: Giao diện không tọa độ `Left`/`Top` dùng `TUiDockLayout`, `TUiFlexLayout`, `TUiSpacer`, `TUiGridLayout`, `TUiFormLayout` ngay trong `.frm`. |
| 17 | `17_delphi7_vcl_wave1` | **Delphi 7 VCL Đợt 1 (`GUI 0.7.0`)**: `TFrame` tái sử dụng qua `.frm` (`frm2pas v1.4.0`), `TDrawGrid`, `TColorBox`, `TApplicationEvents`, `TPrinter`, `AcceptDropFiles`, `TListView.OwnerData`, và PNG qua WIC. |
| 18 | `18_libgui_full_gallery` | **Gallery tổng hợp gần như toàn bộ component `libgui.a`** (6 tab `TPageControl`, `TMainMenu`, `TToolBar`, `TTrayIcon`, `TToolTip`, `TMaskEdit`, `TRichEdit`, `TDrawGrid`/`TStringGrid`/`TValueListEditor`, `TCardPanel`/`TCollapsiblePanel`/`TReBar`/`TPager`, `TD2DPaintBox`, Dialogs & `TPrinter`). |
| 19 | `19_coreui_full_studio` | **Studio tổng hợp toàn bộ `libcoreui.a`**: cả 8 theme presets, 8 bộ layout (`Dock`/`Split`/`Stack`/`Flex`+`Spacer`/`Grid`+`ColSpan`/`Wrap`/`Form`/`Scroll`), 9 easing (`TUiTween`/`TUiColorTween`), 4 widgets (`TUiSectionHeader`, `TUiDivider`, `TUiKpiTile`, `TUiEmptyState`). |
| 20 | `20_rich_notepad_editor` | Soạn thảo văn bản phong phú (`TRichEdit`, `TActionList`, `TMainMenu`/`TPopupMenu`, `TToolBar`, `TFindDialog`/`TReplaceDialog`/`TFontDialog`, `TPrinter`, `TClipboard`, `AcceptDropFiles`). |
| 21 | `21_paint_and_image_studio` | Vẽ tương tác & xem ảnh WIC (`TBitmap`, `TCanvas`, `TPaintBox`, `TColorBox`, `TSpinEdit`, `TTrackBar`, `TRadioGroup`, `TScrollBox`, `TImage.Proportional`). |
| 22 | `22_file_explorer_browser` | Duyệt thư mục thực tế với `TTreeView`, `TListView` sắp xếp cột, `TUiSplitLayout`, `TEdit.TextHint`, `TStatusBar`, `IO.Files.ListDirectory`. |
| 23 | `23_inventory_data_manager` | Quản lý kho CRUD (`TStringGrid`, `TValueListEditor`, `TMaskEdit`, `TDateTimePicker`, `TUiFormLayout`, `TUiKpiTile`, `Data.Sqlite` kèm fallback). |
| 24 | `24_animation_easing_playground` | Phòng thí nghiệm đồ thị 9 hàm `TEasingKind`, `TUiTween`, `TUiColorTween` trên `TD2DPaintBox`. |
| 25 | `25_responsive_settings_wizard` | Cài đặt đáp ứng: `TCollapsiblePanel`, `TCardPanel`, `TUiScrollLayout`, `TFrame`, `THotKey`, `TIPAddressEdit`, `TLinkLabel`, `TCheckListBox`, `TMemIniFile`. |
| 26 | `26_calendar_scheduler_app` | Lịch & Lập lịch công việc (`TMonthCalendar`, `TDateTimePicker`, `TCheckListBox`, `TProgressBar`, `TDrawGrid` lịch tuần, `TUiEmptyState`, `TTrayIcon`, `TTimer`). |
| 27 | `27_custom_dashboard_frm_frames` | Dashboard đa `.frm` (`dashboard_main.frm` + `kpi_card_frame.frm` qua `frm2pas v1.4.0`), 2 `TFrame` tái sử dụng, `TD2DPaintBox`, `TApplicationEvents`, 8 theme. |
| 28 | `28_flatui_wave2_studio` | **FlatUI Đợt 2 (`libflatui.a` 5 units, 64 icons)**: QAT + `HoverHint` trên `TFlatRibbon`, Zoom Slider trên `TFlatStatusStrip`, 7 input Direct2D (`flat.inputs`), 4 overlay (`flat.overlays`), `TFlatSwitch` & `TFlatTabBar` tween. |
| 29 | `29_flatui_data_studio` | **FlatUI Đợt 3 (`flat.lists`, 6 units)**: `TFlatDataGrid` (Sort/Filter/Badge/Progress/`LoadFromSqlite`), `TFlatListBox` (2 dòng + MultiSelect), `TFlatTreeView` (Expand/Collapse) + `TFrame` (`detail_card_frame.frm`, `frm2pas v1.4.2`). |
| 30 | `30_libdb_contacts_manager` | **Quản lý dữ liệu `libdb.a`**: `TMemDataset` + `TDataSource` + `TDBGrid` + `TDBNavigator` + `TDBEdit` + `TDBComboBox` lọc/sắp xếp & đồng bộ CSV. |
| 31 | `31_stdlib_config_cli_log` | **Stdlib nâng cao**: `CLI.Args`, `Config.Env`, `Log.Logger`, `Toml.*`, `Numerics.Decimal/Money`, `Text.Template`, `Uuid`, `Time.Stopwatch`. |
| 32 | `32_sync_async_concurrency` | **Đồng bộ & Bất đồng bộ**: `Sync.ThreadPool`, `async.sync`, `async.deque`, `async.fibers`, `Security.Crypto`. |
| 33 | `33_gui_net_http_monitor` | **GUI + HTTP Loopback + Gzip**: `TUiDockLayout` + `TUiFlexLayout` + `TFlatCard` kết hợp `THttpServer`, `THttpClient`, `Json.Parser`, `Compression.Gzip`. |
| 34 | `34_gui_file_zip_sqlite_studio` | **GUI + File + Regex + ZIP + libdb**: Quét thư mục (`IO.Files`), `TRegex`, `TTextTemplate`, `TZipWriter/Reader`, `TMemDataset.LocateIndexed`, `TDBGrid`. |
| 35 | `35_debug_workflow_showcase` | **Quy trình Debug hiệu quả**: `pbuild debug`, tự động `lib-debug\*.a`, symbol OPDF, `pdr`/`pdr-dap`, `opdf_dump`, `EDatabaseError`, `[Weak]` 0 leaks. |
| 36 | `36_delphi_compat_app` | **Tương thích Delphi 7 / Delphi 2010**: Ứng dụng VCL + `Data.DB` (`Forms`, `Controls`, `StdCtrls`, `ComCtrls`, `DBCtrls`, `DBGrids`) qua `libdelphi.a`. |

---

## 5. Tài liệu gợi ý đọc theo mục tiêu

1. **Mới làm quen / từ Delphi sang**: [LANGUAGE_GUIDE.md](LANGUAGE_GUIDE.md) -> [DELPHI_MIGRATION_GUIDE.md](DELPHI_MIGRATION_GUIDE.md).
2. **Xây dựng & đóng gói dự án / dùng IDE**: [TOOLS_AND_PBUILD_GUIDE.md](TOOLS_AND_PBUILD_GUIDE.md).
3. **Viết app thực tế (File, Mạng, Crypto, ThreadPool, Win32 GUI, Direct2D, FlatUI, 2D Charts)**: [RUNTIME_STDLIB_GUI_USER_GUIDE.md](RUNTIME_STDLIB_GUI_USER_GUIDE.md).
4. **Tra cứu nhanh từng hàm / class / mẫu code sử dụng**: Thư mục [api/INDEX.md](api/INDEX.md) và [GUI_AND_STDLIB_REFERENCE.md](GUI_AND_STDLIB_REFERENCE.md).
5. **Tìm hiểu sâu thiết kế trình biên dịch & bộ nhớ/tối ưu**: [ARCHITECTURE_AND_DESIGN.md](ARCHITECTURE_AND_DESIGN.md).
