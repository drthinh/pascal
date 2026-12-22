# Nhật ký Thay đổi Dự án (`CHANGELOG`)

| Mã tài liệu | Phiên bản | Ngày cập nhật | Trạng thái | Người phụ trách |
|---|---|---|---|---|
| **CHG-001** | `v1.4` | `2026-12-22` | Hoạt động | Nhóm SDK Blaise Win64 |

Mọi mốc thay đổi chính của kho **`blaise2`** được đánh số tuần tự theo mẫu **`CHG-YYYY-NNN`**, gắn kèm mã commit và kết quả kiểm chứng thực tế.

---

## Bảng tóm tắt

| Mã thay đổi | Ngày | Commit | Phạm vi chính | Kiểm chứng |
|---|---|---|---|---|
| **CHG-2026-013** | `2026-12-22` | *(hiện tại)* | Đồng bộ **Blaise `v0.17.0`** (31 commit `3624e9d8..a95836ec` → `blaise-master` `c4741f4d`, `IFACE_VERSION = 47`, Store-before-release, Runtime error 204, `REC_WEAKREF = 26`, `[Weak]` `for..in`, `ClassName`/`ClassType` trên `class of`, `UInt64` array constants); nâng cấp **`tools/opdebugger-master/` lên `v0.6.0`** (giải tham chiếu `[Weak]`, System V arg regs trên Windows, pending-event Win32 Debug API, giữ nguyên `pdr_disasm_x64`/`@arc`/`@heap`/`DumpArArchive`/DAP mở rộng); đóng gói **`blaise-migrate.exe`** (36 rule `MIG-*`) trong `build-release.ps1`; khai báo `BL-1007` (tắt mặc định) trong `blaise-guard.json`; sửa lỗi **Runtime error 204** khi teardown trong `libs/gui` (`GHwndVals` & `GTimers` → `array of Pointer` non-owning); mở rộng `test_upstream_sync.pas`; cập nhật `LOG-001`, `DOC-006`, `DOC-007`, `IDX-001` | `WIN64_RELEASE_BUILD_OK`, `pasfmt` 36/36, 5 SDK tests (`-O2` & `--debug`, 0 leak), `test_suite` / `gui_stress` / `pascal_ide` / `10_task_manager` 0 leak & 0 Error 204, `pdr v0.6.0` `[Weak]` OK |
| **CHG-2026-012** | `2026-12-20` | `c721a68` | Chuẩn hóa **nguyên tắc Native-First + Thin-Delphi-Facade**; bổ sung 3 unit native mới (`sys.messaging`, `win32.com`, `sys.rtti`) và **7 thin facade Delphi 10.4** (`System.Messaging`, `ComObj`/`System.Win.ComObj`, `TypInfo`/`System.TypInfo`, `System.Net.HttpClient`, `REST.Client`, `libdelphi.a` → **77 unit**); di chuyển `ui.widgets.pas` từ `coreui` (**3 unit**) sang `flatui` (**8 unit**); đổi tên **`lib2dui.a` → `libui2d.a`** và thêm 3 unit vẽ 2D (`ui2d.math`, `ui2d.canvas`, `ui2d.diagram` → **5 unit**); **gộp `libnet_mail.a` (8 unit) vào `libstdlib.a` (→ 121 unit)**, tổng cộng còn **10 archive**; cập nhật `build-release.ps1`, `ide.sdk.pas`, `frm2pas.pas` và thêm `sdk/tests/test_arch_and_delphi104.pas` | `SDK_REBUILD_OK`, `test_arch_and_delphi104` 33/33 (`-O2` & `--debug`, 0 lint/leak), `12_flatui_dashboard` & `13_charts_2dui_demo` PASS |
| **CHG-2026-011** | `2026-12-20` | `e563c48` | Triển khai **Đợt B & C** (5 unit clean-room không trùng upstream/`ui2d.charts`): `db.odbc` (`TOdbcConnection`, `TOdbcDataset` trên `odbc32.dll`, `libdb.a` → **6 unit**), `FmtBcd` & `Data.FmtBcd` (`TBcd` bọc `Numerics.Decimal`, `libdelphi.a` → **70 unit**), `Report.Pdf` (pure-Pascal PDF 1.4 writer, Base-14 fonts, bảng & xref), `Net.Rest` (`TRestClient`/`TRestResponse` trên `Net.Http.Client` + `Json.Parser`, `libstdlib.a` → **110 unit**); thêm `sdk/tests/test_wave_bc_libs.pas` | `SDK_REBUILD_OK`, `test_wave_bc_libs` 35/35 (`-O2` & `--debug`, 0 lint/leak) |
| **CHG-2026-010** | `2026-12-20` | `b4187b6` | Triển khai **Đợt A** (5 thư viện clean-room không trùng upstream): `Data.Uuid.V7` (`libstdlib.a` → 108 unit), `Data.Xlsx` (OOXML `.xlsx` trên `Compression.Zip` + `Xml.*`), `gui.imaging` (GDI+ PNG/JPEG/BMP/GIF/TIFF save/load/resize/crop/grayscale), `gui.tray` (`TTrayIcon`, `libgui.a` → 23 unit), `System.Threading` (`TTask`, `TParallel`, `libdelphi.a` → 68 unit); thêm `sdk/tests/test_wave_a_libs.pas` kiểm chứng cả 5 unit mới + `Uuid`/`Xml.*`/`IO.Process` sẵn có | `SDK_REBUILD_OK`, `test_wave_a_libs` (`-O2` & `--debug`) |
| **CHG-2026-009** | `2026-12-20` | `f68a640` / `8d9f844e` | Mở rộng bắt lỗi phần cứng (re-entrancy guard, `EIntOverflow`/`EMathError`/`EExternalException`, GUI error log); nâng cấp tab **Tệp & Đĩa** kiểu Windows Task Manager (biểu đồ tốc độ Đọc/Ghi + IOPS + Active % + Uptime, biểu đồ dung lượng dạng stacked bar); đồng bộ nút chỉ dùng icon (`TIconButton` 24×24) trên cả 6 tab; chuyển tìm khóa tệp về tab Tiến Trình; lập hệ thống tài liệu đánh số (`IDX-001`, `CHG-001`) | `SDK_REBUILD_OK`, `test_delphi2010_and_faults`, `10_task_manager --test`, `test_suite`, `gui_stress` |
| **CHG-2026-008** | `2026-12-20` | `6b1d783` / `448bc849` | Triển khai bảo vệ crash 3 tầng (`EAccessViolation` + VEH trampoline + `WinControlWndProc` `try..except`); thêm **24 unit clean-room Delphi 2010+** (`libdelphi.a` 43 → **67 unit**); nâng cấp `10_task_manager` (nút `38×34`, sửa pin-to-top, thêm Group, thêm cột Uptime, sửa `FindFileLocks`, song ngữ EN/VI, đổi `"Blaise Pascal"`) | `SDK_REBUILD_OK`, `test_delphi2010_and_faults` 44/44 (`-O2` & `--debug`), `pbuild test`, `test_suite`, `gui_stress` |
| **CHG-2026-007** | `2026-12-20` | `5b8c737` | Gỡ tab System rời rạc → thẻ tổng quan 3 cột trong tab Performance; thiết kế lại hộp thoại About (`TAboutDialog`); bổ sung Mục 5 (lộ trình Delphi 2010) & Mục 6 (phân tích crash `0xC0000005`) vào `DOC-006` | `pbuild test --force`, `pre-commit` PASS |
| **CHG-2026-006** | `2026-12-19` | `91cf652` | Sửa crash tab Network (`Fn := TGetExtendedTcpTableFn(PFn)`), sửa thứ tự byte cổng TCP, tải 14 MIT Tabler Icons, thêm `RefreshUI()` tại chỗ EN/VI | `pbuild test --force` PASS |
| **CHG-2026-005** | `2026-12-19` | `d7c36fd` | Dọn lint `LINT-004`/`LINT-009` trong `stdlib_ext`; tối ưu `_ClassRelease` single-thread & stack UTF-16 `WideZBuf`; sửa ví dụ `37`/`41`, thêm ví dụ `43`/`44` | `run_tests.ps1` 9/9 PASS, `test_upstream_sync` 0 leak |
| **CHG-2026-004** | `2026-12-19` | `48c97e3` | Đóng gói 29 unit `Security`/`TLS 1.3`/`X.509` từ upstream vào `libstdlib.a` (nâng lên **106 unit**) | `SDK_REBUILD_OK`, `test_suite` 0 leak |
| **CHG-2026-003** | `2026-12-19` | `c0fb7e4` | Dọn `build/` thành `build/{seed,release,tmp}`; đóng gói `blaise-guard.exe` & `pbuild lint --full`; làm phẳng 8 helper `_Plat_Fs*`; tạo `LOG-001` & `test_upstream_sync.pas` | `test_upstream_sync` 0 leak |
| **CHG-2026-002** | `2026-12-19` | `6f95c75` | Merge 168 commit upstream `graemeg/blaise` (`faaf9818` → `3624e9d8`) vào `blaise-master` (`win64-opt`), nâng `IFACE_VERSION = 46`, xử lý 13 conflict | `build-release` + `pasfmt` 36/36 + `test_suite` / `gui_stress` 0 leak |
| **CHG-2026-001** | `2026-12-18` | `1b9ceb2` / `9d4c92b` / `3467dce` | Tái cấu trúc `blaise2`, chuyển `blaise-master` thành Git submodule (`win64-opt`), thêm `sync-upstream-blaise.ps1`, dọn `libs/` (`ui2d`, `delphi`, `stdlib_ext`), ghi quy trình `OPS-001` | `build-release` + `test_suite` 0 leak |

