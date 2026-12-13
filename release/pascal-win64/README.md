# Pascal Windows x64 SDK (Source-Free Release, `-d WIN64_ONLY -Oz`)

**Tác giả SDK, Thư viện Win32/Direct2D & Công cụ**: **Nguyễn Đức Thịnh** (`dr.nguyenducthinh@gmail.com`)  
**Nền tảng trình biên dịch**: **Blaise Object Pascal** (`v0.17.0-SNAPSHOT`) — Copyright (c) 2026 Graeme Geldenhuys (`Apache-2.0`)

Bộ phát triển **Object Pascal chuyên biệt cho Windows x64 (`windows-x86_64`)** — chỉ tích hợp backend, assembler, linker PE và runtime cho Windows x86-64 (`-d WIN64_ONLY`), toàn bộ nhị phân biên dịch bằng `-Oz` (tối ưu kích thước tối đa).

## Thành phần trong gói

### `bin\` (Công cụ dòng lệnh, Debugger, IDE & DLL)
- `pascal.exe` — Trình biên dịch Native Windows x86-64 (`-d WIN64_ONLY -Oz`), hỗ trợ `-O0`..`-O3`, `-Os`/`-Oz`, `--gui`, `--debug`, `--debug-opdf`, `--emit-xref`, `--emit-tokens`, `--diagnostics=json`.
- `pascal_ide.exe` + `Scintilla.dll` + `Lexilla.dll` — IDE viết bằng `libgui.a` + Scintilla/Lexilla (đa ngôn ngữ Anh/Việt, sáng/tối, GoDef, Find Usages, Autocomplete, `.frm` preview, DAP debug).
- `pbuild.exe` — Công cụ quản lý dự án & build tăng dần (`project.ini`, hỗ trợ `--tiny`/`-Oz`, `--minimal`/`-Os`, `--release`, `--fast`, `--debug`).
- `libinfo.exe` — Tra cứu API unit/class/hàm bên trong thư viện `.a` không cần mã nguồn.
- `frm2pas.exe` — Chuyển đổi thiết kế form `.frm` thành mã Pascal `libgui`.
- `rcc.exe` — Trình biên dịch Win32 Resource (`.rc` -> `.res`).
- `pdr.exe`, `pdr-dap.exe`, `opdf_dump.exe` — Bộ công cụ gỡ lỗi & kiểm tra OPDF biên dịch mới bằng `-Oz` (đã sửa lỗi pipe Win32 trong `pdr-dap.exe`).
- `blaise.cfg` & `assets\*.ico` — Cấu hình liên kết sẵn tới `../lib/*.a` và biểu tượng mặc định.

### `lib\` (5 thư viện tĩnh tiền biên dịch)
- `librtl_start.a` / `librtl_start_min.a` — Startup RTL chuẩn và tối giản (`-Oz`/`-Os`/`--minimal-startup`).
- `librtl.a` (23 units) — Runtime x64 tối ưu SSE2 (`memcpy`/`memset`/`memcmp`, `_StringPos`), tiền tố `UInt64` cho `SameText`, fast-path ARC đơn luồng (`GArcMultiThreaded`), và tối ưu khung `try..finally`.
- `libstdlib.a` (64 units) — Thư viện chuẩn (`SysUtils`, `Classes`, `Streams`, `Generics.Collections`, `Json.*`, `Net.*`, ...).
- `libgui.a` (19 units) — Giao diện Win32 native (`ComCtl6`, HiDPI) kèm `gui.d2d` (Direct2D + DirectWrite nạp động `d2d1.dll`/`dwrite.dll`, không tạo import tĩnh).