# Danh mục Kiểm soát Tài liệu Dự án (`DOCS_INDEX`)

| Mã tài liệu | Phiên bản | Ngày cập nhật | Trạng thái | Người phụ trách |
|---|---|---|---|---|
| **IDX-001** | `v1.4` | `2026-12-22` | Hoạt động | Nhóm SDK Blaise Win64 |

Tài liệu này quản lý tập trung toàn bộ hồ sơ kỹ thuật, quy trình vận hành và nhật ký thay đổi của kho mã nguồn **`blaise2`** theo mã định danh thống nhất.

## Quy ước đánh mã
- **`IDX-NNN`**: Danh mục kiểm soát tài liệu gốc.
- **`OPS-NNN`**: Quy trình vận hành bắt buộc (restructure, đồng bộ upstream, đóng gói).
- **`LOG-NNN`**: Nhật ký đồng bộ và đối chiếu upstream định kỳ.
- **`CHG-NNN`**: Nhật ký thay đổi tổng hợp (mỗi mục đánh số **`CHG-YYYY-NNN`**).
- **`DOC-NNN`**: Tài liệu kỹ thuật, kiến trúc và hướng dẫn sử dụng SDK (`sdk/docs/`).

---

## Bảng đăng ký tài liệu

| Mã | Tài liệu | Phiên bản | Ngày cập nhật | Nội dung chính |
|---|---|---|---|---|
| **IDX-001** | [DOCS_INDEX.md](DOCS_INDEX.md) | `v1.4` | `2026-12-22` | Danh mục & quy ước kiểm soát tài liệu dự án |
| **CHG-001** | [CHANGELOG.md](CHANGELOG.md) | `v1.4` | `2026-12-22` | Nhật ký thay đổi có đánh số (`CHG-2026-001`..`CHG-2026-013`) |
| **OPS-001** | [PROJECT_RESTRUCTURE.md](PROJECT_RESTRUCTURE.md) | `v1.1` | `2026-12-20` | Cấu trúc repo `blaise2` & quy trình bắt buộc khi sync `graemeg/blaise` |
| **LOG-001** | [UPSTREAM_SYNC_LOG.md](UPSTREAM_SYNC_LOG.md) | `v1.3` | `2026-12-22` | Nhật ký các đợt đồng bộ upstream (Đợt #1 & Đợt #2 `v0.17.0`), `opdebugger v0.6.0` & `libs/gui` |
| **DOC-001** | [sdk/docs/PROJECT_OVERVIEW.md](sdk/docs/PROJECT_OVERVIEW.md) | `v1.0` | — | Tổng quan SDK Pascal Windows x64 |
| **DOC-002** | [sdk/docs/ARCHITECTURE_AND_DESIGN.md](sdk/docs/ARCHITECTURE_AND_DESIGN.md) | `v1.0` | — | Kiến trúc trình biên dịch, runtime, GUI & DB |
| **DOC-003** | [sdk/docs/LANGUAGE_GUIDE.md](sdk/docs/LANGUAGE_GUIDE.md) | `v1.0` | — | Hướng dẫn ngôn ngữ Object Pascal (Blaise) |
| **DOC-004** | [sdk/docs/RUNTIME_STDLIB_GUI_USER_GUIDE.md](sdk/docs/RUNTIME_STDLIB_GUI_USER_GUIDE.md) | `v1.0` | — | Hướng dẫn sử dụng Runtime, Stdlib & GUI |
| **DOC-005** | [sdk/docs/GUI_AND_STDLIB_REFERENCE.md](sdk/docs/GUI_AND_STDLIB_REFERENCE.md) | `v1.0` | — | Tài liệu tham chiếu API GUI & Stdlib |
| **DOC-006** | [sdk/docs/DELPHI_MIGRATION_GUIDE.md](sdk/docs/DELPHI_MIGRATION_GUIDE.md) | `v1.7` | `2026-12-22` | Nguyên tắc Native-First + Thin-Delphi-Facade, 77 unit `libdelphi.a`, `blaise-migrate.exe` (36 rule), Store-before-release / Error 204 & bảo vệ crash 3 tầng |
| **DOC-007** | [sdk/docs/TOOLS_AND_PBUILD_GUIDE.md](sdk/docs/TOOLS_AND_PBUILD_GUIDE.md) | `v1.1` | `2026-12-22` | Hướng dẫn `pbuild`, `pasfmt`, `libinfo`, `rcc`, `frm2pas`, `pdr v0.6.0`, `blaise-guard`, `blaise-migrate` |
| **DOC-008** | [sdk/docs/CODING_STYLE.md](sdk/docs/CODING_STYLE.md) | `v1.0` | — | Quy chuẩn viết mã & quy tắc lint |

---

## Quy tắc cập nhật tài liệu
1. Mọi thay đổi lớn về kiến trúc, runtime, thư viện hoặc công cụ phải thêm **một mục `CHG-YYYY-NNN` mới** vào [CHANGELOG.md](CHANGELOG.md) kèm mã commit và trạng thái kiểm chứng.
2. Khi chỉnh sửa tài liệu có bảng *Document Control*, tăng phiên bản (minor cho bổ sung, major cho tái cấu trúc) và cập nhật ngày + bảng trên tại [DOCS_INDEX.md](DOCS_INDEX.md).
3. Giữ bản đồng bộ của `DOCS_INDEX.md`, `CHANGELOG.md` và `DELPHI_MIGRATION_GUIDE.md` trong `sdk/docs/` và `build/release/pascal-win64/docs/` sau mỗi đợt thay đổi.
