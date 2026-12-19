# Ghi nhớ thay đổi cấu trúc thư mục dự án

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