---

## Chi tiết `CHG-2026-009` (`2026-12-20`)

### 1. Mở rộng bắt lỗi ứng dụng (`runtime` + `stdlib` + `gui`)
- **`runtime.exc.pas`**: thêm cờ `threadvar g_in_hw_fault`, hàm `_TryEnterHwFault` / `_LeaveHwFault` chống đệ quy lỗi phần cứng, reset `g_in_hw_fault := 0` trong `_Raise` trước `_blaise_longjmp`.
- **`sysutils.pas`**: thêm lớp ngoại lệ `EIntOverflow`, `EMathError`, `EExternalException`; ánh xạ đủ các mã `$C0000005`, `$C0000094`, `$C0000095`, `$C000008C`, `$C000008D..$C0000093`, `$C000001D`.
- **`runtime.start.windows.pas`**: kiểm tra `_TryEnterHwFault() <> 0` trước khi chuyển hướng `CONTEXT^.Rip` sang `_HardwareFaultTrampoline`.
- **`gui.forms.pas`**: thêm `AppendGuiErrorLog` ghi log có dấu thời gian ra `%TEMP%\blaise_gui_errors.log` trong `TApplication.HandleException` (bọc `try..except` an toàn, không bao giờ ném lỗi thứ cấp).

### 2. Nâng cấp `sdk/examples/10_task_manager`
- Tải thêm **9 MIT Tabler Icons** (`114..122` trong `app.rc`: Play, Stop, Restart, Up, Browse, Scan, Delete, Rename, Move).
- Tách `TIconButton` + `MakeIconBtn` sang `task_ui.pas` dùng chung cho mọi tab; toàn bộ nút trên cả 6 tab chuyển sang **icon-only (`38×34`, icon 24×24)** kèm tooltip song ngữ EN/VI.
- Mở rộng `task_winapi.pas` trả về `TDiskIoSnapshot` (Read KB/s, Write KB/s, Read IOPS, Write IOPS).
- Thiết kế lại `task_disk.pas` giống tab Disk của Windows Task Manager: biểu đồ tốc độ Đọc/Ghi 60s + IOPS + Active % + Uptime; biểu đồ dung lượng dạng **horizontal stacked bar** Top-6 + Khác kèm chú giải; bỏ panel khóa tệp khỏi tab Đĩa và giao việc tìm/kết thúc tiến trình giữ tệp cho nút tìm khóa trên tab **Tiến Trình** (hỗ trợ chọn file bất kỳ qua `TOpenDialog` và xác nhận kết thúc tiến trình giữ tệp).

### 3. Hệ thống tài liệu đánh số khoa học
- Tạo [DOCS_INDEX.md](DOCS_INDEX.md) (**`IDX-001`**) và [CHANGELOG.md](CHANGELOG.md) (**`CHG-001`**).
- Gắn bảng kiểm soát tài liệu chuẩn cho **`OPS-001`** (`PROJECT_RESTRUCTURE.md`), **`LOG-001`** (`UPSTREAM_SYNC_LOG.md`) và **`DOC-006`** (`DELPHI_MIGRATION_GUIDE.md`).
- Bổ sung ghi chú bản quyền clean-room (phân biệt tên API/interface công khai vs mã nguồn có bản quyền) vào **`DOC-006`**.
