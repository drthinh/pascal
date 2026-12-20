# Hồ sơ build riêng cho Windows x86-64 (`WIN64_ONLY`)

Thư mục `scripts\win64\` tách biệt quy trình đóng gói bản phân phối **Pascal Windows x64 SDK** ra khỏi các target đa nền tảng (Linux, FreeBSD, macOS arm64) trong `blaise-master`:

- `win64-excluded-units.txt`: Danh sách các unit của target ARM64 / ELF / Mach-O / Linux / FreeBSD **không được phép** xuất hiện trong `--unit-cache` hoặc `--rtl-cache` khi build `pascal.exe` với cờ `-d WIN64_ONLY`.
- `build-release.ps1`: Script build toàn bộ SDK `build\release\pascal-win64\` + `pascal-win64.zip` + `.sha256` bằng profile Win64-only (`-d WIN64_ONLY -Oz` cho `pascal.exe` và `-Oz` tối đa hóa giảm dung lượng cho toàn bộ công cụ, debugger `pdr`/`pdr-dap`/`opdf_dump`, IDE `pascal_ide.exe`, và các thư viện `.a`).
- `rebuild-sdk-win64.ps1`: Script build lại toàn bộ archive `.a` (Release + Debug tùy chọn).
- `sync-upstream-blaise.ps1`: Script đồng bộ bản vá ngôn ngữ mới từ `https://github.com/graemeg/blaise` vào submodule `blaise-master`.

## Lệnh sử dụng

```powershell
# Build & kiểm tra toàn bộ bản release tối ưu kích thước (-d WIN64_ONLY -Oz)
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\build-release.ps1

# Kiểm tra các commit mới từ upstream graemeg/blaise
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -DryRun
```
