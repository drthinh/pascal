# Ghi nhớ thay đổi cấu trúc thư mục dự án

| Mã tài liệu | Phiên bản | Ngày cập nhật | Trạng thái | Người phụ trách |
|---|---|---|---|---|
| **OPS-001** | `v1.1` | `2026-12-20` | Bắt buộc tuân thủ | Nhóm SDK Blaise Win64 |

## Mục đích

Tổ chức lại cây thư mục gốc của kho `blaise2` để phân chia rõ ràng vai trò các phân hệ: thư viện vào `libs/`, công cụ vào `tools/`, tập lệnh build vào `scripts/`, và bản xuất ra release vào `build/release/`.

## Cấu trúc trước vs sau

| Vị trí trước | Vị trí sau | Ghi chú |
|---|---|---|
| `db/` | `libs/db/` | Tầng dữ liệu (TMemDataset, TSqliteDataset, …) |
| `delphi_compat/` | `libs/delphi_compat/` | Tương thích Delphi 7 / Delphi 2010/XE |
| `gui/` | `libs/gui/` | Nền tảng GUI Win32 + Direct2D |
| `ui_libs/2dui/` | `libs/2dui/` | Đồ họa & biểu đồ Direct2D |
| `ui_libs/coreui/` | `libs/coreui/` | Layout đáp ứng & widget nền tảng |
| `ui_libs/flatui/` | `libs/flatui/` | Component Direct2D phong cách Office 2019 |
| `new_ide/` | `tools/ide/` | Đổi tên + đưa vào `tools/` (IDE Pascal Win64) |
| `opdebugger-master/` | `tools/opdebugger-master/` | Bộ gỡ lỗi OPDF (pdr, pdr-dap, opdf_dump) |
| `release/` | `build/release/` | Bản xuất ra Win64 (pascal-win64.zip, bin, lib, docs…) |
| `win64/` | `scripts/win64/` | Tập lệnh build release Win64 |

Thư mục `ui_libs/` đã bị xóa sau khi các thư viện con được đưa vào `libs/`.

## Cây thư mục gốc sau thay đổi

```
blaise2/
├── blaise-master/       Nguồn compiler & RTL (upstream Blaise)
├── build/
│   └── release/         Bản xuất ra Win64 (pascal-win64.zip, bin, lib, docs…)
├── libs/
│   ├── 2dui/
│   ├── coreui/
│   ├── db/
│   ├── delphi_compat/
│   ├── flatui/
│   └── gui/
├── scripts/
│   ├── git-hooks/
│   ├── install-git-hooks.ps1
│   └── win64/           build-release.ps1 (tập lệnh build release)
├── sdk/                 SDK docs, examples, tests
└── tools/
    ├── frm2pas/
    ├── ide/             IDE Pascal Win64 (pascal_ide.exe)
    ├── libinfo/
    ├── opdebugger-master/
    ├── pasfmt/
    ├── pbuild/
    └── rcc/
```

## Các file cấu hình & tham chiếu đã được cập nhật

| File | Thay đổi chính |
|---|---|
| `.gitignore` | `new_ide/pascal_ide/*` → `tools/ide/pascal_ide/*`; `release/pascal-win64/*` → `build/release/pascal-win64/*`; `gui/examples/*.exe` → `libs/gui/examples/*.exe`; thêm `build/release/pascal-win64/pascal_ide.ini` |
| `scripts/git-hooks/pre-commit` | Cập nhật exclude path (`opdebugger-master` → `tools/opdebugger-master`, `new_ide/*` → `tools/ide/*`) và `UP_ARGS` cho `gui`, `ui_libs/*`, `db`, `new_ide/pascal_ide` |
| `scripts/win64/build-release.ps1` | Đường dẫn `gui`, `opdebugger-master`, `new_ide/pascal_ide`, `new_ide/wscite`, `new_ide/scintilla`, `release/pascal-win64` |
| `blaise-master/scripts/rebuild-sdk-win64.ps1` | `ui_libs` → `libs`; `db` → `libs/db`; `delphi_compat` → `libs/delphi_compat` |
| `sdk/docs/CODING_STYLE.md` | Danh sách thư mục `pasfmt --check` (gui/ui_libs/db/new_ide → libs/…, tools/ide/pascal_ide) |
| `build/release/pascal-win64/docs/CODING_STYLE.md` | Cập nhật giống file trên |
| `tools/pasfmt/src/pasfmt.pas` | Exclude path `opdebugger-master` → `tools/opdebugger-master` |

## Cập nhật từ thư mục `tmp` (đã xóa)

