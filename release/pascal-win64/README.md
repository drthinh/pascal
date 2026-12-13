# Pascal Windows x64 SDK (Source-Free Release)

**Tác giả SDK & Thư viện Win32 mở rộng**: **Nguyễn Đức Thịnh** (`dr.nguyenducthinh@gmail.com`)  
**Nền tảng trình biên dịch**: **Blaise Object Pascal** — Copyright (c) 2026 Graeme Geldenhuys (Apache-2.0)

Bộ công cụ phát triển **Object Pascal gốc chuyên biệt cho Windows x64 (`windows-x86_64`)** — biên dịch với `-d WIN64_ONLY -Oz` (tối ưu kích thước tối đa), phân phối hoàn toàn dưới dạng nhị phân & thư viện biên dịch sẵn (`.a`), biên dịch trực tiếp ra `.exe`, `.dll`, `.o`, `.a` bằng linker PE tích hợp; đi kèm **`pascal_ide.exe`** (IDE Pascal gọn nhẹ dùng `libgui.a` + `Scintilla.dll`/`Lexilla.dll` x64, song ngữ Anh/Việt, kiểm lỗi real-time `--check`, nhảy định nghĩa/tham chiếu, gợi ý code, xem trước `.frm` và gỡ lỗi OPDF trực quan), hỗ trợ đa Form `.frm`, đa Resource `.rc`/`.res`, chỉ thị chuẩn **`{$APPTYPE GUI|CONSOLE}`** & **`{$R ...}`**, icon riêng cho từng công cụ CLI + **icon mặc định theo ngữ cảnh** (`bin\assets\app_gui.ico` cho GUI, `bin\assets\app_console.ico` cho Console), bộ tối ưu `-O0`..`-O3` / `-Os` / `-Oz`, **`pbuild v2.0.0`** (`deps=` và build tăng dần), bộ kiểm thử & benchmark `tests\`, tra cứu thư viện không mã nguồn (`libinfo.exe`), và gỡ lỗi OPDF (`pdr.exe` / `pdr-dap.exe` / `opdf_dump.exe`).

> **Kiến trúc hỗ trợ**: Windows 64-bit (`windows-x86_64`).

---

## Tài liệu chi tiết (Tiếng Việt)

1. [**Hướng dẫn Ngôn ngữ Blaise Object Pascal (`docs/LANGUAGE_GUIDE.md`)**](docs/LANGUAGE_GUIDE.md) — Kiểu dữ liệu, chuỗi 0-based UTF-8, ARC + `[Weak]`, OOP, Generics, Closures, chỉ thị `{$APPTYPE}` / `{$R}` / `{$EMBED}` và lý do chọn `.frm`.
2. [**Cẩm nang Chuyển đổi từ Delphi 7 (`docs/DELPHI_MIGRATION_GUIDE.md`)**](docs/DELPHI_MIGRATION_GUIDE.md) — Bảng đối chiếu chi tiết, 5 lỗi hay gặp, 3 khuyến nghị chuẩn khi dựng/port dự án và `ClassicPascalTypes`.
3. [**Hướng dẫn Công cụ & `pbuild.exe v2.0.0` (`docs/TOOLS_AND_PBUILD_GUIDE.md`)**](docs/TOOLS_AND_PBUILD_GUIDE.md) — Chi tiết `-O0`..`-O3`/`-Os`/`-Oz`, `deps=`, build tăng dần, `.o`/`.a`/`.dll`, `libinfo`, và phân biệt `pdr` / `pdr-dap` / `opdf_dump`.
4. [**Tham chiếu Thư viện `libgui.a v0.6.0` & `libstdlib.a` (`docs/GUI_AND_STDLIB_REFERENCE.md`)**](docs/GUI_AND_STDLIB_REFERENCE.md) — Toàn bộ 19 unit GUI (bao gồm `gui.d2d` Direct2D + DirectWrite nạp động, `TBitmap`, `TValueListEditor`, `TCursor`, `TCanvas` cache, O(1) HWND map...) và 64 unit Stdlib.

---

## Bắt đầu nhanh (Quick Start)

```powershell
# 0. Mở Blaise Pascal IDE (Windows x64) hoặc chạy tự kiểm thử IDE
bin\pascal_ide.exe
bin\pascal_ide.exe --test

# 1. Build và kiểm thử toàn bộ 10 dự án mẫu (kể cả chuỗi deps= và Task Manager)
powershell -NoProfile -ExecutionPolicy Bypass -File examples\build_all.ps1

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

## Danh sách 11 Dự án mẫu trong `examples\` & Kiểm thử trong `tests\`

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
- [tests\run_tests.ps1](tests/run_tests.ps1) — Bộ test ngôn ngữ & ARC stress 200K (`test_suite.pas`), GUI hash/GDI stress (`gui_stress.pas`) và benchmark đa mức `-O0`..`-Oz` (`bench_suite.pas`)

---

## Bản quyền & Phát hành mã nguồn đóng

- Sản phẩm `.exe` / `.dll` của bạn biên dịch bằng SDK này cùng `librtl*.a`, `libstdlib.a`, `libgui.a` được phép phân phối **mã nguồn đóng / thương mại** mà không cần đính kèm mã nguồn Pascal của thư viện hệ thống.
- Nếu phân phối lại chính bộ công cụ SDK, giữ nguyên [NOTICE](NOTICE), [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt) và thư mục [LICENSES/](LICENSES/).
