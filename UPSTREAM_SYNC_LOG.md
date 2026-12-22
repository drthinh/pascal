# Nhật ký đồng bộ upstream `graemeg/blaise`

| Mã tài liệu | Phiên bản | Ngày cập nhật | Trạng thái | Người phụ trách |
|---|---|---|---|---|
| **LOG-001** | `v1.3` | `2026-12-22` | Hoạt động | Nhóm SDK Blaise Win64 |

Tài liệu này ghi nhận từng đợt đồng bộ từ `https://github.com/graemeg/blaise` vào submodule `blaise-master/` (nhánh `win64-opt`), các tính năng đã tiếp nhận, các unit chưa đóng gói (hoãn lại), và trạng thái test kiểm chứng — nhằm tránh rà soát lặp lại hoặc bỏ sót khi cập nhật các đợt sau.

## Bảng tổng hợp các đợt đồng bộ

| Đợt | Khoảng commit upstream | Số commit | Commit `blaise-master` (`win64-opt`) | Commit `blaise2` | `IFACE_VERSION` | Trạng thái test |
|---|---|---:|---|---|---:|---|
| #0 (Gốc ban đầu) | `faaf9818` (2026-12-11) | — | `2c4eca17` | `1b9ceb2` | 43 | `build-release` + `pasfmt` 36/36 + `test_suite` / `gui_stress` 0 leak |
| #1 | `faaf9818` → `3624e9d8` (2026-12-19) | 168 | `97926312` | `6f95c75`+ | 46 | `build-release` + `pasfmt` 36/36 + `test_suite` / `gui_stress` / `test_upstream_sync` 0 leak |
| #2 | `3624e9d8` → `v0.17.0` (`a95836ec`, 2026-12-22) | 31 | `c4741f4d` | *(CHG-2026-013)* | 47 | `build-release` + `pasfmt` 36/36 + 5 SDK tests (`-O2`/`--debug`) + `gui_stress` / `pascal_ide` / `10_task_manager` 0 leak, 0 Error 204 + `pdr v0.6.0` `[Weak]` OK |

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

### 2. Tính năng Stdlib đã tiếp nhận & đóng gói vào `libstdlib.a` (106 unit)
- [x] `IO.Channels` — File I/O theo offset tường minh (`ReadAt`, `WriteAt`, `ReadFullyAt`, `Truncate`, `Sync`, `TryLock`/`Unlock`).
- [x] `Sync.Atomics` — Kiểu nguyên tử chuẩn C11 (`TAtomicInt32`, `TAtomicInt64`, `TAtomicPointer`, `TMemoryOrder`, `AtomicFence`). *Bắt buộc vì `async.deque.pas` phụ thuộc.*
- [x] `Security.Crypto` — Nâng cấp `THmac` (xóa key khi hủy), `Sha384`/`Sha384Hex`, `HmacSha384`/`HmacSha384Hex`, `HmacSha512`/`HmacSha512Hex` (đã bỏ bản `HmacSha512` trùng cũ).
- [x] `Net.Tls.Provider` — Chuyển `TTlsConn`/`TTlsContext` thành lớp cơ sở trừu tượng; đã cập nhật `libs/stdlib_ext/src/net.tls.schannel.pas` dùng `inherited Create(...)`.
- [x] `Net.Tls.Blaise` (TLS thuần Pascal).
- [x] `Security.Aes`, `Security.Gcm`, `Security.ChaCha`, `Security.Xts`.
- [x] `Security.BigInt`, `Security.Asn1`, `Security.Ecdsa`, `Security.Ed25519`, `Security.X25519`, `Security.Rsa`, `Security.PrivateKey`.
- [x] `Security.Kdf`, `Security.Random`, `Security.SaslPrep`, `Security.SaslPrep.Tables`, `Security.Scram`.
- [x] `Security.Tls13.{Record, KeySchedule, Handshake, Engine, Client, Server}`.
- [x] `Security.X509`, `Security.X509.Signatures`, `Security.X509.Verify`, `Security.X509.Trust`, `Security.X509.Trust.Windows`, `Security.X509.Trust.System`.
- [x] Các bản sửa async/fiber/reactor (cancellation, single-worker fairness, task group, deadline) & HTTP/1.0/1.1/WebSocket.