Nội dung `tmp/tools/{frm2pas, ide, libinfo, opdebugger-master, pasfmt, pbuild, rcc}` đã được đồng bộ vào các thư mục tool tương ứng ở vị trí mới. Sau đó thư mục `tmp` đã bị xóa hoàn toàn.

## Build kiểm thử

- Tất cả 5 tool từ `tmp` (`frm2pas`, `libinfo`, `pasfmt`, `pbuild`, `rcc`) đã được compile lại thành công không lỗi.
- `pascal_ide` đã được build lại bằng `pbuild build --tiny --force` tại `tools/ide/pascal_ide/bin/pascal_ide.exe` (1,7 MB), cùng copy asset `Scintilla.dll`, `Lexilla.dll`.

## Commit

Tất cả thay đổi đã được commit vào nhánh `master`:

```
80c1611 refactor: reorganize project layout under libs/tools/build/scripts
```

## Lưu ý khi phát triển tiếp

- Khi viết script mới, hãy dùng đường dẫn tương đối theo gốc repo (`libs/gui`, `tools/ide/pascal_ide`, `build/release`, `scripts/win64`) thay theo cấu trúc cũ (`gui`, `new_ide`, `release`, `win64`).
- Các thư viện static trong `build/release/pascal-win64/lib\` được khai báo trong `blaise.cfg` qua các dòng `lib=…` và liên kết vào mọi dự án compile bằng `pascal.exe`. Chỉ các unit thực sự được `uses` (và phụ thuộc transitively) mới được kéo vào `.exe` cuối cùng, do đó việc có nhiều file `.a` trong `lib\` không làm tăng đáng kể kích thước bản build nếu không dùng.

---

## Đợt 2: Dọn đường dẫn, tách `build/` → `packaging/`, tách `libs/stdlib_ext/` và submodule hóa `blaise-master` (`1b9ceb2`)

| Thay đổi | Chi tiết |
|---|---|
| `build/{assets,LICENSES,NOTICE,THIRD_PARTY_NOTICES.txt,blaise.cfg}` → `packaging/` | Tách tài nguyên nguồn phục vụ đóng gói ra khỏi thư mục sản phẩm `build/`. |
| Untrack `build/` và `*.res` | Xóa khỏi Git tracking (giữ nguyên file cục bộ trên đĩa), thêm `build/` và `*.res` vào `.gitignore`, xóa `build-release3.log` và `app.res`. |
| `blaise-master/scripts/rebuild-sdk-win64.ps1` → `scripts/win64/rebuild-sdk-win64.ps1` | Đưa script build SDK ra khỏi cây upstream; bỏ toàn bộ đường dẫn cứng `D:\projects\pascal\blaise\...`. |
| 16 unit stdlib tự viết → `libs/stdlib_ext/src/` | Tách `cli.args`, `config.env`, `config.ini`, `data.binary`, `data.csv`, `data.sqlite`, `encoding.hex`, `encoding.url`, `log.logger`, `net.tls.schannel`, `sync.threadpool`, `text.html`, `text.template`, `time.stopwatch`, `win32.paths`, `win32.registry` khỏi `blaise-master/stdlib/`. |
| `blaise-master/` → Git submodule | Neo tại commit gốc upstream **`faaf9818`** (`https://github.com/graemeg/blaise.git`), chuẩn hóa LF, commit toàn bộ **51 file sửa + 5 file mới** lên nhánh `win64-opt` (`2c4eca17`), bật `rerere.enabled=true`, khai báo `.gitmodules`. |
| Thêm `scripts/win64/sync-upstream-blaise.ps1` | Script 1 lệnh để kiểm tra/merge/rebase bản vá mới từ `upstream/master`. |
| Sửa đường dẫn sót & tài liệu | Cập nhật `build-release.ps1`, `rebuild-sdk-win64.ps1`, `scripts/git-hooks/pre-commit`, `tools/ide/pascal_ide/build.bat`, `ide.sdk.pas`, `run_pasfmt_tests.ps1`, `libinfo.explain.pas`, `ERROR_CATALOG.md`, `errors.html`, `CODING_STYLE.md`, `LANGUAGE_GUIDE.md`, `scripts/win64/README.md`, `packaging/blaise.cfg`. |

### Đợt 2b: Chuẩn hóa thư mục `libs/`
- Xóa bản trùng `libs/gui/examples/` và `libs/gui/assets/` (ví dụ nằm ở `sdk/examples/`, icon ở `packaging/assets/`).
- Đổi tên thư mục `libs/2dui/` → `libs/ui2d/` và `libs/delphi_compat/` → `libs/delphi/` (giữ nguyên tên archive `lib2dui.a` và `libdelphi.a` để tương thích 100%).
- Ghi chú rõ vai trò phân biệt giữa `gui.inifiles`/`gui.registry` (API VCL có trạng thái) và `Config.Ini`/`Win32.Registry` trong `libs/stdlib_ext/` (API console gọn nhẹ).

