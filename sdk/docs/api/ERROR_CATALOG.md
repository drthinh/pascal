# Blaise Error, Lint & Diagnostic Catalog (`libinfo --explain`)

Total entries: 37. Query interactively with `libinfo --explain <CODE>` or press `F1` in `pascal_ide.exe`.

## `LINT-001` — Sử dụng kiểu Delphi/TP cũ thay cho kiểu chuẩn Blaise

- **Category**: Style / Type System
- **Where**: Biến, trường class/record, tham số hoặc kiểu trả về dùng Integer/Cardinal/Double/AnsiString
- **Cause**: Kiểu cũ dễ gây nhầm độ rộng bit trên x64 hoặc phụ thuộc vào unit tương thích ClassicPascalTypes.
- **Debug Tip**: Kiểm tra dòng/cột ở cảnh báo; tìm trong cả unit xem có đang dùng `uses ClassicPascalTypes` không.
- **Fix**: Thay bằng Int (mảng/kích thước), Int32 (GUI/số đếm), Int64, UInt32, Float64, Boolean, string.
- **Avoid**:
```pascal
var Count: Integer; Rate: Double; Text: AnsiString;
```
- **Recommended**:
```pascal
var Count: Int32; Rate: Float64; Text: string;
```
- **See also**: `ESemanticError, LINT-013`

## `LINT-002` — Đảo tầng phụ thuộc giữa các unit SDK

- **Category**: Architecture / Layering
- **Where**: Mệnh đề uses ở interface hoặc implementation của gui.*, ui.*, db.*
- **Cause**: Tầng thấp hơn gọi ngược lên tầng cao (gui.* < ui.* < db.* < flat.*/ui2d.*) gây phình app tối giản và vòng phụ thuộc.
- **Debug Tip**: Chạy `pbuild graph` để xem thứ tự phụ thuộc giữa các unit/project.
- **Fix**: Tách kiểu dữ liệu dùng chung xuống tầng nền (như flat.base, gui.classes) thay vì kéo tầng cao xuống.
- **Avoid**:
```pascal
unit gui.panel; uses flat.controls;
```
- **Recommended**:
```pascal
unit flat.panel; uses gui.controls, ui.theme;
```
- **See also**: `IFACE_MISMATCH, OWNER_VS_PARENT`

## `LINT-003` — Sai quy ước tiền tố định danh (T / E / I / F / On)

- **Category**: Style / Naming
- **Where**: Khai báo class, record, enum, interface, field private/protected hoặc property sự kiện
- **Cause**: Đặt tên thiếu tiền tố khiến khó phân biệt vai trò hoặc linter không nhận ra trường FOn* cần dọn trong Destroy.
- **Debug Tip**: Bật --check --lint trong IDE để gạch vàng đúng tên biểu tượng sai quy ước.
- **Fix**: Class/Record/Enum dùng T*, Exception dùng E*, Interface dùng I*, field nội bộ dùng F*, event property dùng On*.
- **Avoid**:
```pascal
widget = class private count: Int32; public property ClickEvt: TNotifyEvent; end;
```
- **Recommended**:
```pascal
TWidget = class private FCount: Int32; FOnClick: TNotifyEvent; public property OnClick: TNotifyEvent read FOnClick write FOnClick; end;
```
- **See also**: `LINT-006, LINT-009`

## `LINT-004` — Public instance field trên class có method/property

- **Category**: Encapsulation
- **Where**: Khai báo field ở vùng public/published của class nghiệp vụ hoặc control
- **Cause**: Truy cập trực tiếp trường public bỏ qua setter validation/Invalidate/Realign và phá vỡ tính đóng gói.
- **Debug Tip**: Nếu là form class sinh bởi frm2pas hoặc app container cố tình public controls, dùng {$LINT OFF LINT-004}.
- **Fix**: Đưa field vào private (F*) và bọc qua property read/write; hoặc thêm pragma tắt cục bộ có chủ đích.
- **Avoid**:
```pascal
TCard = class public Title: string; procedure DoPaint; end;
```
- **Recommended**:
```pascal
TCard = class private FTitle: string; procedure SetTitle(const AV: string); public property Title: string read FTitle write SetTitle; end;
```
- **See also**: `LINT-007`

## `LINT-005` — Trường tham chiếu ngược thiếu thuộc tính [Weak]

- **Category**: Memory / ARC Cycle
- **Where**: Field dạng FOwner*, FParent*, FHost*, FGrid, FNav, FControl, FDataSource, FDataSet
- **Cause**: Blaise dùng ARC (không có GC quét chu trình): hai đối tượng giữ strong ref qua lại sẽ rò rỉ bộ nhớ vĩnh viễn.
- **Debug Tip**: Build và chạy test với `pascal --debug` hoặc `pbuild test --debug`; tìm cụm `memory leak(s)` ở stdout.
- **Fix**: Gắn `[Weak]` trước trường tham chiếu ngược về parent/owner/data source và gán `nil` trong Destroy.
- **Avoid**:
```pascal
private FParentCtrl: TWinControl; FDataSource: TDataSource;
```
- **Recommended**:
```pascal
private [Weak] FParentCtrl: TWinControl; [Weak] FDataSource: TDataSource;
```
- **See also**: `ARC_CYCLE, MEM_LEAK, LINT-006`

