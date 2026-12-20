# Pascal Windows x64 SDK (Source-Free Release)

**Tác giả SDK & Thư viện Win32 mở rộng**: **Nguyễn Đức Thịnh** (`dr.nguyenducthinh@gmail.com`)  
**Nền tảng trình biên dịch**: **Blaise Object Pascal** — Copyright (c) 2026 Graeme Geldenhuys (Apache-2.0)

Bộ công cụ phát triển **Object Pascal gốc chuyên biệt cho Windows x64 (`windows-x86_64`)** — biên dịch với `-d WIN64_ONLY -Oz` (tối ưu kích thước tối đa), phân phối hoàn toàn dưới dạng nhị phân & 8 thư viện tĩnh biên dịch sẵn (`.a`), biên dịch trực tiếp ra `.exe`, `.dll`, `.o`, `.a` bằng linker PE tích hợp; đi kèm **`pascal_ide.exe`** (IDE Pascal gọn nhẹ dùng `libgui.a` + `Scintilla.dll`/`Lexilla.dll` x64, song ngữ Anh/Việt, Project Options GUI, kiểm lỗi real-time `--check`, nhảy định nghĩa/tham chiếu, gợi ý code, xem trước `.frm`, xuất API Markdown/Javadoc HTML và gỡ lỗi OPDF trực quan), hỗ trợ đa Form `.frm` (`frm2pas v1.4.2` hỗ trợ `TForm`/`TFrame`, `Items = (...)` & layout khai báo), đa Resource `.rc`/`.res`, chỉ thị chuẩn **`{$APPTYPE GUI|CONSOLE}`** & **`{$R ...}`**, hệ sinh thái đồ họa 4 tầng (**`libgui.a`**, **`libcoreui.a`**, **`libflatui.a`** 6 unit, **`lib2dui.a`**), bộ tối ưu `-O0`..`-O3` / `-Os` / `-Oz`, **`pbuild v2.2.0`** (`deps=`, `gui`, `docs --html`, build tăng dần), bộ kiểm thử & benchmark `tests\`, công cụ tạo tài liệu & tra cứu không mã nguồn **`libinfo v1.3.0`** (`--export-md` / `--export-txt` / `--export-html`), và gỡ lỗi OPDF (`pdr.exe` / `pdr-dap.exe` / `opdf_dump.exe`).

> **Kiến trúc hỗ trợ**: Windows 64-bit (`windows-x86_64`).

---

## Tài liệu chi tiết (Tiếng Việt)

1. [**Tổng quan Dự án & Bản đồ Hệ sinh thái (`docs/PROJECT_OVERVIEW.md`)**](docs/PROJECT_OVERVIEW.md) — Bức tranh toàn cảnh trình biên dịch, 8 thư viện `.a`, CLI tools, IDE, 29 examples & lộ trình học nhanh.
2. [**Hướng dẫn Ngôn ngữ Blaise Object Pascal (`docs/LANGUAGE_GUIDE.md`)**](docs/LANGUAGE_GUIDE.md) — Kiểu dữ liệu, chuỗi 0-based UTF-8, ARC + `[Weak]`, OOP, Generics, Closures, chỉ thị `{$APPTYPE}` / `{$R}` / `{$EMBED}` và lý do chọn `.frm`.
3. [**Cẩm nang Chuyển đổi từ Delphi 7 (`docs/DELPHI_MIGRATION_GUIDE.md`)**](docs/DELPHI_MIGRATION_GUIDE.md) — Bảng đối chiếu chi tiết, 5 lỗi hay gặp, 3 khuyến nghị chuẩn khi dựng/port dự án và `ClassicPascalTypes`.
4. [**Hướng dẫn Công cụ & `pbuild.exe v2.2.0` (`docs/TOOLS_AND_PBUILD_GUIDE.md`)**](docs/TOOLS_AND_PBUILD_GUIDE.md) — Chi tiết `-O0`..`-O3`/`-Os`/`-Oz`, `deps=`, `pbuild gui`/`docs --html`, Project Options GUI, `libinfo v1.3.0` xuất `.md/.txt/HTML Site`, `frm2pas` và `pdr`/`pdr-dap`/`opdf_dump`.
5. [**Sổ tay Lập trình Thực hành (`docs/RUNTIME_STDLIB_GUI_USER_GUIDE.md`)**](docs/RUNTIME_STDLIB_GUI_USER_GUIDE.md) — Hướng dẫn lập trình Stdlib, ThreadPool, Crypto, SQLite, Win32 GUI, Direct2D, Layout đáp ứng trong `libcoreui`, Office 2019 `libflatui` và `lib2dui`.
6. [**Tài liệu API Javadoc HTML (`docs/html/index.html`)**](docs/html/index.html), [**Tham chiếu (`docs/GUI_AND_STDLIB_REFERENCE.md`)**](docs/GUI_AND_STDLIB_REFERENCE.md) & [**API Markdown (`docs/api/INDEX.md`)**](docs/api/INDEX.md) — Website tra cứu Javadoc offline có đồ họa SVG cây kế thừa, liên kết phụ thuộc chéo thư viện, cùng bản Markdown sinh bởi `libinfo`.
7. [**Kiến trúc & Thiết kế (`docs/ARCHITECTURE_AND_DESIGN.md`)**](docs/ARCHITECTURE_AND_DESIGN.md) — Thiết kế compiler, runtime SSE2, phân tầng UI 4 lớp và cơ chế build/IDE.

---

## Bắt đầu nhanh (Quick Start)

```powershell
# 0. Mở Blaise Pascal IDE (Windows x64) hoặc chạy tự kiểm thử IDE
bin\pascal_ide.exe
bin\pascal_ide.exe --test

