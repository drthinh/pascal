{
  libinfo.explain - Comprehensive Vietnamese error & coding-style explanation catalog (--explain / --list-errors).
}
unit libinfo.explain;

interface

type
  TExplainEntry = record
    Code: string;
    Category: string;
    Title: string;
    Where: string;
    Cause: string;
    DebugTip: string;
    Fix: string;
    BadExample: string;
    GoodExample: string;
    SeeAlso: string;
  end;

function ExplainCount(): Int;
function GetExplainEntry(AIndex: Int): TExplainEntry;
function FindExplainMatch(const AQuery: string; out AEntry: TExplainEntry): Boolean;
procedure PrintExplainList;
function RunExplainQuery(const AQuery: string): Boolean;

implementation

uses
  SysUtils, StrUtils;

function MakeEntry(const ACode, ACat, ATitle, AWhere, ACause, ADebugTip,
  AFix, ABad, AGood, ASeeAlso: string): TExplainEntry;
begin
  Result.Code := ACode;
  Result.Category := ACat;
  Result.Title := ATitle;
  Result.Where := AWhere;
  Result.Cause := ACause;
  Result.DebugTip := ADebugTip;
  Result.Fix := AFix;
  Result.BadExample := ABad;
  Result.GoodExample := AGood;
  Result.SeeAlso := ASeeAlso;
end;

procedure LoadCatalog(var AItems: array of TExplainEntry; out ACount: Int);
  procedure Push(const ACode, ACat, ATitle, AWhere, ACause, ADebugTip,
    AFix, ABad, AGood, ASeeAlso: string);
  begin
    if ACount < Int(Length(AItems)) then
    begin
      AItems[ACount] := MakeEntry(ACode, ACat, ATitle, AWhere, ACause,
        ADebugTip, AFix, ABad, AGood, ASeeAlso);
      Inc(ACount);
    end;
  end;