### 3. Unit loại trừ có chủ đích trên Windows x64
Chỉ loại 3 unit trust store đặc thù hệ điều hành khác (không liên quan Win64):
- `Security.X509.Trust.Linux`
- `Security.X509.Trust.MacOS`
- `Security.X509.Trust.FreeBSD`

### 4. Kiểm thử & Minh họa
- [x] `sdk/tests/test_upstream_sync.pas` — Kiểm thử `IO.Channels`, `Sync.Atomics`, `Security.Crypto` (`Sha384Hex`, `HmacSha384Hex`, `HmacSha512Hex`, `THmac`), `Security.Random`, `Security.Kdf`, `Security.Gcm` (`TAesGcm` Seal/Open + tamper check), và `[Weak]` zero-on-release (0 lỗi `-O2`, 0 leak `--debug`).
- [x] `sdk/tests/test_suite.pas` & `sdk/tests/gui_stress.pas` — 0 lỗi, 0 leak.
- [x] `tools/pasfmt/tests/run_pasfmt_tests.ps1` — 36/36 PASS.
- [x] `sdk/examples/43_io_channels_atomics` & `sdk/examples/44_security_gcm_kdf` — Ví dụ minh họa `IO.Channels`, `Sync.Atomics`, `Security.{Random, Kdf, Gcm, Crypto}`.
- [x] Đã sửa lỗi chuỗi 0-based trong `sdk/examples/37_net_websocket_echo/main.pas` và regex escape kép trong `sdk/examples/41_text_regex/main.pas`; chuẩn hóa `pasfmt` cho ví dụ `10`, `37`, `42`.

---

## Quyết định kiến trúc & Đánh giá kỹ thuật

### A. Đóng gói `libstdlib.a` thống nhất (106 unit) + tách nguồn `libs/stdlib_ext/`
- **Không làm phình file `.exe` cuối**: linker PE chỉ rút `.o` thực sự được `uses`/tham chiếu từ `.a` (chỉ tăng dung lượng `libstdlib.a` trên đĩa và thời gian chạy `rebuild-sdk-win64.ps1`).
- **Sắp xếp & tối ưu `libs/stdlib_ext/`**: giữ phẳng 16 file Win64/app-level; ưu tiên gọi `Security.{Random, Kdf, Gcm}` chính chủ của upstream thay vì viết trùng crypto; giữ `Net.Tls.SChannel` cho HTTPS nhẹ dùng chứng chỉ Windows; đã dọn sạch cảnh báo `LINT-004` (`Config.Ini`) và `LINT-009` (`Net.Tls.SChannel`).

### B. Tối ưu hóa `runtime` Win64
- Các tối ưu đang có: SIMD SSE2 (`runtime.cstub.pas`, `runtime.str.pas`), làm phẳng `_Plat_*` + lazy teardown hooks + `runtime.start.minimal.windows.pas`, `GArcMultiThreaded` fast-path cho string/dynarray & `_ClassRelease`, `SRWLock` cho leak tracker, stack buffer `WideZBuf`/`WideZFree` (260 UTF-16 unit) cho `OpenPath`/`PathAttributes`, striped `PWeakBox` + `CLASS_DYING` từ upstream, per-thread lock-free arena trong `runtime.mem.pas`.
- Cân nhắc tiếp theo (nếu benchmark cần): pool cấp phát nhỏ (`<= 64 B`) trong `runtime.mem.pas`.

### C. Không duy trì 2 bản `runtime` / 2 bản `stdlib` song song
- Không tách bản runtime/stdlib upstream riêng cho người dùng lựa chọn vì sẽ nhân đôi bảo trì và lệch ABI (`IFACE_VERSION`, cách trả string `count=1` vs `_StringDisown`, `PWeakBox`). Bản `win64-opt` đã gộp đủ 100% bản vá ngôn ngữ của upstream; cặp **`lib/` (`-Oz`)** vs **`lib-debug/` (`-O0 --debug --debug-opdf`)** đã phục vụ đủ nhu cầu release/debug.

