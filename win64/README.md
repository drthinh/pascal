# Hồ sơ build riêng cho Windows x86-64 (`WIN64_ONLY`)

Thư mục `win64\` tách biệt quy trình đóng gói bản phân phối **Pascal Windows x64 SDK** ra khỏi các target đa nền tảng (Linux, FreeBSD, macOS arm64) trong `blaise-master`:

- `win64-excluded-units.txt`: Danh sách các unit của target ARM64 / ELF / Mach-O / Linux / FreeBSD **không được phép** xuất hiện trong `--unit-cache` hoặc `--rtl-cache` khi build `pascal.exe` với cờ `-d WIN64_ONLY`.
- `build-release.ps1`: Script build toàn bộ SDK `release\pascal-win64\` + `pascal-win64.zip` + `.sha256` bằng profile Win64-only (`-d WIN64_ONLY -Oz` cho `pascal.exe` và `-Oz` tối đa hóa giảm dung lượng cho toàn bộ công cụ, debugger `pdr`/`pdr-dap`/`opdf_dump`, IDE `pascal_ide.exe`, và 5 thư viện `.a`).

## Lệnh sử dụng

```powershell
# Build & kiểm tra toàn bộ bản release tối ưu kích thước (-d WIN64_ONLY -Oz)
powershell -NoProfile -ExecutionPolicy Bypass -File .\win64\build-release.ps1

# Kiểm tra self-host fixpoint 3 giai đoạn trên cấu hình Win64-only
powershell -NoProfile -ExecutionPolicy Bypass -File .\blaise-master\scripts\fixpoint-win64.ps1
```
