# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 23

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `librtl.a` | [rtl.platform](#unit-rtl-platform) | 2 | 0 | 2 | 0 |
| `librtl.a` | [runtime.atomic](#unit-runtime-atomic) | 0 | 0 | 0 | 5 |
| `librtl.a` | [runtime.setjmp](#unit-runtime-setjmp) | 0 | 0 | 0 | 3 |
| `librtl.a` | [runtime.utf8](#unit-runtime-utf8) | 0 | 0 | 0 | 1 |
| `librtl.a` | [runtime.mem](#unit-runtime-mem) | 0 | 0 | 0 | 14 |
| `librtl.a` | [runtime.str](#unit-runtime-str) | 0 | 0 | 0 | 55 |
| `librtl.a` | [runtime.set](#unit-runtime-set) | 0 | 0 | 0 | 9 |
| `librtl.a` | [runtime.arc](#unit-runtime-arc) | 4 | 0 | 0 | 39 |
| `librtl.a` | [runtime.weak](#unit-runtime-weak) | 0 | 0 | 0 | 4 |
| `librtl.a` | [runtime.float](#unit-runtime-float) | 0 | 0 | 0 | 6 |
| `librtl.a` | [runtime.math](#unit-runtime-math) | 0 | 0 | 0 | 23 |
| `librtl.a` | [runtime.thread](#unit-runtime-thread) | 0 | 0 | 0 | 8 |
| `librtl.a` | [runtime.exc](#unit-runtime-exc) | 0 | 0 | 0 | 23 |
| `librtl.a` | [runtime.errno.windows](#unit-runtime-errno-windows) | 0 | 0 | 0 | 6 |
| `librtl.a` | [rtl.platform.layout.windows](#unit-rtl-platform-layout-windows) | 1 | 0 | 0 | 17 |
| `librtl.a` | [rtl.platform.windows](#unit-rtl-platform-windows) | 1 | 0 | 0 | 80 |
| `librtl.a` | [rtl.platform.abi](#unit-rtl-platform-abi) | 0 | 0 | 0 | 81 |
| `librtl.a` | [rtl.platform.watch.windows](#unit-rtl-platform-watch-windows) | 0 | 0 | 0 | 5 |
| `librtl.a` | [runtime.syscall.windows](#unit-runtime-syscall-windows) | 3 | 2 | 0 | 24 |
| `librtl.a` | [runtime.net.windows](#unit-runtime-net-windows) | 0 | 0 | 0 | 22 |
| `librtl.a` | [runtime.civil](#unit-runtime-civil) | 0 | 0 | 0 | 2 |
| `librtl.a` | [runtime.cstub](#unit-runtime-cstub) | 0 | 0 | 0 | 5 |
| `librtl.a` | [runtime.thread.windows](#unit-runtime-thread-windows) | 0 | 0 | 0 | 9 |

---

## Unit `rtl.platform`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 2 | **Routines**: 0

### Cây kế thừa Class
```text
TObject
  `-- TRtlPlatform
TObject
  `-- TPlatformLayout
```

### Biến toàn cục (`var`)
| Tên | Kiểu |
|---|---|
| `GRtlPlatform` | `TRtlPlatform` |
| `GPlatformLayout` | `TPlatformLayout` |

#### class `TRtlPlatform`

- **Kế thừa**: `TObject`

```pascal
  TRtlPlatform = class
    public function FileExists(const APath: string): Boolean; virtual;
    public procedure DeleteFile(const APath: string); virtual;
    public function RenameFile(const AOldPath: string; const ANewPath: string): Boolean; virtual;
    public function ReadFile(const APath: string): string; virtual;
    public function WriteFile(const APath: string; const AContent: string): Int32; virtual;
    public function AppendFile(const APath: string; const AContent: string): Int32; virtual;
    public function FileAge(const APath: string): Int64; virtual;
    public function DirectoryExists(const APath: string): Boolean; virtual;
    public function PathKind(const APath: string; AFollowLinks: Boolean): Int32; virtual;
    public function ForceDirectories(const APath: string): Boolean; virtual;
    public function RemoveDir(const APath: string): Boolean; virtual;
    public function GetCurrentDir(): string; virtual;
    public function SetCurrentDir(const APath: string): Boolean; virtual;
    public function ListDir(const APath: string): string; virtual;
    public function GetTempDir(): string; virtual;
    public function GetTempFileName(const ADir: string; const APrefix: string): string; virtual;
    public function GetProcessID(): Int32; virtual;
    public function ReadLink(const APath: string): string; virtual;
    public function MakeExecutable(const APath: string): Boolean; virtual;
    public function RandomBytes(ABuf: Pointer; ACount: Int): Boolean; virtual;
    public function GetEnvVar(const AName: string): string; virtual;
    public procedure Sleep(AMilliseconds: Int32); virtual;
    public procedure Halt(AExitCode: Int32); virtual;
    public function Exec(const ACmd: string): Int32; virtual;
    public function ParamCount(): Int32; virtual;
    public function ParamStr(AIndex: Int32): string; virtual;
    public procedure SysWriteStr(Fd: Int32; S: Pointer); virtual;
    public procedure SysWriteInt(Fd: Int32; N: Int32); virtual;
    public procedure SysWriteInt64(Fd: Int32; N: Int64); virtual;
    public procedure SysWriteUInt64(Fd: Int32; N: UInt64); virtual;
    public procedure SysWriteDouble(Fd: Int32; V: Float64); virtual;
    public procedure SysWriteSingle(Fd: Int32; V: Float32); virtual;
    public procedure SysWriteBool(Fd: Int32; B: Boolean); virtual;
    public procedure SysWriteNewline(Fd: Int32); virtual;
    public function FdOpenRead(Path: Pointer): Int32; virtual;
    public function FdOpenWrite(Path: Pointer): Int32; virtual;
    public function FdOpenAppend(Path: Pointer): Int32; virtual;
    public function FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; virtual;
    public function FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; virtual;
    public function FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; virtual;
    public function FdSize(Fd: Int32): Int64; virtual;
    public procedure FdClose(Fd: Int32); virtual;
    public function FsClose(Fd: Int32): Int32; virtual;
    public function FsUnlink(const APath: string): Int32; virtual;
    public function FsRmdir(const APath: string): Int32; virtual;
    public function FsMkdir(const APath: string; AMode: Int32): Int32; virtual;
    public function FsRename(const AOldPath: string; const ANewPath: string): Int32; virtual;
    public function FsChmod(const APath: string; AMode: Int32): Int32; virtual;
    public function FsSymlink(const ATarget: string; const ALinkPath: string): Int32; virtual;
    public function FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64; virtual;
    public function FsAccess(const APath: string; AMode: Int32): Int32; virtual;
    public function FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32; virtual;
    public function FsIsHidden(const APath: string): Boolean; virtual;
    public function FsMoveToTrash(const APath: string): Int32; virtual;
    public function IsTerminal(AFd: Int32): Boolean; virtual;
    public function TimeNow(): Int64; virtual;
    public function TimeLocalOffsetSecs(): Int32; virtual;
    public procedure TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); virtual;
    public function TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; virtual;
    public function TimeIsLeapYear(Year: Int32): Int32; virtual;
    public function TimeDaysInMonth(Year: Int32; Month: Int32): Int32; virtual;
    public function ProcessCreate(): Pointer; virtual;
    public procedure ProcessSetExe(Proc: Pointer; ExeStr: Pointer); virtual;
    public procedure ProcessAddArg(Proc: Pointer; ArgStr: Pointer); virtual;
    public procedure ProcessExecute(Proc: Pointer); virtual;
    public function ProcessRunning(Proc: Pointer): Int32; virtual;
    public function ProcessReadOutput(Proc: Pointer): Pointer; virtual;
    public procedure ProcessWaitOnExit(Proc: Pointer); virtual;
    public function ProcessExitCode(Proc: Pointer): Int32; virtual;
    public procedure ProcessFree(Proc: Pointer); virtual;
    public function ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32; virtual;
    public function ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32; virtual;
    public function ProcSignal(AChild: Int64; AForce: Int32): Int32; virtual;
    public function ProcPid(AChild: Int64): Int32; virtual;
    public procedure ProcRelease(AChild: Int64); virtual;
    public function ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32; virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function FileExists(const APath: string): Boolean; virtual;` |
| `public` | `procedure DeleteFile(const APath: string); virtual;` |
| `public` | `function RenameFile(const AOldPath: string; const ANewPath: string): Boolean; virtual;` |
| `public` | `function ReadFile(const APath: string): string; virtual;` |
| `public` | `function WriteFile(const APath: string; const AContent: string): Int32; virtual;` |
| `public` | `function AppendFile(const APath: string; const AContent: string): Int32; virtual;` |
| `public` | `function FileAge(const APath: string): Int64; virtual;` |
| `public` | `function DirectoryExists(const APath: string): Boolean; virtual;` |
| `public` | `function PathKind(const APath: string; AFollowLinks: Boolean): Int32; virtual;` |
| `public` | `function ForceDirectories(const APath: string): Boolean; virtual;` |
| `public` | `function RemoveDir(const APath: string): Boolean; virtual;` |
| `public` | `function GetCurrentDir(): string; virtual;` |
| `public` | `function SetCurrentDir(const APath: string): Boolean; virtual;` |
| `public` | `function ListDir(const APath: string): string; virtual;` |
| `public` | `function GetTempDir(): string; virtual;` |
| `public` | `function GetTempFileName(const ADir: string; const APrefix: string): string; virtual;` |
| `public` | `function GetProcessID(): Int32; virtual;` |
| `public` | `function ReadLink(const APath: string): string; virtual;` |
| `public` | `function MakeExecutable(const APath: string): Boolean; virtual;` |
| `public` | `function RandomBytes(ABuf: Pointer; ACount: Int): Boolean; virtual;` |
| `public` | `function GetEnvVar(const AName: string): string; virtual;` |
| `public` | `procedure Sleep(AMilliseconds: Int32); virtual;` |
| `public` | `procedure Halt(AExitCode: Int32); virtual;` |
| `public` | `function Exec(const ACmd: string): Int32; virtual;` |
| `public` | `function ParamCount(): Int32; virtual;` |
| `public` | `function ParamStr(AIndex: Int32): string; virtual;` |
| `public` | `procedure SysWriteStr(Fd: Int32; S: Pointer); virtual;` |
| `public` | `procedure SysWriteInt(Fd: Int32; N: Int32); virtual;` |
| `public` | `procedure SysWriteInt64(Fd: Int32; N: Int64); virtual;` |
| `public` | `procedure SysWriteUInt64(Fd: Int32; N: UInt64); virtual;` |
| `public` | `procedure SysWriteDouble(Fd: Int32; V: Float64); virtual;` |
| `public` | `procedure SysWriteSingle(Fd: Int32; V: Float32); virtual;` |
| `public` | `procedure SysWriteBool(Fd: Int32; B: Boolean); virtual;` |
| `public` | `procedure SysWriteNewline(Fd: Int32); virtual;` |
| `public` | `function FdOpenRead(Path: Pointer): Int32; virtual;` |
| `public` | `function FdOpenWrite(Path: Pointer): Int32; virtual;` |
| `public` | `function FdOpenAppend(Path: Pointer): Int32; virtual;` |
| `public` | `function FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; virtual;` |
| `public` | `function FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; virtual;` |
| `public` | `function FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; virtual;` |
| `public` | `function FdSize(Fd: Int32): Int64; virtual;` |
| `public` | `procedure FdClose(Fd: Int32); virtual;` |
| `public` | `function FsClose(Fd: Int32): Int32; virtual;` |
| `public` | `function FsUnlink(const APath: string): Int32; virtual;` |
| `public` | `function FsRmdir(const APath: string): Int32; virtual;` |
| `public` | `function FsMkdir(const APath: string; AMode: Int32): Int32; virtual;` |
| `public` | `function FsRename(const AOldPath: string; const ANewPath: string): Int32; virtual;` |
| `public` | `function FsChmod(const APath: string; AMode: Int32): Int32; virtual;` |
| `public` | `function FsSymlink(const ATarget: string; const ALinkPath: string): Int32; virtual;` |
| `public` | `function FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64; virtual;` |
| `public` | `function FsAccess(const APath: string; AMode: Int32): Int32; virtual;` |
| `public` | `function FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32; virtual;` |
| `public` | `function FsIsHidden(const APath: string): Boolean; virtual;` |
| `public` | `function FsMoveToTrash(const APath: string): Int32; virtual;` |
| `public` | `function IsTerminal(AFd: Int32): Boolean; virtual;` |
| `public` | `function TimeNow(): Int64; virtual;` |
| `public` | `function TimeLocalOffsetSecs(): Int32; virtual;` |
| `public` | `procedure TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); virtual;` |
| `public` | `function TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; virtual;` |
| `public` | `function TimeIsLeapYear(Year: Int32): Int32; virtual;` |
| `public` | `function TimeDaysInMonth(Year: Int32; Month: Int32): Int32; virtual;` |
| `public` | `function ProcessCreate(): Pointer; virtual;` |
| `public` | `procedure ProcessSetExe(Proc: Pointer; ExeStr: Pointer); virtual;` |
| `public` | `procedure ProcessAddArg(Proc: Pointer; ArgStr: Pointer); virtual;` |
| `public` | `procedure ProcessExecute(Proc: Pointer); virtual;` |
| `public` | `function ProcessRunning(Proc: Pointer): Int32; virtual;` |
| `public` | `function ProcessReadOutput(Proc: Pointer): Pointer; virtual;` |
| `public` | `procedure ProcessWaitOnExit(Proc: Pointer); virtual;` |
| `public` | `function ProcessExitCode(Proc: Pointer): Int32; virtual;` |
| `public` | `procedure ProcessFree(Proc: Pointer); virtual;` |
| `public` | `function ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32; virtual;` |
| `public` | `function ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32; virtual;` |
| `public` | `function ProcSignal(AChild: Int64; AForce: Int32): Int32; virtual;` |
| `public` | `function ProcPid(AChild: Int64): Int32; virtual;` |
| `public` | `procedure ProcRelease(AChild: Int64); virtual;` |
| `public` | `function ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32; virtual;` |

**Mẫu sử dụng (`TRtlPlatform`):**
```pascal
uses rtl.platform;
var
  Obj: TRtlPlatform;
begin
  Obj := TRtlPlatform.Create();
  try
    Res := Obj.FileExists('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TPlatformLayout`

- **Kế thừa**: `TObject`

```pascal
  TPlatformLayout = class
    public function O_RDONLY(): Int32; virtual;
    public function O_WRONLY(): Int32; virtual;
    public function O_RDWR(): Int32; virtual;
    public function O_CREAT(): Int32; virtual;
    public function O_TRUNC(): Int32; virtual;
    public function O_APPEND(): Int32; virtual;
    public function S_IFMT(): Int32; virtual;
    public function S_IFDIR(): Int32; virtual;
    public function S_IFREG(): Int32; virtual;
    public function S_IFLNK(): Int32; virtual;
    public function SEEK_SET(): Int32; virtual;
    public function SEEK_CUR(): Int32; virtual;
    public function SEEK_END(): Int32; virtual;
    public function CLOCK_REALTIME(): Int32; virtual;
    public function WNOHANG(): Int32; virtual;
    public function SC_NPROCESSORS_ONLN(): Int32; virtual;
    public function StatBufSize(): Int32; virtual;
    public function StatSize(Buf: Pointer): Int64; virtual;
    public function StatMtime(Buf: Pointer): Int64; virtual;
    public function StatMode(Buf: Pointer): Int32; virtual;
    public function DirentRecLen(Ent: Pointer): Int32; virtual;
    public function DirentName(Ent: Pointer): Pointer; virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function O_RDONLY(): Int32; virtual;` |
| `public` | `function O_WRONLY(): Int32; virtual;` |
| `public` | `function O_RDWR(): Int32; virtual;` |
| `public` | `function O_CREAT(): Int32; virtual;` |
| `public` | `function O_TRUNC(): Int32; virtual;` |
| `public` | `function O_APPEND(): Int32; virtual;` |
| `public` | `function S_IFMT(): Int32; virtual;` |
| `public` | `function S_IFDIR(): Int32; virtual;` |
| `public` | `function S_IFREG(): Int32; virtual;` |
| `public` | `function S_IFLNK(): Int32; virtual;` |
| `public` | `function SEEK_SET(): Int32; virtual;` |
| `public` | `function SEEK_CUR(): Int32; virtual;` |
| `public` | `function SEEK_END(): Int32; virtual;` |
| `public` | `function CLOCK_REALTIME(): Int32; virtual;` |
| `public` | `function WNOHANG(): Int32; virtual;` |
| `public` | `function SC_NPROCESSORS_ONLN(): Int32; virtual;` |
| `public` | `function StatBufSize(): Int32; virtual;` |
| `public` | `function StatSize(Buf: Pointer): Int64; virtual;` |
| `public` | `function StatMtime(Buf: Pointer): Int64; virtual;` |
| `public` | `function StatMode(Buf: Pointer): Int32; virtual;` |
| `public` | `function DirentRecLen(Ent: Pointer): Int32; virtual;` |
| `public` | `function DirentName(Ent: Pointer): Pointer; virtual;` |

**Mẫu sử dụng (`TPlatformLayout`):**
```pascal
uses rtl.platform;
var
  Obj: TPlatformLayout;
begin
  Obj := TPlatformLayout.Create();
  try
    Res := Obj.O_RDONLY();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `runtime.atomic`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _AtomicAddInt32(Ptr: Pointer; Delta: Int32): Int32;` | `Res := _AtomicAddInt32(APtr, 0);` |
| `function _AtomicSubInt32(Ptr: Pointer; Delta: Int32): Int32;` | `Res := _AtomicSubInt32(APtr, 0);` |
| `function _AtomicCASPtr(Ptr: Pointer; Expected: Pointer; NewVal: Pointer): Boolean;` | `Res := _AtomicCASPtr(APtr, AExpected, ANewVal);` |
| `function _AtomicXchgPtr(Ptr: Pointer; NewVal: Pointer): Pointer;` | `Res := _AtomicXchgPtr(APtr, ANewVal);` |
| `function _AtomicAddInt64(Ptr: Pointer; Delta: Int64): Int64;` | `Res := _AtomicAddInt64(APtr, 0);` |

---

## Unit `runtime.setjmp`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _blaise_setjmp(Buf: Pointer): Int32;` | `Res := _blaise_setjmp(ABuf);` |
| `procedure _blaise_longjmp(Buf: Pointer; Val: Int32);` | `_blaise_longjmp(ABuf, 0);` |
| `function _blaise_getfp(): Pointer;` | `Res := _blaise_getfp();` |

---

## Unit `runtime.utf8`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _Utf8CountCodePoints(Data: Pointer; Len: Int): Int;` | `Res := _Utf8CountCodePoints(AData, 0);` |

---

## Unit `runtime.mem`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 14
- **Uses**: `runtime.atomic`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _BlaiseGetMem(Size: Int64): Pointer;` | `Res := _BlaiseGetMem(0);` |
| `procedure _BlaiseFreeMem(Ptr: Pointer);` | `_BlaiseFreeMem(APtr);` |
| `function _BlaiseReallocMem(Ptr: Pointer; NewSize: Int64): Pointer;` | `Res := _BlaiseReallocMem(APtr, 0);` |
| `procedure _BlaiseMove(Src: Pointer; Dst: Pointer; N: Int64);` | `_BlaiseMove(ASrc, ADst, 0);` |
| `procedure _BlaiseFillByte(Dst: Pointer; N: Int64; Value: Int32);` | `_BlaiseFillByte(ADst, 0, 0);` |
| `procedure _ThreadVarArm(Node: Pointer);` | `_ThreadVarArm(ANode);` |
| `procedure _ThreadVarsRelease();` | `_ThreadVarsRelease();` |
| `function _MemArenaCount(): Int32;` | `Res := _MemArenaCount();` |
| `function _MemAbandonedArenaCount(): Int32;` | `Res := _MemAbandonedArenaCount();` |
| `function _MemArenaLiveBlocks(Ptr: Pointer): Int64;` | `Res := _MemArenaLiveBlocks(APtr);` |
| `procedure _MemDrainRemoteFrees();` | `_MemDrainRemoteFrees();` |
| `function _MemReclaimAbandoned(): Int32;` | `Res := _MemReclaimAbandoned();` |
| `function _MemLargeMappingCount(): Int64;` | `Res := _MemLargeMappingCount();` |
| `procedure _MemTrimCaches();` | `_MemTrimCaches();` |

---

## Unit `runtime.str`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 55

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure _libc_memcpy(Dst: Pointer; Src: Pointer; N: Int64); external name 'memcpy';` | `_libc_memcpy(ADst, ASrc, 0);` |
| `function _BlaiseGetMem(Size: Int64): Pointer; external name '_BlaiseGetMem';` | `Res := _BlaiseGetMem(0);` |
| `procedure _BlaiseFreeMem(Ptr: Pointer); external name '_BlaiseFreeMem';` | `_BlaiseFreeMem(APtr);` |
| `function _BlaiseReallocMem(Ptr: Pointer; NewSize: Int64): Pointer; external name '_BlaiseReallocMem';` | `Res := _BlaiseReallocMem(APtr, 0);` |
| `procedure _StringRelease(Ptr: Pointer); external name '_StringRelease';` | `_StringRelease(APtr);` |
| `procedure _DynArrayRelease(Ptr: Pointer); external name '_DynArrayRelease';` | `_DynArrayRelease(APtr);` |
| `procedure _LeakTrackDynArray(Ptr: Pointer; ANew: Int32); external name '_LeakTrackDynArray';` | `_LeakTrackDynArray(APtr, 0);` |
| `procedure _LeakTrackString(Ptr: Pointer; ANew: Int32); external name '_LeakTrackString';` | `_LeakTrackString(APtr, 0);` |
| `procedure _StringAddRef(Ptr: Pointer); external name '_StringAddRef';` | `_StringAddRef(APtr);` |
| `function _StringConcat(S1: Pointer; S2: Pointer): Pointer; external name '_StringConcat';` | `Res := _StringConcat(AS1, AS2);` |
| `function _FormatFloatSpec(V: Float64; Spec: Int32; Prec: Int32): Pointer; external name '_FormatFloatSpec';` | `Res := _FormatFloatSpec(1.0, 0, 0);` |
| `function _StringLength(S: Pointer): Int64;` | `Res := _StringLength(AS);` |
| `function _StringPos(Sub: Pointer; S: Pointer): Int64;` | `Res := _StringPos(ASub, AS);` |
| `function _StringPosEx(Sub: Pointer; S: Pointer; StartPos: Int64): Int64;` | `Res := _StringPosEx(ASub, AS, 0);` |
| `function _StringCopy(S: Pointer; From: Int64; Count: Int64): Pointer;` | `Res := _StringCopy(AS, 0, 0);` |
| `function _StringUnique(S: Pointer): Pointer;` | `Res := _StringUnique(AS);` |
| `function _StringDelete(S: Pointer; Idx: Int64; Count: Int64): Pointer;` | `Res := _StringDelete(AS, 0, 0);` |
| `function _StringSetLength(S: Pointer; N: Int64): Pointer;` | `Res := _StringSetLength(AS, 0);` |
| `procedure _StringAppend(ASlot: Pointer; T: Pointer);` | `_StringAppend(AASlot, AT);` |
| `function _StringUpperCase(S: Pointer): Pointer;` | `Res := _StringUpperCase(AS);` |
| `function _StringLowerCase(S: Pointer): Pointer;` | `Res := _StringLowerCase(AS);` |
| `function _StringTrim(S: Pointer): Pointer;` | `Res := _StringTrim(AS);` |
| `function _StringSameText(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringSameText(AS1, AS2);` |
| `function _IntToStr(N: Int32): Pointer;` | `Res := _IntToStr(0);` |
| `function _Int64ToStr(N: Int64): Pointer;` | `Res := _Int64ToStr(0);` |
| `function _UInt64ToStr(N: UInt64): Pointer;` | `Res := _UInt64ToStr(0);` |
| `function _StrToInt(S: Pointer): Int32;` | `Res := _StrToInt(AS);` |
| `function _StrToInt64(S: Pointer): Int64;` | `Res := _StrToInt64(AS);` |
| `function _StrToIntChecked(S: Pointer): Int32;` | `Res := _StrToIntChecked(AS);` |
| `function _StrToInt64Checked(S: Pointer): Int64;` | `Res := _StrToInt64Checked(AS);` |
| `function _ParseWholeInt(S: Pointer; ABits: Int32; AUnsigned: Boolean; out AValue: UInt64): Boolean;` | `Res := _ParseWholeInt(AS, 0, True, OutAValue);` |
| `procedure _SetConvertErrorHook(AHook: Pointer);` | `_SetConvertErrorHook(AAHook);` |
| `function _OrdAt(S: Pointer; I: Int64): Int32;` | `Res := _OrdAt(AS, 0);` |
| `function _Chr(N: Int32): Pointer;` | `Res := _Chr(0);` |
| `function _UpCase(N: Int32): Pointer;` | `Res := _UpCase(0);` |
| `function _StringCompare(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringCompare(AS1, AS2);` |
| `function _StringCompareText(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringCompareText(AS1, AS2);` |
| `function _StringFromPChar(P: PChar): Pointer;` | `Res := _StringFromPChar(AP);` |
| `function _Utf8DecodeAt(S: Pointer; Idx: Int64): Int64;` | `Res := _Utf8DecodeAt(AS, 0);` |
| `function _DynArraySetLengthM(Ptr: Pointer; NewLen: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArraySetLengthM(APtr, 0, 0, AHook);` |
| `function _DynArraySetLength(Ptr: Pointer; NewLen: Int64; ElemSize: Int32): Pointer;` | `Res := _DynArraySetLength(APtr, 0, 0);` |
| `function _DynArrayLength(Ptr: Pointer): Int64;` | `Res := _DynArrayLength(APtr);` |
| `function _DynArrayCopy(Src: Pointer; Index: Int64; Count: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayCopy(ASrc, 0, 0, 0, AHook);` |
| `function _DynArrayConcat(A: Pointer; B: Pointer; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayConcat(AA, AB, 0, AHook);` |
| `function _DynArrayDelete(Ptr: Pointer; Index: Int64; Count: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayDelete(APtr, 0, 0, 0, AHook);` |
| `function _DynArrayInsert(Ptr: Pointer; Src: Pointer; Index: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayInsert(APtr, ASrc, 0, 0, AHook);` |
| `function _ChangeFileExt(Path: Pointer; Ext: Pointer): Pointer;` | `Res := _ChangeFileExt(APath, AExt);` |
| `function _ExtractFileName(Path: Pointer): Pointer;` | `Res := _ExtractFileName(APath);` |
| `function _ExtractFilePath(Path: Pointer): Pointer;` | `Res := _ExtractFilePath(APath);` |
| `function _ExtractFileDir(Path: Pointer): Pointer;` | `Res := _ExtractFileDir(APath);` |
| `function _ExtractFileExt(Path: Pointer): Pointer;` | `Res := _ExtractFileExt(APath);` |
| `function _IncludeTrailingPathDelimiter(Path: Pointer): Pointer;` | `Res := _IncludeTrailingPathDelimiter(APath);` |
| `function _ExcludeTrailingPathDelimiter(Path: Pointer): Pointer;` | `Res := _ExcludeTrailingPathDelimiter(APath);` |
| `function _StringFormatN(Fmt: Pointer; Args: Pointer; Count: Int32): Pointer;` | `Res := _StringFormatN(AFmt, AArgs, 0);` |
| `function _StringFormatVarRecs(Fmt: Pointer; VarRecs: Pointer; Count: Int32): Pointer;` | `Res := _StringFormatVarRecs(AFmt, AVarRecs, 0);` |

---

## Unit `runtime.set`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _SetIn(S: Pointer; Ord: Int32): Int32;` | `Res := _SetIn(AS, 0);` |
| `procedure _SetInclude(S: Pointer; Ord: Int32);` | `_SetInclude(AS, 0);` |
| `procedure _SetExclude(S: Pointer; Ord: Int32);` | `_SetExclude(AS, 0);` |
| `procedure _SetUnion(Dest: Pointer; A: Pointer; B: Pointer; NBytes: Int32);` | `_SetUnion(ADest, AA, AB, 0);` |
| `procedure _SetInter(Dest: Pointer; A: Pointer; B: Pointer; NBytes: Int32);` | `_SetInter(ADest, AA, AB, 0);` |
| `procedure _SetDiff(Dest: Pointer; A: Pointer; B: Pointer; NBytes: Int32);` | `_SetDiff(ADest, AA, AB, 0);` |
| `function _SetEqual(A: Pointer; B: Pointer; NBytes: Int32): Int32;` | `Res := _SetEqual(AA, AB, 0);` |
| `function _SetSubset(A: Pointer; B: Pointer; NBytes: Int32): Int32;` | `Res := _SetSubset(AA, AB, 0);` |
| `procedure _SetCopy(Dest: Pointer; Src: Pointer; NBytes: Int32);` | `_SetCopy(ADest, ASrc, 0);` |

---

## Unit `runtime.arc`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 39
- **External Libs**: `kernel32`

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFieldCleanupProc = procedure(Self: Pointer);
  TAttrThunk = function(): Pointer;
  PPointer = ^Pointer;
  PInteger = ^Int32;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure _StringAddRef(Ptr: Pointer);` | `_StringAddRef(APtr);` |
| `procedure _StringRelease(Ptr: Pointer);` | `_StringRelease(APtr);` |
| `procedure _DynArrayAddRef(Ptr: Pointer);` | `_DynArrayAddRef(APtr);` |
| `procedure _DynArrayRelease(Ptr: Pointer);` | `_DynArrayRelease(APtr);` |
| `procedure _DynElemsString(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsString(AData, 0, 0);` |
| `procedure _DynElemsClass(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsClass(AData, 0, 0);` |
| `procedure _DynElemsDynArray(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsDynArray(AData, 0, 0);` |
| `procedure _DynElemsIntf(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsIntf(AData, 0, 0);` |
| `procedure _DynElemsRefEnv(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsRefEnv(AData, 0, 0);` |
| `function _StringEquals(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringEquals(AS1, AS2);` |
| `function _StringConcat(S1: Pointer; S2: Pointer): Pointer;` | `Res := _StringConcat(AS1, AS2);` |
| `procedure TObject_Destroy(Self: Pointer);` | `TObject_Destroy(ASelf);` |
| `function TObject_ToString(Self: Pointer): Pointer;` | `Res := TObject_ToString(ASelf);` |
| `procedure TObject_AfterConstruction(Self: Pointer);` | `TObject_AfterConstruction(ASelf);` |
| `function _MethodAddress(Self: Pointer; Name: Pointer): Pointer;` | `Res := _MethodAddress(ASelf, AName);` |
| `function _InheritsFrom(AChild: Pointer; AParent: Pointer): Boolean;` | `Res := _InheritsFrom(AAChild, AAParent);` |
| `function _ClassCreate(TInfo: Pointer): Pointer;` | `Res := _ClassCreate(ATInfo);` |
| `procedure _ClassAddRef(UserPtr: Pointer);` | `_ClassAddRef(AUserPtr);` |
| `procedure _ClassRelease(UserPtr: Pointer);` | `_ClassRelease(AUserPtr);` |
| `function _ClassAlloc(Size: Int64; Cleanup: Pointer): Pointer;` | `Res := _ClassAlloc(0, ACleanup);` |
| `procedure _ClassFree(UserPtr: Pointer);` | `_ClassFree(AUserPtr);` |
| `function _HasClassAttribute(AClassTI: Pointer; AAttrTI: Pointer): Boolean;` | `Res := _HasClassAttribute(AAClassTI, AAAttrTI);` |
| `function _GetClassAttribute(AClassTI: Pointer; AAttrTI: Pointer): Pointer;` | `Res := _GetClassAttribute(AAClassTI, AAAttrTI);` |
| `function _HasMethodAttribute(AClassTI: Pointer; AName: Pointer; AAttrTI: Pointer): Boolean;` | `Res := _HasMethodAttribute(AAClassTI, AAName, AAAttrTI);` |
| `function _GetMethodAttribute(AClassTI: Pointer; AName: Pointer; AAttrTI: Pointer): Pointer;` | `Res := _GetMethodAttribute(AAClassTI, AAName, AAAttrTI);` |
| `function _MethodAttributeCount(AClassTI: Pointer; AName: Pointer): Int32;` | `Res := _MethodAttributeCount(AAClassTI, AAName);` |
| `function _GetMethodAttributeAt(AClassTI: Pointer; AName: Pointer; AIndex: Int32): Pointer;` | `Res := _GetMethodAttributeAt(AAClassTI, AAName, 0);` |
| `procedure _AbstractMethodError();` | `_AbstractMethodError();` |
| `procedure _LeakTrackerEnable();` | `_LeakTrackerEnable();` |
| `procedure _LeakTrackDynArray(Ptr: Pointer; ANew: Int32);` | `_LeakTrackDynArray(APtr, 0);` |
| `procedure _LeakTrackString(Ptr: Pointer; ANew: Int32);` | `_LeakTrackString(APtr, 0);` |
| `procedure _LeakTrackerRegister(UserPtr: Pointer; ClassName: Pointer; UnitName: Pointer; Line: Int64);` | `_LeakTrackerRegister(AUserPtr, AClassName, AUnitName, 0);` |
| `function _LeakTrackerSuspend(): Boolean;` | `Res := _LeakTrackerSuspend();` |
| `procedure _LeakTrackerResume(APrevEnabled: Boolean);` | `_LeakTrackerResume(True);` |
| `function _LeakTrackerIsEnabled(): Boolean;` | `Res := _LeakTrackerIsEnabled();` |
| `function _libc_cxa_atexit(Fn: Pointer; Arg: Pointer; DsoHandle: Pointer): Int32; external name '__cxa_atexit';` | `Res := _libc_cxa_atexit(AFn, AArg, ADsoHandle);` |
| `procedure _StaticSlotRegister(ASlot: Pointer; ARelease: Pointer);` | `_StaticSlotRegister(AASlot, AARelease);` |
| `procedure _StaticSlotsRelease();` | `_StaticSlotsRelease();` |
| `procedure _ArcEnterMultiThreaded();` | `_ArcEnterMultiThreaded();` |

---

## Unit `runtime.weak`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4
- **External Libs**: `pthread`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure _WeakAssign(Slot: Pointer; NewTarget: Pointer);` | `_WeakAssign(ASlot, ANewTarget);` |
| `procedure _WeakClear(Slot: Pointer);` | `_WeakClear(ASlot);` |
| `procedure _WeakZeroSlots(Target: Pointer);` | `_WeakZeroSlots(ATarget);` |
| `procedure _BlaiseInit();` | `_BlaiseInit();` |

---

## Unit `runtime.float`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _DoubleToStr(V: Float64): Pointer;` | `Res := _DoubleToStr(1.0);` |
| `function _SingleToStr(V: Float32): Pointer;` | `Res := _SingleToStr(1.0);` |
| `function _StrToDouble(S: Pointer): Float64;` | `Res := _StrToDouble(AS);` |
| `function _AbsInt(N: Int32): Int32;` | `Res := _AbsInt(0);` |
| `function _AbsInt64(N: Int64): Int64;` | `Res := _AbsInt64(0);` |
| `function _FormatFloatSpec(V: Float64; Spec: Int32; Prec: Int32): Pointer;` | `Res := _FormatFloatSpec(1.0, 0, 0);` |

---

## Unit `runtime.math`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 23

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _BlaiseSin(X: Float64): Float64;` | `Res := _BlaiseSin(1.0);` |
| `function _BlaiseCos(X: Float64): Float64;` | `Res := _BlaiseCos(1.0);` |
| `function _BlaiseTan(X: Float64): Float64;` | `Res := _BlaiseTan(1.0);` |
| `function _BlaiseArcSin(X: Float64): Float64;` | `Res := _BlaiseArcSin(1.0);` |
| `function _BlaiseArcCos(X: Float64): Float64;` | `Res := _BlaiseArcCos(1.0);` |
| `function _BlaiseArcTan(X: Float64): Float64;` | `Res := _BlaiseArcTan(1.0);` |
| `function _BlaiseArcTan2(Y: Float64; X: Float64): Float64;` | `Res := _BlaiseArcTan2(1.0, 1.0);` |
| `function _BlaiseExp(X: Float64): Float64;` | `Res := _BlaiseExp(1.0);` |
| `function _BlaiseExpm1(X: Float64): Float64;` | `Res := _BlaiseExpm1(1.0);` |
| `function _BlaiseLn(X: Float64): Float64;` | `Res := _BlaiseLn(1.0);` |
| `function _BlaiseLog2(X: Float64): Float64;` | `Res := _BlaiseLog2(1.0);` |
| `function _BlaiseLog10(X: Float64): Float64;` | `Res := _BlaiseLog10(1.0);` |
| `function _BlaisePow(X: Float64; Y: Float64): Float64;` | `Res := _BlaisePow(1.0, 1.0);` |
| `function _BlaiseSinh(X: Float64): Float64;` | `Res := _BlaiseSinh(1.0);` |
| `function _BlaiseCosh(X: Float64): Float64;` | `Res := _BlaiseCosh(1.0);` |
| `function _BlaiseTanh(X: Float64): Float64;` | `Res := _BlaiseTanh(1.0);` |
| `function _BlaiseSqrtD(X: Float64): Float64;` | `Res := _BlaiseSqrtD(1.0);` |
| `function _BlaiseFloorD(X: Float64): Float64;` | `Res := _BlaiseFloorD(1.0);` |
| `function _BlaiseCeilD(X: Float64): Float64;` | `Res := _BlaiseCeilD(1.0);` |
| `function _BlaiseRoundD(X: Float64): Float64;` | `Res := _BlaiseRoundD(1.0);` |
| `function _BlaiseFabs(X: Float64): Float64;` | `Res := _BlaiseFabs(1.0);` |
| `function _BlaiseScalbn(X: Float64; N: Int32): Float64;` | `Res := _BlaiseScalbn(1.0, 0);` |
| `function _BlaiseFMod(X: Float64; Y: Float64): Float64;` | `Res := _BlaiseFMod(1.0, 1.0);` |

---

## Unit `runtime.thread`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 8
- **Uses**: `rtl.platform`
- **External Libs**: `pthread`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function pthread_create(Thread: Pointer; Attr: Pointer; StartRoutine: Pointer; Arg: Pointer): Int32; external 'pthread' name 'pthread_create';` | `Res := pthread_create(AThread, AAttr, AStartRoutine, AArg);` |
| `function pthread_join(Thread: Int64; RetVal: Pointer): Int32; external 'pthread' name 'pthread_join';` | `Res := pthread_join(0, ARetVal);` |
| `function pthread_mutex_init(Mutex: Pointer; Attr: Pointer): Int32; external 'pthread' name 'pthread_mutex_init';` | `Res := pthread_mutex_init(AMutex, AAttr);` |
| `function pthread_mutex_lock(Mutex: Pointer): Int32; external 'pthread' name 'pthread_mutex_lock';` | `Res := pthread_mutex_lock(AMutex);` |
| `function pthread_mutex_unlock(Mutex: Pointer): Int32; external 'pthread' name 'pthread_mutex_unlock';` | `Res := pthread_mutex_unlock(AMutex);` |
| `function pthread_mutex_destroy(Mutex: Pointer): Int32; external 'pthread' name 'pthread_mutex_destroy';` | `Res := pthread_mutex_destroy(AMutex);` |
| `function sysconf(Name: Int32): Int64; external name 'sysconf';` | `Res := sysconf(0);` |
| `function GetCPUCount(): Int;` | `Res := GetCPUCount();` |

---

## Unit `runtime.exc`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 23

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure _PushExcFrame(Frame: Pointer);` | `_PushExcFrame(AFrame);` |
| `procedure _PopExcFrame();` | `_PopExcFrame();` |
| `function _ExcGetTop(): Pointer;` | `Res := _ExcGetTop();` |
| `procedure _ExcSetTop(AFrame: Pointer);` | `_ExcSetTop(AAFrame);` |
| `function _ExcGetCurrent(): Pointer;` | `Res := _ExcGetCurrent();` |
| `procedure _ExcSetCurrent(AExc: Pointer);` | `_ExcSetCurrent(AAExc);` |
| `procedure _Raise(Obj: Pointer);` | `_Raise(AObj);` |
| `procedure _Reraise(Exc: Pointer);` | `_Reraise(AExc);` |
| `function _CurrentException(): Pointer;` | `Res := _CurrentException();` |
| `function _CurrentExceptionMessage(): Pointer;` | `Res := _CurrentExceptionMessage();` |
| `function _IsInstance(Obj: Pointer; Target: Pointer): Int32;` | `Res := _IsInstance(AObj, ATarget);` |
| `function _ImplementsInterface(Obj: Pointer; IntfTI: Pointer): Int32;` | `Res := _ImplementsInterface(AObj, AIntfTI);` |
| `function _GetItab(Obj: Pointer; IntfTI: Pointer): Pointer;` | `Res := _GetItab(AObj, AIntfTI);` |
| `procedure _SetRuntimeErrorHooks(ADivByZero: Pointer; AInvalidCast: Pointer);` | `_SetRuntimeErrorHooks(AADivByZero, AAInvalidCast);` |
| `procedure _DivByZero();` | `_DivByZero();` |
| `procedure _Raise_InvalidCast();` | `_Raise_InvalidCast();` |
| `procedure _RuntimeError(ACode: Int32; const AMsg: string);` | `_RuntimeError(0, '...');` |
| `procedure _SetExceptionMessageHook(AHook: Pointer);` | `_SetExceptionMessageHook(AAHook);` |
| `procedure _SetRangeErrorHook(AHook: Pointer);` | `_SetRangeErrorHook(AAHook);` |
| `procedure _Raise_RangeError();` | `_Raise_RangeError();` |
| `procedure _CheckNil(Obj: Pointer);` | `_CheckNil(AObj);` |
| `procedure _UnwindInit(AStart: Pointer; AStop: Pointer);` | `_UnwindInit(AAStart, AAStop);` |
| `function _UnwindLastWalk(): Int;` | `Res := _UnwindLastWalk();` |

---

## Unit `runtime.errno.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function WouldBlock(N: Int64): Boolean;` | `Res := WouldBlock(0);` |
| `function Interrupted(N: Int64): Boolean;` | `Res := Interrupted(0);` |
| `function FdExhausted(N: Int64): Boolean;` | `Res := FdExhausted(0);` |
| `function ConnectPending(N: Int64): Boolean;` | `Res := ConnectPending(0);` |
| `function OsErrorOf(N: Int64): Int;` | `Res := OsErrorOf(0);` |
| `function GetOsErrno(): Int;` | `Res := GetOsErrno();` |

---

## Unit `rtl.platform.layout.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 17
- **Uses**: `rtl.platform`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TPlatformLayout
  `-- TPlatformLayoutWindows
```

#### class `TPlatformLayoutWindows`

- **Kế thừa**: `TPlatformLayout`

```pascal
  TPlatformLayoutWindows = class(TPlatformLayout)
    public function O_RDONLY(): Int32; override;
    public function O_WRONLY(): Int32; override;
    public function O_RDWR(): Int32; override;
    public function O_CREAT(): Int32; override;
    public function O_TRUNC(): Int32; override;
    public function O_APPEND(): Int32; override;
    public function S_IFMT(): Int32; override;
    public function S_IFDIR(): Int32; override;
    public function S_IFREG(): Int32; override;
    public function S_IFLNK(): Int32; override;
    public function SEEK_SET(): Int32; override;
    public function SEEK_CUR(): Int32; override;
    public function SEEK_END(): Int32; override;
    public function CLOCK_REALTIME(): Int32; override;
    public function WNOHANG(): Int32; override;
    public function SC_NPROCESSORS_ONLN(): Int32; override;
    public function StatBufSize(): Int32; override;
    public function StatSize(Buf: Pointer): Int64; override;
    public function StatMtime(Buf: Pointer): Int64; override;
    public function StatMode(Buf: Pointer): Int32; override;
    public function DirentRecLen(Ent: Pointer): Int32; override;
    public function DirentName(Ent: Pointer): Pointer; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function O_RDONLY(): Int32; override;` |
| `public` | `function O_WRONLY(): Int32; override;` |
| `public` | `function O_RDWR(): Int32; override;` |
| `public` | `function O_CREAT(): Int32; override;` |
| `public` | `function O_TRUNC(): Int32; override;` |
| `public` | `function O_APPEND(): Int32; override;` |
| `public` | `function S_IFMT(): Int32; override;` |
| `public` | `function S_IFDIR(): Int32; override;` |
| `public` | `function S_IFREG(): Int32; override;` |
| `public` | `function S_IFLNK(): Int32; override;` |
| `public` | `function SEEK_SET(): Int32; override;` |
| `public` | `function SEEK_CUR(): Int32; override;` |
| `public` | `function SEEK_END(): Int32; override;` |
| `public` | `function CLOCK_REALTIME(): Int32; override;` |
| `public` | `function WNOHANG(): Int32; override;` |
| `public` | `function SC_NPROCESSORS_ONLN(): Int32; override;` |
| `public` | `function StatBufSize(): Int32; override;` |
| `public` | `function StatSize(Buf: Pointer): Int64; override;` |
| `public` | `function StatMtime(Buf: Pointer): Int64; override;` |
| `public` | `function StatMode(Buf: Pointer): Int32; override;` |
| `public` | `function DirentRecLen(Ent: Pointer): Int32; override;` |
| `public` | `function DirentName(Ent: Pointer): Pointer; override;` |

**Mẫu sử dụng (`TPlatformLayoutWindows`):**
```pascal
uses rtl.platform.layout.windows;
var
  Obj: TPlatformLayoutWindows;
begin
  Obj := TPlatformLayoutWindows.Create();
  try
    Res := Obj.O_RDONLY();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _MapAnonFlag(): Int32;` | `Res := _MapAnonFlag();` |
| `function _ClockMonotonicId(): Int32;` | `Res := _ClockMonotonicId();` |
| `procedure _ParkWait(AAddr: Pointer; AExpected: Int32; ATs: Pointer);` | `_ParkWait(AAAddr, 0, AATs);` |
| `procedure _ParkWake(AAddr: Pointer; ACount: Int32);` | `_ParkWake(AAAddr, 0);` |
| `procedure _FiberStackBounds(out ABase: Pointer; out ALimit: Pointer);` | `_FiberStackBounds(OutABase, OutALimit);` |
| `procedure _FiberSetStackBounds(ABase: Pointer; ALimit: Pointer);` | `_FiberSetStackBounds(AABase, AALimit);` |
| `function _SolSocket(): Int32;` | `Res := _SolSocket();` |
| `function _SoReuseAddr(): Int32;` | `Res := _SoReuseAddr();` |
| `function _SoReusePort(): Int32;` | `Res := _SoReusePort();` |
| `function _SoError(): Int32;` | `Res := _SoError();` |
| `function _MsgNoSignal(): Int32;` | `Res := _MsgNoSignal();` |
| `function _ONonBlock(): Int32;` | `Res := _ONonBlock();` |
| `function _SockNonBlock(): Int32;` | `Res := _SockNonBlock();` |
| `function _SoNoSigPipe(): Int32;` | `Res := _SoNoSigPipe();` |
| `function _AddrInfoAddrOffset(): Int32;` | `Res := _AddrInfoAddrOffset();` |
| `function _AiAddrConfig(): Int32;` | `Res := _AiAddrConfig();` |
| `procedure _SockAddrIn4Fill(P: Pointer; APortN: UInt16; AAddrN: UInt32);` | `_SockAddrIn4Fill(AP, 0, 0);` |

---

## Unit `rtl.platform.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 80
- **Uses**: `rtl.platform`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TRtlPlatform
  `-- TRtlPlatformWindows
```

#### class `TRtlPlatformWindows`

- **Kế thừa**: `TRtlPlatform`

```pascal
  TRtlPlatformWindows = class(TRtlPlatform)
    public function FileExists(const APath: string): Boolean; override;
    public procedure DeleteFile(const APath: string); override;
    public function RenameFile(const AOldPath: string; const ANewPath: string): Boolean; override;
    public function ReadFile(const APath: string): string; override;
    public function WriteFile(const APath: string; const AContent: string): Int32; override;
    public function AppendFile(const APath: string; const AContent: string): Int32; override;
    public function FileAge(const APath: string): Int64; override;
    public function DirectoryExists(const APath: string): Boolean; override;
    public function PathKind(const APath: string; AFollowLinks: Boolean): Int32; override;
    public function ForceDirectories(const APath: string): Boolean; override;
    public function RemoveDir(const APath: string): Boolean; override;
    public function GetCurrentDir(): string; override;
    public function SetCurrentDir(const APath: string): Boolean; override;
    public function ListDir(const APath: string): string; override;
    public function GetTempDir(): string; override;
    public function GetTempFileName(const ADir: string; const APrefix: string): string; override;
    public function GetProcessID(): Int32; override;
    public function ReadLink(const APath: string): string; override;
    public function MakeExecutable(const APath: string): Boolean; override;
    public function RandomBytes(ABuf: Pointer; ACount: Int): Boolean; override;
    public function GetEnvVar(const AName: string): string; override;
    public procedure Sleep(AMilliseconds: Int32); override;
    public procedure Halt(AExitCode: Int32); override;
    public function Exec(const ACmd: string): Int32; override;
    public function ParamCount(): Int32; override;
    public function ParamStr(AIndex: Int32): string; override;
    public procedure SysWriteStr(Fd: Int32; S: Pointer); override;
    public procedure SysWriteInt(Fd: Int32; N: Int32); override;
    public procedure SysWriteInt64(Fd: Int32; N: Int64); override;
    public procedure SysWriteUInt64(Fd: Int32; N: UInt64); override;
    public procedure SysWriteDouble(Fd: Int32; V: Float64); override;
    public procedure SysWriteSingle(Fd: Int32; V: Float32); override;
    public procedure SysWriteBool(Fd: Int32; B: Boolean); override;
    public procedure SysWriteNewline(Fd: Int32); override;
    public function FdOpenRead(Path: Pointer): Int32; override;
    public function FdOpenWrite(Path: Pointer): Int32; override;
    public function FdOpenAppend(Path: Pointer): Int32; override;
    public function FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; override;
    public function FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; override;
    public function FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; override;
    public function FdSize(Fd: Int32): Int64; override;
    public procedure FdClose(Fd: Int32); override;
    public function FsClose(Fd: Int32): Int32; override;
    public function FsUnlink(const APath: string): Int32; override;
    public function FsRmdir(const APath: string): Int32; override;
    public function FsMkdir(const APath: string; AMode: Int32): Int32; override;
    public function FsRename(const AOldPath: string; const ANewPath: string): Int32; override;
    public function FsChmod(const APath: string; AMode: Int32): Int32; override;
    public function FsSymlink(const ATarget: string; const ALinkPath: string): Int32; override;
    public function FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64; override;
    public function FsAccess(const APath: string; AMode: Int32): Int32; override;
    public function FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32; override;
    public function FsIsHidden(const APath: string): Boolean; override;
    public function FsMoveToTrash(const APath: string): Int32; override;
    public function IsTerminal(AFd: Int32): Boolean; override;
    public function TimeNow(): Int64; override;
    public function TimeLocalOffsetSecs(): Int32; override;
    public procedure TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); override;
    public function TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; override;
    public function TimeIsLeapYear(Year: Int32): Int32; override;
    public function TimeDaysInMonth(Year: Int32; Month: Int32): Int32; override;
    public function ProcessCreate(): Pointer; override;
    public procedure ProcessSetExe(Proc: Pointer; ExeStr: Pointer); override;
    public procedure ProcessAddArg(Proc: Pointer; ArgStr: Pointer); override;
    public procedure ProcessExecute(Proc: Pointer); override;
    public function ProcessRunning(Proc: Pointer): Int32; override;
    public function ProcessReadOutput(Proc: Pointer): Pointer; override;
    public procedure ProcessWaitOnExit(Proc: Pointer); override;
    public function ProcessExitCode(Proc: Pointer): Int32; override;
    public procedure ProcessFree(Proc: Pointer); override;
    public function ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32; override;
    public function ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32; override;
    public function ProcSignal(AChild: Int64; AForce: Int32): Int32; override;
    public function ProcPid(AChild: Int64): Int32; override;
    public procedure ProcRelease(AChild: Int64); override;
    public function ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function FileExists(const APath: string): Boolean; override;` |
| `public` | `procedure DeleteFile(const APath: string); override;` |
| `public` | `function RenameFile(const AOldPath: string; const ANewPath: string): Boolean; override;` |
| `public` | `function ReadFile(const APath: string): string; override;` |
| `public` | `function WriteFile(const APath: string; const AContent: string): Int32; override;` |
| `public` | `function AppendFile(const APath: string; const AContent: string): Int32; override;` |
| `public` | `function FileAge(const APath: string): Int64; override;` |
| `public` | `function DirectoryExists(const APath: string): Boolean; override;` |
| `public` | `function PathKind(const APath: string; AFollowLinks: Boolean): Int32; override;` |
| `public` | `function ForceDirectories(const APath: string): Boolean; override;` |
| `public` | `function RemoveDir(const APath: string): Boolean; override;` |
| `public` | `function GetCurrentDir(): string; override;` |
| `public` | `function SetCurrentDir(const APath: string): Boolean; override;` |
| `public` | `function ListDir(const APath: string): string; override;` |
| `public` | `function GetTempDir(): string; override;` |
| `public` | `function GetTempFileName(const ADir: string; const APrefix: string): string; override;` |
| `public` | `function GetProcessID(): Int32; override;` |
| `public` | `function ReadLink(const APath: string): string; override;` |
| `public` | `function MakeExecutable(const APath: string): Boolean; override;` |
| `public` | `function RandomBytes(ABuf: Pointer; ACount: Int): Boolean; override;` |
| `public` | `function GetEnvVar(const AName: string): string; override;` |
| `public` | `procedure Sleep(AMilliseconds: Int32); override;` |
| `public` | `procedure Halt(AExitCode: Int32); override;` |
| `public` | `function Exec(const ACmd: string): Int32; override;` |
| `public` | `function ParamCount(): Int32; override;` |
| `public` | `function ParamStr(AIndex: Int32): string; override;` |
| `public` | `procedure SysWriteStr(Fd: Int32; S: Pointer); override;` |
| `public` | `procedure SysWriteInt(Fd: Int32; N: Int32); override;` |
| `public` | `procedure SysWriteInt64(Fd: Int32; N: Int64); override;` |
| `public` | `procedure SysWriteUInt64(Fd: Int32; N: UInt64); override;` |
| `public` | `procedure SysWriteDouble(Fd: Int32; V: Float64); override;` |
| `public` | `procedure SysWriteSingle(Fd: Int32; V: Float32); override;` |
| `public` | `procedure SysWriteBool(Fd: Int32; B: Boolean); override;` |
| `public` | `procedure SysWriteNewline(Fd: Int32); override;` |
| `public` | `function FdOpenRead(Path: Pointer): Int32; override;` |
| `public` | `function FdOpenWrite(Path: Pointer): Int32; override;` |
| `public` | `function FdOpenAppend(Path: Pointer): Int32; override;` |
| `public` | `function FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; override;` |
| `public` | `function FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; override;` |
| `public` | `function FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; override;` |
| `public` | `function FdSize(Fd: Int32): Int64; override;` |
| `public` | `procedure FdClose(Fd: Int32); override;` |
| `public` | `function FsClose(Fd: Int32): Int32; override;` |
| `public` | `function FsUnlink(const APath: string): Int32; override;` |
| `public` | `function FsRmdir(const APath: string): Int32; override;` |
| `public` | `function FsMkdir(const APath: string; AMode: Int32): Int32; override;` |
| `public` | `function FsRename(const AOldPath: string; const ANewPath: string): Int32; override;` |
| `public` | `function FsChmod(const APath: string; AMode: Int32): Int32; override;` |
| `public` | `function FsSymlink(const ATarget: string; const ALinkPath: string): Int32; override;` |
| `public` | `function FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64; override;` |
| `public` | `function FsAccess(const APath: string; AMode: Int32): Int32; override;` |
| `public` | `function FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32; override;` |
| `public` | `function FsIsHidden(const APath: string): Boolean; override;` |
| `public` | `function FsMoveToTrash(const APath: string): Int32; override;` |
| `public` | `function IsTerminal(AFd: Int32): Boolean; override;` |
| `public` | `function TimeNow(): Int64; override;` |
| `public` | `function TimeLocalOffsetSecs(): Int32; override;` |
| `public` | `procedure TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); override;` |
| `public` | `function TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; override;` |
| `public` | `function TimeIsLeapYear(Year: Int32): Int32; override;` |
| `public` | `function TimeDaysInMonth(Year: Int32; Month: Int32): Int32; override;` |
| `public` | `function ProcessCreate(): Pointer; override;` |
| `public` | `procedure ProcessSetExe(Proc: Pointer; ExeStr: Pointer); override;` |
| `public` | `procedure ProcessAddArg(Proc: Pointer; ArgStr: Pointer); override;` |
| `public` | `procedure ProcessExecute(Proc: Pointer); override;` |
| `public` | `function ProcessRunning(Proc: Pointer): Int32; override;` |
| `public` | `function ProcessReadOutput(Proc: Pointer): Pointer; override;` |
| `public` | `procedure ProcessWaitOnExit(Proc: Pointer); override;` |
| `public` | `function ProcessExitCode(Proc: Pointer): Int32; override;` |
| `public` | `procedure ProcessFree(Proc: Pointer); override;` |
| `public` | `function ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32; override;` |
| `public` | `function ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32; override;` |
| `public` | `function ProcSignal(AChild: Int64; AForce: Int32): Int32; override;` |
| `public` | `function ProcPid(AChild: Int64): Int32; override;` |
| `public` | `procedure ProcRelease(AChild: Int64); override;` |
| `public` | `function ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32; override;` |

**Mẫu sử dụng (`TRtlPlatformWindows`):**
```pascal
uses rtl.platform.windows;
var
  Obj: TRtlPlatformWindows;
begin
  Obj := TRtlPlatformWindows.Create();
  try
    Res := Obj.FileExists('...');
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _Plat_FileExists(const APath: string): Boolean;` | `Res := _Plat_FileExists('...');` |
| `procedure _Plat_DeleteFile(const APath: string);` | `_Plat_DeleteFile('...');` |
| `function _Plat_RenameFile(const AOldPath: string; const ANewPath: string): Boolean;` | `Res := _Plat_RenameFile('...', '...');` |
| `function _Plat_ReadFile(const APath: string): string;` | `Res := _Plat_ReadFile('...');` |
| `function _Plat_WriteFile(const APath: string; const AContent: string): Int32;` | `Res := _Plat_WriteFile('...', '...');` |
| `function _Plat_AppendFile(const APath: string; const AContent: string): Int32;` | `Res := _Plat_AppendFile('...', '...');` |
| `function _Plat_FileAge(const APath: string): Int64;` | `Res := _Plat_FileAge('...');` |
| `function _Plat_DirectoryExists(const APath: string): Boolean;` | `Res := _Plat_DirectoryExists('...');` |
| `function _Plat_PathKind(const APath: string; AFollowLinks: Boolean): Int32;` | `Res := _Plat_PathKind('...', True);` |
| `function _Plat_ForceDirectories(const APath: string): Boolean;` | `Res := _Plat_ForceDirectories('...');` |
| `function _Plat_RemoveDir(const APath: string): Boolean;` | `Res := _Plat_RemoveDir('...');` |
| `function _Plat_GetCurrentDir(): string;` | `Res := _Plat_GetCurrentDir();` |
| `function _Plat_SetCurrentDir(const APath: string): Boolean;` | `Res := _Plat_SetCurrentDir('...');` |
| `function _Plat_ListDir(const APath: string): string;` | `Res := _Plat_ListDir('...');` |
| `function _Plat_GetTempDir(): string;` | `Res := _Plat_GetTempDir();` |
| `function _Plat_GetTempFileName(const ADir: string; const APrefix: string): string;` | `Res := _Plat_GetTempFileName('...', '...');` |
| `function _Plat_GetProcessID(): Int32;` | `Res := _Plat_GetProcessID();` |
| `function _Plat_ReadLink(const APath: string): string;` | `Res := _Plat_ReadLink('...');` |
| `function _Plat_MakeExecutable(const APath: string): Boolean;` | `Res := _Plat_MakeExecutable('...');` |
| `function _Plat_RandomBytes(ABuf: Pointer; ACount: Int): Boolean;` | `Res := _Plat_RandomBytes(AABuf, 0);` |
| `function _Plat_GetEnvVar(const AName: string): string;` | `Res := _Plat_GetEnvVar('...');` |
| `procedure _Plat_Sleep(AMilliseconds: Int32);` | `_Plat_Sleep(0);` |
| `procedure _Plat_Halt(AExitCode: Int32);` | `_Plat_Halt(0);` |
| `function _Plat_Exec(const ACmd: string): Int32;` | `Res := _Plat_Exec('...');` |
| `function _Plat_ParamCount(): Int32;` | `Res := _Plat_ParamCount();` |
| `function _Plat_ParamStr(AIndex: Int32): string;` | `Res := _Plat_ParamStr(0);` |
| `procedure _Plat_SysWriteStr(Fd: Int32; S: Pointer);` | `_Plat_SysWriteStr(0, AS);` |
| `procedure _Plat_SysWriteInt(Fd: Int32; N: Int32);` | `_Plat_SysWriteInt(0, 0);` |
| `procedure _Plat_SysWriteInt64(Fd: Int32; N: Int64);` | `_Plat_SysWriteInt64(0, 0);` |
| `procedure _Plat_SysWriteUInt64(Fd: Int32; N: UInt64);` | `_Plat_SysWriteUInt64(0, 0);` |
| `procedure _Plat_SysWriteDouble(Fd: Int32; V: Float64);` | `_Plat_SysWriteDouble(0, 1.0);` |
| `procedure _Plat_SysWriteSingle(Fd: Int32; V: Float32);` | `_Plat_SysWriteSingle(0, 1.0);` |
| `procedure _Plat_SysWriteBool(Fd: Int32; B: Boolean);` | `_Plat_SysWriteBool(0, True);` |
| `procedure _Plat_SysWriteNewline(Fd: Int32);` | `_Plat_SysWriteNewline(0);` |
| `function _Plat_FdOpenRead(Path: Pointer): Int32;` | `Res := _Plat_FdOpenRead(APath);` |
| `function _Plat_FdOpenWrite(Path: Pointer): Int32;` | `Res := _Plat_FdOpenWrite(APath);` |
| `function _Plat_FdOpenAppend(Path: Pointer): Int32;` | `Res := _Plat_FdOpenAppend(APath);` |
| `function _Plat_FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _Plat_FdRead(0, ABuf, 0);` |
| `function _Plat_FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _Plat_FdWrite(0, ABuf, 0);` |
| `function _Plat_FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64;` | `Res := _Plat_FdSeek(0, 0, 0);` |
| `function _Plat_FdSize(Fd: Int32): Int64;` | `Res := _Plat_FdSize(0);` |
| `procedure _Plat_FdClose(Fd: Int32);` | `_Plat_FdClose(0);` |
| `function _Plat_FsClose(Fd: Int32): Int32;` | `Res := _Plat_FsClose(0);` |
| `function _Plat_FsUnlink(const APath: string): Int32;` | `Res := _Plat_FsUnlink('...');` |
| `function _Plat_FsRmdir(const APath: string): Int32;` | `Res := _Plat_FsRmdir('...');` |
| `function _Plat_FsMkdir(const APath: string; AMode: Int32): Int32;` | `Res := _Plat_FsMkdir('...', 0);` |
| `function _Plat_FsRename(const AOldPath: string; const ANewPath: string): Int32;` | `Res := _Plat_FsRename('...', '...');` |
| `function _Plat_FsChmod(const APath: string; AMode: Int32): Int32;` | `Res := _Plat_FsChmod('...', 0);` |
| `function _Plat_FsSymlink(const ATarget: string; const ALinkPath: string): Int32;` | `Res := _Plat_FsSymlink('...', '...');` |
| `function _Plat_FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64;` | `Res := _Plat_FsReadlink('...', AABuf, 0);` |
| `function _Plat_FsAccess(const APath: string; AMode: Int32): Int32;` | `Res := _Plat_FsAccess('...', 0);` |
| `function _Plat_FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32;` | `Res := _Plat_FsSetModified('...', 0, 0);` |
| `function _Plat_FsIsHidden(const APath: string): Boolean;` | `Res := _Plat_FsIsHidden('...');` |
| `function _Plat_FsMoveToTrash(const APath: string): Int32;` | `Res := _Plat_FsMoveToTrash('...');` |
| `function _Plat_IsTerminal(AFd: Int32): Boolean;` | `Res := _Plat_IsTerminal(0);` |
| `function _Plat_TimeNow(): Int64;` | `Res := _Plat_TimeNow();` |
| `function _Plat_TimeLocalOffsetSecs(): Int32;` | `Res := _Plat_TimeLocalOffsetSecs();` |
| `procedure _Plat_TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32);` | `_Plat_TimeSplit(0, OutYear, OutMonth, OutDay, OutHour, OutMin, OutSec, OutNSec);` |
| `function _Plat_TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64;` | `Res := _Plat_TimeJoin(0, 0, 0, 0, 0, 0, 0);` |
| `function _Plat_TimeIsLeapYear(Year: Int32): Int32;` | `Res := _Plat_TimeIsLeapYear(0);` |
| `function _Plat_TimeDaysInMonth(Year: Int32; Month: Int32): Int32;` | `Res := _Plat_TimeDaysInMonth(0, 0);` |
| `function _Plat_ProcessCreate(): Pointer;` | `Res := _Plat_ProcessCreate();` |
| `procedure _Plat_ProcessSetExe(Proc: Pointer; ExeStr: Pointer);` | `_Plat_ProcessSetExe(AProc, AExeStr);` |
| `procedure _Plat_ProcessAddArg(Proc: Pointer; ArgStr: Pointer);` | `_Plat_ProcessAddArg(AProc, AArgStr);` |
| `procedure _Plat_ProcessExecute(Proc: Pointer);` | `_Plat_ProcessExecute(AProc);` |
| `function _Plat_ProcessRunning(Proc: Pointer): Int32;` | `Res := _Plat_ProcessRunning(AProc);` |
| `function _Plat_ProcessReadOutput(Proc: Pointer): Pointer;` | `Res := _Plat_ProcessReadOutput(AProc);` |
| `procedure _Plat_ProcessWaitOnExit(Proc: Pointer);` | `_Plat_ProcessWaitOnExit(AProc);` |
| `function _Plat_ProcessExitCode(Proc: Pointer): Int32;` | `Res := _Plat_ProcessExitCode(AProc);` |
| `procedure _Plat_ProcessFree(Proc: Pointer);` | `_Plat_ProcessFree(AProc);` |
| `function _Plat_ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32;` | `Res := _Plat_ProcSpawn('...', '...', '...', '...', 0, AAFds, AAChild);` |
| `function _Plat_ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32;` | `Res := _Plat_ProcWait(0, 0, AAExitCode);` |
| `function _Plat_ProcSignal(AChild: Int64; AForce: Int32): Int32;` | `Res := _Plat_ProcSignal(0, 0);` |
| `function _Plat_ProcPid(AChild: Int64): Int32;` | `Res := _Plat_ProcPid(0);` |
| `procedure _Plat_ProcRelease(AChild: Int64);` | `_Plat_ProcRelease(0);` |
| `function _Plat_ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32;` | `Res := _Plat_ProcPollRead(AAFds, 0, 0, AAReady);` |
| `procedure _SetArgs(Argc: Int32; Argv: Pointer);` | `_SetArgs(0, AArgv);` |
| `function _EnvVector(): Pointer;` | `Res := _EnvVector();` |
| `function _PathStat(const Path: string; FollowLinks: Int32; AOut: Pointer): Int64;` | `Res := _PathStat('...', 0, AAOut);` |
| `procedure _SysWritePChar(Fd: Int32; P: PChar);` | `_SysWritePChar(0, AP);` |

---

## Unit `rtl.platform.abi`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 81
- **Uses**: `rtl.platform`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _ParamCount(): Int32;` | `Res := _ParamCount();` |
| `function _ParamStr(Index: Int32): Pointer;` | `Res := _ParamStr(0);` |
| `function _FileExists(const Path: string): Int32;` | `Res := _FileExists('...');` |
| `procedure _DeleteFile(const Path: string);` | `_DeleteFile('...');` |
| `function _RenameFile(const OldPath: string; const NewPath: string): Int32;` | `Res := _RenameFile('...', '...');` |
| `function _ReadFile(const Path: string): Pointer;` | `Res := _ReadFile('...');` |
| `procedure _WriteFile(const Path: string; const Content: string);` | `_WriteFile('...', '...');` |
| `procedure _AppendFile(const Path: string; const Content: string);` | `_AppendFile('...', '...');` |
| `procedure _SetFileErrorHook(AHook: Pointer);` | `_SetFileErrorHook(AAHook);` |
| `function _FileAge(const Path: string): Int64;` | `Res := _FileAge('...');` |
| `function _DirectoryExists(const Path: string): Int32;` | `Res := _DirectoryExists('...');` |
| `function _PathKind(const Path: string; FollowLinks: Int32): Int32;` | `Res := _PathKind('...', 0);` |
| `function _ForceDirectories(const Path: string): Int32;` | `Res := _ForceDirectories('...');` |
| `procedure _RemoveDir(const Path: string);` | `_RemoveDir('...');` |
| `function _GetCurrentDir(): Pointer;` | `Res := _GetCurrentDir();` |
| `function _SetCurrentDir(const Path: string): Int32;` | `Res := _SetCurrentDir('...');` |
| `function _ListDir(const Path: string): Pointer;` | `Res := _ListDir('...');` |
| `function _GetTempDir(): Pointer;` | `Res := _GetTempDir();` |
| `function _GetTempFileName(const Dir: string; const Prefix: string): Pointer;` | `Res := _GetTempFileName('...', '...');` |
| `function _GetProcessID(): Int32;` | `Res := _GetProcessID();` |
| `function _ReadLink(const Path: string): string;` | `Res := _ReadLink('...');` |
| `function _MakeExecutable(const Path: string): Int32;` | `Res := _MakeExecutable('...');` |
| `function _RandomBytes(Buf: Pointer; Count: Int): Int32;` | `Res := _RandomBytes(ABuf, 0);` |
| `function _GetEnvVar(const Name: string): Pointer;` | `Res := _GetEnvVar('...');` |
| `procedure _Sleep(Ms: Int32);` | `_Sleep(0);` |
| `procedure _Halt(Code: Int32);` | `_Halt(0);` |
| `function _Exec(const Cmd: string): Int32;` | `Res := _Exec('...');` |
| `procedure _SysWriteStr(Fd: Int32; S: Pointer);` | `_SysWriteStr(0, AS);` |
| `procedure _SysWriteInt(Fd: Int32; N: Int32);` | `_SysWriteInt(0, 0);` |
| `procedure _SysWriteInt64(Fd: Int32; N: Int64);` | `_SysWriteInt64(0, 0);` |
| `procedure _SysWriteUInt64(Fd: Int32; N: UInt64);` | `_SysWriteUInt64(0, 0);` |
| `procedure _SysWriteDouble(Fd: Int32; V: Float64);` | `_SysWriteDouble(0, 1.0);` |
| `procedure _SysWriteSingle(Fd: Int32; V: Float32);` | `_SysWriteSingle(0, 1.0);` |
| `procedure _SysWriteBool(Fd: Int32; B: Boolean);` | `_SysWriteBool(0, True);` |
| `procedure _SysWriteNewline(Fd: Int32);` | `_SysWriteNewline(0);` |
| `function _FdOpenRead(Path: Pointer): Int32;` | `Res := _FdOpenRead(APath);` |
| `function _FdOpenWrite(Path: Pointer): Int32;` | `Res := _FdOpenWrite(APath);` |
| `function _FdOpenAppend(Path: Pointer): Int32;` | `Res := _FdOpenAppend(APath);` |
| `function _FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _FdRead(0, ABuf, 0);` |
| `function _FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _FdWrite(0, ABuf, 0);` |
| `function _FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64;` | `Res := _FdSeek(0, 0, 0);` |
| `function _FdSize(Fd: Int32): Int64;` | `Res := _FdSize(0);` |
| `procedure _FdClose(Fd: Int32);` | `_FdClose(0);` |
| `function _FsClose(Fd: Int32): Int32;` | `Res := _FsClose(0);` |
| `function _FsUnlink(const Path: string): Int32;` | `Res := _FsUnlink('...');` |
| `function _FsRmdir(const Path: string): Int32;` | `Res := _FsRmdir('...');` |
| `function _FsMkdir(const Path: string; Mode: Int32): Int32;` | `Res := _FsMkdir('...', 0);` |
| `function _FsRename(const OldPath: string; const NewPath: string): Int32;` | `Res := _FsRename('...', '...');` |
| `function _FsChmod(const Path: string; Mode: Int32): Int32;` | `Res := _FsChmod('...', 0);` |
| `function _FsSymlink(const Target: string; const LinkPath: string): Int32;` | `Res := _FsSymlink('...', '...');` |
| `function _FsReadlink(const Path: string; Buf: Pointer; Size: Int64): Int64;` | `Res := _FsReadlink('...', ABuf, 0);` |
| `function _FsAccess(const Path: string; Mode: Int32): Int32;` | `Res := _FsAccess('...', 0);` |
| `function _FsSetModified(const Path: string; Sec: Int64; NSec: Int64): Int32;` | `Res := _FsSetModified('...', 0, 0);` |
| `function _FsIsHidden(const Path: string): Int32;` | `Res := _FsIsHidden('...');` |
| `function _FsMoveToTrash(const Path: string): Int32;` | `Res := _FsMoveToTrash('...');` |
| `function _IsTerminal(Fd: Int32): Int32;` | `Res := _IsTerminal(0);` |
| `function _ProcSpawn(const Exe: string; const Args: string; const Env: string; const Cwd: string; UseEnv: Int32; Fds: Pointer; Child: Pointer): Int32;` | `Res := _ProcSpawn('...', '...', '...', '...', 0, AFds, AChild);` |
| `function _ProcWait(Child: Int64; Block: Int32; ExitCode: Pointer): Int32;` | `Res := _ProcWait(0, 0, AExitCode);` |
| `function _ProcSignal(Child: Int64; Force: Int32): Int32;` | `Res := _ProcSignal(0, 0);` |
| `function _ProcPid(Child: Int64): Int32;` | `Res := _ProcPid(0);` |
| `procedure _ProcRelease(Child: Int64);` | `_ProcRelease(0);` |
| `function _ProcPollRead(Fds: Pointer; Count: Int32; TimeoutMs: Int32; Ready: Pointer): Int32;` | `Res := _ProcPollRead(AFds, 0, 0, AReady);` |
| `function _TimeNow(): Int64;` | `Res := _TimeNow();` |
| `function _TimeLocalOffsetSecs(): Int32;` | `Res := _TimeLocalOffsetSecs();` |
| `procedure _TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32);` | `_TimeSplit(0, OutYear, OutMonth, OutDay, OutHour, OutMin, OutSec, OutNSec);` |
| `function _TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64;` | `Res := _TimeJoin(0, 0, 0, 0, 0, 0, 0);` |
| `function _TimeIsLeapYear(Year: Int32): Int32;` | `Res := _TimeIsLeapYear(0);` |
| `function _TimeDaysInMonth(Year: Int32; Month: Int32): Int32;` | `Res := _TimeDaysInMonth(0, 0);` |
| `function _ProcessCreate(): Pointer;` | `Res := _ProcessCreate();` |
| `procedure _ProcessSetExe(Proc: Pointer; ExeStr: Pointer);` | `_ProcessSetExe(AProc, AExeStr);` |
| `procedure _ProcessAddArg(Proc: Pointer; ArgStr: Pointer);` | `_ProcessAddArg(AProc, AArgStr);` |
| `procedure _ProcessExecute(Proc: Pointer);` | `_ProcessExecute(AProc);` |
| `function _ProcessRunning(Proc: Pointer): Int32;` | `Res := _ProcessRunning(AProc);` |
| `function _ProcessReadOutput(Proc: Pointer): Pointer;` | `Res := _ProcessReadOutput(AProc);` |
| `procedure _ProcessWaitOnExit(Proc: Pointer);` | `_ProcessWaitOnExit(AProc);` |
| `function _ProcessExitCode(Proc: Pointer): Int32;` | `Res := _ProcessExitCode(AProc);` |
| `procedure _ProcessFree(Proc: Pointer);` | `_ProcessFree(AProc);` |
| `procedure _SetThreadVarsFiniHook(AHook: Pointer);` | `_SetThreadVarsFiniHook(AAHook);` |
| `procedure _RunThreadVarsFiniHook();` | `_RunThreadVarsFiniHook();` |
| `procedure _SetStaticSlotsFiniHook(AHook: Pointer);` | `_SetStaticSlotsFiniHook(AAHook);` |
| `procedure _RunStaticSlotsFiniHook();` | `_RunStaticSlotsFiniHook();` |

---

## Unit `rtl.platform.watch.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _WatchOpen(): Int64;` | `Res := _WatchOpen();` |
| `procedure _WatchClose(ASet: Int64);` | `_WatchClose(0);` |
| `function _WatchAdd(ASet: Int64; const APath: string): Int64;` | `Res := _WatchAdd(0, '...');` |
| `procedure _WatchRemove(ASet: Int64; AId: Int64);` | `_WatchRemove(0, 0);` |
| `function _WatchWait(ASet: Int64; ATimeoutMs: Int32; AEvents: Pointer; AMax: Int32): Int32;` | `Res := _WatchWait(0, 0, AAEvents, 0);` |

---

## Unit `runtime.syscall.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 2 | **Vars**: 0 | **Routines**: 24
- **External Libs**: `kernel32`

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `WIN_FD_SOCKET` | `1` |
| `WIN_FD_NONBLOCK` | `2` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TWinSocketCloser = function(AHandle: Pointer): Int32;
  TWinSocketSender = function(AHandle: Pointer; ABuf: Pointer; ACount: Int64): Int64;
  TWinSocketReceiver = function(AHandle: Pointer; ABuf: Pointer; ACount: Int64): Int64;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _sys_write(Fd: Int32; Buf: Pointer; Count: Int64): Int64;` | `Res := _sys_write(0, ABuf, 0);` |
| `function _sys_read(Fd: Int32; Buf: Pointer; Count: Int64): Int64;` | `Res := _sys_read(0, ABuf, 0);` |
| `function mmap(Addr: Pointer; Length: Int64; Prot: Int32; Flags: Int32; Fd: Int32; Offset: Int64): Pointer;` | `Res := mmap(AAddr, 0, 0, 0, 0, 0);` |
| `function munmap(Addr: Pointer; Length: Int64): Int32;` | `Res := munmap(AAddr, 0);` |
| `function mprotect(Addr: Pointer; Length: Int64; Prot: Int32): Int32;` | `Res := mprotect(AAddr, 0, 0);` |
| `function clock_gettime(AClockId: Int32; ATs: Pointer): Int32;` | `Res := clock_gettime(0, AATs);` |
| `function nanosleep(AReq: Pointer; ARem: Pointer): Int32;` | `Res := nanosleep(AAReq, AARem);` |
| `function __cxa_atexit(Func: Pointer; Arg: Pointer; DsoHandle: Pointer): Int32;` | `Res := __cxa_atexit(AFunc, AArg, ADsoHandle);` |
| `procedure _RunAtExitAndExit(Code: Int32);` | `_RunAtExitAndExit(0);` |
| `procedure _exit(Code: Int32);` | `_exit(0);` |
| `procedure abort();` | `abort();` |
| `function sysconf(Name: Int32): Int64;` | `Res := sysconf(0);` |
| `function getrlimit(AResource: Int32; ARlim: Pointer): Int32;` | `Res := getrlimit(0, AARlim);` |
| `function setrlimit(AResource: Int32; ARlim: Pointer): Int32;` | `Res := setrlimit(0, AARlim);` |
| `function _WinHandleOfFd(Fd: Int32): Pointer;` | `Res := _WinHandleOfFd(0);` |
| `function _WinFdAdd(AHandle: Pointer): Int32;` | `Res := _WinFdAdd(AAHandle);` |
| `function _WinFdAddFlags(AHandle: Pointer; AFlags: Int32): Int32;` | `Res := _WinFdAddFlags(AAHandle, 0);` |
| `function _WinFdFlags(Fd: Int32): Int32;` | `Res := _WinFdFlags(0);` |
| `function _WinFdSetFlags(Fd: Int32; AFlags: Int32): Boolean;` | `Res := _WinFdSetFlags(0, 0);` |
| `function _WinFdRemove(Fd: Int32): Pointer;` | `Res := _WinFdRemove(0);` |
| `function _WinFdClose(Fd: Int32): Int32;` | `Res := _WinFdClose(0);` |
| `procedure _WinSetSocketCloser(ACloser: TWinSocketCloser);` | `_WinSetSocketCloser(AACloser);` |
| `procedure _WinSetSocketSender(ASender: TWinSocketSender);` | `_WinSetSocketSender(AASender);` |
| `procedure _WinSetSocketReceiver(AReceiver: TWinSocketReceiver);` | `_WinSetSocketReceiver(AAReceiver);` |

---

## Unit `runtime.net.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 22
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function socket(ADomain: Int32; AType: Int32; AProtocol: Int32): Int32;` | `Res := socket(0, 0, 0);` |
| `function bind(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32;` | `Res := bind(0, AAAddr, 0);` |
| `function listen(AFd: Int32; ABacklog: Int32): Int32;` | `Res := listen(0, 0);` |
| `function accept(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32;` | `Res := accept(0, AAAddr, AAAddrLen);` |
| `function accept4(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer; AFlags: Int32): Int32;` | `Res := accept4(0, AAAddr, AAAddrLen, 0);` |
| `function pipe(AFds: Pointer): Int32;` | `Res := pipe(AAFds);` |
| `function socketpair(ADomain: Int32; AType: Int32; AProtocol: Int32; ASv: Pointer): Int32;` | `Res := socketpair(0, 0, 0, AASv);` |
| `function connect(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32;` | `Res := connect(0, AAAddr, 0);` |
| `function setsockopt(AFd: Int32; ALevel: Int32; AOptName: Int32; AOptVal: Pointer; AOptLen: Int32): Int32;` | `Res := setsockopt(0, 0, 0, AAOptVal, 0);` |
| `function getsockopt(AFd: Int32; ALevel: Int32; AOptName: Int32; AOptVal: Pointer; AOptLen: Pointer): Int32;` | `Res := getsockopt(0, 0, 0, AAOptVal, AAOptLen);` |
| `function getsockname(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32;` | `Res := getsockname(0, AAAddr, AAAddrLen);` |
| `function getpeername(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32;` | `Res := getpeername(0, AAAddr, AAAddrLen);` |
| `function recv(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64;` | `Res := recv(0, AABuf, 0, 0);` |
| `function send(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64;` | `Res := send(0, AABuf, 0, 0);` |
| `function shutdown(AFd: Int32; AHow: Int32): Int32;` | `Res := shutdown(0, 0);` |
| `function htons(AHostShort: UInt16): UInt16;` | `Res := htons(0);` |
| `function ntohs(ANetShort: UInt16): UInt16;` | `Res := ntohs(0);` |
| `function fcntl(AFd: Int32; ACmd: Int32; AArg: Int32): Int32; cdecl;` | `Res := fcntl(0, 0, 0);` |
| `function signal(ASignum: Int32; AHandler: Pointer): Pointer;` | `Res := signal(0, AAHandler);` |
| `function getaddrinfo(ANode: PChar; AService: PChar; AHints: Pointer; ARes: Pointer): Int32;` | `Res := getaddrinfo(AANode, AAService, AAHints, AARes);` |
| `procedure freeaddrinfo(AInfo: Pointer);` | `freeaddrinfo(AAInfo);` |
| `function poll(AFds: Pointer; ANFds: Int64; ATimeout: Int32): Int32;` | `Res := poll(AAFds, 0, 0);` |

---

## Unit `runtime.civil`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _DaysFromCivil(Y: Int64; M: Int64; D: Int64): Int64;` | `Res := _DaysFromCivil(0, 0, 0);` |
| `procedure _CivilFromDays(Z: Int64; var Y: Int64; var M: Int64; var D: Int64);` | `_CivilFromDays(0, OutY, OutM, OutD);` |

---

## Unit `runtime.cstub`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function memcpy(Dst: Pointer; Src: Pointer; N: Int64): Pointer;` | `Res := memcpy(ADst, ASrc, 0);` |
| `function memmove(Dst: Pointer; Src: Pointer; N: Int64): Pointer;` | `Res := memmove(ADst, ASrc, 0);` |
| `function memset(Dst: Pointer; C: Int; N: Int64): Pointer;` | `Res := memset(ADst, 0, 0);` |
| `function memcmp(A: Pointer; B: Pointer; N: Int64): Int;` | `Res := memcmp(AA, AB, 0);` |
| `function strlen(S: PChar): Int64;` | `Res := strlen(AS);` |

---

## Unit `runtime.thread.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function pthread_create(Thread: Pointer; Attr: Pointer; StartRoutine: Pointer; Arg: Pointer): Int32; cdecl;` | `Res := pthread_create(AThread, AAttr, AStartRoutine, AArg);` |
| `function pthread_join(Thread: Int64; RetVal: Pointer): Int32; cdecl;` | `Res := pthread_join(0, ARetVal);` |
| `function pthread_detach(Thread: Int64): Int32; cdecl;` | `Res := pthread_detach(0);` |
| `function pthread_self(): Int64;` | `Res := pthread_self();` |
| `function pthread_mutex_init(Mutex: Pointer; Attr: Pointer): Int32; cdecl;` | `Res := pthread_mutex_init(AMutex, AAttr);` |
| `function pthread_mutex_lock(Mutex: Pointer): Int32; cdecl;` | `Res := pthread_mutex_lock(AMutex);` |
| `function pthread_mutex_unlock(Mutex: Pointer): Int32; cdecl;` | `Res := pthread_mutex_unlock(AMutex);` |
| `function pthread_mutex_destroy(Mutex: Pointer): Int32; cdecl;` | `Res := pthread_mutex_destroy(AMutex);` |
| `function _BlaiseThreadAtExit(Fn: Pointer; Arg: Pointer): Int32;` | `Res := _BlaiseThreadAtExit(AFn, AArg);` |