### D. Ảnh hưởng tới Debugger & Tools
- `libinfo.exe`: bị ảnh hưởng bởi `IFACE_VERSION = 46`, đã rebuild & kiểm chứng.
- `pdr.exe` / `pdr-dap.exe` / `opdf_dump.exe`: `OPDF_VERSION` giữ nguyên **`2`** (tương thích hoàn toàn), hưởng lợi từ sửa lỗi `uDebugOPDF.pas`. **Lưu ý nhỏ**: field `[Weak]` hiện giữ con trỏ `PWeakBox`, nên soi giá trị `[Weak]` trong debugger sẽ thấy địa chỉ box cho tới khi `opdebugger-master` hỗ trợ dereference `PWeakBox`.
- `pbuild.exe` (có thêm `lint --full`), `pasfmt.exe`, `frm2pas.exe`, `rcc.exe`, `pascal_ide.exe`, `blaise-guard.exe`: hoạt động ổn định.

### E. Đánh giá độ ổn định hiện tại
- **Ổn định cho phát triển hàng ngày trên Windows x64**: toàn bộ compiler Stage-2, 22 archive Release/Debug, `test_suite` 0 leak, `gui_stress` 0 leak, `test_upstream_sync` 0 leak, `pasfmt` 36/36, và toàn bộ example 37–44 đều PASS.
- **Lưu ý theo dõi**: upstream `graemeg/blaise` vẫn sửa lỗi ngôn ngữ rất thường xuyên (đặc biệt mảng `[Weak]`, generic, TLS 1.3), nên tiếp tục sync định kỳ bằng `scripts/win64/sync-upstream-blaise.ps1` và giữ `build/seed/` luôn là bản đã qua đủ cổng kiểm chứng.

---

## Cập nhật sau Đợt #1 (2026-12-20)
- **`sdk/examples/10_task_manager`**:
  - Gỡ tab thứ 6 `System` (`FTabSys` / `FVleSys`), tích hợp thẻ tổng quan **Hệ thống & Phần cứng 3 cột** (`FPbPerfSummary`) ngay bên dưới 4 biểu đồ trong tab `Performance` (`Hiệu Suất`), cập nhật sống & đổi ngôn ngữ EN/VI tại chỗ.
  - Thiết kế lại hộp thoại giới thiệu (`TAboutDialog = class(TForm)`) với banner tối + vạch nhấn teal, icon 48×48 từ `app.rc`, pill phiên bản `v2.0 · Blaise SDK`, thông tin tác giả/GUI/runtime/máy tính sống, phím `ESC` đóng nhanh; pass `pbuild test --force`.
- **`sdk/docs/DELPHI_MIGRATION_GUIDE.md`**:
  - Cập nhật số unit `libstdlib.a` (64 → 106).
  - Bổ sung **Mục 5** (lộ trình clean-room 3 đợt đạt độ phủ chuẩn Delphi 2010 qua thin alias trong `libdelphi.a`) và **Mục 6** (giải thích nguyên nhân crash phần cứng `0xC0000005` xuyên qua `try..except` do VEH trong `runtime.start.windows.pas` / `runtime.start.minimal.windows.pas` + ranh giới `WndProc`, kèm giải pháp 3 tầng).