## `LINT-006` — Destroy thiếu inherited Destroy() hoặc quên FOn* := nil

- **Category**: Memory / Destructor
- **Where**: Thân `destructor Destroy; override;` của các lớp con
- **Cause**: Quên `inherited Destroy()` bỏ sót dọn tài nguyên lớp cha; quên `FOn* := nil` giữ closure bắt ngược `Self` tạo chu trình ARC.
- **Debug Tip**: Chạy `pascal --debug`: nếu thấy `leak` ở TMethod/Closure/TForm, kiểm tra tất cả `FOn*` trong Destroy.
- **Fix**: Luôn gán mọi trường `FOn* := nil`, giải phóng/Stop đối tượng con, rồi kết thúc bằng `inherited Destroy()`.
- **Avoid**:
```pascal
destructor TMyBtn.Destroy; begin FBuf := nil; end;
```
- **Recommended**:
```pascal
destructor TMyBtn.Destroy; begin FOnClick := nil; FBuf := nil; inherited Destroy(); end;
```
- **See also**: `MEM_LEAK, LINT-005, LINT-011`

## `LINT-007` — Property trực quan/layout ghi thẳng vào field F*

- **Category**: GUI / Property Setter
- **Where**: Property Radius, Padding, Gap*, Variant, Icon, Caption, Color, Checked, Position, Title, Subtitle
- **Cause**: Ghi trực tiếp `write F*` bỏ qua kiểm tra biên và không gọi `Invalidate()` hoặc `Realign()`, làm UI không cập nhật.
- **Debug Tip**: Khi đổi property lúc chạy mà control không vẽ lại cho tới khi resize cửa sổ, chính là lỗi thiếu setter.
- **Fix**: Đổi thành `write Set*`, kiểm tra giá trị mới (clamp >= 0) và gọi `Invalidate()` / `Realign()`.
- **Avoid**:
```pascal
property Radius: Int32 read FRadius write FRadius;
```
- **Recommended**:
```pascal
property Radius: Int32 read FRadius write SetRadius;
```
- **See also**: `LAYOUT_CLIP, LINT-004`

## `LINT-008` — Hàm/thủ tục vượt ngưỡng độ dài thân (mặc định 180 dòng)

- **Category**: Maintainability
- **Where**: Phân hệ có BuildLayout, WndProc, parser hoặc hàm xử lý gom nhiều trách nhiệm
- **Cause**: Hàm quá dài làm tăng độ phức tạp vòng lặp, khó đặt breakpoint và dễ lọt bug ở nhánh phụ.
- **Debug Tip**: Có thể nới ngưỡng tạm cho file sinh tự động bằng `--lint-max-lines 250` hoặc `max-routine-lines=` trong project.ini.
- **Fix**: Tách từng giai đoạn thành private helper nhỏ, mỗi hàm xử lý một công việc rõ ràng.
- **Avoid**:
```pascal
procedure BuildScreen; begin { 320 dòng tạo toàn bộ form } end;
```
- **Recommended**:
```pascal
procedure BuildTopBar; ... procedure BuildGrid; ... procedure BuildScreen; begin BuildTopBar(); BuildGrid(); end;
```
- **See also**: `LINT-014`

## `LINT-009` — Tham số thiếu A*, hằng toàn unit thiếu UPPER_SNAKE_CASE hoặc pointer thiếu P*

- **Category**: Style / Naming Details
- **Where**: Khai báo parameter của routine, const cấp unit/program hoặc type alias `^T`
- **Cause**: Không đồng bộ tiền tố làm code thiếu nhất quán với bộ SDK chuẩn (`gui`, `ui`, `flat`, `db`).
- **Debug Tip**: Ngoại lệ: `Sender: TObject` và hàm `external` C API được miễn kiểm tra tiền tố `A`.
- **Fix**: Dùng `A*` cho tham số, `UPPER_SNAKE_CASE` cho hằng >= 3 ký tự, và `P*` cho pointer type.
- **Avoid**:
```pascal
type TItemPtr = ^TItem; const MaxItems = 64; procedure SetVal(val: Int32);
```
- **Recommended**:
```pascal
type PItemPtr = ^TItem; const MAX_ITEMS = 64; procedure SetVal(AVal: Int32);
```
- **See also**: `LINT-003`

## `LINT-010` — Gọi BeginPaint bên trong try hoặc thiếu EndPaint trong finally

