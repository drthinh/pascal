# Nhật ký đồng bộ upstream `graemeg/blaise`

Tài liệu này ghi nhận từng đợt đồng bộ từ `https://github.com/graemeg/blaise` vào submodule `blaise-master/` (nhánh `win64-opt`), các tính năng đã tiếp nhận, các unit chưa đóng gói (hoãn lại), và trạng thái test kiểm chứng — nhằm tránh rà soát lặp lại hoặc bỏ sót khi cập nhật các đợt sau.

## Bảng tổng hợp các đợt đồng bộ

| Đợt | Khoảng commit upstream | Số commit | Commit `blaise-master` (`win64-opt`) | Commit `blaise2` | `IFACE_VERSION` | Trạng thái test |
|---|---|---:|---|---|---:|---|
| #0 (Gốc ban đầu) | `faaf9818` (2026-12-11) | — | `2c4eca17` | `1b9ceb2` | 43 | `build-release` + `pasfmt` 36/36 + `test_suite` / `gui_stress` 0 leak |
| #1 | `faaf9818` → `3624e9d8` (2026-12-19) | 168 | `97926312` | `6f95c75`+ | 46 | `build-release` + `pasfmt` 36/36 + `test_suite` / `gui_stress` / `test_upstream_sync` 0 leak |

---

## Chi tiết Đợt #1 (`faaf9818` → `3624e9d8`, 168 commit)

### 1. Sửa lỗi Compiler / Runtime đã tiếp nhận
- **An toàn ARC / `[Weak]` / `[Unretained]`**:
  - Chuyển `runtime.weak.pas` sang bảng băm phân mảnh (striped `PWeakBox`) + nạp nguyên tử `_WeakLoadIntf` chống race/use-after-free.
  - Chuyển `runtime.arc.pas` `_ClassRelease` sang `CLASS_DYING` bằng `_AtomicCASInt32` chống hủy lặp object đang `Destroy`.
  - Giữ `[Weak]`/`[Unretained]` non-owning cho global unit, static var, generic record field; từ chối truyền vào `var`/`out`; đọc receiver `[Weak]` method pointer qua `_WeakLoad`; sửa copy record chứa `[Weak]`.
- **Codegen x86-64 & Ngôn ngữ**:
  - Tính đối số constructor trước khi cấp phát `ClassCreate` và truyền đúng kiểu trên x86-64.
  - Cấp phát ô nhớ cỡ con trỏ cho tham số `var` trên x86-64.
  - Gọi `_RunProgramTeardown` từ `main` (vẫn giữ lazy hooks `_RunThreadVarsFiniHook` / `_RunStaticSlotsFiniHook` của `win64-opt` bên trong `EmitProgramTeardown`).
  - Kiểm tra chặt hơn: overload/override/`inherited`, phân biệt enum, accessor property & indexed property, set range, bắt buộc `implementation` lặp lại tên tham số.
  - Bổ sung lệnh SSE/AES-NI trong `blaise.assembler.x86_64.pas`.
- **Điều chỉnh tương thích riêng của `blaise2` (sau merge)**:
  - `uSymbolTable.pas`: dùng `FDisplacedMembers.Add(Self.GetCurrentScope().ExtractLocal(ASym.Name))` cho tương thích seed compiler.
  - `rtl.platform.abi.pas`: giữ trả trực tiếp `Pointer(_Plat_...(..))` (không gọi `_StringDisown`) trên 7 wrapper `_Plat_*` vì trên nhánh `win64-opt` cả 7 built-in đều trả `count=1` trực tiếp; đồng thời làm phẳng 8 hàm `Fs*` (`_Plat_FsOpen`..`_Plat_FsSyncDir`) để `IO.Channels` không dereference `GRtlPlatform = nil` (`97926312`).
  - `uUnitInterfaceIO.pas`: nâng `IFACE_VERSION = 46`.

### 2. Tính năng Stdlib đã tiếp nhận & đóng gói vào `libstdlib.a` (77 unit)
- [x] `IO.Channels` — File I/O theo offset tường minh (`ReadAt`, `WriteAt`, `ReadFullyAt`, `Truncate`, `Sync`, `TryLock`/`Unlock`).
- [x] `Sync.Atomics` — Kiểu nguyên tử chuẩn C11 (`TAtomicInt32`, `TAtomicInt64`, `TAtomicPointer`, `TMemoryOrder`, `AtomicFence`). *Bắt buộc vì `async.deque.pas` phụ thuộc.*
- [x] `Security.Crypto` — Nâng cấp `THmac` (xóa key khi hủy), `Sha384`/`Sha384Hex`, `HmacSha384`/`HmacSha384Hex`, `HmacSha512`/`HmacSha512Hex` (đã bỏ bản `HmacSha512` trùng cũ).
- [x] `Net.Tls.Provider` — Chuyển `TTlsConn`/`TTlsContext` thành lớp cơ sở trừu tượng; đã cập nhật `libs/stdlib_ext/src/net.tls.schannel.pas` dùng `inherited Create(...)`.
- [x] Các bản sửa async/fiber/reactor (cancellation, single-worker fairness, task group, deadline) & HTTP/1.0/1.1/WebSocket.

### 3. Unit mới từ upstream ĐÃ CÓ trong `blaise-master/stdlib/` nhưng CHƯA đóng gói vào `libstdlib.a`
Danh sách này được ghi nhận để biết sẵn (hoãn lại nhằm giữ `libstdlib.a` gọn và tránh phình SDK khi chưa cần dùng):
- [ ] `Net.Tls.Blaise` (TLS thuần Pascal)
- [ ] `Security.Aes`, `Security.Gcm`, `Security.ChaCha`, `Security.Xts`
- [ ] `Security.BigInt`, `Security.Asn1`, `Security.Ecdsa`, `Security.Ed25519`, `Security.X25519`, `Security.Rsa`, `Security.PrivateKey`
- [ ] `Security.Kdf`, `Security.Random`, `Security.SaslPrep`, `Security.SaslPrep.Tables`, `Security.Scram`
- [ ] `Security.Tls13.{Client, Engine, Handshake, KeySchedule, Record, Server}`
- [ ] `Security.X509`, `Security.X509.Signatures`, `Security.X509.Verify`, `Security.X509.Trust*`

Khi dự án cần bất kỳ unit nào ở trên, chỉ cần thêm tên unit vào `$StdUnits` trong `scripts/win64/rebuild-sdk-win64.ps1`, kiểm tra build Win64, bổ sung test vào `sdk/tests/test_upstream_sync.pas` và tích chọn `[x]` tại đây.

### 4. Kiểm thử & Minh họa
- [x] `sdk/tests/test_upstream_sync.pas` — Kiểm thử `IO.Channels`, `Sync.Atomics`, `Security.Crypto` (`Sha384Hex`, `HmacSha384Hex`, `HmacSha512Hex`, `THmac`), và `[Weak]` zero-on-release (0 lỗi `-O2`, 0 leak `--debug`).
- [x] `sdk/tests/test_suite.pas` & `sdk/tests/gui_stress.pas` — 0 lỗi, 0 leak.
- [x] `tools/pasfmt/tests/run_pasfmt_tests.ps1` — 36/36 PASS.
- [ ] *(Tùy chọn)* Thêm example GUI/CLI minh họa `IO.Channels` + `Sync.Atomics` trong `sdk/examples/` nếu cần hướng dẫn người dùng cuối.
