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

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 2 | **Routines**: 0 | **Source**: `rtl.platform.pas`

### Cây kế thừa Class
```text
TObject
  `-- TRtlPlatform
TObject
  `-- TPlatformLayout
```

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `GRtlPlatform` | `TRtlPlatform` |  |
| `GPlatformLayout` | `TPlatformLayout` |  |

#### class `TRtlPlatform` *(line 32)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function FileExists(const APath: string): Boolean; virtual;` | File operations *(L35)* |
| `public` | `procedure DeleteFile(const APath: string); virtual;` | *(L36)* |
| `public` | `function RenameFile(const AOldPath: string; const ANewPath: string): Boolean; virtual;` | *(L37)* |
| `public` | `function ReadFile(const APath: string): string; virtual;` | *(L38)* |
| `public` | `function WriteFile(const APath: string; const AContent: string): Int32; virtual;` | Write (replace) or append APath's content.  0 on success, else the OS error code (errno, or the Win32 error): _WriteFile and _AppendFile turn a failure into EInOutError (rtl.platform.abi). *(L42)* |
| `public` | `function AppendFile(const APath: string; const AContent: string): Int32; virtual;` | *(L43)* |
| `public` | `function FileAge(const APath: string): Int64; virtual;` | *(L44)* |
| `public` | `function DirectoryExists(const APath: string): Boolean; virtual;` | Directory operations *(L47)* |
| `public` | `function PathKind(const APath: string; AFollowLinks: Boolean): Int32; virtual;` | What kind of file-system entry APath is: 0 missing (or not stat-able), 1 regular file, 2 directory, 3 symbolic link, 4 anything else (FIFO, socket, device).  With AFollowLinks a link reports its target's kind (stat); without it the link itself (lstat), so 3 is only seen then. Unlike FileExists it never opens the path -- opening a FIFO blocks. *(L53)* |
| `public` | `function ForceDirectories(const APath: string): Boolean; virtual;` | *(L54)* |
| `public` | `function RemoveDir(const APath: string): Boolean; virtual;` | *(L55)* |
| `public` | `function GetCurrentDir(): string; virtual;` | *(L56)* |
| `public` | `function SetCurrentDir(const APath: string): Boolean; virtual;` | *(L57)* |
| `public` | `function ListDir(const APath: string): string; virtual;` | The names of the entries in APath, separated by #10 (no trailing separator).  '.' and '..' are omitted.  Returns '' for an empty or unreadable directory — callers that must distinguish the two should check DirectoryExists first.  Names are returned in whatever order the filesystem yields; the caller sorts if it needs a stable order. A flat delimited string rather than a list type because the RTL sits below the collection units. *(L66)* |
| `public` | `function GetTempDir(): string; virtual;` | OS utilities *(L69)* |
| `public` | `function GetTempFileName(const ADir: string; const APrefix: string): string; virtual;` | *(L70)* |
| `public` | `function GetProcessID(): Int32; virtual;` | *(L71)* |
| `public` | `function ReadLink(const APath: string): string; virtual;` | The target of the symbolic link APath, as stored (it may be relative); '' when APath is not a symbolic link. *(L74)* |
| `public` | `function MakeExecutable(const APath: string): Boolean; virtual;` | Mark APath executable (mode 0755 where files carry one); True on success.  Where files have no executable bit it only checks that APath exists. *(L78)* |
| `public` | `function RandomBytes(ABuf: Pointer; ACount: Int): Boolean; virtual;` | Fill ACount bytes at ABuf from the operating system's CSPRNG; True on success.  For keys and identifiers (uuid, the WebSocket mask). *(L81)* |
| `public` | `function GetEnvVar(const AName: string): string; virtual;` | *(L82)* |
| `public` | `procedure Sleep(AMilliseconds: Int32); virtual;` | *(L83)* |
| `public` | `procedure Halt(AExitCode: Int32); virtual;` | *(L84)* |
| `public` | `function Exec(const ACmd: string): Int32; virtual;` | Process *(L87)* |
| `public` | `function ParamCount(): Int32; virtual;` | *(L88)* |
| `public` | `function ParamStr(AIndex: Int32): string; virtual;` | *(L89)* |
| `public` | `procedure SysWriteStr(Fd: Int32; S: Pointer); virtual;` | Console I/O — used by compiler-emitted WriteLn/Write *(L92)* |
| `public` | `procedure SysWriteInt(Fd: Int32; N: Int32); virtual;` | *(L93)* |
| `public` | `procedure SysWriteInt64(Fd: Int32; N: Int64); virtual;` | *(L94)* |
| `public` | `procedure SysWriteUInt64(Fd: Int32; N: UInt64); virtual;` | *(L95)* |
| `public` | `procedure SysWriteDouble(Fd: Int32; V: Float64); virtual;` | *(L96)* |
| `public` | `procedure SysWriteSingle(Fd: Int32; V: Float32); virtual;` | *(L97)* |
| `public` | `procedure SysWriteBool(Fd: Int32; B: Boolean); virtual;` | *(L98)* |
| `public` | `procedure SysWriteNewline(Fd: Int32); virtual;` | *(L99)* |
| `public` | `function FdOpenRead(Path: Pointer): Int32; virtual;` | File-descriptor primitives — used by streams *(L102)* |
| `public` | `function FdOpenWrite(Path: Pointer): Int32; virtual;` | *(L103)* |
| `public` | `function FdOpenAppend(Path: Pointer): Int32; virtual;` | *(L104)* |
| `public` | `function FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; virtual;` | *(L105)* |
| `public` | `function FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; virtual;` | *(L106)* |
| `public` | `function FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; virtual;` | *(L107)* |
| `public` | `function FdSize(Fd: Int32): Int64; virtual;` | *(L108)* |
| `public` | `procedure FdClose(Fd: Int32); virtual;` | *(L109)* |
| `public` | `function FsClose(Fd: Int32): Int32; virtual;` | POSIX-shaped file-system calls, for the stdlib's IO.Files.  Each one answers as its libc namesake does -- 0 (or a count) on success, a negative result on failure -- and the failure's errno is read with OsErrorOf (runtime.errno.*), which on Windows maps the Win32 error to the POSIX number. *(L116)* |
| `public` | `function FsUnlink(const APath: string): Int32; virtual;` | *(L117)* |
| `public` | `function FsRmdir(const APath: string): Int32; virtual;` | *(L118)* |
| `public` | `function FsMkdir(const APath: string; AMode: Int32): Int32; virtual;` | *(L119)* |
| `public` | `function FsRename(const AOldPath: string; const ANewPath: string): Int32; virtual;` | *(L120)* |
| `public` | `function FsChmod(const APath: string; AMode: Int32): Int32; virtual;` | *(L121)* |
| `public` | `function FsSymlink(const ATarget: string; const ALinkPath: string): Int32; virtual;` | *(L122)* |
| `public` | `function FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64; virtual;` | *(L123)* |
| `public` | `function FsAccess(const APath: string; AMode: Int32): Int32; virtual;` | AMode is access's R_OK (4), W_OK (2), X_OK (1) or F_OK (0). *(L126)* |
| `public` | `function FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32; virtual;` | Set APath's modification time, leaving its access time alone.  APath may be a directory; setting the time needs ownership, not write permission. *(L130)* |
| `public` | `function FsIsHidden(const APath: string): Boolean; virtual;` | Whether the file system marks APath hidden by an attribute (Windows' FILE_ATTRIBUTE_HIDDEN); False where hiding is only a name starting with '.', which IO.Files checks itself. *(L135)* |
| `public` | `function FsMoveToTrash(const APath: string): Int32; virtual;` | Move APath to the system's own trash: 1 moved, 0 it could not be (the file stays where it is), -1 the platform has none of its own, and IO.Files uses the desktop's trash folder (freedesktop, macOS). *(L139)* |
| `public` | `function IsTerminal(AFd: Int32): Boolean; virtual;` | Whether the descriptor AFd (1 standard output, 2 standard error) is a terminal.  On Windows a console also has ANSI escape sequences (colours) turned on, so a program may write them to any terminal. *(L143)* |
| `public` | `function TimeNow(): Int64; virtual;` | Date/Time *(L146)* |
| `public` | `function TimeLocalOffsetSecs(): Int32; virtual;` | *(L147)* |
| `public` | `procedure TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); virtual;` | *(L148)* |
| `public` | `function TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; virtual;` | *(L150)* |
| `public` | `function TimeIsLeapYear(Year: Int32): Int32; virtual;` | *(L152)* |
| `public` | `function TimeDaysInMonth(Year: Int32; Month: Int32): Int32; virtual;` | *(L153)* |
| `public` | `function ProcessCreate(): Pointer; virtual;` | Process management — fork/exec/pipe *(L156)* |
| `public` | `procedure ProcessSetExe(Proc: Pointer; ExeStr: Pointer); virtual;` | *(L157)* |
| `public` | `procedure ProcessAddArg(Proc: Pointer; ArgStr: Pointer); virtual;` | *(L158)* |
| `public` | `procedure ProcessExecute(Proc: Pointer); virtual;` | *(L159)* |
| `public` | `function ProcessRunning(Proc: Pointer): Int32; virtual;` | *(L160)* |
| `public` | `function ProcessReadOutput(Proc: Pointer): Pointer; virtual;` | *(L161)* |
| `public` | `procedure ProcessWaitOnExit(Proc: Pointer); virtual;` | *(L162)* |
| `public` | `function ProcessExitCode(Proc: Pointer): Int32; virtual;` | *(L163)* |
| `public` | `procedure ProcessFree(Proc: Pointer); virtual;` | *(L164)* |
| `public` | `function ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32; virtual;` | Child processes with their own stdin, stdout and stderr pipes, for the stdlib's IO.Process.  AArgs holds the arguments after the program name, each one ended by #0.  AEnv, used only when AUseEnv <> 0, is the child's whole environment as NAME=VALUE entries, each ended by #0, and a program named without a directory is then looked up on that environment's PATH.  ACwd '' keeps the current directory.  On success ProcSpawn returns 0, puts the parent's ends of the pipes in the three Int32s at AFds (stdin to write, then stdout and stderr to read) and the child in the Int64 at AChild.  Otherwise it returns the POSIX errno of the failure -- ENOENT for a missing program or working directory -- and leaves nothing open. *(L177)* |
| `public` | `function ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32; virtual;` | 1 once AChild has ended, with its exit code in the Int32 at AExitCode (128 + the signal for a child a signal ended, as a shell reports it); 0 while it runs, which only ABlock = 0 can return; -1 on failure. *(L182)* |
| `public` | `function ProcSignal(AChild: Int64; AForce: Int32): Int32; virtual;` | Ask AChild to end (SIGTERM), or with AForce <> 0 end it at once (SIGKILL).  A Windows child ended this way exits with 143 or 137, the codes a POSIX one reports.  0, or -1 on failure. *(L187)* |
| `public` | `function ProcPid(AChild: Int64): Int32; virtual;` | *(L188)* |
| `public` | `procedure ProcRelease(AChild: Int64); virtual;` | Let go of AChild once it is no longer needed (its handle, on Windows); a child still running is left running. *(L191)* |
| `public` | `function ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32; virtual;` | Wait up to ATimeoutMs (-1: no limit) until one of the ACount pipe descriptors in the Int32 array at AFds can be read without blocking -- data, or the end of the data.  The Int32 array at AReady gets 1 for each such descriptor and 0 for the others.  Returns how many are ready, 0 when the time ran out, or -1 on failure (an interrupted wait included: the caller waits again). *(L198)* |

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

#### class `TPlatformLayout` *(line 223)*

> Per-target struct layouts and OS constant values. (docs/native-target-architecture.adoc) Two things diverge across POSIX targets and both live here so the platform methods stay layout-agnostic: * OS integer constants — the open()/lseek() flag bits, clock id, and waitpid option whose numeric values differ between Linux and FreeBSD. * struct stat — its field OFFSETS differ (FreeBSD's stat is a different shape and size than Linux's).  Rather than a shared TStatBuf record that bakes in one layout, the buffer is an opaque byte block sized by StatBufSize, and the three fields the RTL reads are pulled out by StatSize / StatMtime / StatMode at the target's offsets. struct tm is intentionally NOT abstracted: the fields the RTL uses (tm_year/mon/mday/hour/min/sec/gmtoff) share an identical layout on Linux and FreeBSD amd64, so TRtlPlatformPosix keeps a shared TTm record. The concrete layout is selected at startup alongside GRtlPlatform; nothing here uses conditional compilation.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function O_RDONLY(): Int32; virtual;` | ---- open() / file flags ---- *(L226)* |
| `public` | `function O_WRONLY(): Int32; virtual;` | *(L227)* |
| `public` | `function O_RDWR(): Int32; virtual;` | *(L228)* |
| `public` | `function O_CREAT(): Int32; virtual;` | *(L229)* |
| `public` | `function O_TRUNC(): Int32; virtual;` | *(L230)* |
| `public` | `function O_APPEND(): Int32; virtual;` | *(L231)* |
| `public` | `function S_IFMT(): Int32; virtual;` | ---- stat mode bits ---- *(L234)* |
| `public` | `function S_IFDIR(): Int32; virtual;` | *(L235)* |
| `public` | `function S_IFREG(): Int32; virtual;` | *(L236)* |
| `public` | `function S_IFLNK(): Int32; virtual;` | *(L237)* |
| `public` | `function SEEK_SET(): Int32; virtual;` | ---- lseek whence ---- *(L240)* |
| `public` | `function SEEK_CUR(): Int32; virtual;` | *(L241)* |
| `public` | `function SEEK_END(): Int32; virtual;` | *(L242)* |
| `public` | `function CLOCK_REALTIME(): Int32; virtual;` | ---- clock_gettime / waitpid ---- *(L245)* |
| `public` | `function WNOHANG(): Int32; virtual;` | *(L246)* |
| `public` | `function SC_NPROCESSORS_ONLN(): Int32; virtual;` | ---- sysconf(3) names ---- The online-processor count.  Linux numbers it 84, FreeBSD and Darwin 58 — and neither rejects the other's number: FreeBSD's 84 is _SC_THREAD_CPUTIME, which answers 200112 (the POSIX option version).  So passing the wrong name yields a plausible-looking Int64 rather than -1, and GetCPUCount silently reports 200112 CPUs to whoever sizes a thread pool from it. *(L255)* |
| `public` | `function StatBufSize(): Int32; virtual;` | ---- struct stat: opaque buffer sized for the target, fields pulled at the target's offsets ---- *(L259)* |
| `public` | `function StatSize(Buf: Pointer): Int64; virtual;` | *(L260)* |
| `public` | `function StatMtime(Buf: Pointer): Int64; virtual;` | *(L261)* |
| `public` | `function StatMode(Buf: Pointer): Int32; virtual;` | *(L262)* |
| `public` | `function DirentRecLen(Ent: Pointer): Int32; virtual;` | ---- struct dirent: variable-length records packed back-to-back in the getdents64 buffer.  Ent points at one record; the walker advances by DirentRecLen and stops when it has consumed the byte count the syscall returned.  Linux's linux_dirent64 and FreeBSD's dirent put d_reclen and the NUL-terminated d_name at different offsets, which is exactly the kind of per-OS layout this port exists to absorb. ---- Byte length of the whole record — the stride to the next entry.  A zero or negative value means a malformed record; callers must stop rather than loop forever. *(L273)* |
| `public` | `function DirentName(Ent: Pointer): Pointer; virtual;` | Pointer to the entry's NUL-terminated name. *(L275)* |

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

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `runtime.atomic.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _AtomicAddInt32(Ptr: Pointer; Delta: Int32): Int32;` | `Res := _AtomicAddInt32(APtr, 0);` | Ptr addresses a 32-bit integer.  Typed as Pointer (not a `PInteger` alias) so this unit does not export a type name that collides with the same alias in other RTL units when they are compiled together (e.g. blaise_arc's PInteger). The body reads/writes through %rdi regardless of the Pascal pointer type. *(L29)* |
| `function _AtomicSubInt32(Ptr: Pointer; Delta: Int32): Int32;` | `Res := _AtomicSubInt32(APtr, 0);` | *(L30)* |
| `function _AtomicCASPtr(Ptr: Pointer; Expected: Pointer; NewVal: Pointer): Boolean;` | `Res := _AtomicCASPtr(APtr, AExpected, ANewVal);` | Atomic compare-and-swap of a pointer-sized word. If Ptr^ = Expected, set Ptr^ := NewVal and return True; else return False. Ptr -> %rdi, Expected -> %rsi, NewVal -> %rdx. *(L39)* |
| `function _AtomicXchgPtr(Ptr: Pointer; NewVal: Pointer): Pointer;` | `Res := _AtomicXchgPtr(APtr, ANewVal);` | Atomic exchange of a pointer-sized word. Store NewVal into Ptr^ and return the previous value. Ptr -> %rdi, NewVal -> %rsi. *(L44)* |
| `function _AtomicAddInt64(Ptr: Pointer; Delta: Int64): Int64;` | `Res := _AtomicAddInt64(APtr, 0);` | Atomic fetch-and-add of a 64-bit word; return the PREVIOUS value. Ptr -> %rdi, Delta -> %rsi. *(L48)* |

---

## Unit `runtime.setjmp`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3 | **Source**: `runtime.setjmp.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _blaise_setjmp(Buf: Pointer): Int32;` | `Res := _blaise_setjmp(ABuf);` | *(L27)* |
| `procedure _blaise_longjmp(Buf: Pointer; Val: Int32);` | `_blaise_longjmp(ABuf, 0);` | *(L28)* |
| `function _blaise_getfp(): Pointer;` | `Res := _blaise_getfp();` | The caller's frame pointer (nostackframe: the register still holds it). The exception unwinder starts its frame-pointer walk here. *(L31)* |

---

## Unit `runtime.utf8`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `runtime.utf8.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _Utf8CountCodePoints(Data: Pointer; Len: Int): Int;` | `Res := _Utf8CountCodePoints(AData, 0);` | *(L28)* |

---

## Unit `runtime.mem`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 14 | **Source**: `runtime.mem.pas`
- **Uses**: `runtime.atomic`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _BlaiseGetMem(Size: Int64): Pointer;` | `Res := _BlaiseGetMem(0);` | *(L71)* |
| `procedure _BlaiseFreeMem(Ptr: Pointer);` | `_BlaiseFreeMem(APtr);` | *(L72)* |
| `function _BlaiseReallocMem(Ptr: Pointer; NewSize: Int64): Pointer;` | `Res := _BlaiseReallocMem(APtr, 0);` | *(L73)* |
| `procedure _BlaiseMove(Src: Pointer; Dst: Pointer; N: Int64);` | `_BlaiseMove(ASrc, ADst, 0);` | Move(Source, Dest, Count): the semantic pass passes the two operands' addresses in Pascal order (Source first).  Overlap-safe; a Count of zero or less copies nothing, as in FPC and Delphi. *(L77)* |
| `procedure _BlaiseFillByte(Dst: Pointer; N: Int64; Value: Int32);` | `_BlaiseFillByte(ADst, 0, 0);` | FillByte(Dest, Count, Value): sets Count bytes at Dst to the low byte of Value; a Count of zero or less writes nothing. *(L80)* |
| `procedure _ThreadVarArm(Node: Pointer);` | `_ThreadVarArm(ANode);` | Managed threadvars at thread exit.  For each threadvar of a managed type (string, dynamic array, class, interface, closure, or an aggregate holding one) the declaring module emits a TThreadVarNode and a parameterless finaliser that releases the CALLING thread's copy and nils it.  Every routine that touches such a variable calls _ThreadVarArm(@node) on entry, so a thread that ever held a value has its exit hook registered, and the hook runs every registered finaliser.  The main thread exits through exit(), so the program's _main calls _ThreadVarsRelease itself, before the unit finalization sections. *(L91)* |
| `procedure _ThreadVarsRelease();` | `_ThreadVarsRelease();` | *(L92)* |
| `function _MemArenaCount(): Int32;` | `Res := _MemArenaCount();` | Number of arenas on the process-global arena registry. *(L101)* |
| `function _MemAbandonedArenaCount(): Int32;` | `Res := _MemAbandonedArenaCount();` | Number of registered arenas that are abandoned (OwnerTid = 0: their owning thread has exited and no thread has adopted them yet). *(L105)* |
| `function _MemArenaLiveBlocks(Ptr: Pointer): Int64;` | `Res := _MemArenaLiveBlocks(APtr);` | Live-block counter of the arena owning the given SMALL block.  The counter counts blocks in use or still in flight on the arena's remote queue — a remote push does NOT decrement it; the owner's drain does (decrement-at-drain).  Valid for small blocks only; the block header survives a free, so Ptr may name a freed block whose arena is still mapped. *(L113)* |
| `procedure _MemDrainRemoteFrees();` | `_MemDrainRemoteFrees();` | Drain every remote-free queue of the arenas the CALLING thread owns onto its local freelists (the owner-side consume step, on demand). *(L117)* |
| `function _MemReclaimAbandoned(): Int32;` | `Res := _MemReclaimAbandoned();` | The reclamation sweep: adopt every abandoned arena on the registry (CAS OwnerTid 0 -> caller), drain its remote queue, and either unmap it (fully free once drained — unlinked under the registry lock, so adoption and unmap are serialised) or keep it as the caller's own. Also run from the allocation cold path before a fresh arena is mapped.  Returns the number of arenas unmapped. *(L125)* |
| `function _MemLargeMappingCount(): Int64;` | `Res := _MemLargeMappingCount();` | Number of large-block mappings currently mapped, in every thread, cached ones included: a thread's cache of freed large blocks must be unmapped when the thread exits. *(L130)* |
| `procedure _MemTrimCaches();` | `_MemTrimCaches();` | Unmap all cached large blocks on the calling thread and reclaim any abandoned arenas so long-lived desktop/GUI processes return idle pages to the OS promptly. *(L135)* |

---

## Unit `runtime.str`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 55 | **Source**: `runtime.str.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure _libc_memcpy(Dst: Pointer; Src: Pointer; N: Int64); external name 'memcpy';` | `_libc_memcpy(ADst, ASrc, 0);` | ------------------------------------------------------------------ Libc bindings ------------------------------------------------------------------ *(L39)* |
| `function _BlaiseGetMem(Size: Int64): Pointer; external name '_BlaiseGetMem';` | `Res := _BlaiseGetMem(0);` | blaise_mem bindings — link directly by symbol name.  We avoid 'uses blaise_mem' because that would pull blaise_mem's implementation- section _libc_memcpy declaration into our namespace and conflict with the one above. *(L45)* |
| `procedure _BlaiseFreeMem(Ptr: Pointer); external name '_BlaiseFreeMem';` | `_BlaiseFreeMem(APtr);` | *(L46)* |
| `function _BlaiseReallocMem(Ptr: Pointer; NewSize: Int64): Pointer; external name '_BlaiseReallocMem';` | `Res := _BlaiseReallocMem(APtr, 0);` | *(L47)* |
| `procedure _StringRelease(Ptr: Pointer); external name '_StringRelease';` | `_StringRelease(APtr);` | ARC primitive from blaise_arc — used by _StringUnique to drop the old reference when copy-on-write replaces a shared/immortal string. *(L52)* |
| `procedure _DynArrayRelease(Ptr: Pointer); external name '_DynArrayRelease';` | `_DynArrayRelease(APtr);` | ... and the dynamic-array release, which runs the element hook on the last reference (SetLength drops a shared array's reference through it). *(L55)* |
| `procedure _LeakTrackDynArray(Ptr: Pointer; ANew: Int32); external name '_LeakTrackDynArray';` | `_LeakTrackDynArray(APtr, 0);` | *(L56)* |
| `procedure _LeakTrackString(Ptr: Pointer; ANew: Int32); external name '_LeakTrackString';` | `_LeakTrackString(APtr, 0);` | *(L57)* |
| `procedure _StringAddRef(Ptr: Pointer); external name '_StringAddRef';` | `_StringAddRef(APtr);` | *(L58)* |
| `function _StringConcat(S1: Pointer; S2: Pointer): Pointer; external name '_StringConcat';` | `Res := _StringConcat(AS1, AS2);` | *(L59)* |
| `function _FormatFloatSpec(V: Float64; Spec: Int32; Prec: Int32): Pointer; external name '_FormatFloatSpec';` | `Res := _FormatFloatSpec(1.0, 0, 0);` | blaise_float binding — used by Format()'s %f/%e/%g handling. *(L62)* |
| `function _StringLength(S: Pointer): Int64;` | `Res := _StringLength(AS);` | ------------------------------------------------------------------ String RTL public interface ------------------------------------------------------------------ *(L68)* |
| `function _StringPos(Sub: Pointer; S: Pointer): Int64;` | `Res := _StringPos(ASub, AS);` | *(L69)* |
| `function _StringPosEx(Sub: Pointer; S: Pointer; StartPos: Int64): Int64;` | `Res := _StringPosEx(ASub, AS, 0);` | *(L70)* |
| `function _StringCopy(S: Pointer; From: Int64; Count: Int64): Pointer;` | `Res := _StringCopy(AS, 0, 0);` | *(L71)* |
| `function _StringUnique(S: Pointer): Pointer;` | `Res := _StringUnique(AS);` | *(L72)* |
| `function _StringDelete(S: Pointer; Idx: Int64; Count: Int64): Pointer;` | `Res := _StringDelete(AS, 0, 0);` | *(L73)* |
| `function _StringSetLength(S: Pointer; N: Int64): Pointer;` | `Res := _StringSetLength(AS, 0);` | *(L74)* |
| `procedure _StringAppend(ASlot: Pointer; T: Pointer);` | `_StringAppend(AASlot, AT);` | S := S + T, where ASlot is the address of S: in place when S is the slot's only reference, else a new string (the old one released). *(L77)* |
| `function _StringUpperCase(S: Pointer): Pointer;` | `Res := _StringUpperCase(AS);` | *(L78)* |
| `function _StringLowerCase(S: Pointer): Pointer;` | `Res := _StringLowerCase(AS);` | *(L79)* |
| `function _StringTrim(S: Pointer): Pointer;` | `Res := _StringTrim(AS);` | *(L80)* |
| `function _StringSameText(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringSameText(AS1, AS2);` | *(L81)* |
| `function _IntToStr(N: Int32): Pointer;` | `Res := _IntToStr(0);` | *(L82)* |
| `function _Int64ToStr(N: Int64): Pointer;` | `Res := _Int64ToStr(0);` | *(L83)* |
| `function _UInt64ToStr(N: UInt64): Pointer;` | `Res := _UInt64ToStr(0);` | *(L84)* |
| `function _StrToInt(S: Pointer): Int32;` | `Res := _StrToInt(AS);` | *(L85)* |
| `function _StrToInt64(S: Pointer): Int64;` | `Res := _StrToInt64(AS);` | *(L86)* |
| `function _StrToIntChecked(S: Pointer): Int32;` | `Res := _StrToIntChecked(AS);` | The StrToInt / StrToInt64 built-ins.  A string that is not a whole integer in the type's range (see _ParseWholeInt) goes to the convert-error hook, which SysUtils installs to raise EConvertError; without it the result is _StrToInt's lenient one (the leading digits).  The compiler calls these whatever is in scope, so a unit's object does not depend on the program it was built for. *(L93)* |
| `function _StrToInt64Checked(S: Pointer): Int64;` | `Res := _StrToInt64Checked(AS);` | *(L94)* |
| `function _ParseWholeInt(S: Pointer; ABits: Int32; AUnsigned: Boolean; out AValue: UInt64): Boolean;` | `Res := _ParseWholeInt(AS, 0, True, OutAValue);` | Read S as a whole integer: an optional sign, then decimal digits, or '$', '0x' or '0X' and hexadecimal digits, and nothing else.  The value must fit a signed integer of ABits bits (32 or 64), or with AUnsigned an unsigned 64-bit one, which takes no '-'.  A decimal value must lie in the type's range.  A hexadecimal one may use every bit, the sign bit included, so $FFFFFFFF is -1 as an Int32, as in FPC and Delphi.  AValue receives the value as a 64-bit pattern, sign-extended from ABits. *(L102)* |
| `procedure _SetConvertErrorHook(AHook: Pointer);` | `_SetConvertErrorHook(AAHook);` | *(L104)* |
| `function _OrdAt(S: Pointer; I: Int64): Int32;` | `Res := _OrdAt(AS, 0);` | *(L105)* |
| `function _Chr(N: Int32): Pointer;` | `Res := _Chr(0);` | *(L106)* |
| `function _UpCase(N: Int32): Pointer;` | `Res := _UpCase(0);` | *(L107)* |
| `function _StringCompare(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringCompare(AS1, AS2);` | *(L108)* |
| `function _StringCompareText(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringCompareText(AS1, AS2);` | *(L109)* |
| `function _StringFromPChar(P: PChar): Pointer;` | `Res := _StringFromPChar(AP);` | *(L110)* |
| `function _Utf8DecodeAt(S: Pointer; Idx: Int64): Int64;` | `Res := _Utf8DecodeAt(AS, 0);` | Decode one UTF-8 codepoint at byte position Idx in string S. Returns a packed Int64: low 21 bits = codepoint value (0..U+10FFFF), bits 32..33 = byte count consumed (1..4). Caller extracts: CodePoint = Result and $1FFFFF; Advance = Result shr 32. *(L120)* |
| `function _DynArraySetLengthM(Ptr: Pointer; NewLen: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArraySetLengthM(APtr, 0, 0, AHook);` | Dynamic array memory layout — data-pointer convention: [refcount:4][length:4][element 0][element 1]... The variable slot holds the DATA POINTER (element 0 address). nil represents an empty / unassigned array. Refcount = -1 marks immortal (statically-allocated). _DynArraySetLengthM(OldPtr, NewLen, ElemSize, Hook) → new data pointer; Hook retains / releases managed elements (nil for unmanaged ones). _DynArraySetLength(OldPtr, NewLen, ElemSize) → the same with no hook of its own (the old block's is kept) -- the entry older compilers call. _DynArrayLength(Ptr) → length (0 for nil). Refcount helpers (_DynArrayAddRef / _DynArrayRelease) and the element hooks live in runtime.arc alongside the other ARC primitives. *(L139)* |
| `function _DynArraySetLength(Ptr: Pointer; NewLen: Int64; ElemSize: Int32): Pointer;` | `Res := _DynArraySetLength(APtr, 0, 0);` | *(L141)* |
| `function _DynArrayLength(Ptr: Pointer): Int64;` | `Res := _DynArrayLength(APtr);` | *(L143)* |
| `function _DynArrayCopy(Src: Pointer; Index: Int64; Count: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayCopy(ASrc, 0, 0, 0, AHook);` | Copy / + / Delete / Insert on dynamic arrays (FPC semantics).  Each takes the element size and hook (nil for unmanaged elements) last, and builds a fresh rc=1 block whose copied elements are retained through the hook. _DynArrayCopy and _DynArrayConcat BORROW their operands and return a new reference (nil when empty).  _DynArrayDelete and _DynArrayInsert follow _DynArraySetLength: they CONSUME the holder's reference to Ptr and return the value to store back (Ptr itself when nothing changes), so a shared block is never modified for its other holders. *(L153)* |
| `function _DynArrayConcat(A: Pointer; B: Pointer; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayConcat(AA, AB, 0, AHook);` | *(L155)* |
| `function _DynArrayDelete(Ptr: Pointer; Index: Int64; Count: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayDelete(APtr, 0, 0, 0, AHook);` | *(L157)* |
| `function _DynArrayInsert(Ptr: Pointer; Src: Pointer; Index: Int64; ElemSize: Int32; Hook: Pointer): Pointer;` | `Res := _DynArrayInsert(APtr, ASrc, 0, 0, AHook);` | *(L159)* |
| `function _ChangeFileExt(Path: Pointer; Ext: Pointer): Pointer;` | `Res := _ChangeFileExt(APath, AExt);` | File-path manipulation — pure string operations, no OS calls *(L163)* |
| `function _ExtractFileName(Path: Pointer): Pointer;` | `Res := _ExtractFileName(APath);` | *(L164)* |
| `function _ExtractFilePath(Path: Pointer): Pointer;` | `Res := _ExtractFilePath(APath);` | *(L165)* |
| `function _ExtractFileDir(Path: Pointer): Pointer;` | `Res := _ExtractFileDir(APath);` | *(L166)* |
| `function _ExtractFileExt(Path: Pointer): Pointer;` | `Res := _ExtractFileExt(APath);` | *(L167)* |
| `function _IncludeTrailingPathDelimiter(Path: Pointer): Pointer;` | `Res := _IncludeTrailingPathDelimiter(APath);` | *(L168)* |
| `function _ExcludeTrailingPathDelimiter(Path: Pointer): Pointer;` | `Res := _ExcludeTrailingPathDelimiter(APath);` | *(L169)* |
| `function _StringFormatN(Fmt: Pointer; Args: Pointer; Count: Int32): Pointer;` | `Res := _StringFormatN(AFmt, AArgs, 0);` | _StringFormatN — pure Pascal Format implementation. Args points to an array of 16-byte records: [Tag:Int64, Value:Int64]. Tag=0 → integer (Value is the int). Tag=1 → string  (Value is the data pointer). Tag=2 → float   (Value is the IEEE-754 binary64 bit pattern). Specifier syntax: %[-][width][.prec]<conv> -      left-justify within the field width (default: right-justify). width  minimum field width; the rendered value is space-padded to it. .prec  precision — fraction digits for %f/%e, significant digits for %g. Conversions: d (integer), s (string), f/F/e/E/g/G (float), %% (literal %). *(L181)* |
| `function _StringFormatVarRecs(Fmt: Pointer; VarRecs: Pointer; Count: Int32): Pointer;` | `Res := _StringFormatVarRecs(AFmt, AVarRecs, 0);` | _StringFormatVarRecs — Format() over a FORWARDED 'array of const' parameter (BUG-047).  VarRecs points to Count real 16-byte TVarRecs ([VType:Byte@0, VValue:Pointer@8], vt* discriminants).  This translates them into the reduced [Tag:Int64, Value:Int64] block _StringFormatN consumes (Tag 0=int, 1=string/ptr, 2=raw binary64 bits) and calls it.  The temporary block is freed before return — no leak.  Used when the Format argument is a plain open-array reference rather than a bracket literal (the literal case boxes directly at the call site). *(L191)* |

---

## Unit `runtime.set`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9 | **Source**: `runtime.set.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _SetIn(S: Pointer; Ord: Int32): Int32;` | `Res := _SetIn(AS, 0);` | ------------------------------------------------------------------ Jumbo set RTL public interface ------------------------------------------------------------------ *(L38)* |
| `procedure _SetInclude(S: Pointer; Ord: Int32);` | `_SetInclude(AS, 0);` | *(L39)* |
| `procedure _SetExclude(S: Pointer; Ord: Int32);` | `_SetExclude(AS, 0);` | *(L40)* |
| `procedure _SetUnion(Dest: Pointer; A: Pointer; B: Pointer; NBytes: Int32);` | `_SetUnion(ADest, AA, AB, 0);` | Dest := A or B *(L41)* |
| `procedure _SetInter(Dest: Pointer; A: Pointer; B: Pointer; NBytes: Int32);` | `_SetInter(ADest, AA, AB, 0);` | Dest := A and B *(L42)* |
| `procedure _SetDiff(Dest: Pointer; A: Pointer; B: Pointer; NBytes: Int32);` | `_SetDiff(ADest, AA, AB, 0);` | Dest := A and not B *(L43)* |
| `function _SetEqual(A: Pointer; B: Pointer; NBytes: Int32): Int32;` | `Res := _SetEqual(AA, AB, 0);` | 1 if equal *(L44)* |
| `function _SetSubset(A: Pointer; B: Pointer; NBytes: Int32): Int32;` | `Res := _SetSubset(AA, AB, 0);` | 1 if A subset of B *(L45)* |
| `procedure _SetCopy(Dest: Pointer; Src: Pointer; NBytes: Int32);` | `_SetCopy(ADest, ASrc, 0);` | byte copy *(L46)* |

---

## Unit `runtime.arc`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 39 | **Source**: `runtime.arc.pas`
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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure _StringAddRef(Ptr: Pointer);` | `_StringAddRef(APtr);` | *(L47)* |
| `procedure _StringRelease(Ptr: Pointer);` | `_StringRelease(APtr);` | *(L48)* |
| `procedure _DynArrayAddRef(Ptr: Pointer);` | `_DynArrayAddRef(APtr);` | *(L49)* |
| `procedure _DynArrayRelease(Ptr: Pointer);` | `_DynArrayRelease(APtr);` | *(L50)* |
| `procedure _DynElemsString(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsString(AData, 0, 0);` | Element hooks for dynamic arrays of managed elements.  A hook retains (ARetain <> 0) or releases the Count elements starting at Data; the array's header records it (see _DynArraySetLengthM in runtime.str) and _DynArrayRelease runs it when the last reference goes.  The backends emit their own hook for a record / static-array element with managed fields. *(L56)* |
| `procedure _DynElemsClass(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsClass(AData, 0, 0);` | *(L57)* |
| `procedure _DynElemsDynArray(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsDynArray(AData, 0, 0);` | *(L58)* |
| `procedure _DynElemsIntf(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsIntf(AData, 0, 0);` | *(L59)* |
| `procedure _DynElemsRefEnv(Data: Pointer; Count: Int64; ARetain: Int32);` | `_DynElemsRefEnv(AData, 0, 0);` | *(L60)* |
| `function _StringEquals(S1: Pointer; S2: Pointer): Int32;` | `Res := _StringEquals(AS1, AS2);` | *(L61)* |
| `function _StringConcat(S1: Pointer; S2: Pointer): Pointer;` | `Res := _StringConcat(AS1, AS2);` | *(L62)* |
| `procedure TObject_Destroy(Self: Pointer);` | `TObject_Destroy(ASelf);` | *(L63)* |
| `function TObject_ToString(Self: Pointer): Pointer;` | `Res := TObject_ToString(ASelf);` | *(L64)* |
| `procedure TObject_AfterConstruction(Self: Pointer);` | `TObject_AfterConstruction(ASelf);` | *(L65)* |
| `function _MethodAddress(Self: Pointer; Name: Pointer): Pointer;` | `Res := _MethodAddress(ASelf, AName);` | *(L66)* |
| `function _InheritsFrom(AChild: Pointer; AParent: Pointer): Boolean;` | `Res := _InheritsFrom(AAChild, AAParent);` | *(L67)* |
| `function _ClassCreate(TInfo: Pointer): Pointer;` | `Res := _ClassCreate(ATInfo);` | *(L68)* |
| `procedure _ClassAddRef(UserPtr: Pointer);` | `_ClassAddRef(AUserPtr);` | *(L69)* |
| `procedure _ClassRelease(UserPtr: Pointer);` | `_ClassRelease(AUserPtr);` | *(L70)* |
| `function _ClassAlloc(Size: Int64; Cleanup: Pointer): Pointer;` | `Res := _ClassAlloc(0, ACleanup);` | *(L71)* |
| `procedure _ClassFree(UserPtr: Pointer);` | `_ClassFree(AUserPtr);` | *(L72)* |
| `function _HasClassAttribute(AClassTI: Pointer; AAttrTI: Pointer): Boolean;` | `Res := _HasClassAttribute(AAClassTI, AAAttrTI);` | *(L73)* |
| `function _GetClassAttribute(AClassTI: Pointer; AAttrTI: Pointer): Pointer;` | `Res := _GetClassAttribute(AAClassTI, AAAttrTI);` | Attribute reification.  The Get* helpers construct a FRESH attribute instance on every call by invoking the factory thunk stored next to the attribute's typeinfo pointer in the class attrs table (typeinfo slot 7, (typeinfo, thunk) pairs) or the method-attrs table (typeinfo slot 8, (method name, typeinfo, thunk) triples).  All walk the parent chain. AName is a Blaise string (data pointer); matching uses _StringEquals. *(L80)* |
| `function _HasMethodAttribute(AClassTI: Pointer; AName: Pointer; AAttrTI: Pointer): Boolean;` | `Res := _HasMethodAttribute(AAClassTI, AAName, AAAttrTI);` | *(L81)* |
| `function _GetMethodAttribute(AClassTI: Pointer; AName: Pointer; AAttrTI: Pointer): Pointer;` | `Res := _GetMethodAttribute(AAClassTI, AAName, AAAttrTI);` | *(L82)* |
| `function _MethodAttributeCount(AClassTI: Pointer; AName: Pointer): Int32;` | `Res := _MethodAttributeCount(AAClassTI, AAName);` | *(L83)* |
| `function _GetMethodAttributeAt(AClassTI: Pointer; AName: Pointer; AIndex: Int32): Pointer;` | `Res := _GetMethodAttributeAt(AAClassTI, AAName, 0);` | *(L84)* |
| `procedure _AbstractMethodError();` | `_AbstractMethodError();` | *(L85)* |
| `procedure _LeakTrackerEnable();` | `_LeakTrackerEnable();` | *(L86)* |
| `procedure _LeakTrackDynArray(Ptr: Pointer; ANew: Int32);` | `_LeakTrackDynArray(APtr, 0);` | A dynamic-array block made (ANew <> 0) or freed (0) by runtime.str other than through _DynArrayAddRef / _DynArrayRelease: SetLength, Copy, +, Concat, Delete and Insert build rc=1 blocks, and a uniquely owned block that SetLength replaces is freed directly. *(L91)* |
| `procedure _LeakTrackString(Ptr: Pointer; ANew: Int32);` | `_LeakTrackString(APtr, 0);` | As _LeakTrackDynArray, for a string that _StringAppend moved: the old address is forgotten (ANew = 0) and the new one tracked (ANew <> 0). *(L94)* |
| `procedure _LeakTrackerRegister(UserPtr: Pointer; ClassName: Pointer; UnitName: Pointer; Line: Int64);` | `_LeakTrackerRegister(AUserPtr, AClassName, AUnitName, 0);` | *(L95)* |
| `function _LeakTrackerSuspend(): Boolean;` | `Res := _LeakTrackerSuspend();` | Temporarily suspend / resume the leak tracker.  The tracker's table is a global open-addressed map with NO locking; running it while N worker OS threads concurrently create/release objects (the multicore fiber scheduler) corrupts it.  The scheduler suspends it while N>1 workers run and resumes it afterwards.  Suspend returns the previous enabled state so the caller can restore exactly (a no-op when the tracker was never enabled, e.g. a non-debug build).  Idempotent-safe: Resume(False) leaves it disabled. *(L104)* |
| `procedure _LeakTrackerResume(APrevEnabled: Boolean);` | `_LeakTrackerResume(True);` | *(L105)* |
| `function _LeakTrackerIsEnabled(): Boolean;` | `Res := _LeakTrackerIsEnabled();` | True while the leak tracker is actively recording (used by the multicore leak-guard test to prove the tracker is suspended under N workers). *(L108)* |
| `function _libc_cxa_atexit(Fn: Pointer; Arg: Pointer; DsoHandle: Pointer): Int32; external name '__cxa_atexit';` | `Res := _libc_cxa_atexit(AFn, AArg, ADsoHandle);` | Register an at-exit handler.  Uses __cxa_atexit, NOT atexit: glibc's bare `atexit` lives only in the static libc_nonshared.a (it is not a dynamic export of libc.so.6), so a link that does not pull that archive — as the native backend's internal and external linkers do not — leaves `atexit` unresolved at load time.  __cxa_atexit is a genuine dynamic libc export and resolves on every link path.  Its third argument is the DSO handle; nil registers the handler against the main program.  The handler is passed one (ignored) arg. *(L116)* |
| `procedure _StaticSlotRegister(ASlot: Pointer; ARelease: Pointer);` | `_StaticSlotRegister(AASlot, AARelease);` | Static vars of GENERIC instances (TCnt<Int>.Count).  Every unit that instantiates the type carries the slot and a release routine for it, both weak, so the linker keeps one of each; the unit's initialization registers the pair here.  A slot is registered once however many units register it, and _StaticSlotsRelease -- called by the program after the LAST unit's finalization -- runs each release routine once, last registered first.  A release routine releases the value and clears the slot.  Releasing in any one unit's finalization instead would free the value while a unit finalized later may still read it (language-rationale.adoc, "Static variables of generic types"). *(L129)* |
| `procedure _StaticSlotsRelease();` | `_StaticSlotsRelease();` | *(L130)* |
| `procedure _ArcEnterMultiThreaded();` | `_ArcEnterMultiThreaded();` | *(L131)* |

---

## Unit `runtime.weak`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4 | **Source**: `runtime.weak.pas`
- **External Libs**: `pthread`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure _WeakAssign(Slot: Pointer; NewTarget: Pointer);` | `_WeakAssign(ASlot, ANewTarget);` | *(L51)* |
| `procedure _WeakClear(Slot: Pointer);` | `_WeakClear(ASlot);` | *(L52)* |
| `procedure _WeakZeroSlots(Target: Pointer);` | `_WeakZeroSlots(ATarget);` | *(L53)* |
| `procedure _BlaiseInit();` | `_BlaiseInit();` | RTL startup hook — every Blaise program's main calls this once, before its body, to run RTL initialisation that the per-unit `initialization` sections do not: units linked from a prebuilt archive never get their _init called, only units compiled into the program's own TU do.  Currently this sets up the weak-reference table mutex; other RTL one-time setup belongs here too as it arises. *(L61)* |

---

## Unit `runtime.float`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6 | **Source**: `runtime.float.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _DoubleToStr(V: Float64): Pointer;` | `Res := _DoubleToStr(1.0);` | *(L31)* |
| `function _SingleToStr(V: Float32): Pointer;` | `Res := _SingleToStr(1.0);` | *(L32)* |
| `function _StrToDouble(S: Pointer): Float64;` | `Res := _StrToDouble(AS);` | *(L33)* |
| `function _AbsInt(N: Int32): Int32;` | `Res := _AbsInt(0);` | *(L34)* |
| `function _AbsInt64(N: Int64): Int64;` | `Res := _AbsInt64(0);` | *(L35)* |
| `function _FormatFloatSpec(V: Float64; Spec: Int32; Prec: Int32): Pointer;` | `Res := _FormatFloatSpec(1.0, 0, 0);` | Render V according to a printf-style float conversion for Format(). Spec : ASCII code of the conversion letter — 'f'/'F', 'e'/'E', 'g'/'G'. Prec : number of digits after the point (f/e) or significant digits (g); -1 selects the conversion's default precision. Returns a freshly-allocated Blaise string (refcount = 1). *(L42)* |

---

## Unit `runtime.math`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 23 | **Source**: `runtime.math.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _BlaiseSin(X: Float64): Float64;` | `Res := _BlaiseSin(1.0);` | *(L78)* |
| `function _BlaiseCos(X: Float64): Float64;` | `Res := _BlaiseCos(1.0);` | *(L79)* |
| `function _BlaiseTan(X: Float64): Float64;` | `Res := _BlaiseTan(1.0);` | *(L80)* |
| `function _BlaiseArcSin(X: Float64): Float64;` | `Res := _BlaiseArcSin(1.0);` | *(L81)* |
| `function _BlaiseArcCos(X: Float64): Float64;` | `Res := _BlaiseArcCos(1.0);` | *(L82)* |
| `function _BlaiseArcTan(X: Float64): Float64;` | `Res := _BlaiseArcTan(1.0);` | *(L83)* |
| `function _BlaiseArcTan2(Y: Float64; X: Float64): Float64;` | `Res := _BlaiseArcTan2(1.0, 1.0);` | *(L84)* |
| `function _BlaiseExp(X: Float64): Float64;` | `Res := _BlaiseExp(1.0);` | *(L85)* |
| `function _BlaiseExpm1(X: Float64): Float64;` | `Res := _BlaiseExpm1(1.0);` | *(L86)* |
| `function _BlaiseLn(X: Float64): Float64;` | `Res := _BlaiseLn(1.0);` | *(L87)* |
| `function _BlaiseLog2(X: Float64): Float64;` | `Res := _BlaiseLog2(1.0);` | *(L88)* |
| `function _BlaiseLog10(X: Float64): Float64;` | `Res := _BlaiseLog10(1.0);` | *(L89)* |
| `function _BlaisePow(X: Float64; Y: Float64): Float64;` | `Res := _BlaisePow(1.0, 1.0);` | *(L90)* |
| `function _BlaiseSinh(X: Float64): Float64;` | `Res := _BlaiseSinh(1.0);` | *(L91)* |
| `function _BlaiseCosh(X: Float64): Float64;` | `Res := _BlaiseCosh(1.0);` | *(L92)* |
| `function _BlaiseTanh(X: Float64): Float64;` | `Res := _BlaiseTanh(1.0);` | *(L93)* |
| `function _BlaiseSqrtD(X: Float64): Float64;` | `Res := _BlaiseSqrtD(1.0);` | *(L94)* |
| `function _BlaiseFloorD(X: Float64): Float64;` | `Res := _BlaiseFloorD(1.0);` | *(L95)* |
| `function _BlaiseCeilD(X: Float64): Float64;` | `Res := _BlaiseCeilD(1.0);` | *(L96)* |
| `function _BlaiseRoundD(X: Float64): Float64;` | `Res := _BlaiseRoundD(1.0);` | *(L97)* |
| `function _BlaiseFabs(X: Float64): Float64;` | `Res := _BlaiseFabs(1.0);` | *(L98)* |
| `function _BlaiseScalbn(X: Float64; N: Int32): Float64;` | `Res := _BlaiseScalbn(1.0, 0);` | *(L99)* |
| `function _BlaiseFMod(X: Float64; Y: Float64): Float64;` | `Res := _BlaiseFMod(1.0, 1.0);` | X mod Y for float operands: C fmod, the remainder truncated towards zero.  The semantic pass types a float `mod` and both backends call this (GH #266). *(L103)* |

---

## Unit `runtime.thread`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 8 | **Source**: `runtime.thread.pas`
- **Uses**: `rtl.platform`
- **External Libs**: `pthread`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function pthread_create(Thread: Pointer; Attr: Pointer; StartRoutine: Pointer; Arg: Pointer): Int32; external 'pthread' name 'pthread_create';` | `Res := pthread_create(AThread, AAttr, AStartRoutine, AArg);` | Thread creation / join *(L21)* |
| `function pthread_join(Thread: Int64; RetVal: Pointer): Int32; external 'pthread' name 'pthread_join';` | `Res := pthread_join(0, ARetVal);` | *(L24)* |
| `function pthread_mutex_init(Mutex: Pointer; Attr: Pointer): Int32; external 'pthread' name 'pthread_mutex_init';` | `Res := pthread_mutex_init(AMutex, AAttr);` | Mutex — callers allocate a 64-byte buffer (array[0..7] of Int64) and pass its address.  pthread_mutex_t is 40 bytes on Linux (x86_64 and aarch64) but 64 on macOS, so the buffer is sized for the largest supported target; the former 48-byte contract let pthread_mutex_init overrun into the next field or global on macOS. *(L32)* |
| `function pthread_mutex_lock(Mutex: Pointer): Int32; external 'pthread' name 'pthread_mutex_lock';` | `Res := pthread_mutex_lock(AMutex);` | *(L34)* |
| `function pthread_mutex_unlock(Mutex: Pointer): Int32; external 'pthread' name 'pthread_mutex_unlock';` | `Res := pthread_mutex_unlock(AMutex);` | *(L36)* |
| `function pthread_mutex_destroy(Mutex: Pointer): Int32; external 'pthread' name 'pthread_mutex_destroy';` | `Res := pthread_mutex_destroy(AMutex);` | *(L38)* |
| `function sysconf(Name: Int32): Int64; external name 'sysconf';` | `Res := sysconf(0);` | sysconf(_SC_NPROCESSORS_ONLN) — returns number of online CPUs. *(L42)* |
| `function GetCPUCount(): Int;` | `Res := GetCPUCount();` | *(L44)* |

---

## Unit `runtime.exc`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 23 | **Source**: `runtime.exc.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure _PushExcFrame(Frame: Pointer);` | `_PushExcFrame(AFrame);` | *(L38)* |
| `procedure _PopExcFrame();` | `_PopExcFrame();` | *(L39)* |
| `function _ExcGetTop(): Pointer;` | `Res := _ExcGetTop();` | Per-fiber exception-state snapshot hooks (async design, P1).  The exception machine is rooted in the threadvars g_exc_top / g_current_exception — per OS thread, shared by every fiber on a worker.  A fiber switch must save the outgoing fiber's pair into its control block and reinstate the incoming fiber's, or a try across a suspension is unsound (frames chain across fiber stacks and a raise longjmps into a suspended/stale frame).  The fiber runtime (async.fibers.context) binds these by bare symbol name. *(L48)* |
| `procedure _ExcSetTop(AFrame: Pointer);` | `_ExcSetTop(AAFrame);` | *(L49)* |
| `function _ExcGetCurrent(): Pointer;` | `Res := _ExcGetCurrent();` | *(L50)* |
| `procedure _ExcSetCurrent(AExc: Pointer);` | `_ExcSetCurrent(AAExc);` | *(L51)* |
| `procedure _Raise(Obj: Pointer);` | `_Raise(AObj);` | *(L52)* |
| `procedure _Reraise(Exc: Pointer);` | `_Reraise(AExc);` | *(L53)* |
| `function _CurrentException(): Pointer;` | `Res := _CurrentException();` | *(L54)* |
| `function _CurrentExceptionMessage(): Pointer;` | `Res := _CurrentExceptionMessage();` | *(L55)* |
| `function _IsInstance(Obj: Pointer; Target: Pointer): Int32;` | `Res := _IsInstance(AObj, ATarget);` | *(L56)* |
| `function _ImplementsInterface(Obj: Pointer; IntfTI: Pointer): Int32;` | `Res := _ImplementsInterface(AObj, AIntfTI);` | *(L57)* |
| `function _GetItab(Obj: Pointer; IntfTI: Pointer): Pointer;` | `Res := _GetItab(AObj, AIntfTI);` | *(L58)* |
| `procedure _SetRuntimeErrorHooks(ADivByZero: Pointer; AInvalidCast: Pointer);` | `_SetRuntimeErrorHooks(AADivByZero, AAInvalidCast);` | Runtime-error hooks.  Division by zero and a failed `as` call the RTL, whatever the unit being compiled has in scope, so a unit's object never depends on the program it was built for.  SysUtils installs a raising routine for each from its initialization; without it the old behaviour stays (docs/language-rationale.adoc, "Integer division by zero"). *(L64)* |
| `procedure _DivByZero();` | `_DivByZero();` | Called by the division guard on a zero divisor: raises EDivByZero through the installed hook, else runtime error 200.  Never returns; the trap the backends emit after the call is unreachable. *(L68)* |
| `procedure _Raise_InvalidCast();` | `_Raise_InvalidCast();` | A failed `as`: EInvalidCast through the installed hook, else runtime error 219.  Never returns. *(L71)* |
| `procedure _RuntimeError(ACode: Int32; const AMsg: string);` | `_RuntimeError(0, '...');` | Fatal runtime errors (docs/language-rationale.adoc, "Fatal runtime errors").  Every fatal error with no exception object to raise ends here: 'Runtime error <ACode>: <AMsg>' on standard error, then exit(ACode), so at-exit handlers still run.  ACode is FPC's runtime-error number.  It is also the debugger's hook: pdr sets an internal breakpoint on this symbol, as on _Raise, and reads ACode and AMsg (a string data pointer) from the first two argument registers.  Keep the name and the signature stable. Never returns. *(L80)* |
| `procedure _SetExceptionMessageHook(AHook: Pointer);` | `_SetExceptionMessageHook(AAHook);` | SysUtils installs a routine that returns an Exception's Message as a BORROWED string data pointer, or nil for an object that is not an Exception; the unhandled-exception report appends it.  nil without SysUtils. *(L85)* |
| `procedure _SetRangeErrorHook(AHook: Pointer);` | `_SetRangeErrorHook(AAHook);` | The range-error hook has a setter of its own (as the convert-error hook does), so _SetRuntimeErrorHooks keeps its signature. *(L88)* |
| `procedure _Raise_RangeError();` | `_Raise_RangeError();` | A dynamic-array index outside 0..High (docs/language-rationale.adoc, "Dynamic Array Indices Are Always Bounds-Checked"): ERangeError through the installed hook, else a fatal runtime error with exit code 201, FPC's range-check error.  Never returns. *(L93)* |
| `procedure _CheckNil(Obj: Pointer);` | `_CheckNil(AObj);` | *(L94)* |
| `procedure _UnwindInit(AStart: Pointer; AStop: Pointer);` | `_UnwindInit(AAStart, AAStop);` | Exception unwind cleanup (docs/exception-unwind-cleanup-design.adoc). Generated _main passes the bounds of the linked unwind section. *(L97)* |
| `function _UnwindLastWalk(): Int;` | `Res := _UnwindLastWalk();` | Test hook: how many Blaise frames the last raise's walk passed. *(L99)* |

---

## Unit `runtime.errno.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6 | **Source**: `runtime.errno.windows.pas`
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function WouldBlock(N: Int64): Boolean;` | `Res := WouldBlock(0);` | True when N is the return value of a call that failed because it would have blocked (WSAEWOULDBLOCK). *(L22)* |
| `function Interrupted(N: Int64): Boolean;` | `Res := Interrupted(0);` | True when N is the return value of an interrupted call (WSAEINTR). *(L24)* |
| `function FdExhausted(N: Int64): Boolean;` | `Res := FdExhausted(0);` | True when N is the return value of a call that failed for want of descriptors (WSAEMFILE, or ERROR_TOO_MANY_OPEN_FILES). *(L27)* |
| `function ConnectPending(N: Int64): Boolean;` | `Res := ConnectPending(0);` | True when N is the return value of a non-blocking connect that is still completing (WSAEWOULDBLOCK, as WinSock reports it, or WSAEINPROGRESS). *(L30)* |
| `function OsErrorOf(N: Int64): Int;` | `Res := OsErrorOf(0);` | The POSIX errno behind N, a failed call's return value, mapped from the Win32 error (EIO for one with no POSIX counterpart); 0 when N is not a failure.  The stdlib reads errno numbers (IO.Files' error texts and ENOENT/EEXIST/EXDEV tests), so the mapping keeps them meaning the same on every target.  The would-block and interrupted questions above read the raw Win32 and WinSock codes. *(L37)* |
| `function GetOsErrno(): Int;` | `Res := GetOsErrno();` | The calling thread's last error code. *(L39)* |

---

## Unit `rtl.platform.layout.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 17 | **Source**: `rtl.platform.layout.windows.pas`
- **Uses**: `rtl.platform`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TPlatformLayout
  `-- TPlatformLayoutWindows
```

#### class `TPlatformLayoutWindows` *(line 26)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function O_RDONLY(): Int32; override;` | *(L28)* |
| `public` | `function O_WRONLY(): Int32; override;` | *(L29)* |
| `public` | `function O_RDWR(): Int32; override;` | *(L30)* |
| `public` | `function O_CREAT(): Int32; override;` | *(L31)* |
| `public` | `function O_TRUNC(): Int32; override;` | *(L32)* |
| `public` | `function O_APPEND(): Int32; override;` | *(L33)* |
| `public` | `function S_IFMT(): Int32; override;` | *(L34)* |
| `public` | `function S_IFDIR(): Int32; override;` | *(L35)* |
| `public` | `function S_IFREG(): Int32; override;` | *(L36)* |
| `public` | `function S_IFLNK(): Int32; override;` | *(L37)* |
| `public` | `function SEEK_SET(): Int32; override;` | *(L38)* |
| `public` | `function SEEK_CUR(): Int32; override;` | *(L39)* |
| `public` | `function SEEK_END(): Int32; override;` | *(L40)* |
| `public` | `function CLOCK_REALTIME(): Int32; override;` | *(L41)* |
| `public` | `function WNOHANG(): Int32; override;` | *(L42)* |
| `public` | `function SC_NPROCESSORS_ONLN(): Int32; override;` | The name sysconf in runtime.syscall.windows ignores. *(L44)* |
| `public` | `function StatBufSize(): Int32; override;` | *(L45)* |
| `public` | `function StatSize(Buf: Pointer): Int64; override;` | *(L46)* |
| `public` | `function StatMtime(Buf: Pointer): Int64; override;` | *(L47)* |
| `public` | `function StatMode(Buf: Pointer): Int32; override;` | *(L48)* |
| `public` | `function DirentRecLen(Ent: Pointer): Int32; override;` | *(L49)* |
| `public` | `function DirentName(Ent: Pointer): Pointer; override;` | *(L50)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _MapAnonFlag(): Int32;` | `Res := _MapAnonFlag();` | runtime.mem's MAP_ANONYMOUS flag.  The Windows mmap leaf maps anonymous memory only and ignores the flags. *(L55)* |
| `function _ClockMonotonicId(): Int32;` | `Res := _ClockMonotonicId();` | CLOCK_MONOTONIC for runtime.syscall.windows' clock_gettime: 1, the performance counter. *(L59)* |
| `procedure _ParkWait(AAddr: Pointer; AExpected: Int32; ATs: Pointer);` | `_ParkWait(AAAddr, 0, AATs);` | Park and wake for idle fibre workers (async.fibers): WaitOnAddress and WakeByAddressSingle/All, loaded on first use from the synchronisation API set so a program that never parks does not import it.  _ParkWait blocks while the 32-bit word at AAddr equals AExpected, at most for the relative struct timespec at ATs (never nil); a spurious return is allowed. *(L66)* |
| `procedure _ParkWake(AAddr: Pointer; ACount: Int32);` | `_ParkWake(AAAddr, 0);` | *(L67)* |
| `procedure _FiberStackBounds(out ABase: Pointer; out ALimit: Pointer);` | `_FiberStackBounds(OutABase, OutALimit);` | The running thread's stack bounds in its thread environment block (NT_TIB StackBase at %gs:8, StackLimit at %gs:16), and setting them: a fibre switch points them at the incoming fibre's stack, which is the stack Windows then checks a stack address against.  DeallocationStack is left alone: it names the stack the system frees when the thread exits, which is always the thread's own. *(L75)* |
| `procedure _FiberSetStackBounds(ABase: Pointer; ALimit: Pointer);` | `_FiberSetStackBounds(AABase, AALimit);` | *(L76)* |
| `function _SolSocket(): Int32;` | `Res := _SolSocket();` | Socket-layer constants (Net.Sockets, async.io), as the POSIX-named socket leaves in runtime.net.windows take them: Winsock's own values where Winsock has the option, and the fcntl vocabulary those leaves define. *(L81)* |
| `function _SoReuseAddr(): Int32;` | `Res := _SoReuseAddr();` | SO_REUSEADDR = 4; the setsockopt leaf *(L82)* |
| `function _SoReusePort(): Int32;` | `Res := _SoReusePort();` | SO_REUSEADDR = 4; the setsockopt leaf takes it as the POSIX meaning, which is Windows' default *(L85)* |
| `function _SoError(): Int32;` | `Res := _SoError();` | SO_ERROR     = $1007 *(L86)* |
| `function _MsgNoSignal(): Int32;` | `Res := _MsgNoSignal();` | 0: no signals *(L87)* |
| `function _ONonBlock(): Int32;` | `Res := _ONonBlock();` | the fcntl leaf's O_NONBLOCK = $800 *(L88)* |
| `function _SockNonBlock(): Int32;` | `Res := _SockNonBlock();` | the accept4 leaf's SOCK_NONBLOCK = $800 *(L89)* |
| `function _SoNoSigPipe(): Int32;` | `Res := _SoNoSigPipe();` | 0: no signals *(L90)* |
| `function _AddrInfoAddrOffset(): Int32;` | `Res := _AddrInfoAddrOffset();` | struct addrinfo (ADDRINFOA): ai_addrlen is a size_t, so ai_canonname comes before ai_addr, at 32.  AI_ADDRCONFIG is $0400. *(L94)* |
| `function _AiAddrConfig(): Int32;` | `Res := _AiAddrConfig();` | *(L95)* |
| `procedure _SockAddrIn4Fill(P: Pointer; APortN: UInt16; AAddrN: UInt32);` | `_SockAddrIn4Fill(AP, 0, 0);` | Fill a 16-byte struct sockaddr_in at P for AF_INET (the Linux layout: a u16 sin_family).  APortN/AAddrN are in network byte order. *(L99)* |

---

## Unit `rtl.platform.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 80 | **Source**: `rtl.platform.windows.pas`
- **Uses**: `rtl.platform`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TRtlPlatform
  `-- TRtlPlatformWindows
```

#### class `TRtlPlatformWindows` *(line 31)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function FileExists(const APath: string): Boolean; override;` | *(L33)* |
| `public` | `procedure DeleteFile(const APath: string); override;` | *(L34)* |
| `public` | `function RenameFile(const AOldPath: string; const ANewPath: string): Boolean; override;` | *(L35)* |
| `public` | `function ReadFile(const APath: string): string; override;` | *(L36)* |
| `public` | `function WriteFile(const APath: string; const AContent: string): Int32; override;` | *(L37)* |
| `public` | `function AppendFile(const APath: string; const AContent: string): Int32; override;` | *(L38)* |
| `public` | `function FileAge(const APath: string): Int64; override;` | *(L39)* |
| `public` | `function DirectoryExists(const APath: string): Boolean; override;` | *(L40)* |
| `public` | `function PathKind(const APath: string; AFollowLinks: Boolean): Int32; override;` | *(L41)* |
| `public` | `function ForceDirectories(const APath: string): Boolean; override;` | *(L42)* |
| `public` | `function RemoveDir(const APath: string): Boolean; override;` | *(L43)* |
| `public` | `function GetCurrentDir(): string; override;` | *(L44)* |
| `public` | `function SetCurrentDir(const APath: string): Boolean; override;` | *(L45)* |
| `public` | `function ListDir(const APath: string): string; override;` | *(L46)* |
| `public` | `function GetTempDir(): string; override;` | *(L47)* |
| `public` | `function GetTempFileName(const ADir: string; const APrefix: string): string; override;` | *(L48)* |
| `public` | `function GetProcessID(): Int32; override;` | *(L49)* |
| `public` | `function ReadLink(const APath: string): string; override;` | *(L50)* |
| `public` | `function MakeExecutable(const APath: string): Boolean; override;` | *(L51)* |
| `public` | `function RandomBytes(ABuf: Pointer; ACount: Int): Boolean; override;` | *(L52)* |
| `public` | `function GetEnvVar(const AName: string): string; override;` | *(L53)* |
| `public` | `procedure Sleep(AMilliseconds: Int32); override;` | *(L54)* |
| `public` | `procedure Halt(AExitCode: Int32); override;` | *(L55)* |
| `public` | `function Exec(const ACmd: string): Int32; override;` | *(L56)* |
| `public` | `function ParamCount(): Int32; override;` | *(L57)* |
| `public` | `function ParamStr(AIndex: Int32): string; override;` | *(L58)* |
| `public` | `procedure SysWriteStr(Fd: Int32; S: Pointer); override;` | *(L59)* |
| `public` | `procedure SysWriteInt(Fd: Int32; N: Int32); override;` | *(L60)* |
| `public` | `procedure SysWriteInt64(Fd: Int32; N: Int64); override;` | *(L61)* |
| `public` | `procedure SysWriteUInt64(Fd: Int32; N: UInt64); override;` | *(L62)* |
| `public` | `procedure SysWriteDouble(Fd: Int32; V: Float64); override;` | *(L63)* |
| `public` | `procedure SysWriteSingle(Fd: Int32; V: Float32); override;` | *(L64)* |
| `public` | `procedure SysWriteBool(Fd: Int32; B: Boolean); override;` | *(L65)* |
| `public` | `procedure SysWriteNewline(Fd: Int32); override;` | *(L66)* |
| `public` | `function FdOpenRead(Path: Pointer): Int32; override;` | *(L67)* |
| `public` | `function FdOpenWrite(Path: Pointer): Int32; override;` | *(L68)* |
| `public` | `function FdOpenAppend(Path: Pointer): Int32; override;` | *(L69)* |
| `public` | `function FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; override;` | *(L70)* |
| `public` | `function FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; override;` | *(L71)* |
| `public` | `function FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; override;` | *(L72)* |
| `public` | `function FdSize(Fd: Int32): Int64; override;` | *(L73)* |
| `public` | `procedure FdClose(Fd: Int32); override;` | *(L74)* |
| `public` | `function FsClose(Fd: Int32): Int32; override;` | *(L75)* |
| `public` | `function FsUnlink(const APath: string): Int32; override;` | *(L76)* |
| `public` | `function FsRmdir(const APath: string): Int32; override;` | *(L77)* |
| `public` | `function FsMkdir(const APath: string; AMode: Int32): Int32; override;` | *(L78)* |
| `public` | `function FsRename(const AOldPath: string; const ANewPath: string): Int32; override;` | *(L79)* |
| `public` | `function FsChmod(const APath: string; AMode: Int32): Int32; override;` | *(L80)* |
| `public` | `function FsSymlink(const ATarget: string; const ALinkPath: string): Int32; override;` | *(L81)* |
| `public` | `function FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64; override;` | *(L82)* |
| `public` | `function FsAccess(const APath: string; AMode: Int32): Int32; override;` | *(L83)* |
| `public` | `function FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32; override;` | *(L84)* |
| `public` | `function FsIsHidden(const APath: string): Boolean; override;` | *(L85)* |
| `public` | `function FsMoveToTrash(const APath: string): Int32; override;` | *(L86)* |
| `public` | `function IsTerminal(AFd: Int32): Boolean; override;` | *(L87)* |
| `public` | `function TimeNow(): Int64; override;` | *(L88)* |
| `public` | `function TimeLocalOffsetSecs(): Int32; override;` | *(L89)* |
| `public` | `procedure TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); override;` | *(L90)* |
| `public` | `function TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; override;` | *(L91)* |
| `public` | `function TimeIsLeapYear(Year: Int32): Int32; override;` | *(L92)* |
| `public` | `function TimeDaysInMonth(Year: Int32; Month: Int32): Int32; override;` | *(L93)* |
| `public` | `function ProcessCreate(): Pointer; override;` | *(L94)* |
| `public` | `procedure ProcessSetExe(Proc: Pointer; ExeStr: Pointer); override;` | *(L95)* |
| `public` | `procedure ProcessAddArg(Proc: Pointer; ArgStr: Pointer); override;` | *(L96)* |
| `public` | `procedure ProcessExecute(Proc: Pointer); override;` | *(L97)* |
| `public` | `function ProcessRunning(Proc: Pointer): Int32; override;` | *(L98)* |
| `public` | `function ProcessReadOutput(Proc: Pointer): Pointer; override;` | *(L99)* |
| `public` | `procedure ProcessWaitOnExit(Proc: Pointer); override;` | *(L100)* |
| `public` | `function ProcessExitCode(Proc: Pointer): Int32; override;` | *(L101)* |
| `public` | `procedure ProcessFree(Proc: Pointer); override;` | *(L102)* |
| `public` | `function ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32; override;` | *(L103)* |
| `public` | `function ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32; override;` | *(L105)* |
| `public` | `function ProcSignal(AChild: Int64; AForce: Int32): Int32; override;` | *(L106)* |
| `public` | `function ProcPid(AChild: Int64): Int32; override;` | *(L107)* |
| `public` | `procedure ProcRelease(AChild: Int64); override;` | *(L108)* |
| `public` | `function ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32; override;` | *(L109)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _Plat_FileExists(const APath: string): Boolean;` | `Res := _Plat_FileExists('...');` | Flat platform primitives (linker-GC friendly; no vtable pinning) *(L113)* |
| `procedure _Plat_DeleteFile(const APath: string);` | `_Plat_DeleteFile('...');` | *(L114)* |
| `function _Plat_RenameFile(const AOldPath: string; const ANewPath: string): Boolean;` | `Res := _Plat_RenameFile('...', '...');` | *(L115)* |
| `function _Plat_ReadFile(const APath: string): string;` | `Res := _Plat_ReadFile('...');` | *(L116)* |
| `function _Plat_WriteFile(const APath: string; const AContent: string): Int32;` | `Res := _Plat_WriteFile('...', '...');` | *(L117)* |
| `function _Plat_AppendFile(const APath: string; const AContent: string): Int32;` | `Res := _Plat_AppendFile('...', '...');` | *(L118)* |
| `function _Plat_FileAge(const APath: string): Int64;` | `Res := _Plat_FileAge('...');` | *(L119)* |
| `function _Plat_DirectoryExists(const APath: string): Boolean;` | `Res := _Plat_DirectoryExists('...');` | *(L120)* |
| `function _Plat_PathKind(const APath: string; AFollowLinks: Boolean): Int32;` | `Res := _Plat_PathKind('...', True);` | *(L121)* |
| `function _Plat_ForceDirectories(const APath: string): Boolean;` | `Res := _Plat_ForceDirectories('...');` | *(L122)* |
| `function _Plat_RemoveDir(const APath: string): Boolean;` | `Res := _Plat_RemoveDir('...');` | *(L123)* |
| `function _Plat_GetCurrentDir(): string;` | `Res := _Plat_GetCurrentDir();` | *(L124)* |
| `function _Plat_SetCurrentDir(const APath: string): Boolean;` | `Res := _Plat_SetCurrentDir('...');` | *(L125)* |
| `function _Plat_ListDir(const APath: string): string;` | `Res := _Plat_ListDir('...');` | *(L126)* |
| `function _Plat_GetTempDir(): string;` | `Res := _Plat_GetTempDir();` | *(L127)* |
| `function _Plat_GetTempFileName(const ADir: string; const APrefix: string): string;` | `Res := _Plat_GetTempFileName('...', '...');` | *(L128)* |
| `function _Plat_GetProcessID(): Int32;` | `Res := _Plat_GetProcessID();` | *(L129)* |
| `function _Plat_ReadLink(const APath: string): string;` | `Res := _Plat_ReadLink('...');` | *(L130)* |
| `function _Plat_MakeExecutable(const APath: string): Boolean;` | `Res := _Plat_MakeExecutable('...');` | *(L131)* |
| `function _Plat_RandomBytes(ABuf: Pointer; ACount: Int): Boolean;` | `Res := _Plat_RandomBytes(AABuf, 0);` | *(L132)* |
| `function _Plat_GetEnvVar(const AName: string): string;` | `Res := _Plat_GetEnvVar('...');` | *(L133)* |
| `procedure _Plat_Sleep(AMilliseconds: Int32);` | `_Plat_Sleep(0);` | *(L134)* |
| `procedure _Plat_Halt(AExitCode: Int32);` | `_Plat_Halt(0);` | *(L135)* |
| `function _Plat_Exec(const ACmd: string): Int32;` | `Res := _Plat_Exec('...');` | *(L136)* |
| `function _Plat_ParamCount(): Int32;` | `Res := _Plat_ParamCount();` | *(L137)* |
| `function _Plat_ParamStr(AIndex: Int32): string;` | `Res := _Plat_ParamStr(0);` | *(L138)* |
| `procedure _Plat_SysWriteStr(Fd: Int32; S: Pointer);` | `_Plat_SysWriteStr(0, AS);` | *(L139)* |
| `procedure _Plat_SysWriteInt(Fd: Int32; N: Int32);` | `_Plat_SysWriteInt(0, 0);` | *(L140)* |
| `procedure _Plat_SysWriteInt64(Fd: Int32; N: Int64);` | `_Plat_SysWriteInt64(0, 0);` | *(L141)* |
| `procedure _Plat_SysWriteUInt64(Fd: Int32; N: UInt64);` | `_Plat_SysWriteUInt64(0, 0);` | *(L142)* |
| `procedure _Plat_SysWriteDouble(Fd: Int32; V: Float64);` | `_Plat_SysWriteDouble(0, 1.0);` | *(L143)* |
| `procedure _Plat_SysWriteSingle(Fd: Int32; V: Float32);` | `_Plat_SysWriteSingle(0, 1.0);` | *(L144)* |
| `procedure _Plat_SysWriteBool(Fd: Int32; B: Boolean);` | `_Plat_SysWriteBool(0, True);` | *(L145)* |
| `procedure _Plat_SysWriteNewline(Fd: Int32);` | `_Plat_SysWriteNewline(0);` | *(L146)* |
| `function _Plat_FdOpenRead(Path: Pointer): Int32;` | `Res := _Plat_FdOpenRead(APath);` | *(L147)* |
| `function _Plat_FdOpenWrite(Path: Pointer): Int32;` | `Res := _Plat_FdOpenWrite(APath);` | *(L148)* |
| `function _Plat_FdOpenAppend(Path: Pointer): Int32;` | `Res := _Plat_FdOpenAppend(APath);` | *(L149)* |
| `function _Plat_FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _Plat_FdRead(0, ABuf, 0);` | *(L150)* |
| `function _Plat_FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _Plat_FdWrite(0, ABuf, 0);` | *(L151)* |
| `function _Plat_FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64;` | `Res := _Plat_FdSeek(0, 0, 0);` | *(L152)* |
| `function _Plat_FdSize(Fd: Int32): Int64;` | `Res := _Plat_FdSize(0);` | *(L153)* |
| `procedure _Plat_FdClose(Fd: Int32);` | `_Plat_FdClose(0);` | *(L154)* |
| `function _Plat_FsClose(Fd: Int32): Int32;` | `Res := _Plat_FsClose(0);` | *(L155)* |
| `function _Plat_FsUnlink(const APath: string): Int32;` | `Res := _Plat_FsUnlink('...');` | *(L156)* |
| `function _Plat_FsRmdir(const APath: string): Int32;` | `Res := _Plat_FsRmdir('...');` | *(L157)* |
| `function _Plat_FsMkdir(const APath: string; AMode: Int32): Int32;` | `Res := _Plat_FsMkdir('...', 0);` | *(L158)* |
| `function _Plat_FsRename(const AOldPath: string; const ANewPath: string): Int32;` | `Res := _Plat_FsRename('...', '...');` | *(L159)* |
| `function _Plat_FsChmod(const APath: string; AMode: Int32): Int32;` | `Res := _Plat_FsChmod('...', 0);` | *(L160)* |
| `function _Plat_FsSymlink(const ATarget: string; const ALinkPath: string): Int32;` | `Res := _Plat_FsSymlink('...', '...');` | *(L161)* |
| `function _Plat_FsReadlink(const APath: string; ABuf: Pointer; ASize: Int64): Int64;` | `Res := _Plat_FsReadlink('...', AABuf, 0);` | *(L162)* |
| `function _Plat_FsAccess(const APath: string; AMode: Int32): Int32;` | `Res := _Plat_FsAccess('...', 0);` | *(L163)* |
| `function _Plat_FsSetModified(const APath: string; ASec: Int64; ANSec: Int64): Int32;` | `Res := _Plat_FsSetModified('...', 0, 0);` | *(L164)* |
| `function _Plat_FsIsHidden(const APath: string): Boolean;` | `Res := _Plat_FsIsHidden('...');` | *(L165)* |
| `function _Plat_FsMoveToTrash(const APath: string): Int32;` | `Res := _Plat_FsMoveToTrash('...');` | *(L166)* |
| `function _Plat_IsTerminal(AFd: Int32): Boolean;` | `Res := _Plat_IsTerminal(0);` | *(L167)* |
| `function _Plat_TimeNow(): Int64;` | `Res := _Plat_TimeNow();` | *(L168)* |
| `function _Plat_TimeLocalOffsetSecs(): Int32;` | `Res := _Plat_TimeLocalOffsetSecs();` | *(L169)* |
| `procedure _Plat_TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32);` | `_Plat_TimeSplit(0, OutYear, OutMonth, OutDay, OutHour, OutMin, OutSec, OutNSec);` | *(L170)* |
| `function _Plat_TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64;` | `Res := _Plat_TimeJoin(0, 0, 0, 0, 0, 0, 0);` | *(L171)* |
| `function _Plat_TimeIsLeapYear(Year: Int32): Int32;` | `Res := _Plat_TimeIsLeapYear(0);` | *(L172)* |
| `function _Plat_TimeDaysInMonth(Year: Int32; Month: Int32): Int32;` | `Res := _Plat_TimeDaysInMonth(0, 0);` | *(L173)* |
| `function _Plat_ProcessCreate(): Pointer;` | `Res := _Plat_ProcessCreate();` | *(L174)* |
| `procedure _Plat_ProcessSetExe(Proc: Pointer; ExeStr: Pointer);` | `_Plat_ProcessSetExe(AProc, AExeStr);` | *(L175)* |
| `procedure _Plat_ProcessAddArg(Proc: Pointer; ArgStr: Pointer);` | `_Plat_ProcessAddArg(AProc, AArgStr);` | *(L176)* |
| `procedure _Plat_ProcessExecute(Proc: Pointer);` | `_Plat_ProcessExecute(AProc);` | *(L177)* |
| `function _Plat_ProcessRunning(Proc: Pointer): Int32;` | `Res := _Plat_ProcessRunning(AProc);` | *(L178)* |
| `function _Plat_ProcessReadOutput(Proc: Pointer): Pointer;` | `Res := _Plat_ProcessReadOutput(AProc);` | *(L179)* |
| `procedure _Plat_ProcessWaitOnExit(Proc: Pointer);` | `_Plat_ProcessWaitOnExit(AProc);` | *(L180)* |
| `function _Plat_ProcessExitCode(Proc: Pointer): Int32;` | `Res := _Plat_ProcessExitCode(AProc);` | *(L181)* |
| `procedure _Plat_ProcessFree(Proc: Pointer);` | `_Plat_ProcessFree(AProc);` | *(L182)* |
| `function _Plat_ProcSpawn(const AExe: string; const AArgs: string; const AEnv: string; const ACwd: string; AUseEnv: Int32; AFds: Pointer; AChild: Pointer): Int32;` | `Res := _Plat_ProcSpawn('...', '...', '...', '...', 0, AAFds, AAChild);` | *(L183)* |
| `function _Plat_ProcWait(AChild: Int64; ABlock: Int32; AExitCode: Pointer): Int32;` | `Res := _Plat_ProcWait(0, 0, AAExitCode);` | *(L184)* |
| `function _Plat_ProcSignal(AChild: Int64; AForce: Int32): Int32;` | `Res := _Plat_ProcSignal(0, 0);` | *(L185)* |
| `function _Plat_ProcPid(AChild: Int64): Int32;` | `Res := _Plat_ProcPid(0);` | *(L186)* |
| `procedure _Plat_ProcRelease(AChild: Int64);` | `_Plat_ProcRelease(0);` | *(L187)* |
| `function _Plat_ProcPollRead(AFds: Pointer; ACount: Int32; ATimeoutMs: Int32; AReady: Pointer): Int32;` | `Res := _Plat_ProcPollRead(AAFds, 0, 0, AAReady);` | *(L188)* |
| `procedure _SetArgs(Argc: Int32; Argv: Pointer);` | `_SetArgs(0, AArgv);` | argc/argv as runtime.start.windows built them, UTF-8; creates the platform object. *(L193)* |
| `function _EnvVector(): Pointer;` | `Res := _EnvVector();` | The environment as a nil-terminated array of 'NAME=VALUE' UTF-8 C strings, built from GetEnvironmentStringsW on first use.  The per-drive entries Windows keeps (their names start with '=') are left out.  Names are upper-cased: Windows compares them regardless of case, and a program written for POSIX looks up PATH where Windows may keep Path. *(L199)* |
| `function _PathStat(const Path: string; FollowLinks: Int32; AOut: Pointer): Int64;` | `Res := _PathStat('...', 0, AAOut);` | stdlib's IO.Files stat, filled as rtl.platform.posix fills it.  Mode is 0755 for a directory, 0444 for a read-only file and 0644 otherwise. *(L202)* |
| `procedure _SysWritePChar(Fd: Int32; P: PChar);` | `_SysWritePChar(0, AP);` | *(L203)* |

---

## Unit `rtl.platform.abi`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 81 | **Source**: `rtl.platform.abi.pas`
- **Uses**: `rtl.platform`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _ParamCount(): Int32;` | `Res := _ParamCount();` | *(L28)* |
| `function _ParamStr(Index: Int32): Pointer;` | `Res := _ParamStr(0);` | *(L29)* |
| `function _FileExists(const Path: string): Int32;` | `Res := _FileExists('...');` | File operations *(L32)* |
| `procedure _DeleteFile(const Path: string);` | `_DeleteFile('...');` | *(L33)* |
| `function _RenameFile(const OldPath: string; const NewPath: string): Int32;` | `Res := _RenameFile('...', '...');` | *(L34)* |
| `function _ReadFile(const Path: string): Pointer;` | `Res := _ReadFile('...');` | *(L35)* |
| `procedure _WriteFile(const Path: string; const Content: string);` | `_WriteFile('...', '...');` | WriteFile and AppendFile fail loudly: a file that cannot be opened or written raises EInOutError through the hook SysUtils installs (_SetFileErrorHook), or, in a program without SysUtils, stops it with runtime error 101 (FPC's "disk write error").  They never return having written nothing in silence. *(L41)* |
| `procedure _AppendFile(const Path: string; const Content: string);` | `_AppendFile('...', '...');` | *(L42)* |
| `procedure _SetFileErrorHook(AHook: Pointer);` | `_SetFileErrorHook(AAHook);` | AHook: procedure(const APath: string; ACode: Int32), never returning; called with the file and the OS error code (errno, or the Win32 error). *(L45)* |
| `function _FileAge(const Path: string): Int64;` | `Res := _FileAge('...');` | *(L46)* |
| `function _DirectoryExists(const Path: string): Int32;` | `Res := _DirectoryExists('...');` | Directory operations *(L49)* |
| `function _PathKind(const Path: string; FollowLinks: Int32): Int32;` | `Res := _PathKind('...', 0);` | Not a compiler builtin: stdlib's IO.Files imports it via `external name`. *(L51)* |
| `function _ForceDirectories(const Path: string): Int32;` | `Res := _ForceDirectories('...');` | *(L52)* |
| `procedure _RemoveDir(const Path: string);` | `_RemoveDir('...');` | *(L53)* |
| `function _GetCurrentDir(): Pointer;` | `Res := _GetCurrentDir();` | *(L54)* |
| `function _SetCurrentDir(const Path: string): Int32;` | `Res := _SetCurrentDir('...');` | *(L55)* |
| `function _ListDir(const Path: string): Pointer;` | `Res := _ListDir('...');` | *(L56)* |
| `function _GetTempDir(): Pointer;` | `Res := _GetTempDir();` | OS utilities *(L59)* |
| `function _GetTempFileName(const Dir: string; const Prefix: string): Pointer;` | `Res := _GetTempFileName('...', '...');` | *(L60)* |
| `function _GetProcessID(): Int32;` | `Res := _GetProcessID();` | *(L61)* |
| `function _ReadLink(const Path: string): string;` | `Res := _ReadLink('...');` | Not compiler builtins: the compiler's own units import them via `external name`. *(L64)* |
| `function _MakeExecutable(const Path: string): Int32;` | `Res := _MakeExecutable('...');` | *(L65)* |
| `function _RandomBytes(Buf: Pointer; Count: Int): Int32;` | `Res := _RandomBytes(ABuf, 0);` | *(L66)* |
| `function _GetEnvVar(const Name: string): Pointer;` | `Res := _GetEnvVar('...');` | *(L67)* |
| `procedure _Sleep(Ms: Int32);` | `_Sleep(0);` | *(L68)* |
| `procedure _Halt(Code: Int32);` | `_Halt(0);` | *(L69)* |
| `function _Exec(const Cmd: string): Int32;` | `Res := _Exec('...');` | *(L70)* |
| `procedure _SysWriteStr(Fd: Int32; S: Pointer);` | `_SysWriteStr(0, AS);` | Console I/O *(L73)* |
| `procedure _SysWriteInt(Fd: Int32; N: Int32);` | `_SysWriteInt(0, 0);` | *(L74)* |
| `procedure _SysWriteInt64(Fd: Int32; N: Int64);` | `_SysWriteInt64(0, 0);` | *(L75)* |
| `procedure _SysWriteUInt64(Fd: Int32; N: UInt64);` | `_SysWriteUInt64(0, 0);` | *(L76)* |
| `procedure _SysWriteDouble(Fd: Int32; V: Float64);` | `_SysWriteDouble(0, 1.0);` | *(L77)* |
| `procedure _SysWriteSingle(Fd: Int32; V: Float32);` | `_SysWriteSingle(0, 1.0);` | *(L78)* |
| `procedure _SysWriteBool(Fd: Int32; B: Boolean);` | `_SysWriteBool(0, True);` | *(L79)* |
| `procedure _SysWriteNewline(Fd: Int32);` | `_SysWriteNewline(0);` | *(L80)* |
| `function _FdOpenRead(Path: Pointer): Int32;` | `Res := _FdOpenRead(APath);` | File-descriptor primitives *(L83)* |
| `function _FdOpenWrite(Path: Pointer): Int32;` | `Res := _FdOpenWrite(APath);` | *(L84)* |
| `function _FdOpenAppend(Path: Pointer): Int32;` | `Res := _FdOpenAppend(APath);` | *(L85)* |
| `function _FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _FdRead(0, ABuf, 0);` | *(L86)* |
| `function _FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int;` | `Res := _FdWrite(0, ABuf, 0);` | *(L87)* |
| `function _FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64;` | `Res := _FdSeek(0, 0, 0);` | *(L88)* |
| `function _FdSize(Fd: Int32): Int64;` | `Res := _FdSize(0);` | *(L89)* |
| `procedure _FdClose(Fd: Int32);` | `_FdClose(0);` | *(L90)* |
| `function _FsClose(Fd: Int32): Int32;` | `Res := _FsClose(0);` | POSIX-shaped file-system calls (TRtlPlatform.Fs*).  Not compiler builtins: stdlib's IO.Files imports them via `external name`. *(L94)* |
| `function _FsUnlink(const Path: string): Int32;` | `Res := _FsUnlink('...');` | *(L95)* |
| `function _FsRmdir(const Path: string): Int32;` | `Res := _FsRmdir('...');` | *(L96)* |
| `function _FsMkdir(const Path: string; Mode: Int32): Int32;` | `Res := _FsMkdir('...', 0);` | *(L97)* |
| `function _FsRename(const OldPath: string; const NewPath: string): Int32;` | `Res := _FsRename('...', '...');` | *(L98)* |
| `function _FsChmod(const Path: string; Mode: Int32): Int32;` | `Res := _FsChmod('...', 0);` | *(L99)* |
| `function _FsSymlink(const Target: string; const LinkPath: string): Int32;` | `Res := _FsSymlink('...', '...');` | *(L100)* |
| `function _FsReadlink(const Path: string; Buf: Pointer; Size: Int64): Int64;` | `Res := _FsReadlink('...', ABuf, 0);` | *(L101)* |
| `function _FsAccess(const Path: string; Mode: Int32): Int32;` | `Res := _FsAccess('...', 0);` | *(L102)* |
| `function _FsSetModified(const Path: string; Sec: Int64; NSec: Int64): Int32;` | `Res := _FsSetModified('...', 0, 0);` | *(L103)* |
| `function _FsIsHidden(const Path: string): Int32;` | `Res := _FsIsHidden('...');` | *(L104)* |
| `function _FsMoveToTrash(const Path: string): Int32;` | `Res := _FsMoveToTrash('...');` | *(L105)* |
| `function _IsTerminal(Fd: Int32): Int32;` | `Res := _IsTerminal(0);` | *(L106)* |
| `function _ProcSpawn(const Exe: string; const Args: string; const Env: string; const Cwd: string; UseEnv: Int32; Fds: Pointer; Child: Pointer): Int32;` | `Res := _ProcSpawn('...', '...', '...', '...', 0, AFds, AChild);` | Child processes with three pipes (TRtlPlatform.Proc*).  Not compiler builtins: stdlib's IO.Process imports them via `external name`. *(L110)* |
| `function _ProcWait(Child: Int64; Block: Int32; ExitCode: Pointer): Int32;` | `Res := _ProcWait(0, 0, AExitCode);` | *(L112)* |
| `function _ProcSignal(Child: Int64; Force: Int32): Int32;` | `Res := _ProcSignal(0, 0);` | *(L113)* |
| `function _ProcPid(Child: Int64): Int32;` | `Res := _ProcPid(0);` | *(L114)* |
| `procedure _ProcRelease(Child: Int64);` | `_ProcRelease(0);` | *(L115)* |
| `function _ProcPollRead(Fds: Pointer; Count: Int32; TimeoutMs: Int32; Ready: Pointer): Int32;` | `Res := _ProcPollRead(AFds, 0, 0, AReady);` | *(L116)* |
| `function _TimeNow(): Int64;` | `Res := _TimeNow();` | Date/Time *(L120)* |
| `function _TimeLocalOffsetSecs(): Int32;` | `Res := _TimeLocalOffsetSecs();` | *(L121)* |
| `procedure _TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32);` | `_TimeSplit(0, OutYear, OutMonth, OutDay, OutHour, OutMin, OutSec, OutNSec);` | *(L122)* |
| `function _TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64;` | `Res := _TimeJoin(0, 0, 0, 0, 0, 0, 0);` | *(L124)* |
| `function _TimeIsLeapYear(Year: Int32): Int32;` | `Res := _TimeIsLeapYear(0);` | *(L125)* |
| `function _TimeDaysInMonth(Year: Int32; Month: Int32): Int32;` | `Res := _TimeDaysInMonth(0, 0);` | *(L126)* |
| `function _ProcessCreate(): Pointer;` | `Res := _ProcessCreate();` | Process management *(L129)* |
| `procedure _ProcessSetExe(Proc: Pointer; ExeStr: Pointer);` | `_ProcessSetExe(AProc, AExeStr);` | *(L130)* |
| `procedure _ProcessAddArg(Proc: Pointer; ArgStr: Pointer);` | `_ProcessAddArg(AProc, AArgStr);` | *(L131)* |
| `procedure _ProcessExecute(Proc: Pointer);` | `_ProcessExecute(AProc);` | *(L132)* |
| `function _ProcessRunning(Proc: Pointer): Int32;` | `Res := _ProcessRunning(AProc);` | *(L133)* |
| `function _ProcessReadOutput(Proc: Pointer): Pointer;` | `Res := _ProcessReadOutput(AProc);` | *(L134)* |
| `procedure _ProcessWaitOnExit(Proc: Pointer);` | `_ProcessWaitOnExit(AProc);` | *(L135)* |
| `function _ProcessExitCode(Proc: Pointer): Int32;` | `Res := _ProcessExitCode(AProc);` | *(L136)* |
| `procedure _ProcessFree(Proc: Pointer);` | `_ProcessFree(AProc);` | *(L137)* |
| `procedure _SetThreadVarsFiniHook(AHook: Pointer);` | `_SetThreadVarsFiniHook(AAHook);` | Lazy teardown hooks registered only when threadvars or generic static slots are used *(L140)* |
| `procedure _RunThreadVarsFiniHook();` | `_RunThreadVarsFiniHook();` | *(L141)* |
| `procedure _SetStaticSlotsFiniHook(AHook: Pointer);` | `_SetStaticSlotsFiniHook(AAHook);` | *(L142)* |
| `procedure _RunStaticSlotsFiniHook();` | `_RunStaticSlotsFiniHook();` | *(L143)* |

---

## Unit `rtl.platform.watch.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `rtl.platform.watch.windows.pas`
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _WatchOpen(): Int64;` | `Res := _WatchOpen();` | *(L28)* |
| `procedure _WatchClose(ASet: Int64);` | `_WatchClose(0);` | *(L29)* |
| `function _WatchAdd(ASet: Int64; const APath: string): Int64;` | `Res := _WatchAdd(0, '...');` | *(L30)* |
| `procedure _WatchRemove(ASet: Int64; AId: Int64);` | `_WatchRemove(0, 0);` | *(L31)* |
| `function _WatchWait(ASet: Int64; ATimeoutMs: Int32; AEvents: Pointer; AMax: Int32): Int32;` | `Res := _WatchWait(0, 0, AAEvents, 0);` | *(L32)* |

---

## Unit `runtime.syscall.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 2 | **Vars**: 0 | **Routines**: 24 | **Source**: `runtime.syscall.windows.pas`
- **External Libs**: `kernel32`

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `WIN_FD_SOCKET` | `1` | A descriptor's flags: a Winsock SOCKET rather than a kernel32 handle, and (for a socket) in non-blocking mode, which Winsock cannot be asked for afterwards. *(L84)* |
| `WIN_FD_NONBLOCK` | `2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TWinSocketCloser = function(AHandle: Pointer): Int32;
  TWinSocketSender = function(AHandle: Pointer; ABuf: Pointer; ACount: Int64): Int64;
  TWinSocketReceiver = function(AHandle: Pointer; ABuf: Pointer; ACount: Int64): Int64;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _sys_write(Fd: Int32; Buf: Pointer; Count: Int64): Int64;` | `Res := _sys_write(0, ABuf, 0);` | write(2): Count bytes from Buf to descriptor Fd.  Returns the bytes written, or -1.  `write` collides with the Write builtin as a Pascal identifier, so the Pascal name is _sys_write and an asm alias publishes the bare `write` symbol. *(L28)* |
| `function _sys_read(Fd: Int32; Buf: Pointer; Count: Int64): Int64;` | `Res := _sys_read(0, ABuf, 0);` | read(2): up to Count bytes from descriptor Fd into Buf.  Returns the bytes read, 0 at the end of the data (a pipe whose writer has gone reads as the end, as on POSIX), or -1.  A socket is read the Winsock way. Published as the bare `read` symbol by an alias, as write is. *(L34)* |
| `function mmap(Addr: Pointer; Length: Int64; Prot: Int32; Flags: Int32; Fd: Int32; Offset: Int64): Pointer;` | `Res := mmap(AAddr, 0, 0, 0, 0, 0);` | mmap(2), anonymous mappings only: committed read-write memory.  Returns the address, or Pointer(-1) (MAP_FAILED). *(L38)* |
| `function munmap(Addr: Pointer; Length: Int64): Int32;` | `Res := munmap(AAddr, 0);` | munmap(2): runtime.mem only ever releases a whole mapping, which is what MEM_RELEASE requires. *(L42)* |
| `function mprotect(Addr: Pointer; Length: Int64; Prot: Int32): Int32;` | `Res := mprotect(AAddr, 0, 0);` | mprotect(2) over VirtualProtect, for pages mmap committed (a fibre stack's guard page).  PROT_NONE, READ, WRITE and EXEC combine as on POSIX. *(L45)* |
| `function clock_gettime(AClockId: Int32; ATs: Pointer): Int32;` | `Res := clock_gettime(0, AATs);` | clock_gettime(2): clock 0 (CLOCK_REALTIME) from the system time, clock 1 (CLOCK_MONOTONIC, rtl.platform.layout.windows' _ClockMonotonicId) from the performance counter.  ATs is a struct timespec (Int64 seconds and nanoseconds). *(L51)* |
| `function nanosleep(AReq: Pointer; ARem: Pointer): Int32;` | `Res := nanosleep(AAReq, AARem);` | nanosleep(2): sleep for the struct timespec at AReq, to the high-resolution timer's precision where the system has one (Windows 10 1803 on), else Sleep's milliseconds, rounded up.  ARem is never written: nothing interrupts the sleep. *(L56)* |
| `function __cxa_atexit(Func: Pointer; Arg: Pointer; DsoHandle: Pointer): Int32;` | `Res := __cxa_atexit(AFunc, AArg, ADsoHandle);` | The at-exit list: handlers run last-registered first, by exit. *(L59)* |
| `procedure _RunAtExitAndExit(Code: Int32);` | `_RunAtExitAndExit(0);` | Run the at-exit handlers, then end the process with Code.  The bare `exit` symbol is an alias of it. *(L62)* |
| `procedure _exit(Code: Int32);` | `_exit(0);` | End the process at once, running no handlers. *(L64)* |
| `procedure abort();` | `abort();` | Report an abnormal end on standard error and exit with code 3, as the Microsoft C runtime's abort does. *(L67)* |
| `function sysconf(Name: Int32): Int64;` | `Res := sysconf(0);` | sysconf(3): the only name the runtime asks for is the online processor count. *(L71)* |
| `function getrlimit(AResource: Int32; ARlim: Pointer): Int32;` | `Res := getrlimit(0, AARlim);` | getrlimit(2) and setrlimit(2) over the limits Windows has.  The resource numbers are Linux's, as the errno numbers are.  RLIMIT_NOFILE (7) is the descriptor table's capacity, soft and hard alike; every other resource is unlimited.  setrlimit changes nothing, and succeeds for any soft limit up to the hard one. *(L77)* |
| `function setrlimit(AResource: Int32; ARlim: Pointer): Int32;` | `Res := setrlimit(0, AARlim);` | *(L78)* |
| `function _WinHandleOfFd(Fd: Int32): Pointer;` | `Res := _WinHandleOfFd(0);` | The kernel32 handle (or SOCKET) behind descriptor Fd, or nil. *(L93)* |
| `function _WinFdAdd(AHandle: Pointer): Int32;` | `Res := _WinFdAdd(AAHandle);` | Enter AHandle in the descriptor table: its descriptor, or -1 (error ERROR_TOO_MANY_OPEN_FILES) when the table cannot grow. *(L96)* |
| `function _WinFdAddFlags(AHandle: Pointer; AFlags: Int32): Int32;` | `Res := _WinFdAddFlags(AAHandle, 0);` | As _WinFdAdd, with the descriptor's WIN_FD_* flags. *(L98)* |
| `function _WinFdFlags(Fd: Int32): Int32;` | `Res := _WinFdFlags(0);` | Descriptor Fd's WIN_FD_* flags: 0 for a standard descriptor, -1 when Fd is not open. *(L101)* |
| `function _WinFdSetFlags(Fd: Int32; AFlags: Int32): Boolean;` | `Res := _WinFdSetFlags(0, 0);` | Replace descriptor Fd's flags; False when Fd is not a table entry. *(L103)* |
| `function _WinFdRemove(Fd: Int32): Pointer;` | `Res := _WinFdRemove(0);` | Take descriptor Fd out of the table: its handle, for the caller to close, or nil when Fd is not a table entry. *(L106)* |
| `function _WinFdClose(Fd: Int32): Int32;` | `Res := _WinFdClose(0);` | close(2): take Fd out of the table and close its handle, the socket way for a socket.  The standard descriptors stay open.  0, or -1 with the error set.  The bare `close` symbol is an alias of it. *(L110)* |
| `procedure _WinSetSocketCloser(ACloser: TWinSocketCloser);` | `_WinSetSocketCloser(AACloser);` | Install the closer for socket descriptors. *(L112)* |
| `procedure _WinSetSocketSender(ASender: TWinSocketSender);` | `_WinSetSocketSender(AASender);` | Install the sender write(2) uses for a socket descriptor. *(L121)* |
| `procedure _WinSetSocketReceiver(AReceiver: TWinSocketReceiver);` | `_WinSetSocketReceiver(AAReceiver);` | Install the receiver read(2) uses for a socket descriptor. *(L130)* |

---

## Unit `runtime.net.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 22 | **Source**: `runtime.net.windows.pas`
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function socket(ADomain: Int32; AType: Int32; AProtocol: Int32): Int32;` | `Res := socket(0, 0, 0);` | *(L32)* |
| `function bind(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32;` | `Res := bind(0, AAAddr, 0);` | *(L33)* |
| `function listen(AFd: Int32; ABacklog: Int32): Int32;` | `Res := listen(0, 0);` | *(L34)* |
| `function accept(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32;` | `Res := accept(0, AAAddr, AAAddrLen);` | *(L35)* |
| `function accept4(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer; AFlags: Int32): Int32;` | `Res := accept4(0, AAAddr, AAAddrLen, 0);` | accept4: accept, then SOCK_NONBLOCK ($800, rtl.platform.layout.windows' _SockNonBlock) sets the new socket's mode; SOCK_CLOEXEC is what every socket here has already. *(L39)* |
| `function pipe(AFds: Pointer): Int32;` | `Res := pipe(AAFds);` | pipe(2) as a connected pair of loopback TCP sockets -- AFds[0] the read end, AFds[1] the write end -- because WSAPoll waits only on sockets and the fibre reactor parks on a pipe's read end (async.io's DNS completion). Not for a child process's standard handles. *(L45)* |
| `function socketpair(ADomain: Int32; AType: Int32; AProtocol: Int32; ASv: Pointer): Int32;` | `Res := socketpair(0, 0, 0, AASv);` | socketpair(2): a connected pair of loopback TCP sockets, as pipe makes, whatever the domain asked for (AF_UNIX on POSIX); both ends read and write. *(L49)* |
| `function connect(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32;` | `Res := connect(0, AAAddr, 0);` | *(L50)* |
| `function setsockopt(AFd: Int32; ALevel: Int32; AOptName: Int32; AOptVal: Pointer; AOptLen: Int32): Int32;` | `Res := setsockopt(0, 0, 0, AAOptVal, 0);` | *(L51)* |
| `function getsockopt(AFd: Int32; ALevel: Int32; AOptName: Int32; AOptVal: Pointer; AOptLen: Pointer): Int32;` | `Res := getsockopt(0, 0, 0, AAOptVal, AAOptLen);` | *(L53)* |
| `function getsockname(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32;` | `Res := getsockname(0, AAAddr, AAAddrLen);` | *(L55)* |
| `function getpeername(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32;` | `Res := getpeername(0, AAAddr, AAAddrLen);` | *(L56)* |
| `function recv(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64;` | `Res := recv(0, AABuf, 0, 0);` | *(L57)* |
| `function send(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64;` | `Res := send(0, AABuf, 0, 0);` | *(L58)* |
| `function shutdown(AFd: Int32; AHow: Int32): Int32;` | `Res := shutdown(0, 0);` | *(L59)* |
| `function htons(AHostShort: UInt16): UInt16;` | `Res := htons(0);` | *(L60)* |
| `function ntohs(ANetShort: UInt16): UInt16;` | `Res := ntohs(0);` | *(L61)* |
| `function fcntl(AFd: Int32; ACmd: Int32; AArg: Int32): Int32; cdecl;` | `Res := fcntl(0, 0, 0);` | fcntl is C-variadic, and its callers declare it cdecl: F_GETFL and F_SETFL over the non-blocking flag; F_GETFD and F_SETFD succeed and change nothing. *(L65)* |
| `function signal(ASignum: Int32; AHandler: Pointer): Pointer;` | `Res := signal(0, AAHandler);` | There are no signals to ignore: SIGPIPE does not exist, and a send to a closed peer fails with an error.  Returns SIG_DFL. *(L68)* |
| `function getaddrinfo(ANode: PChar; AService: PChar; AHints: Pointer; ARes: Pointer): Int32;` | `Res := getaddrinfo(AANode, AAService, AAHints, AARes);` | *(L69)* |
| `procedure freeaddrinfo(AInfo: Pointer);` | `freeaddrinfo(AAInfo);` | *(L71)* |
| `function poll(AFds: Pointer; ANFds: Int64; ATimeout: Int32): Int32;` | `Res := poll(AAFds, 0, 0);` | poll(2) over sockets, through WSAPoll: an array of struct pollfd (an Int32 descriptor, Int16 events and revents, with the POSIX POLL* values).  A descriptor that is not a socket reports POLLNVAL. *(L75)* |

---

## Unit `runtime.civil`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `runtime.civil.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _DaysFromCivil(Y: Int64; M: Int64; D: Int64): Int64;` | `Res := _DaysFromCivil(0, 0, 0);` | Days since 1970-01-01 for the date Y-M-D, M in 1..12. *(L17)* |
| `procedure _CivilFromDays(Z: Int64; var Y: Int64; var M: Int64; var D: Int64);` | `_CivilFromDays(0, OutY, OutM, OutD);` | The date of day Z, counted from 1970-01-01. *(L20)* |

---

## Unit `runtime.cstub`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `runtime.cstub.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function memcpy(Dst: Pointer; Src: Pointer; N: Int64): Pointer;` | `Res := memcpy(ADst, ASrc, 0);` | *(L30)* |
| `function memmove(Dst: Pointer; Src: Pointer; N: Int64): Pointer;` | `Res := memmove(ADst, ASrc, 0);` | *(L31)* |
| `function memset(Dst: Pointer; C: Int; N: Int64): Pointer;` | `Res := memset(ADst, 0, 0);` | *(L32)* |
| `function memcmp(A: Pointer; B: Pointer; N: Int64): Int;` | `Res := memcmp(AA, AB, 0);` | *(L33)* |
| `function strlen(S: PChar): Int64;` | `Res := strlen(AS);` | *(L34)* |

---

## Unit `runtime.thread.windows`

- **Archive / Object**: `librtl.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9 | **Source**: `runtime.thread.windows.pas`
- **External Libs**: `kernel32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function pthread_create(Thread: Pointer; Attr: Pointer; StartRoutine: Pointer; Arg: Pointer): Int32; cdecl;` | `Res := pthread_create(AThread, AAttr, AStartRoutine, AArg);` | *(L25)* |
| `function pthread_join(Thread: Int64; RetVal: Pointer): Int32; cdecl;` | `Res := pthread_join(0, ARetVal);` | *(L27)* |
| `function pthread_detach(Thread: Int64): Int32; cdecl;` | `Res := pthread_detach(0);` | Let the thread run on unjoined: its handle is closed now, and the system frees the thread when it ends. *(L30)* |
| `function pthread_self(): Int64;` | `Res := pthread_self();` | The calling thread's id (GetCurrentThreadId): equal for calls on one thread and different between threads running at once, which is all a caller may compare.  Not the handle pthread_create gave. *(L34)* |
| `function pthread_mutex_init(Mutex: Pointer; Attr: Pointer): Int32; cdecl;` | `Res := pthread_mutex_init(AMutex, AAttr);` | The mutex buffer is runtime.thread's 64-byte block; an SRWLOCK is its first pointer-sized word.  Not recursive, as a default pthread mutex. *(L37)* |
| `function pthread_mutex_lock(Mutex: Pointer): Int32; cdecl;` | `Res := pthread_mutex_lock(AMutex);` | *(L38)* |
| `function pthread_mutex_unlock(Mutex: Pointer): Int32; cdecl;` | `Res := pthread_mutex_unlock(AMutex);` | *(L39)* |
| `function pthread_mutex_destroy(Mutex: Pointer): Int32; cdecl;` | `Res := pthread_mutex_destroy(AMutex);` | *(L40)* |
| `function _BlaiseThreadAtExit(Fn: Pointer; Arg: Pointer): Int32;` | `Res := _BlaiseThreadAtExit(AFn, AArg);` | Register Fn(Arg) to run when the calling thread ends.  Returns 0, or -1 when the thread's list is full. *(L44)* |