- **Category**: GUI / Direct2D Safety
- **Where**: Phương thức `DoPaint` hoặc hàm vẽ dùng `TD2DCanvas` (`gui.d2d`)
- **Cause**: Nếu `BeginPaint` trả `False` mà nằm trong `try`, khối `finally` vẫn gọi `EndPaint` sai trạng thái; bản `lib-debug` sẽ cảnh báo cả khi vẽ ngoài `BeginPaint`.
- **Debug Tip**: Build `--debug` để `lib-debug` (`gui.d2d`) in `[DEBUG gui.d2d]` ngay khi có lệnh vẽ gọi ngoài cặp BeginPaint/EndPaint.
- **Fix**: Luôn kiểm tra `if (D = nil) or (not D.BeginPaint(...)) then Exit;` TRƯỚC `try`, rồi đặt `D.EndPaint();` trong `finally`.
- **Avoid**:
```pascal
try if D.BeginPaint(Handle, Dpi, W, H) then D.Clear(Bg); finally D.EndPaint(); end;
```
- **Recommended**:
```pascal
if (D = nil) or (not D.BeginPaint(Handle, Dpi, W, H)) then Exit; try D.Clear(Bg); finally D.EndPaint(); end;
```
- **See also**: `D2D_RECREATE`

## `LINT-011` — Class có SubscribeControl / FTween nhưng Destroy không hủy đăng ký/dừng animation

- **Category**: GUI / Observer Lifecycle
- **Where**: Class custom widget dùng `UiThemeManager()` hoặc `TUiTween` (`ui.theme`, `ui.animate`)
- **Cause**: Sau khi control bị Free, theme manager hoặc timer tick vẫn gọi callback vào vùng nhớ đã giải phóng gây crash.
- **Debug Tip**: Chạy test đổi theme Dark <-> Light liên tục và đóng cửa sổ khi tween đang chạy dưới `--debug`.
- **Fix**: Trong `Destroy`: gọi `UiThemeManager().UnsubscribeControl(Self)`, `FTween.Stop()` và `FTween.OnStep := nil`.
- **Avoid**:
```pascal
constructor Create; begin UiThemeManager().SubscribeControl(Self); end; { không Destroy }
```
- **Recommended**:
```pascal
destructor Destroy; begin UiThemeManager().UnsubscribeControl(Self); inherited Destroy(); end;
```
- **See also**: `LINT-006, MEM_LEAK`

## `LINT-012` — Gọi SetLength(Arr, Length(Arr) + 1) lặp liên tục trong vòng lặp

- **Category**: Performance / Memory
- **Where**: Vòng lặp `for` / `while` / `repeat` nạp dữ liệu, parse hoặc vẽ
- **Cause**: Mỗi lần tăng 1 phần tử có thể sao chép toàn bộ mảng, biến thao tác đọc N dòng thành O(N^2) và áp lực heap lớn.
- **Debug Tip**: So sánh thời gian chạy dưới `Time.Stopwatch` trước và sau khi preallocate / nhân đôi `Cap := Cap * 2`.
- **Fix**: Biết trước số lượng thì `SetLength(Arr, Total)` 1 lần; chưa biết thì tăng gấp đôi dung lượng `Cap` rồi cắt đúng cuối vòng lặp.
- **Avoid**:
```pascal
while NextRow do begin SetLength(Rows, Length(Rows) + 1); Rows[High(Rows)] := R; end;
```
- **Recommended**:
```pascal
if Cnt >= Cap then begin Cap := Cap * 2; SetLength(Rows, Cap); end; ... SetLength(Rows, Cnt);
```
- **See also**: `LINT-008`

## `LINT-013` — Vòng lặp `1 to Length(S)` hoặc truy cập `S[Length(S)]` trên string 0-based

- **Category**: Correctness / 0-based String
- **Where**: Mọi hàm xử lý chuỗi Blaise (`string` đánh chỉ số `0 .. Length(S) - 1`)
- **Cause**: Khác Delphi 1-based, Blaise dùng chuỗi 0-based UTF-8 nên lặp từ `1` bỏ sót ký tự đầu `S[0]` và `S[Length(S)]` đọc trỏ null/vượt biên.
- **Debug Tip**: Kiểm tra xem string có đang thiếu byte đầu hoặc trả về rác ở byte cuối hay không.
- **Fix**: Luôn viết `for I := 0 to Length(S) - 1 do` và `Copy(S, Start0, Count)`; nhớ `Pos(...)` trả `-1` khi không thấy.
- **Avoid**:
```pascal
for I := 1 to Length(S) do ProcessByte(S[I]);
```
- **Recommended**:
```pascal
for I := 0 to Length(S) - 1 do ProcessByte(S[I]);
```
- **See also**: `ERangeError, LINT-001`

## `LINT-014` — Khởi tạo `.Create(...)` cục bộ mà hàm không có khối `try..finally`

- **Category**: Resource Hygiene
- **Where**: Tạo `TFileInputStream`, `TFileOutputStream`, `TMemDataset`, `TSqliteDb`, `TProcess`, `TStringList` cục bộ
- **Cause**: Khi ngoại lệ xảy ra giữa chừng, handle tệp/socket/DB có thể chưa kịp đóng ngay ở điểm lỗi.
- **Debug Tip**: Nếu đối tượng được trả về cho caller qua `Result := Obj` hoặc lưu vào field, linter sẽ tự bỏ qua.
- **Fix**: Đặt ngay `try ... finally Obj.Free(); end;` (với stream gọi thêm `.Close()`).
- **Avoid**:
```pascal
FS := TFileOutputStream.Create(Path); FS.Write(Buf, N); FS.Free();
```
- **Recommended**:
```pascal
FS := TFileOutputStream.Create(Path); try FS.Write(Buf, N); finally FS.Close(); FS.Free(); end;
```
- **See also**: `EInOutError, MEM_LEAK`