begin
  ACount := 0;
  { 1. LINT-001..015 }
  Push('LINT-001', 'Style / Type System',
    'Sử dụng kiểu Delphi/TP cũ thay cho kiểu chuẩn Blaise',
    'Biến, trường class/record, tham số hoặc kiểu trả về dùng Integer/Cardinal/Double/AnsiString',
    'Kiểu cũ dễ gây nhầm độ rộng bit trên x64 hoặc phụ thuộc vào unit tương thích ClassicPascalTypes.',
    'Kiểm tra dòng/cột ở cảnh báo; tìm trong cả unit xem có đang dùng `uses ClassicPascalTypes` không.',
    'Thay bằng Int (mảng/kích thước), Int32 (GUI/số đếm), Int64, UInt32, Float64, Boolean, string.',
    'var Count: Integer; Rate: Double; Text: AnsiString;',
    'var Count: Int32; Rate: Float64; Text: string;',
    'ESemanticError, LINT-013');
  Push('LINT-002', 'Architecture / Layering',
    'Đảo tầng phụ thuộc giữa các unit SDK',
    'Mệnh đề uses ở interface hoặc implementation của gui.*, ui.*, db.*',
    'Tầng thấp hơn gọi ngược lên tầng cao (gui.* < ui.* < db.* < flat.*/ui2d.*) gây phình app tối giản và vòng phụ thuộc.',
    'Chạy `pbuild graph` để xem thứ tự phụ thuộc giữa các unit/project.',
    'Tách kiểu dữ liệu dùng chung xuống tầng nền (như flat.base, gui.classes) thay vì kéo tầng cao xuống.',
    'unit gui.panel; uses flat.controls;',
    'unit flat.panel; uses gui.controls, ui.theme;',
    'IFACE_MISMATCH, OWNER_VS_PARENT');
  Push('LINT-003', 'Style / Naming',
    'Sai quy ước tiền tố định danh (T / E / I / F / On)',
    'Khai báo class, record, enum, interface, field private/protected hoặc property sự kiện',
    'Đặt tên thiếu tiền tố khiến khó phân biệt vai trò hoặc linter không nhận ra trường FOn* cần dọn trong Destroy.',
    'Bật --check --lint trong IDE để gạch vàng đúng tên biểu tượng sai quy ước.',
    'Class/Record/Enum dùng T*, Exception dùng E*, Interface dùng I*, field nội bộ dùng F*, event property dùng On*.',
    'widget = class private count: Int32; public property ClickEvt: TNotifyEvent; end;',
    'TWidget = class private FCount: Int32; FOnClick: TNotifyEvent; public property OnClick: TNotifyEvent read FOnClick write FOnClick; end;',
    'LINT-006, LINT-009');
  Push('LINT-004', 'Encapsulation',
    'Public instance field trên class có method/property',
    'Khai báo field ở vùng public/published của class nghiệp vụ hoặc control',
    'Truy cập trực tiếp trường public bỏ qua setter validation/Invalidate/Realign và phá vỡ tính đóng gói.',
    'Nếu là form class sinh bởi frm2pas hoặc app container cố tình public controls, dùng {$LINT OFF LINT-004}.',
    'Đưa field vào private (F*) và bọc qua property read/write; hoặc thêm pragma tắt cục bộ có chủ đích.',
    'TCard = class public Title: string; procedure DoPaint; end;',
    'TCard = class private FTitle: string; procedure SetTitle(const AV: string); public property Title: string read FTitle write SetTitle; end;',
    'LINT-007');
  Push('LINT-005', 'Memory / ARC Cycle',
    'Trường tham chiếu ngược thiếu thuộc tính [Weak]',
    'Field dạng FOwner*, FParent*, FHost*, FGrid, FNav, FControl, FDataSource, FDataSet',
    'Blaise dùng ARC (không có GC quét chu trình): hai đối tượng giữ strong ref qua lại sẽ rò rỉ bộ nhớ vĩnh viễn.',
    'Build và chạy test với `pascal --debug` hoặc `pbuild test --debug`; tìm cụm `memory leak(s)` ở stdout.',
    'Gắn `[Weak]` trước trường tham chiếu ngược về parent/owner/data source và gán `nil` trong Destroy.',
    'private FParentCtrl: TWinControl; FDataSource: TDataSource;',
    'private [Weak] FParentCtrl: TWinControl; [Weak] FDataSource: TDataSource;',
    'ARC_CYCLE, MEM_LEAK, LINT-006');
  Push('LINT-006', 'Memory / Destructor',
    'Destroy thiếu inherited Destroy() hoặc quên FOn* := nil',
    'Thân `destructor Destroy; override;` của các lớp con',
    'Quên `inherited Destroy()` bỏ sót dọn tài nguyên lớp cha; quên `FOn* := nil` giữ closure bắt ngược `Self` tạo chu trình ARC.',
    'Chạy `pascal --debug`: nếu thấy `leak` ở TMethod/Closure/TForm, kiểm tra tất cả `FOn*` trong Destroy.',
    'Luôn gán mọi trường `FOn* := nil`, giải phóng/Stop đối tượng con, rồi kết thúc bằng `inherited Destroy()`.',
    'destructor TMyBtn.Destroy; begin FBuf := nil; end;',
    'destructor TMyBtn.Destroy; begin FOnClick := nil; FBuf := nil; inherited Destroy(); end;',
    'MEM_LEAK, LINT-005, LINT-011');
  Push('LINT-007', 'GUI / Property Setter',
    'Property trực quan/layout ghi thẳng vào field F*',
    'Property Radius, Padding, Gap*, Variant, Icon, Caption, Color, Checked, Position, Title, Subtitle',
    'Ghi trực tiếp `write F*` bỏ qua kiểm tra biên và không gọi `Invalidate()` hoặc `Realign()`, làm UI không cập nhật.',
    'Khi đổi property lúc chạy mà control không vẽ lại cho tới khi resize cửa sổ, chính là lỗi thiếu setter.',
    'Đổi thành `write Set*`, kiểm tra giá trị mới (clamp >= 0) và gọi `Invalidate()` / `Realign()`.',
    'property Radius: Int32 read FRadius write FRadius;',
    'property Radius: Int32 read FRadius write SetRadius;',
    'LAYOUT_CLIP, LINT-004');
  Push('LINT-008', 'Maintainability',
    'Hàm/thủ tục vượt ngưỡng độ dài thân (mặc định 180 dòng)',
    'Phân hệ có BuildLayout, WndProc, parser hoặc hàm xử lý gom nhiều trách nhiệm',
    'Hàm quá dài làm tăng độ phức tạp vòng lặp, khó đặt breakpoint và dễ lọt bug ở nhánh phụ.',
    'Có thể nới ngưỡng tạm cho file sinh tự động bằng `--lint-max-lines 250` hoặc `max-routine-lines=` trong project.ini.',
    'Tách từng giai đoạn thành private helper nhỏ, mỗi hàm xử lý một công việc rõ ràng.',
    'procedure BuildScreen; begin { 320 dòng tạo toàn bộ form } end;',
    'procedure BuildTopBar; ... procedure BuildGrid; ... procedure BuildScreen; begin BuildTopBar(); BuildGrid(); end;',
    'LINT-014');
  Push('LINT-009', 'Style / Naming Details',
    'Tham số thiếu A*, hằng toàn unit thiếu UPPER_SNAKE_CASE hoặc pointer thiếu P*',
    'Khai báo parameter của routine, const cấp unit/program hoặc type alias `^T`',
    'Không đồng bộ tiền tố làm code thiếu nhất quán với bộ SDK chuẩn (`gui`, `ui`, `flat`, `db`).',
    'Ngoại lệ: `Sender: TObject` và hàm `external` C API được miễn kiểm tra tiền tố `A`.',
    'Dùng `A*` cho tham số, `UPPER_SNAKE_CASE` cho hằng >= 3 ký tự, và `P*` cho pointer type.',
    'type TItemPtr = ^TItem; const MaxItems = 64; procedure SetVal(val: Int32);',
    'type PItemPtr = ^TItem; const MAX_ITEMS = 64; procedure SetVal(AVal: Int32);',
    'LINT-003');
  Push('LINT-010', 'GUI / Direct2D Safety',
    'Gọi BeginPaint bên trong try hoặc thiếu EndPaint trong finally',
    'Phương thức `DoPaint` hoặc hàm vẽ dùng `TD2DCanvas` (`gui.d2d`)',
    'Nếu `BeginPaint` trả `False` mà nằm trong `try`, khối `finally` vẫn gọi `EndPaint` sai trạng thái; bản `lib-debug` sẽ cảnh báo cả khi vẽ ngoài `BeginPaint`.',
    'Build `--debug` để `lib-debug` (`gui.d2d`) in `[DEBUG gui.d2d]` ngay khi có lệnh vẽ gọi ngoài cặp BeginPaint/EndPaint.',
    'Luôn kiểm tra `if (D = nil) or (not D.BeginPaint(...)) then Exit;` TRƯỚC `try`, rồi đặt `D.EndPaint();` trong `finally`.',
    'try if D.BeginPaint(Handle, Dpi, W, H) then D.Clear(Bg); finally D.EndPaint(); end;',
    'if (D = nil) or (not D.BeginPaint(Handle, Dpi, W, H)) then Exit; try D.Clear(Bg); finally D.EndPaint(); end;',
    'D2D_RECREATE');
  Push('LINT-011', 'GUI / Observer Lifecycle',
    'Class có SubscribeControl / FTween nhưng Destroy không hủy đăng ký/dừng animation',
    'Class custom widget dùng `UiThemeManager()` hoặc `TUiTween` (`ui.theme`, `ui.animate`)',
    'Sau khi control bị Free, theme manager hoặc timer tick vẫn gọi callback vào vùng nhớ đã giải phóng gây crash.',
    'Chạy test đổi theme Dark <-> Light liên tục và đóng cửa sổ khi tween đang chạy dưới `--debug`.',
    'Trong `Destroy`: gọi `UiThemeManager().UnsubscribeControl(Self)`, `FTween.Stop()` và `FTween.OnStep := nil`.',
    'constructor Create; begin UiThemeManager().SubscribeControl(Self); end; { không Destroy }',
    'destructor Destroy; begin UiThemeManager().UnsubscribeControl(Self); inherited Destroy(); end;',
    'LINT-006, MEM_LEAK');
  Push('LINT-012', 'Performance / Memory',
    'Gọi SetLength(Arr, Length(Arr) + 1) lặp liên tục trong vòng lặp',
    'Vòng lặp `for` / `while` / `repeat` nạp dữ liệu, parse hoặc vẽ',
    'Mỗi lần tăng 1 phần tử có thể sao chép toàn bộ mảng, biến thao tác đọc N dòng thành O(N^2) và áp lực heap lớn.',
    'So sánh thời gian chạy dưới `Time.Stopwatch` trước và sau khi preallocate / nhân đôi `Cap := Cap * 2`.',
    'Biết trước số lượng thì `SetLength(Arr, Total)` 1 lần; chưa biết thì tăng gấp đôi dung lượng `Cap` rồi cắt đúng cuối vòng lặp.',
    'while NextRow do begin SetLength(Rows, Length(Rows) + 1); Rows[High(Rows)] := R; end;',
    'if Cnt >= Cap then begin Cap := Cap * 2; SetLength(Rows, Cap); end; ... SetLength(Rows, Cnt);',
    'LINT-008');
  Push('LINT-013', 'Correctness / 0-based String',
    'Vòng lặp `1 to Length(S)` hoặc truy cập `S[Length(S)]` trên string 0-based',
    'Mọi hàm xử lý chuỗi Blaise (`string` đánh chỉ số `0 .. Length(S) - 1`)',
    'Khác Delphi 1-based, Blaise dùng chuỗi 0-based UTF-8 nên lặp từ `1` bỏ sót ký tự đầu `S[0]` và `S[Length(S)]` đọc trỏ null/vượt biên.',
    'Kiểm tra xem string có đang thiếu byte đầu hoặc trả về rác ở byte cuối hay không.',
    'Luôn viết `for I := 0 to Length(S) - 1 do` và `Copy(S, Start0, Count)`; nhớ `Pos(...)` trả `-1` khi không thấy.',
    'for I := 1 to Length(S) do ProcessByte(S[I]);',
    'for I := 0 to Length(S) - 1 do ProcessByte(S[I]);',
    'ERangeError, LINT-001');
  Push('LINT-014', 'Resource Hygiene',
    'Khởi tạo `.Create(...)` cục bộ mà hàm không có khối `try..finally`',
    'Tạo `TFileInputStream`, `TFileOutputStream`, `TMemDataset`, `TSqliteDb`, `TProcess`, `TStringList` cục bộ',
    'Khi ngoại lệ xảy ra giữa chừng, handle tệp/socket/DB có thể chưa kịp đóng ngay ở điểm lỗi.',
    'Nếu đối tượng được trả về cho caller qua `Result := Obj` hoặc lưu vào field, linter sẽ tự bỏ qua.',
    'Đặt ngay `try ... finally Obj.Free(); end;` (với stream gọi thêm `.Close()`).',
    'FS := TFileOutputStream.Create(Path); FS.Write(Buf, N); FS.Free();',
    'FS := TFileOutputStream.Create(Path); try FS.Write(Buf, N); finally FS.Close(); FS.Free(); end;',
    'EInOutError, MEM_LEAK');
  Push('LINT-015', 'Structure / Hygiene',
    'Trùng unit trong `uses` hoặc khai báo member đảo thứ tự visibility',
    'Đầu unit (`uses`) hoặc thân `class` (đảo `public` lên trước `private`/`protected`)',
    'Trùng unit giữa `interface` và `implementation`, hoặc trộn lẫn tầm vực làm mã khó đọc và dễ nhầm quyền truy cập.',
    'Sửa cảnh báo đầu tiên từ trên xuống; giữ 1 danh sách `private -> protected -> public -> published`.',
    'Loại bỏ tên unit trùng trong `uses` và gom trường/method theo đúng thứ tự tầm vực chuẩn.',
    'TBox = class public A: Int32; private FVal: Int32; end;',
    'TBox = class private FVal: Int32; public property A: Int32 read FVal; end;',
    'LINT-002');

  { 2. Compiler & Build Errors }
  Push('EParseError', 'Compiler / Syntax',
    'Lỗi cú pháp trình biên dịch Pascal (Parser)',
    'Pha đọc/phân tích cú pháp trước khi kiểm tra kiểu',
    'Thiếu `;`, thiếu `end`, viết `class function` thay vì `static function`, hoặc đặt `{` `}` trong comment `{ ... }` (không lồng được).',
    'Kiểm tra dòng ngay TRƯỚC vị trí dòng/cột compiler báo; dùng `(* ... *)` cho comment chứa dấu ngoặc nhọn.',
    'Sửa dấu câu/từ khóa theo đúng chuẩn Object Pascal / Blaise.',
    '{ Demo {{key}} } class function TApp.Build(): TApp;',
    '(* Demo {{key}} *) static function TApp.Build(): TApp;',
    'STATIC_METHOD, ESemanticError');
  Push('ESemanticError', 'Compiler / Semantic',
    'Lỗi tên biểu tượng, kiểu dữ liệu hoặc chữ ký hàm (Semantic)',
    'Pha kiểm tra kiểu và độ khả kiến (`private`/`protected`/`public`)',
    'Chưa thêm unit cần thiết vào `uses`, sai kiểu tham số, hoặc dùng `Integer` mà chưa đổi sang `Int32` (hay chưa `uses ClassicPascalTypes`).',
    'Dùng `libinfo --search <TênSymbol>` hoặc `pascal_ide` (Ctrl+Space / problems panel) để xem đúng unit & signature.',
    'Bổ sung đúng unit vào `uses` hoặc sửa kiểu biến/tham số khớp khai báo trong `.a`.',
    'var X: Integer; SL: TStringList; { thiếu ClassicPascalTypes / Classes }',
    'uses Classes; var X: Int32; SL: TStringList;',
    'UNIT_NOT_FOUND, LINT-001');
  Push('UNIT_NOT_FOUND', 'Compiler / Search Path',
    'Không tìm thấy unit hoặc chưa có đường dẫn tìm kiếm (`--unit-path`)',
    'Pha nạp dependency trước khi biên dịch',
    'Unit nằm ở thư mục con (`src\`, thư viện khác) chưa khai báo trong `unit-path=` hoặc dùng `blaise.cfg` sai vị trí.',
    'Chạy `pascal --print-unit-paths` hoặc `pbuild graph` để kiểm tra toàn bộ thư mục đang tìm.',
    'Thêm `unit-path=src; ..\common` trong `project.ini`, hoặc truyền `--unit-path` khi gọi `pascal.exe`.',
    'pascal --source src\main.pas { trong đó src\ dùng thư mục deps\ nhưng không truyền --unit-path }',
    'unit-path=src; deps  trong project.ini rồi chạy `pbuild build`',
    'IFACE_MISMATCH, DUPLICATE_LABEL');
  Push('IFACE_MISMATCH', 'Build / Unit Cache',
    'Sai lệch chữ ký `.o` / `.a` với bản `pascal.exe` hiện tại',
    'Đọc `.blaise.iface` từ `.pbuild-cache` hoặc `lib\*.a`',
    'Bạn vừa nâng cấp/sửa `pascal.exe` nhưng `.pbuild-cache` hoặc file `.a` vẫn giữ mã máy/hash biên dịch từ bản `pascal.exe` cũ.',
    'Kiểm tra xem `pascal.exe` có bị chỉnh sửa sau khi build `lib\*.a` hay `.pbuild-cache` còn file cũ không.',
    'Chạy `pbuild rebuild` (`--force`) cho dự án, hoặc chạy `win64\build-release.ps1` để đồng bộ cả compiler lẫn 10 archive.',
    'Biên dịch lại compiler xong chạy thẳng `pbuild build` với .pbuild-cache cũ',
    'win64\build-release.ps1 -> pbuild rebuild',
    'UNIT_NOT_FOUND');
  Push('STATIC_METHOD', 'Blaise Language Rule',
    'Dùng `class function/procedure/var` thay cho `static`',
    'Khai báo method/field gắn với bản thân class (không nhận Self)',
    'Blaise giữ từ khóa `class` cho `class operator`, còn method/field/property cấp lớp phải dùng `static`.',
    'Thường báo lỗi parse ngay từ chữ `class function` hoặc `class procedure`.',
    'Đổi `class function` / `class procedure` thành `static function` / `static procedure`.',
    'class function CreateDefault: TConfig;',
    'static function CreateDefault: TConfig;',
    'EParseError');
  Push('POINTER_TEMP_ARRAY', 'Blaise Memory Safety',
    'Gọi `Pointer(FuncReturningDynArray())` trên giá trị tạm',
    'Ép kiểu `Pointer(...)` khi gọi Win32 API (ví dụ `CopyFileW`, `Utf8ToWide`)',
    'Kết quả mảng động từ hàm được giải phóng ở cuối biểu thức; lấy `Pointer(...)` trực tiếp sẽ trỏ tới vùng nhớ vừa giải phóng.',
    'Trình biên dịch chặn ngay ở bước semantic bằng thông báo rõ dòng/cột.',
    'Gán kết quả mảng động vào biến cục bộ trước rồi mới truyền `Pointer(VarBuf)`.',
    'CopyFileW(Pointer(Utf8ToWide(Src)), Pointer(Utf8ToWide(Dst)), 0);',
    'WSrc := Utf8ToWide(Src); WDst := Utf8ToWide(Dst); CopyFileW(Pointer(WSrc), Pointer(WDst), 0);',
    'ESemanticError');
  Push('DUPLICATE_LABEL', 'Assembler / Unit Structure',
    'Trùng nhãn hàm/symbol trong nội bộ asm hoặc định nghĩa trùng tên',
    'Pha assemble nội bộ (`Internal assembler error: duplicate label`)',
    'Khai báo 2 hàm không đánh dấu `overload` trùng tên nhau trong cùng unit/class, hoặc lỡ dán 2 thân hàm giống nhau.',
    'Tìm tên hàm xuất hiện sau `duplicate label:` trong file `.pas` tương ứng.',
    'Xóa thân hàm bị lặp hoặc thêm directive `overload;` khi nạp chồng khác tham số.',
    'function Foo(A: Int32): Int32; begin end; function Foo(A: Int32): Int32; begin end;',
    'function Foo(A: Int32): Int32; overload; ... function Foo(const S: string): Int32; overload;',
    'EParseError');
  Push('LINK_UNDEF', 'Linker / Imports',
    'Thiếu symbol khi link (`undefined symbol`)',
    'Pha link ELF/PE cuối cùng',
    'Một class method đã khai báo ở phần class nhưng quên viết thân ở `implementation`, hoặc unit cần `.a`/`.dll` chưa có trong `lib=` / `blaise.cfg`.',
    'Kiểm tra tên symbol bị thiếu: `TenClass_TenMethod` là thiếu thân method; `_imp_*` là sai tên hàm DLL external.',
    'Viết đủ phần thân ở `implementation` hoặc bổ sung `--lib` / tên DLL đúng chính tả Win32 (`kernel32`, `ws2_32`, `advapi32`).',
    'TApp = class procedure Run; end; { quên viết procedure TApp.Run; }',
    'procedure TApp.Run; begin end;',
    'IFACE_MISMATCH, ESqliteError');

  { 3. Runtime & Memory }
  Push('ERangeError', 'Runtime / Bounds',
    'Truy cập vượt biên mảng hoặc chuỗi',
    'Mọi phép lấy chỉ số `Arr[I]` / `S[I]` khi chỉ số `< 0` hoặc `>= Length(...)`',
    'Nhầm chỉ số 1-based trên chuỗi/mảng động 0-based của Blaise hoặc quên kiểm tra mảng rỗng trước khi lấy `Arr[0]`.',
    'Build bằng `pbuild debug` (dùng `lib-debug\`) và đặt breakpoint ở `pdr` để xem đúng giá trị biến đếm lúc văng exception.',
    'Kiểm tra `(I >= 0) and (I < Length(Arr))` trước khi đọc/ghi.',
    'Result := Items[Count];',
    'if (Idx >= 0) and (Idx < Length(Items)) then Result := Items[Idx];',
    'LINT-013, EAccessViolation');
  Push('EDivByZero', 'Runtime / Arithmetic',
    'Chia cho 0 (nguyên `div`/`mod` hoặc số thực `/`)',
    'Phép chia layout (`AvailW div ColCount`), tính tỷ lệ phần trăm, benchmark',
    'Chia trước khi kiểm tra số phần tử / kích thước chiều rộng/cao màn hình (khi control vừa tạo chưa có kích thước `ClientWidth = 0`).',
    'Đặc biệt hay gặp trong `Realign` hoặc `DoPaint` lúc cửa sổ bị minimize (`Width = 0`, `Height = 0`).',
    'Luôn chặn `if Cols <= 0 then Exit;` hoặc `Max(1, Denom)` trước khi chia.',
    'ColW := ClientWidth div ColumnCount;',
    'if ColumnCount > 0 then ColW := ClientWidth div ColumnCount else ColW := 0;',
    'LAYOUT_CLIP');
  Push('EAccessViolation', 'Runtime / Pointer & Win32',
    'Truy cập con trỏ nil hoặc handle Win32/COM đã hủy',
    'Dereference `nil`, gọi hàm trên object đã Free, hoặc HWND đóng bất ngờ',
    'Gọi method trên biến chưa `Create`, hoặc callback Win32 (`WndProc`/timer/thread) chạm tới form/control vừa bị hủy.',
    'Build `pbuild debug` và chạy dưới `pdr` hoặc `pascal_ide` F9 để lấy full backtrace `frames`.',
    'Kiểm tra `if Obj = nil then Exit;`, hủy timer/thread trước khi Free form và gắn `[Weak]` ở slot callback.',
    'Form.Caption := ''OK''; { khi Form = nil }',
    'if Form <> nil then Form.Caption := ''OK'';',
    'ARC_CYCLE, OWNER_VS_PARENT');
  Push('EConvertError', 'Runtime / Parsing',
    'Ép kiểu chuỗi sang số/ngày thất bại (`StrToInt`, `StrToFloat`)',
    'Đọc cấu hình, parse CSV/INI hoặc ô nhập liệu của người dùng',
    'Chuỗi rỗng, còn khoảng trắng dư hoặc chứa chữ không phải số.',
    'In nguyên chuỗi đầu vào trước khi gọi `StrToInt` trong nhánh `except`.',
    'Dùng `StrToIntDef(Trim(S), 0)`, `StrToInt64Def`, hoặc `TryStrToFloat(Trim(S), Val)` cho input không tin cậy.',
    'Port := StrToInt(Ini.ReadString(''net'', ''port'', ''''));',
    'Port := StrToIntDef(Trim(Ini.ReadString(''net'', ''port'', ''8080'')), 8080);',
    'EDatabaseError');
  Push('EInOutError', 'Runtime / File I/O',
    'Lỗi đọc/ghi tệp hoặc thư mục không tồn tại',
    '`Streams` (`TFileInputStream`/`TFileOutputStream`), `IO.Files` (`FindFiles`, `ListDirectory`)',
    'Đường dẫn không tồn tại, thư mục cha chưa được tạo, tệp đang bị process khác khóa, hoặc thiếu quyền ghi.',
    'Kiểm tra đường dẫn tuyệt đối đã `ExpandFileName` xem thư mục cha đã có chưa.',
    'Kiểm tra `FileExists` trước khi đọc và gọi `ForceDirectories(ExtractFilePath(ExpandFileName(Path)))` trước khi tạo tệp.',
    'FS := TFileOutputStream.Create(''out\data\log.txt'');',
    'ForceDirectories(ExtractFilePath(ExpandFileName(P))); FS := TFileOutputStream.Create(P);',
    'LINT-014');
  Push('EInvalidOperation', 'Runtime / State Machine',
    'Gọi thao tác không hợp lệ với trạng thái đối tượng hiện tại',
    '`TDataSet` (sửa khi chưa mở), `TBinaryReader`, collection/queue rỗng',
    'Ví dụ gọi `Pop`/`Dequeue` trên hàng đợi rỗng hoặc gọi `Post()` khi không ở `dsEdit`/`dsInsert`.',
    'Chạy bản `--debug` (`lib-debug\`) để nhận thêm chi tiết tên class/method và trạng thái hiện tại.',
    'Kiểm tra điều kiện tiền đề (`Active`, `State in [dsEdit, dsInsert]`, `Count > 0`) trước khi gọi.',
    'DS.FieldByName(''name'').AsString := ''X''; { quên Open() hoặc Edit() }',
    'if not DS.Active then DS.Open(); DS.Edit(); DS.FieldByName(''name'').AsString := ''X''; DS.Post();',
    'EDatabaseError');
  Push('ARC_CYCLE', 'Memory / Architecture',
    'Vòng tham chiếu mạnh (Strong Reference Cycle) dưới ARC',
    'Quan hệ cha-con, Observer-Subscriber, DataSource-DataLink, Closure bắt `Self`',
    'ARC chỉ giải phóng khi refcount về 0. Nếu A giữ B và B giữ A bằng tham chiếu mạnh, cả hai tồn tại tới hết chương trình.',
    'Kiểm tra số object leak với `--debug`; nếu toàn bộ cây Form/Control cùng bị giữ lại thì chắc chắn còn 1 vòng `[Weak]` hoặc `FOn*` chưa cắt.',
    '1) Gắn `[Weak]` chiều con -> cha; 2) Dùng box wrapper `[Weak]` cho danh sách listener; 3) Gán `FOn* := nil` trong `Destroy`.',
    'TChild = class private FParent: TParent; end;',
    'TChild = class private [Weak] FParent: TParent; end;',
    'LINT-005, LINT-006, MEM_LEAK');
  Push('MEM_LEAK', 'Runtime / Debug (--debug)',
    'Báo cáo rò rỉ bộ nhớ từ trình theo dõi ARC/Heap (`--debug`)',
    'Cuối vòng đời chương trình khi biên dịch với `--debug` / `-d BLAISE_MEM_DEBUG`',
    'Có khối nhớ cấp phát chưa được giải phóng (`GetMem` quên `FreeMem`), hoặc tồn tại `ARC_CYCLE`.',
    'Dùng `pbuild test --debug`: bộ test mẫu của SDK luôn kiểm tra exit code `0` và output không chứa chữ `leak`.',
    'Kiểm tra cặp `Create/Free`, `GetMem/FreeMem`, các biến toàn cục giữ interface/object lúc thoát và xử lý `LINT-005`/`LINT-006`.',
    'GetMem(Buf, 256); { quên FreeMem }',
    'GetMem(Buf, 256); try ... finally FreeMem(Buf); end;',
    'ARC_CYCLE, LINT-005, LINT-006');

  { 4. GUI / D2D / DB / Network }
  Push('D2D_RECREATE', 'GUI / Direct2D',
    'Mất RenderTarget Direct2D (`D2DERR_RECREATE_TARGET`) hoặc vẽ đen màn hình',
    '`gui.d2d.pas`, `libflatui`, `lib2dui` khi đổi DPI màn hình, Sleep/Lock máy hoặc resize mạnh',
    'DirectX tái tạo device hoặc control giữ nhầm con trỏ brush/render target sau khi reset.',
    'Trong `lib-debug\`, `TD2DCanvas` tự log `[DEBUG gui.d2d]` ra `StdErr` nếu có thao tác vẽ sai thứ tự `BeginPaint/EndPaint`.',
    'Luôn vẽ trong `DoPaint` qua `TD2DCanvas`, không lưu raw `FRenderTarget` ra ngoài và bọc `try..finally D.EndPaint()`.',
    'C := FCanvas.Create(); C.FillRect(...); { không kiểm tra BeginPaint }',
    'if D.BeginPaint(Handle, EffectiveDpi(), PW, PH) then try D.FillRect(...); finally D.EndPaint(); end;',
    'LINT-010');
  Push('OWNER_VS_PARENT', 'GUI / Ownership',
    'Nhầm lẫn `Owner` (`Create(AOwner)`) và `Parent` (`Ctrl.Parent := Panel`)',
    'Tạo control động trên Form / Panel / Layout container (`gui.controls`, `ui.layout`)',
    '`Owner` chịu trách nhiệm gọi `Free` toàn bộ cây (`TComponent.Destroy`), còn `Parent` quản lý HWND hiển thị & sắp xếp (`TWinControl`).',
    'Nếu `Create(nil)` mà chỉ gán `Parent := Form`, khi `Form.Free()` các control con sẽ không tự giải phóng!',
    'Luôn truyền `Owner` đúng vòng đời (`TButton.Create(Form)`), rồi mới gán `Parent` (`Btn.Parent := Panel`).',
    'Btn := TButton.Create(nil); Btn.Parent := Form; { leak khi Form đóng }',
    'Btn := TButton.Create(Form); Btn.Parent := SubPanel;',
    'ARC_CYCLE, MEM_LEAK');
  Push('LAYOUT_CLIP', 'GUI / Responsive Layout',
    'Mất phần nội dung dưới cùng khi thu nhỏ cửa sổ hoặc sai scroll range',
    'Dùng container `TUiStackLayout`, `TUiFlexLayout`, `TUiScrollBox` (`ui.layout`, `flat.*`)',
    'Đặt control theo tọa độ cứng (`SetBounds`) thay vì container layout, hoặc quên cập nhật `ScrollContentHeight` / `AutoScroll` sau khi `Realign()`.',
    'Kiểm tra xem panel cha đã đặt `Align := alClient` hoặc `AutoScroll := True` chưa.',
    'Dùng `TUiDockLayout` + `TUiFlexLayout`/`TUiGridLayout` và bọc bằng `BeginUpdate/EndUpdate`.',
    'Panel.SetBounds(0, 500, 800, 300); { bị cắt ở màn 768px }',
    'Lay := TUiDockLayout.Create(Form); Lay.Parent := Form; Lay.Align := alClient;',
    'LINT-007');
  Push('ESqliteError', 'Database / SQLite',
    'Lỗi SQLite hoặc thiếu thư viện động `sqlite3.dll`',
    '`Data.Sqlite` (`TSqliteDb`, `TSqliteStmt`) và `db.sqlite` (`TSqliteDataset`)',
    'Câu lệnh SQL sai tên bảng/cột, vi phạm ràng buộc UNIQUE/NOT NULL, hoặc thiếu `sqlite3.dll` 64-bit cùng thư mục `.exe`/`PATH`.',
    'Gọi `IsSqliteAvailable()` trước khi mở DB; luôn dùng `Prepare` + `BindText`/`BindInt64` tránh lỗi nháy đơn SQL.',
    'Kiểm tra `sqlite3.dll` (x64) và dùng câu lệnh tham số hóa hoặc `TSqliteDataset` với `KeyField`.',
    'Db.Exec(''INSERT INTO users VALUES ('''''' + Name + '''''')'');',
    'St := Db.Prepare(''INSERT INTO users(name) VALUES (?)''); try St.BindText(1, Name); St.Step(); finally St.FinalizeStmt(); St.Free(); end;',
    'EDatabaseError');
  Push('EDatabaseError', 'Database / libdb',
    'Lỗi thao tác Dataset (`FieldByName` không thấy, `Required` rỗng, chưa `Open`)',
    '`db.core` (`TDataSet`/`TField`), `db.mem` (`TMemDataset`), `db.sqlite` (`TSqliteDataset`)',
    'Truy cập tên field sai chính tả, `Post()` bỏ trống trường `Required := True`, hoặc ghi giá trị khi Dataset đang `dsInactive`.',
    'Khi build bằng `pbuild debug` (`lib-debug\`), `libdb.a` sẽ in kèm tên method (`db.core.TDataSet.FieldByName`), `RecNo` và danh sách mọi field hợp lệ!',
    'Mở Dataset bằng `Open()`, kiểm tra `FieldIndexOf(Name) >= 0` nếu cột động, và gán đủ các cột `Required` trước `Post()`.',
    'DS.FieldByName(''emial'').AsString := ''a@b.com''; { sai tên cột }',
    'if DS.FieldIndexOf(''email'') >= 0 then DS.FieldByName(''email'').AsString := ''a@b.com'';',
    'ESqliteError, EInvalidOperation');
  Push('NET_TLS', 'Networking / HTTP / TLS',
    'Kết nối mạng hoặc HTTPS thất bại / treo chờ phản hồi',
    '`Net.Http.Client`, `Net.Http.Client.Tls`, `Net.Http.Server`, `Net.Tcp`',
    'Gọi URL `https://` nhưng quên `uses Net.Http.Client.Tls;`, server chưa lắng nghe port, hoặc quên đặt `ConnectTimeoutMs`/`ReadTimeoutMs`.',
    'Thử gọi trên loopback `127.0.0.1` với HTTP thường trước để tách lỗi mạng/firewall khỏi lỗi chứng chỉ TLS.',
    'Thêm `uses Net.Http.Client.Tls` khi gọi HTTPS, luôn cấu hình timeout trên `THttpClient`, và chạy server trên thread riêng nếu gọi trong GUI.',
    'Client.Get(''https://example.com''); { quên Net.Http.Client.Tls }',
    'uses Net.Http.Client, Net.Http.Client.Tls; Client.ConnectTimeoutMs := 5000; Resp := Client.Get(''https://example.com'');',
    'EInOutError');
end;

function ExplainCount(): Int;
var
  Items: array[0..47] of TExplainEntry;
begin
  LoadCatalog(Items, Result);
end;

function GetExplainEntry(AIndex: Int): TExplainEntry;
var
  Items: array[0..47] of TExplainEntry;
  Cnt: Int;
begin
  LoadCatalog(Items, Cnt);
  if (AIndex >= 0) and (AIndex < Cnt) then Result := Items[AIndex]
  else Result := MakeEntry('', '', '', '', '', '', '', '', '', '');
end;

function MatchesExplain(const AItem: TExplainEntry; const Q: string): Boolean;
begin
  Result :=
    (Pos(Q, LowerCase(AItem.Code)) >= 0) or
    (Pos(Q, LowerCase(AItem.Category)) >= 0) or
    (Pos(Q, LowerCase(AItem.Title)) >= 0) or
    (Pos(Q, LowerCase(AItem.Cause)) >= 0) or
    (Pos(Q, LowerCase(AItem.SeeAlso)) >= 0);
end;

function FindExplainMatch(const AQuery: string; out AEntry: TExplainEntry): Boolean;
var
  Items: array[0..47] of TExplainEntry;
  Cnt, I: Int;
  Q: string;
begin
  LoadCatalog(Items, Cnt);
  Q := LowerCase(Trim(AQuery));
  for I := 0 to Cnt - 1 do
    if SameText(Items[I].Code, Q) then
    begin
      AEntry := Items[I];
      Exit(True);
    end;
  for I := 0 to Cnt - 1 do
    if MatchesExplain(Items[I], Q) then
    begin
      AEntry := Items[I];
      Exit(True);
    end;
  AEntry := MakeEntry('', '', '', '', '', '', '', '', '', '');
  Result := False;
end;

procedure PrintExplainList;
var
  Items: array[0..47] of TExplainEntry;
  Cnt, I: Int;
begin
  LoadCatalog(Items, Cnt);
  WriteLn('libinfo --explain catalog (', Cnt, ' entries):');
  for I := 0 to Cnt - 1 do
    WriteLn('  ', Items[I].Code, '  [', Items[I].Category, '] ', Items[I].Title);
end;

procedure PrintExplainCard(const E: TExplainEntry);
begin
  WriteLn('=== ', E.Code, ' — ', E.Title, ' ===');
  WriteLn('Nhóm      : ', E.Category);
  if E.Where <> '' then WriteLn('Vị trí    : ', E.Where);
  WriteLn('Nguyên nhân: ', E.Cause);
  if E.DebugTip <> '' then WriteLn('Gỡ lỗi    : ', E.DebugTip);
  WriteLn('Cách sửa  : ', E.Fix);
  WriteLn('Mẫu SAI   : ', E.BadExample);
  WriteLn('Mẫu ĐÚNG  : ', E.GoodExample);
  if E.SeeAlso <> '' then WriteLn('Xem thêm  : ', E.SeeAlso);
end;

function RunExplainQuery(const AQuery: string): Boolean;
var
  Items: array[0..47] of TExplainEntry;
  Cnt, I, HitCnt, LastIdx: Int;
  Q: string;
begin
  LoadCatalog(Items, Cnt);
  Q := LowerCase(Trim(AQuery));
  if Q = 'all' then
  begin
    for I := 0 to Cnt - 1 do
    begin
      PrintExplainCard(Items[I]);
      WriteLn('');
    end;
    Exit(True);
  end;

  for I := 0 to Cnt - 1 do
    if SameText(Items[I].Code, Q) then
    begin
      PrintExplainCard(Items[I]);
      Exit(True);
    end;

  HitCnt := 0;
  LastIdx := -1;
  for I := 0 to Cnt - 1 do
    if MatchesExplain(Items[I], Q) then
    begin
      Inc(HitCnt);
      LastIdx := I;
    end;

  if HitCnt = 0 then
  begin
    WriteLn(StdErr, 'libinfo: không tìm thấy mục giải thích cho "', AQuery, '". Chạy: libinfo --list-errors');
    Exit(False);
  end;
  if HitCnt = 1 then
  begin
    PrintExplainCard(Items[LastIdx]);
    Exit(True);
  end;

  WriteLn('Tìm thấy ', HitCnt, ' mục khớp với "', AQuery, '" (gõ `libinfo --explain <MÃ>` để xem chi tiết):');
  for I := 0 to Cnt - 1 do
    if MatchesExplain(Items[I], Q) then
      WriteLn('  ', Items[I].Code, '  [', Items[I].Category, '] ', Items[I].Title);
  Result := True;
end;

end.