# 1. Build và kiểm thử toàn bộ 29 dự án mẫu (kể cả mọi example đều có build.bat riêng!)
powershell -NoProfile -ExecutionPolicy Bypass -File examples\build_all.ps1

# 2. Mở cấu hình Project Options trực quan, xuất API Markdown hoặc Javadoc HTML Site
bin\pbuild.exe gui examples\12_flatui_dashboard\project.ini
bin\libinfo.exe --all --export-md sdk_api_reference.md
bin\libinfo.exe --all --export-html docs\html
bin\pbuild.exe docs --html docs\html

# 2. Chạy bộ kiểm thử ngôn ngữ, ARC stress, GUI stress & benchmark (-O0..-Oz)
powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1

# 2. Tạo nhanh một dự án GUI mới (tuân thủ 3 khuyến nghị Migration Guide) và chạy thử
bin\pbuild.exe init-gui MyDesktopApp
bin\pbuild.exe test --debug MyDesktopApp
bin\pbuild.exe build --minimal MyDesktopApp

# 3. Xem cây phụ thuộc & kiểm tra tính năng build tăng dần
bin\pbuild.exe graph examples\07_lib_and_dll\app\project.ini
bin\pbuild.exe build examples\09_canvas_and_editors\project.ini

# 4. Tra cứu hàm / class bên trong .a mà không cần mã nguồn .pas
bin\libinfo.exe lib\libgui.a gui.graphics
bin\libinfo.exe --search TValueListEditor lib\libgui.a
```

---

## Danh sách 29 Dự án mẫu trong `examples\` (mỗi dự án đều có `build.bat` riêng) & Kiểm thử trong `tests\`

- [01_hello](examples/01_hello/hello.pas) — Chương trình Console tối giản (~5–6 KB với `-Oz`, ~15 KB với `-Os` kèm `app_console.ico`)
- [02_generics_stdlib](examples/02_generics_stdlib/generics_demo.pas) — Generics `TList<T>`, `TStringBuilder`, `libstdlib.a`
- [03_gui_frm_demo](examples/03_gui_frm_demo/gui_frm_demo.pas) — Ứng dụng GUI Win32 dùng `{$APPTYPE GUI}`, `{$R gui_frm_demo.frm}`, `{$R gui_frm_demo.rc}` + `--test`
- [04_gui_showcase](examples/04_gui_showcase/gui_showcase.pas) — Tổng hợp control GUI chuẩn ComCtl6 + Per-Monitor V2 HiDPI
- [05_debug_demo](examples/05_debug_demo/dbg_sample.pas) — Gỡ lỗi OPDF với `pbuild debug` + `debug.pdr`
- [06_multi_form_res](examples/06_multi_form_res/project.ini) — Nhiều `.frm` & nhiều `.rc` với `{$R}` và `STRINGTABLE` tách block
- [07_lib_and_dll](examples/07_lib_and_dll/app/demo_app.pas) — Liên dự án tự động qua **`deps=`**: build & link `.o`, `.a`, copy `.dll` chỉ với 1 lệnh `pbuild run`
- [08_directives_and_desktop](examples/08_directives_and_desktop/desktop_app/desktop_app.pas) — Nhúng resource qua `{$R *.frm}`, `{$R *.rc}` (kể cả trong `.a` qua `deps=`) + icon mặc định `app_gui.ico` + `TIniFile`, `TRegistry`, `TMaskEdit`
- [09_canvas_and_editors](examples/09_canvas_and_editors/canvas_editors.pas) — Demo **GUI v0.6.0**: `TBitmap` (save/load BMP 24-bit), `TCanvas` cached GDI, `TValueListEditor`, `TStatusBar` đa panel, `TListView` + `TImageList`, `TProgressBar.Marquee`, `TCursor`, `TReplaceDialog`
- [10_task_manager](examples/10_task_manager/task_manager.pas) — **Windows Task Manager** hoàn chỉnh: tiến trình live cập nhật tại chỗ (CPU% delta, Memory Private, Disk I/O, Handles, Priority, End Task / End Process Tree, Suspend/Resume, Open File Location, 12 cột sắp xếp, CSV Export), 4 đồ thị real-time `TPaintBox` (CPU Total/Kernel/User, RAM, Disk, Network), Startup (HKCU/HKLM), Services (SCM + Start/Stop/Restart), và thông số hệ thống (`TValueListEditor`)
- [11_d2d_demo](examples/11_d2d_demo/gui_d2d_demo.pas) — Demo tăng tốc phần cứng/WARP Direct2D + DirectWrite (`gui.d2d`, `TD2DPaintBox`, nạp động `d2d1.dll`/`dwrite.dll` không tạo static import)
- [12_flatui_dashboard](examples/12_flatui_dashboard/flatui_dashboard.pas) — **Office 2019 Direct2D Studio**: `libcoreui.a` (`TUiThemeManager` 4 theme Office 2019, `TUiDockLayout`, `TUiSplitLayout`, `TUiGridLayout` theo trọng số cột, `TUiFlexLayout`, `TUiFormLayout`, `TUiKpiTile`) + `libflatui.a` (`TFlatRibbon`, `TFlatNavBar`, `TFlatBreadcrumb`, `TFlatStepper`, `TFlatSlider`, `TFlatExpander`, `TFlatStatusStrip`, `TFlatCard`, `TFlatToast`)
- [13_charts_2dui_demo](examples/13_charts_2dui_demo/charts_2dui_demo.pas) — Biểu đồ dữ liệu & Scene 2D Direct2D dùng `lib2dui.a` (`TLineChart`, `TBarChart`, `TPieChart` Donut, `TGaugeControl`, `TSparkline`, `TCanvas2DScene` Pan/Wheel Zoom/HitTest với viền bo & shadow đồng nhất trên nền Sáng/Tối)
- [14_gui_layouts_and_libinfo](examples/14_gui_layouts_and_libinfo/gui_layouts_libinfo.pas) — `TCardPanel`, `TCollapsiblePanel`, `TToolTip` Balloon, `TFlowPanel`/`TGridPanel`, `TColorDialog`/`TFontDialog` + chạy `libinfo --export-md` trực tiếp
- [15_win32_native_controls](examples/15_win32_native_controls/win32_native_controls.pas) — Controls Win32 ComCtl6 bổ sung trong `libgui.a` (`TSplitButton`, `TCommandLink`, `TIPAddressEdit`, `TComboBoxEx`, `TReBar`, `TPager`, `TEdit.TextHint`, `TButton.ElevationRequired`, `TPrintDialog`, `TPageSetupDialog`) kèm `TUiFormLayout` & `TUiScrollLayout`
- [16_frm_declarative_layout](examples/16_frm_declarative_layout/layout_form.frm) — **Form `.frm` không tọa độ cứng (`frm2pas v1.3.0`)**: phối hợp `TUiDockLayout` (`Dock=Top/Left/Bottom/Center`), `TUiFlexLayout` (`Flex`/`FixedSize`/`TUiSpacer`), `TUiGridLayout` (`ColumnSpecs`/`GridCol`/`ColSpan`) và `TUiFormLayout` (`FormLabel`/`AutoHeight`) tự đáp ứng theo DPI & kích thước cửa sổ
- [17_delphi7_vcl_wave1](examples/17_delphi7_vcl_wave1/delphi7_vcl_demo.pas) — **Delphi 7 VCL Đợt 1 (`libgui.a` 20 units)**: `TFrame` (`card_frame.frm` + `frm2pas v1.4.0`), `TDrawGrid` (`OnDrawCell`), `TColorBox`, `TApplicationEvents`, `TPrinter` (`gui.printers`) + `TPrinterSetupDialog`, `AcceptDropFiles`/`OnDropFiles`, `TListView.OwnerData` (10.000 dòng ảo), và `TBitmap`/`TImage` giải mã PNG/JPG/ICO qua WIC (`ole32.dll` nạp động)
- [18_libgui_full_gallery](examples/18_libgui_full_gallery/libgui_full_gallery.pas) — **Thư viện tổng hợp gần như toàn bộ component `libgui.a` (6 tab)**: Standard (`TLabel`..`TColorBox`, `TMaskEdit`), ComCtrls (`TProgressBar`..`TRichEdit`), Grids/Views (`TDrawGrid`, `TStringGrid`, `TValueListEditor`, `TTreeView`, `TListView.OwnerData`), Containers/Graphics (`TSplitter`, `TStackPanel`/`TFlowPanel`/`TGridPanel`, `TCardPanel`, `TCollapsiblePanel`, `TReBar`, `TPager`, `TPaintBox`, `TImage`, `TFrame`), Dialogs/Printer/Ini, Direct2D & Drag-Drop
- [19_coreui_full_studio](examples/19_coreui_full_studio/coreui_full_studio.pas) — **Studio tổng hợp toàn bộ `libcoreui.a`**: đầy đủ **8 preset theme** (`utLight`..`utOfficeWhite`), **8 bộ layout** (`Dock`/`Split`/`Stack`/`Flex`/`Grid`/`Wrap`/`Form`/`Scroll`), **9 đường cong Easing** (`TUiTween`, `TUiColorTween`) và **4 widgets** (`TUiSectionHeader`, `TUiDivider`, `TUiKpiTile`, `TUiEmptyState`)
- [20_rich_notepad_editor](examples/20_rich_notepad_editor/rich_notepad.pas) — Trình soạn thảo Notepad/WordPad dùng `TRichEdit`, `TMainMenu`, `TPopupMenu`, `TActionList`, `TToolBar`, `TFindDialog`/`TReplaceDialog`/`TFontDialog`/`TPrintDialog`/`TPrinterSetupDialog`, `TClipboard`, `AcceptDropFiles`
- [21_paint_and_image_studio](examples/21_paint_and_image_studio/paint_image_studio.pas) — Studio vẽ & xem ảnh WIC với `TBitmap`, `TCanvas`, `TPaintBox`, `TColorBox`, `TSpinEdit`, `TTrackBar`, `TRadioGroup`, `TScrollBox`, `TImage` (`Proportional`)
- [22_file_explorer_browser](examples/22_file_explorer_browser/file_explorer.pas) — Trình duyệt tệp với `TTreeView`, `TListView` sắp xếp theo cột, `TUiSplitLayout`, `TEdit.TextHint`, `TStatusBar`, `TToolTip` & `IO.Files.ListDirectory`
- [23_inventory_data_manager](examples/23_inventory_data_manager/inventory_manager.pas) — Quản lý kho hàng CRUD: `TStringGrid`, `TValueListEditor`, `TMaskEdit`, `TDateTimePicker`, `TSpinEdit`, `TUiFormLayout`, `TUiKpiTile`, `Data.Sqlite` (kèm fallback bộ nhớ)
- [24_animation_easing_playground](examples/24_animation_easing_playground/easing_playground.pas) — Phòng thí nghiệm Animation Direct2D vẽ đồ thị 9 hàm `TEasingKind`, `TUiTween`, `TUiColorTween`, `TTrackBar`
- [25_responsive_settings_wizard](examples/25_responsive_settings_wizard/settings_wizard.pas) — Cửa sổ Cấu hình đáp ứng: `TCollapsiblePanel`, `TCardPanel`, `TUiScrollLayout`, `TUiFormLayout`, `TUiWrapLayout`, `TFrame`, `THotKey`, `TIPAddressEdit`, `TLinkLabel`, `TCheckListBox`, `TMemIniFile`
- [26_calendar_scheduler_app](examples/26_calendar_scheduler_app/calendar_scheduler.pas) — Lịch & Lập lịch công việc: `TMonthCalendar`, `TDateTimePicker`, `TCheckListBox`, `TProgressBar`, `TDrawGrid` vẽ lịch tuần, `TUiEmptyState`, `TTrayIcon`, `TTimer`
- [27_custom_dashboard_frm_frames](examples/27_custom_dashboard_frm_frames/dashboard_frm_app.pas) — **Dashboard đa `.frm` không tọa độ cứng**: nhúng 2 `TFrame` tái sử dụng (`kpi_card_frame.frm`) vào `dashboard_main.frm` với `TUiGridLayout`, `TD2DPaintBox`, `TApplicationEvents` & 8 theme
- [28_flatui_wave2_studio](examples/28_flatui_wave2_studio/flatui_wave2_studio.pas) — **Studio `libflatui.a` Đợt 2 (5 units, 64 icons)**: `TFlatRibbon` (Quick Access Toolbar + `HoverHint`), `TFlatStatusStrip` (Office 2019 Zoom Slider), `TFlatTextBox`, `TFlatCheckBox` (3-state), `TFlatRadioButton`, `TFlatComboBox`, `TFlatSpinBox`, `TFlatSegmentedControl`, `TFlatColorSwatch`, `TFlatInfoBar`, `TFlatPopupMenu`, `TFlatChipBar`, `TFlatAvatar`, kèm tween `TFlatSwitch` & `TFlatTabBar`
- [29_flatui_data_studio](examples/29_flatui_data_studio/flatui_data_studio.pas) — **Studio `libflatui.a` Đợt 3 (`flat.lists`, 6 units)**: `TFlatDataGrid` (`fckBadge`/`fckProgress`/Sort/Filter/`LoadFromSqlite`), `TFlatListBox` (2 dòng + MultiSelect), `TFlatTreeView` (Expand/Collapse) phối hợp `TFrame` từ `detail_card_frame.frm` (`frm2pas v1.4.2`)
- [43_io_channels_atomics](examples/43_io_channels_atomics/main.pas) — **`IO.Channels` & `Sync.Atomics`**: đọc/ghi file theo offset + khóa tư vấn (`TryLock`/`Sync`/`Truncate`) và thao tác nguyên tử chuẩn C11 (`TAtomicInt32`, `CompareExchange`, `AtomicFence`)
- [44_security_gcm_kdf](examples/44_security_gcm_kdf/main.pas) — **Bảo mật hiện đại (`Security.{Random, Kdf, Gcm, Crypto}`)**: CSPRNG hệ điều hành, dẫn xuất khóa `PBKDF2`/`HKDF`, mã hóa xác thực `AES-256-GCM` (tự nhận phần cứng AES-NI/PCLMULQDQ), `SHA-384` & `THmac-SHA512`
- [tests\run_tests.ps1](tests/run_tests.ps1) — Bộ test ngôn ngữ & ARC stress 200K (`test_suite.pas`), GUI hash/GDI stress (`gui_stress.pas`), benchmark đa mức `-O0`..`-Oz` (`bench_suite.pas`) và `test_upstream_sync.pas`

---

## Bản quyền & Phát hành mã nguồn đóng

- Sản phẩm `.exe` / `.dll` của bạn biên dịch bằng SDK này cùng `librtl*.a`, `libstdlib.a`, `libgui.a` được phép phân phối **mã nguồn đóng / thương mại** mà không cần đính kèm mã nguồn Pascal của thư viện hệ thống.
- Nếu phân phối lại chính bộ công cụ SDK, giữ nguyên [NOTICE](NOTICE), [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt) và thư mục [LICENSES/](LICENSES/).