## `LINT-015` — Trùng unit trong `uses` hoặc khai báo member đảo thứ tự visibility

- **Category**: Structure / Hygiene
- **Where**: Đầu unit (`uses`) hoặc thân `class` (đảo `public` lên trước `private`/`protected`)
- **Cause**: Trùng unit giữa `interface` và `implementation`, hoặc trộn lẫn tầm vực làm mã khó đọc và dễ nhầm quyền truy cập.
- **Debug Tip**: Sửa cảnh báo đầu tiên từ trên xuống; giữ 1 danh sách `private -> protected -> public -> published`.
- **Fix**: Loại bỏ tên unit trùng trong `uses` và gom trường/method theo đúng thứ tự tầm vực chuẩn.
- **Avoid**:
```pascal
TBox = class public A: Int32; private FVal: Int32; end;
```
- **Recommended**:
```pascal
TBox = class private FVal: Int32; public property A: Int32 read FVal; end;
```
- **See also**: `LINT-002`

## `EParseError` — Lỗi cú pháp trình biên dịch Pascal (Parser)

- **Category**: Compiler / Syntax
- **Where**: Pha đọc/phân tích cú pháp trước khi kiểm tra kiểu
- **Cause**: Thiếu `;`, thiếu `end`, viết `class function` thay vì `static function`, hoặc đặt `{` `}` trong comment `{ ... }` (không lồng được).
- **Debug Tip**: Kiểm tra dòng ngay TRƯỚC vị trí dòng/cột compiler báo; dùng `(* ... *)` cho comment chứa dấu ngoặc nhọn.
- **Fix**: Sửa dấu câu/từ khóa theo đúng chuẩn Object Pascal / Blaise.
- **Avoid**:
```pascal
{ Demo {{key}} } class function TApp.Build(): TApp;
```
- **Recommended**:
```pascal
(* Demo {{key}} *) static function TApp.Build(): TApp;
```
- **See also**: `STATIC_METHOD, ESemanticError`

## `ESemanticError` — Lỗi tên biểu tượng, kiểu dữ liệu hoặc chữ ký hàm (Semantic)

- **Category**: Compiler / Semantic
- **Where**: Pha kiểm tra kiểu và độ khả kiến (`private`/`protected`/`public`)
- **Cause**: Chưa thêm unit cần thiết vào `uses`, sai kiểu tham số, hoặc dùng `Integer` mà chưa đổi sang `Int32` (hay chưa `uses ClassicPascalTypes`).
- **Debug Tip**: Dùng `libinfo --search <TênSymbol>` hoặc `pascal_ide` (Ctrl+Space / problems panel) để xem đúng unit & signature.
- **Fix**: Bổ sung đúng unit vào `uses` hoặc sửa kiểu biến/tham số khớp khai báo trong `.a`.
- **Avoid**:
```pascal
var X: Integer; SL: TStringList; { thiếu ClassicPascalTypes / Classes }
```
- **Recommended**:
```pascal
uses Classes; var X: Int32; SL: TStringList;
```
- **See also**: `UNIT_NOT_FOUND, LINT-001`

## `UNIT_NOT_FOUND` — Không tìm thấy unit hoặc chưa có đường dẫn tìm kiếm (`--unit-path`)