- **Hoàn thiện cả 3 hạng mục lớn sau đó**:
  - **Bảo vệ crash 3 tầng**: thêm `EAccessViolation` + `_SetAccessViolationHook` / `_HardwareFaultTrampoline` (`runtime.exc.pas`, `runtime.start.windows.pas`, `SysUtils.pas`) và bọc `try..except` trong `WinControlWndProc` (`gui.controls.pas` / `gui.forms.pas`). Đã kiểm chứng `test_delphi2010_and_faults` PASS 44/44 ở `-O2` & `--debug` (bắt được nil ptr deref, gọi hàm nil, chia 0).
  - **Mở rộng `libdelphi.a` lên 67 unit (clean-room Delphi 2010+)**: thêm mới `IOUtils`, `SyncObjs`, `Clipbrd`, `CheckLst`, `FileCtrl`, `ExtDlgs` cùng các facade `ImgList`, `ValEdit`, `DBClient`, `System.{IOUtils,SyncObjs,Diagnostics,RegularExpressions,NetEncoding,Hash,JSON,Zip}`, `Vcl.*`, `Datasnap.DBClient`.
  - **Nâng cấp `10_task_manager`**: đổi `mode=release`, bỏ "Pascal Thuần Khiết" → "Blaise Pascal", phóng to nút toolbar `38×34` (icon 24×24), sửa pin-to-top + thêm nhóm tiến trình (`Group`/`Nhóm`) + cột `Uptime`, bổ sung tab thứ 6 **`Storage & Files` / `Tệp & Đĩa`** (`task_disk.pas`), sửa `FindFileLocks` (`RmRegisterResources`, `TRmProcessInfo` 668 byte), rà soát song ngữ EN/VI toàn diện (kể cả combobox độ ưu tiên & mọi thông báo). Pass `pbuild test --force`, `test_suite --debug`, `gui_stress --debug`.

---

## Chi tiết Đợt #2 (`3624e9d8` → `v0.17.0` `a95836ec`, 31 commit — `2026-12-22`)

> **Mốc rollback**: tag Git `pre-v0.17.0-sync` tại `blaise2` (`c721a683`) và `blaise-master` (`8d9f844e`).

### 1. Compiler, ARC, Ngôn ngữ & OPDF đã tiếp nhận
- **Tag phát hành chính thức `v0.17.0`**: `Blaise.pas` nâng `Version = '0.17.0'` (giữ nguyên `WIN64_ONLY`, `-O0..-O3/-Os/-Oz`, `--icon`, `--res`, `--rc`, `--frm`, `--rtl-lib`, `uLint`). **Không** merge `upstream/master` (đã sang `0.18.0-SNAPSHOT`).
- **Store-before-release & Runtime error 204** (`runtime.arc.pas`, `blaise.codegen.native.x86_64.pas`): gán vào đích managed lưu giá trị mới trước rồi mới release giá trị cũ; kiểm tra `PInteger(Base)^ <> CLASS_DYING` → `DestructorCountMismatch` (giữ nguyên fast-path `GArcMultiThreaded = 0` và `LTLock()`/`LTUnlock()` trong `LTTake`).
- **Mở rộng `[Weak]` / `[Unretained]` & Ngôn ngữ**: hỗ trợ `[Weak]`/`[Unretained]` cho biến vòng lặp `for..in`, `Free` qua cast/property chỉ xóa slot, `ClassName`/`ClassType` trên `class of`, `UInt64` bit patterns > `High(Int64)` trong array constant, định danh tự qualify theo tên unit, cảnh báo closure giữ `TThread`, guard 4-byte code point trong `for I: Int32 in S`, chuyển đối số hằng cho interface method.
- **OPDF & Unit Interface Cache**:
  - `uDebugOPDF.pas`: gộp **`REC_WEAKREF = 26`** (`EmitWeakRef`, `EmitSlotType`) trong khi giữ nguyên `RHK_LEAK_ENABLED..RHK_LARGE_MAPPED` (4..8), `EscapeAsciiStr`, kiểm tra `AType = nil` và guard abstract property getter/setter.
  - `uUnitInterfaceIO.pas`: nâng **`IFACE_VERSION = 47`** (`win64-opt` `ExternalLib` + `DOCS` trên nền upstream `v46` có `IsAbstract` sau `IsOverride`) để tránh đụng `.bif` v46 của upstream.