### Đợt 2c: Tổ chức gọn `build/`, đóng gói `blaise-guard.exe`, và nhật ký đồng bộ upstream
- Chuẩn hóa thư mục cục bộ `build/` chỉ còn đúng 3 thư mục: `build/seed/` (`pascal.exe`, `rcc.exe`), `build/release/` (`pascal-win64/`, `pascal-win64.zip`), `build/tmp/`.
- Đóng gói `blaise-guard.exe` + `blaise-guard.json` (ở gốc `blaise2`, không sửa `blaise-master/`) và tích hợp vào `pbuild lint --full`.
- Ghi nhận lịch sử tiếp nhận tính năng upstream tại `UPSTREAM_SYNC_LOG.md` và test kiểm chứng tại `sdk/tests/test_upstream_sync.pas`.

---

## Quy trình bắt buộc khi cập nhật upstream `graemeg/blaise`

Tất cả các lần thao tác và cập nhật sau này **phải tuân thủ nghiêm ngặt** quy tắc và các bước dưới đây:

### A. Quy tắc kiến trúc bắt buộc
1. **Không thêm script SDK hoặc unit stdlib tự viết vào `blaise-master/`**:
   - Script build/đóng gói SDK đặt tại `scripts/win64/`.
   - Unit thư viện mở rộng mới đặt tại `libs/stdlib_ext/src/` (và khai báo trong `scripts/win64/rebuild-sdk-win64.ps1`).
2. **Cô lập chỉnh sửa trong `blaise-master/`**:
   - Ưu tiên đặt tính năng mới ở unit riêng (theo mẫu `uLint.pas`, `blaise.codegen.native.x86_64.opt.pas`, `runtime.start.minimal.windows.pas`).
   - Khi buộc phải sửa file upstream, giữ thay đổi gọn và bọc `{$IFDEF WIN64_ONLY}` khi có thể.
3. **Giữ chuẩn Git trong submodule `blaise-master/`**:
   - Giữ `core.autocrlf = false` (dùng **LF** đồng nhất với upstream để không phát sinh conflict giả CRLF/LF).
   - Giữ `rerere.enabled = true` để tự nhớ cách giải quyết conflict lặp lại.
   - Không commit trực tiếp lên nhánh `master` của `upstream`; mọi tùy biến chỉ nằm trên nhánh `win64-opt`.

### B. 5 bước bắt buộc mỗi lần đồng bộ upstream
1. **Xem trước commit mới (chế độ chỉ đọc)**:
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -DryRun
   ```
2. **Kiểm tra danh sách file giao nhau (dễ phát sinh conflict)** trước khi merge:
   ```powershell
   $ours = git -C blaise-master diff --name-only $(git -C blaise-master merge-base HEAD upstream/master)..HEAD
   $ups  = git -C blaise-master diff --name-only $(git -C blaise-master merge-base HEAD upstream/master)..upstream/master
   $ours | Where-Object { $ups -contains $_ } | Sort-Object
   ```
3. **Áp dụng đồng bộ** (khuyên dùng **merge** vì tần suất cập nhật cao; chỉ dùng `-Rebase` khi cần giữ chuỗi commit tuyến tính):
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -Apply
   # (hoặc thêm -Rebase nếu muốn rebase win64-opt lên đỉnh upstream/master)
   ```
   Khi có conflict, giải quyết cẩn thận sao cho **giữ nguyên các tối ưu Win64** (`WIN64_ONLY`, `-Oz`, SSE2 strings, Zero-cost EH, PDB/OPDF, `uLint`) đồng thời tiếp nhận đầy đủ bản vá ngôn ngữ mới từ upstream.
4. **Cổng kiểm chứng bắt buộc** (không commit con trỏ submodule khi chưa qua cổng này):
   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\build-release.ps1
   powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\pasfmt\tests\run_pasfmt_tests.ps1
   powershell -NoProfile -ExecutionPolicy Bypass -File .\build\release\pascal-win64\tests\run_tests.ps1 -SkipUpstream -SkipCompiler
   ```
5. **Ghi nhận con trỏ submodule ở repo `blaise2`** (và đẩy lên fork cá nhân nếu đã cấu hình `origin`):
   ```powershell
   git add blaise-master
   git commit -m "chore(compiler): sync upstream blaise fixes"
   # Tùy chọn nếu đã có remote 'origin' (fork riêng trên GitHub):
   # git -C blaise-master push origin win64-opt
   ```