- **Category**: Compiler / Search Path
- **Where**: Pha nạp dependency trước khi biên dịch
- **Cause**: Unit nằm ở thư mục con (`src\`, thư viện khác) chưa khai báo trong `unit-path=` hoặc dùng `blaise.cfg` sai vị trí.
- **Debug Tip**: Chạy `pascal --print-unit-paths` hoặc `pbuild graph` để kiểm tra toàn bộ thư mục đang tìm.
- **Fix**: Thêm `unit-path=src; ..\common` trong `project.ini`, hoặc truyền `--unit-path` khi gọi `pascal.exe`.
- **Avoid**:
```pascal
pascal --source src\main.pas { trong đó src\ dùng thư mục deps\ nhưng không truyền --unit-path }
```
- **Recommended**:
```pascal
unit-path=src; deps  trong project.ini rồi chạy `pbuild build`
```
- **See also**: `IFACE_MISMATCH, DUPLICATE_LABEL`

## `IFACE_MISMATCH` — Sai lệch chữ ký `.o` / `.a` với bản `pascal.exe` hiện tại

- **Category**: Build / Unit Cache
- **Where**: Đọc `.blaise.iface` từ `.pbuild-cache` hoặc `lib\*.a`
- **Cause**: Bạn vừa nâng cấp/sửa `pascal.exe` nhưng `.pbuild-cache` hoặc file `.a` vẫn giữ mã máy/hash biên dịch từ bản `pascal.exe` cũ.
- **Debug Tip**: Kiểm tra xem `pascal.exe` có bị chỉnh sửa sau khi build `lib\*.a` hay `.pbuild-cache` còn file cũ không.
- **Fix**: Chạy `pbuild rebuild` (`--force`) cho dự án, hoặc chạy `scripts\win64\build-release.ps1` để đồng bộ cả compiler lẫn 10 archive.
- **Avoid**:
```pascal
Biên dịch lại compiler xong chạy thẳng `pbuild build` với .pbuild-cache cũ
```
- **Recommended**:
```pascal
scripts\win64\build-release.ps1 -> pbuild rebuild
```
- **See also**: `UNIT_NOT_FOUND`

## `STATIC_METHOD` — Dùng `class function/procedure/var` thay cho `static`

- **Category**: Blaise Language Rule
- **Where**: Khai báo method/field gắn với bản thân class (không nhận Self)
- **Cause**: Blaise giữ từ khóa `class` cho `class operator`, còn method/field/property cấp lớp phải dùng `static`.
- **Debug Tip**: Thường báo lỗi parse ngay từ chữ `class function` hoặc `class procedure`.
- **Fix**: Đổi `class function` / `class procedure` thành `static function` / `static procedure`.
- **Avoid**:
```pascal
class function CreateDefault: TConfig;
```
- **Recommended**:
```pascal
static function CreateDefault: TConfig;
```
- **See also**: `EParseError`

## `POINTER_TEMP_ARRAY` — Gọi `Pointer(FuncReturningDynArray())` trên giá trị tạm

- **Category**: Blaise Memory Safety
- **Where**: Ép kiểu `Pointer(...)` khi gọi Win32 API (ví dụ `CopyFileW`, `Utf8ToWide`)
- **Cause**: Kết quả mảng động từ hàm được giải phóng ở cuối biểu thức; lấy `Pointer(...)` trực tiếp sẽ trỏ tới vùng nhớ vừa giải phóng.
- **Debug Tip**: Trình biên dịch chặn ngay ở bước semantic bằng thông báo rõ dòng/cột.
- **Fix**: Gán kết quả mảng động vào biến cục bộ trước rồi mới truyền `Pointer(VarBuf)`.
- **Avoid**:
```pascal
CopyFileW(Pointer(Utf8ToWide(Src)), Pointer(Utf8ToWide(Dst)), 0);
```
- **Recommended**:
```pascal
WSrc := Utf8ToWide(Src); WDst := Utf8ToWide(Dst); CopyFileW(Pointer(WSrc), Pointer(WDst), 0);
```
- **See also**: `ESemanticError`

## `DUPLICATE_LABEL` — Trùng nhãn hàm/symbol trong nội bộ asm hoặc định nghĩa trùng tên

- **Category**: Assembler / Unit Structure
- **Where**: Pha assemble nội bộ (`Internal assembler error: duplicate label`)
- **Cause**: Khai báo 2 hàm không đánh dấu `overload` trùng tên nhau trong cùng unit/class, hoặc lỡ dán 2 thân hàm giống nhau.
- **Debug Tip**: Tìm tên hàm xuất hiện sau `duplicate label:` trong file `.pas` tương ứng.
- **Fix**: Xóa thân hàm bị lặp hoặc thêm directive `overload;` khi nạp chồng khác tham số.
- **Avoid**:
```pascal
function Foo(A: Int32): Int32; begin end; function Foo(A: Int32): Int32; begin end;
```
- **Recommended**:
```pascal
function Foo(A: Int32): Int32; overload; ... function Foo(const S: string): Int32; overload;
```
- **See also**: `EParseError`

## `LINK_UNDEF` — Thiếu symbol khi link (`undefined symbol`)

- **Category**: Linker / Imports
- **Where**: Pha link ELF/PE cuối cùng
- **Cause**: Một class method đã khai báo ở phần class nhưng quên viết thân ở `implementation`, hoặc unit cần `.a`/`.dll` chưa có trong `lib=` / `blaise.cfg`.
- **Debug Tip**: Kiểm tra tên symbol bị thiếu: `TenClass_TenMethod` là thiếu thân method; `_imp_*` là sai tên hàm DLL external.
- **Fix**: Viết đủ phần thân ở `implementation` hoặc bổ sung `--lib` / tên DLL đúng chính tả Win32 (`kernel32`, `ws2_32`, `advapi32`).
- **Avoid**:
```pascal
TApp = class procedure Run; end; { quên viết procedure TApp.Run; }
```
- **Recommended**:
```pascal
procedure TApp.Run; begin end;
```
- **See also**: `IFACE_MISMATCH, ESqliteError`

## `ERangeError` — Truy cập vượt biên mảng hoặc chuỗi

- **Category**: Runtime / Bounds
- **Where**: Mọi phép lấy chỉ số `Arr[I]` / `S[I]` khi chỉ số `< 0` hoặc `>= Length(...)`
- **Cause**: Nhầm chỉ số 1-based trên chuỗi/mảng động 0-based của Blaise hoặc quên kiểm tra mảng rỗng trước khi lấy `Arr[0]`.
- **Debug Tip**: Build bằng `pbuild debug` (dùng `lib-debug\`) và đặt breakpoint ở `pdr` để xem đúng giá trị biến đếm lúc văng exception.
- **Fix**: Kiểm tra `(I >= 0) and (I < Length(Arr))` trước khi đọc/ghi.
- **Avoid**:
```pascal
Result := Items[Count];
```
- **Recommended**:
```pascal
if (Idx >= 0) and (Idx < Length(Items)) then Result := Items[Idx];
```
- **See also**: `LINT-013, EAccessViolation`

## `EDivByZero` — Chia cho 0 (nguyên `div`/`mod` hoặc số thực `/`)

- **Category**: Runtime / Arithmetic
- **Where**: Phép chia layout (`AvailW div ColCount`), tính tỷ lệ phần trăm, benchmark
- **Cause**: Chia trước khi kiểm tra số phần tử / kích thước chiều rộng/cao màn hình (khi control vừa tạo chưa có kích thước `ClientWidth = 0`).
- **Debug Tip**: Đặc biệt hay gặp trong `Realign` hoặc `DoPaint` lúc cửa sổ bị minimize (`Width = 0`, `Height = 0`).
- **Fix**: Luôn chặn `if Cols <= 0 then Exit;` hoặc `Max(1, Denom)` trước khi chia.
- **Avoid**:
```pascal
ColW := ClientWidth div ColumnCount;
```
- **Recommended**:
```pascal
if ColumnCount > 0 then ColW := ClientWidth div ColumnCount else ColW := 0;
```
- **See also**: `LAYOUT_CLIP`

## `EAccessViolation` — Truy cập con trỏ nil hoặc handle Win32/COM đã hủy

- **Category**: Runtime / Pointer & Win32
- **Where**: Dereference `nil`, gọi hàm trên object đã Free, hoặc HWND đóng bất ngờ
- **Cause**: Gọi method trên biến chưa `Create`, hoặc callback Win32 (`WndProc`/timer/thread) chạm tới form/control vừa bị hủy.
- **Debug Tip**: Build `pbuild debug` và chạy dưới `pdr` hoặc `pascal_ide` F9 để lấy full backtrace `frames`.
- **Fix**: Kiểm tra `if Obj = nil then Exit;`, hủy timer/thread trước khi Free form và gắn `[Weak]` ở slot callback.
- **Avoid**:
```pascal
Form.Caption := 'OK'; { khi Form = nil }
```
- **Recommended**:
```pascal
if Form <> nil then Form.Caption := 'OK';
```
- **See also**: `ARC_CYCLE, OWNER_VS_PARENT`

## `EConvertError` — Ép kiểu chuỗi sang số/ngày thất bại (`StrToInt`, `StrToFloat`)

- **Category**: Runtime / Parsing
- **Where**: Đọc cấu hình, parse CSV/INI hoặc ô nhập liệu của người dùng
- **Cause**: Chuỗi rỗng, còn khoảng trắng dư hoặc chứa chữ không phải số.
- **Debug Tip**: In nguyên chuỗi đầu vào trước khi gọi `StrToInt` trong nhánh `except`.
- **Fix**: Dùng `StrToIntDef(Trim(S), 0)`, `StrToInt64Def`, hoặc `TryStrToFloat(Trim(S), Val)` cho input không tin cậy.
- **Avoid**:
```pascal
Port := StrToInt(Ini.ReadString('net', 'port', ''));
```
- **Recommended**:
```pascal
Port := StrToIntDef(Trim(Ini.ReadString('net', 'port', '8080')), 8080);
```
- **See also**: `EDatabaseError`

## `EInOutError` — Lỗi đọc/ghi tệp hoặc thư mục không tồn tại

- **Category**: Runtime / File I/O
- **Where**: `Streams` (`TFileInputStream`/`TFileOutputStream`), `IO.Files` (`FindFiles`, `ListDirectory`)
- **Cause**: Đường dẫn không tồn tại, thư mục cha chưa được tạo, tệp đang bị process khác khóa, hoặc thiếu quyền ghi.
- **Debug Tip**: Kiểm tra đường dẫn tuyệt đối đã `ExpandFileName` xem thư mục cha đã có chưa.
- **Fix**: Kiểm tra `FileExists` trước khi đọc và gọi `ForceDirectories(ExtractFilePath(ExpandFileName(Path)))` trước khi tạo tệp.
- **Avoid**:
```pascal
FS := TFileOutputStream.Create('out\data\log.txt');
```
- **Recommended**:
```pascal
ForceDirectories(ExtractFilePath(ExpandFileName(P))); FS := TFileOutputStream.Create(P);
```
- **See also**: `LINT-014`

## `EInvalidOperation` — Gọi thao tác không hợp lệ với trạng thái đối tượng hiện tại

- **Category**: Runtime / State Machine
- **Where**: `TDataSet` (sửa khi chưa mở), `TBinaryReader`, collection/queue rỗng
- **Cause**: Ví dụ gọi `Pop`/`Dequeue` trên hàng đợi rỗng hoặc gọi `Post()` khi không ở `dsEdit`/`dsInsert`.
- **Debug Tip**: Chạy bản `--debug` (`lib-debug\`) để nhận thêm chi tiết tên class/method và trạng thái hiện tại.
- **Fix**: Kiểm tra điều kiện tiền đề (`Active`, `State in [dsEdit, dsInsert]`, `Count > 0`) trước khi gọi.
- **Avoid**:
```pascal
DS.FieldByName('name').AsString := 'X'; { quên Open() hoặc Edit() }
```
- **Recommended**:
```pascal
if not DS.Active then DS.Open(); DS.Edit(); DS.FieldByName('name').AsString := 'X'; DS.Post();
```
- **See also**: `EDatabaseError`

## `ARC_CYCLE` — Vòng tham chiếu mạnh (Strong Reference Cycle) dưới ARC

- **Category**: Memory / Architecture
- **Where**: Quan hệ cha-con, Observer-Subscriber, DataSource-DataLink, Closure bắt `Self`
- **Cause**: ARC chỉ giải phóng khi refcount về 0. Nếu A giữ B và B giữ A bằng tham chiếu mạnh, cả hai tồn tại tới hết chương trình.
- **Debug Tip**: Kiểm tra số object leak với `--debug`; nếu toàn bộ cây Form/Control cùng bị giữ lại thì chắc chắn còn 1 vòng `[Weak]` hoặc `FOn*` chưa cắt.
- **Fix**: 1) Gắn `[Weak]` chiều con -> cha; 2) Dùng box wrapper `[Weak]` cho danh sách listener; 3) Gán `FOn* := nil` trong `Destroy`.
- **Avoid**:
```pascal
TChild = class private FParent: TParent; end;
```
- **Recommended**:
```pascal
TChild = class private [Weak] FParent: TParent; end;
```
- **See also**: `LINT-005, LINT-006, MEM_LEAK`

## `MEM_LEAK` — Báo cáo rò rỉ bộ nhớ từ trình theo dõi ARC/Heap (`--debug`)

- **Category**: Runtime / Debug (--debug)
- **Where**: Cuối vòng đời chương trình khi biên dịch với `--debug` / `-d BLAISE_MEM_DEBUG`
- **Cause**: Có khối nhớ cấp phát chưa được giải phóng (`GetMem` quên `FreeMem`), hoặc tồn tại `ARC_CYCLE`.
- **Debug Tip**: Dùng `pbuild test --debug`: bộ test mẫu của SDK luôn kiểm tra exit code `0` và output không chứa chữ `leak`.
- **Fix**: Kiểm tra cặp `Create/Free`, `GetMem/FreeMem`, các biến toàn cục giữ interface/object lúc thoát và xử lý `LINT-005`/`LINT-006`.
- **Avoid**:
```pascal
GetMem(Buf, 256); { quên FreeMem }
```
- **Recommended**:
```pascal
GetMem(Buf, 256); try ... finally FreeMem(Buf); end;
```
- **See also**: `ARC_CYCLE, LINT-005, LINT-006`

## `D2D_RECREATE` — Mất RenderTarget Direct2D (`D2DERR_RECREATE_TARGET`) hoặc vẽ đen màn hình

- **Category**: GUI / Direct2D
- **Where**: `gui.d2d.pas`, `libflatui`, `lib2dui` khi đổi DPI màn hình, Sleep/Lock máy hoặc resize mạnh
- **Cause**: DirectX tái tạo device hoặc control giữ nhầm con trỏ brush/render target sau khi reset.
- **Debug Tip**: Trong `lib-debug\`, `TD2DCanvas` tự log `[DEBUG gui.d2d]` ra `StdErr` nếu có thao tác vẽ sai thứ tự `BeginPaint/EndPaint`.
- **Fix**: Luôn vẽ trong `DoPaint` qua `TD2DCanvas`, không lưu raw `FRenderTarget` ra ngoài và bọc `try..finally D.EndPaint()`.
- **Avoid**:
```pascal
C := FCanvas.Create(); C.FillRect(...); { không kiểm tra BeginPaint }
```
- **Recommended**:
```pascal
if D.BeginPaint(Handle, EffectiveDpi(), PW, PH) then try D.FillRect(...); finally D.EndPaint(); end;
```
- **See also**: `LINT-010`

## `OWNER_VS_PARENT` — Nhầm lẫn `Owner` (`Create(AOwner)`) và `Parent` (`Ctrl.Parent := Panel`)

- **Category**: GUI / Ownership
- **Where**: Tạo control động trên Form / Panel / Layout container (`gui.controls`, `ui.layout`)
- **Cause**: `Owner` chịu trách nhiệm gọi `Free` toàn bộ cây (`TComponent.Destroy`), còn `Parent` quản lý HWND hiển thị & sắp xếp (`TWinControl`).
- **Debug Tip**: Nếu `Create(nil)` mà chỉ gán `Parent := Form`, khi `Form.Free()` các control con sẽ không tự giải phóng!
- **Fix**: Luôn truyền `Owner` đúng vòng đời (`TButton.Create(Form)`), rồi mới gán `Parent` (`Btn.Parent := Panel`).
- **Avoid**:
```pascal
Btn := TButton.Create(nil); Btn.Parent := Form; { leak khi Form đóng }
```
- **Recommended**:
```pascal
Btn := TButton.Create(Form); Btn.Parent := SubPanel;
```
- **See also**: `ARC_CYCLE, MEM_LEAK`

## `LAYOUT_CLIP` — Mất phần nội dung dưới cùng khi thu nhỏ cửa sổ hoặc sai scroll range

- **Category**: GUI / Responsive Layout
- **Where**: Dùng container `TUiStackLayout`, `TUiFlexLayout`, `TUiScrollBox` (`ui.layout`, `flat.*`)
- **Cause**: Đặt control theo tọa độ cứng (`SetBounds`) thay vì container layout, hoặc quên cập nhật `ScrollContentHeight` / `AutoScroll` sau khi `Realign()`.
- **Debug Tip**: Kiểm tra xem panel cha đã đặt `Align := alClient` hoặc `AutoScroll := True` chưa.
- **Fix**: Dùng `TUiDockLayout` + `TUiFlexLayout`/`TUiGridLayout` và bọc bằng `BeginUpdate/EndUpdate`.
- **Avoid**:
```pascal
Panel.SetBounds(0, 500, 800, 300); { bị cắt ở màn 768px }
```
- **Recommended**:
```pascal
Lay := TUiDockLayout.Create(Form); Lay.Parent := Form; Lay.Align := alClient;
```
- **See also**: `LINT-007`

## `ESqliteError` — Lỗi SQLite hoặc thiếu thư viện động `sqlite3.dll`

- **Category**: Database / SQLite
- **Where**: `Data.Sqlite` (`TSqliteDb`, `TSqliteStmt`) và `db.sqlite` (`TSqliteDataset`)
- **Cause**: Câu lệnh SQL sai tên bảng/cột, vi phạm ràng buộc UNIQUE/NOT NULL, hoặc thiếu `sqlite3.dll` 64-bit cùng thư mục `.exe`/`PATH`.
- **Debug Tip**: Gọi `IsSqliteAvailable()` trước khi mở DB; luôn dùng `Prepare` + `BindText`/`BindInt64` tránh lỗi nháy đơn SQL.
- **Fix**: Kiểm tra `sqlite3.dll` (x64) và dùng câu lệnh tham số hóa hoặc `TSqliteDataset` với `KeyField`.
- **Avoid**:
```pascal
Db.Exec('INSERT INTO users VALUES (''' + Name + ''')');
```
- **Recommended**:
```pascal
St := Db.Prepare('INSERT INTO users(name) VALUES (?)'); try St.BindText(1, Name); St.Step(); finally St.FinalizeStmt(); St.Free(); end;
```
- **See also**: `EDatabaseError`

## `EDatabaseError` — Lỗi thao tác Dataset (`FieldByName` không thấy, `Required` rỗng, chưa `Open`)

- **Category**: Database / libdb
- **Where**: `db.core` (`TDataSet`/`TField`), `db.mem` (`TMemDataset`), `db.sqlite` (`TSqliteDataset`)
- **Cause**: Truy cập tên field sai chính tả, `Post()` bỏ trống trường `Required := True`, hoặc ghi giá trị khi Dataset đang `dsInactive`.
- **Debug Tip**: Khi build bằng `pbuild debug` (`lib-debug\`), `libdb.a` sẽ in kèm tên method (`db.core.TDataSet.FieldByName`), `RecNo` và danh sách mọi field hợp lệ!
- **Fix**: Mở Dataset bằng `Open()`, kiểm tra `FieldIndexOf(Name) >= 0` nếu cột động, và gán đủ các cột `Required` trước `Post()`.
- **Avoid**:
```pascal
DS.FieldByName('emial').AsString := 'a@b.com'; { sai tên cột }
```
- **Recommended**:
```pascal
if DS.FieldIndexOf('email') >= 0 then DS.FieldByName('email').AsString := 'a@b.com';
```
- **See also**: `ESqliteError, EInvalidOperation`

## `NET_TLS` — Kết nối mạng hoặc HTTPS thất bại / treo chờ phản hồi

- **Category**: Networking / HTTP / TLS
- **Where**: `Net.Http.Client`, `Net.Http.Client.Tls`, `Net.Http.Server`, `Net.Tcp`
- **Cause**: Gọi URL `https://` nhưng quên `uses Net.Http.Client.Tls;`, server chưa lắng nghe port, hoặc quên đặt `ConnectTimeoutMs`/`ReadTimeoutMs`.
- **Debug Tip**: Thử gọi trên loopback `127.0.0.1` với HTTP thường trước để tách lỗi mạng/firewall khỏi lỗi chứng chỉ TLS.
- **Fix**: Thêm `uses Net.Http.Client.Tls` khi gọi HTTPS, luôn cấu hình timeout trên `THttpClient`, và chạy server trên thread riêng nếu gọi trong GUI.
- **Avoid**:
```pascal
Client.Get('https://example.com'); { quên Net.Http.Client.Tls }
```
- **Recommended**:
```pascal
uses Net.Http.Client, Net.Http.Client.Tls; Client.ConnectTimeoutMs := 5000; Resp := Client.Get('https://example.com');
```
- **See also**: `EInOutError`