- **Sửa lỗi hồi quy Runtime error 204 trong `libs/gui`**: `v0.17.0` phát hiện `GHwndVals: array of TWinControl` (`gui.controls.pas`) và `GTimers: array of TTimer` (`gui.extctrls.pas`) giữ strong ref trong bảng registry toàn cục khiến `_RunProgramTeardown` gọi `_ClassRelease(Self)` lần thứ 2 bên trong `Destroy` → đã chuyển cả hai sang **`array of Pointer` non-owning** (đồng thời loại bỏ vòng giữ bộ nhớ). `gui.forms.pas` (`TAppEventSlot.Target`) vốn đã dùng `[Weak]`.

### 2. Nâng cấp `tools/opdebugger-master/` lên `opdebugger v0.6.0`
- Cập nhật chọn lọc từ tag `v0.6.0` (`project.xml`, `README.adoc`, `target/version.inc` → `0.6.0`, `pdr_windows_debug.pas` pending-event Win32 Debug API, `pdr_platform.pas` `ClaimStdioForProtocol`, `pdr_freebsd_ptrace.pas`, `pdr_arch_adapters.pas` dùng System V arg regs trên Windows, `pdr_binary.pas` đọc `TPEBinaryReader.ImageBase`, `recWeakRef = 26` / `tcWeakRef` / `UnwrapWeak` / `HookEntryStep` trong `opdf_types.pas`, `opdf_io.pas`, `pdr_opdf_adapter.pas`, `pdr_ports.pas`, `pdr_typesys.pas`, `pdr_engine.pas`, `opdf_dump.pas`, `pdr_dap.pas`).
- **Bảo toàn 100% tính năng riêng của `blaise2`**: `rhkLeakTrackerEnabled..rhkLargeMapped`, `pdr_disasm_x64`, `ReadMemoryBytes`, `DisassembleAt`, `InspectRuntimeArcHeap`, `GetVariableChildren` (thêm unwrap `tcWeakRef`), `DumpArArchive`, `DumpUtf8String`, lệnh `x`/`disasm`/`arc`/`heap`, `--help`/`--version` của `pdr-dap.exe`, và mở rộng DAP cho `pascal_ide.exe`.

### 3. Công cụ mới & Kiểm chứng
- Đóng gói **`blaise-migrate.exe`** (`blaise-master/tools/migration-analyser/`, 36 rule `MIG-*`, hỗ trợ `--fix`, `--report`, `compile-fix`) trong `scripts/win64/build-release.ps1` (bước 4c, bổ sung `--unit-path $RtlSrc` cho `uPasTokeniser`).
- Khai báo rule opt-in `"BL-1007": { "enabled": false, "severity": "info" }` trong `blaise-guard.json`.
- **Kiểm chứng thực tế**:
  - `opdf_dump.exe -t weakref -v` nhận diện `WeakRef: 229`; `pdr.exe v0.6.0` giải tham chiếu `[Weak]` thẳng qua weak box ra `TItem(@$...) { Value: 42, Name: 'blaise-v017' }`.
  - `pdr-dap.exe --version` → `0.6.0`; `opdf_dump.exe --version` → `OPDF Dump 0.6.0`; `blaise-migrate.exe --rules` → exit 0 (36 rule).
  - `tools/pasfmt/tests/run_pasfmt_tests.ps1`: **36/36 PASS**; `pasfmt --check sdk\examples sdk\tests`: **64/64 clean**.
  - 5 bộ SDK tests (`-O2` & `-O0 --debug`, 0 lỗi, 0 leak): `test_upstream_sync` (đã thêm 4 test `v0.17.0`), `test_delphi2010_and_faults` (44/44), `test_wave_a_libs` (25/25), `test_wave_bc_libs` (35/35), `test_arch_and_delphi104` (33/33).
  - `test_suite` (`-O2` & `--debug`, 0 leak), `gui_stress --debug` (**0 leak, 0 Error 204**), `pascal_ide` (Phase 1–6 incl. Phase 3 OPDF breakpoint với `pdr-dap v0.6.0`, 0 Error 204), `10_task_manager` (`pbuild test --force`, 0 Error 204).
