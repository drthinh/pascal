# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 75

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libstdlib.a` | [async.deque](#unit-async-deque) | 3 | 0 | 0 | 0 |
| `libstdlib.a` | [async.fibers.context](#unit-async-fibers-context) | 5 | 2 | 0 | 9 |
| `libstdlib.a` | [async.fibers](#unit-async-fibers) | 9 | 0 | 0 | 23 |
| `libstdlib.a` | [async.io](#unit-async-io) | 1 | 1 | 1 | 10 |
| `libstdlib.a` | [async.reactor](#unit-async-reactor) | 6 | 0 | 2 | 2 |
| `libstdlib.a` | [async.reactor.poll](#unit-async-reactor-poll) | 2 | 0 | 0 | 1 |
| `libstdlib.a` | [async.sync](#unit-async-sync) | 8 | 0 | 0 | 0 |
| `libstdlib.a` | [blaise.testing](#unit-blaise-testing) | 16 | 0 | 0 | 4 |
| `libstdlib.a` | [blaise.testing.runner.text](#unit-blaise-testing-runner-text) | 1 | 0 | 0 | 11 |
| `libstdlib.a` | [Classes](#unit-classes) | 10 | 1 | 0 | 2 |
| `libstdlib.a` | [ClassicPascalTypes](#unit-classicpascaltypes) | 34 | 0 | 0 | 0 |
| `libstdlib.a` | [CLI.Args](#unit-cli-args) | 2 | 0 | 0 | 0 |
| `libstdlib.a` | [Compression.Checksums](#unit-compression-checksums) | 0 | 0 | 0 | 6 |
| `libstdlib.a` | [Compression.Deflate](#unit-compression-deflate) | 1 | 0 | 0 | 5 |
| `libstdlib.a` | [Compression.Gzip](#unit-compression-gzip) | 1 | 0 | 0 | 4 |
| `libstdlib.a` | [Compression.Zip](#unit-compression-zip) | 5 | 2 | 0 | 1 |
| `libstdlib.a` | [Config.Env](#unit-config-env) | 1 | 0 | 0 | 2 |
| `libstdlib.a` | [Config.Ini](#unit-config-ini) | 2 | 0 | 0 | 0 |
| `libstdlib.a` | [Contnrs](#unit-contnrs) | 2 | 0 | 0 | 0 |
| `libstdlib.a` | [Data.Binary](#unit-data-binary) | 5 | 0 | 0 | 0 |
| `libstdlib.a` | [Data.Csv](#unit-data-csv) | 2 | 0 | 0 | 4 |
| `libstdlib.a` | [Data.Sqlite](#unit-data-sqlite) | 3 | 4 | 0 | 2 |
| `libstdlib.a` | [DateUtils](#unit-dateutils) | 7 | 0 | 0 | 40 |
| `libstdlib.a` | [Encoding.Base64](#unit-encoding-base64) | 0 | 0 | 0 | 2 |
| `libstdlib.a` | [Encoding.Hex](#unit-encoding-hex) | 1 | 0 | 0 | 5 |
| `libstdlib.a` | [Encoding.Url](#unit-encoding-url) | 0 | 0 | 0 | 4 |
| `libstdlib.a` | [Encoding.Utf16](#unit-encoding-utf16) | 0 | 0 | 0 | 2 |
| `libstdlib.a` | [Functional](#unit-functional) | 6 | 0 | 0 | 0 |
| `libstdlib.a` | [Generics.Collections](#unit-generics-collections) | 10 | 1 | 0 | 6 |
| `libstdlib.a` | [Generics.Defaults](#unit-generics-defaults) | 4 | 0 | 0 | 0 |
| `libstdlib.a` | [IO.Files](#unit-io-files) | 4 | 0 | 0 | 26 |
| `libstdlib.a` | [IO.Process](#unit-io-process) | 3 | 0 | 0 | 1 |
| `libstdlib.a` | [IO.Watch](#unit-io-watch) | 4 | 0 | 0 | 0 |
| `libstdlib.a` | [Json.Parser](#unit-json-parser) | 2 | 0 | 0 | 0 |
| `libstdlib.a` | [Json.Reader](#unit-json-reader) | 0 | 0 | 0 | 1 |
| `libstdlib.a` | [Json.Types](#unit-json-types) | 9 | 0 | 0 | 3 |
| `libstdlib.a` | [Json.Writer](#unit-json-writer) | 4 | 0 | 0 | 1 |
| `libstdlib.a` | [Log.Logger](#unit-log-logger) | 2 | 0 | 0 | 0 |
| `libstdlib.a` | [Math](#unit-math) | 2 | 1 | 0 | 53 |
| `libstdlib.a` | [Net.Http.Client](#unit-net-http-client) | 5 | 1 | 0 | 3 |
| `libstdlib.a` | [Net.Http.Server](#unit-net-http-server) | 5 | 0 | 0 | 2 |
| `libstdlib.a` | [Net.Sockets](#unit-net-sockets) | 3 | 7 | 0 | 39 |
| `libstdlib.a` | [Net.Tcp](#unit-net-tcp) | 4 | 0 | 0 | 0 |
| `libstdlib.a` | [Net.Tls.Provider](#unit-net-tls-provider) | 5 | 1 | 1 | 4 |
| `libstdlib.a` | [Net.Tls.SChannel](#unit-net-tls-schannel) | 3 | 0 | 0 | 1 |
| `libstdlib.a` | [Net.Tls](#unit-net-tls) | 5 | 0 | 0 | 0 |
| `libstdlib.a` | [Net.Http.Client.Tls](#unit-net-http-client-tls) | 0 | 0 | 0 | 1 |
| `libstdlib.a` | [Net.Uri](#unit-net-uri) | 1 | 0 | 0 | 3 |
| `libstdlib.a` | [Net.WebSocket.Client](#unit-net-websocket-client) | 1 | 0 | 0 | 0 |
| `libstdlib.a` | [Net.WebSocket.Server](#unit-net-websocket-server) | 3 | 0 | 0 | 1 |
| `libstdlib.a` | [Net.WebSockets](#unit-net-websockets) | 1 | 6 | 0 | 6 |
| `libstdlib.a` | [Numerics.Decimal](#unit-numerics-decimal) | 9 | 0 | 0 | 6 |
| `libstdlib.a` | [Numerics.Money](#unit-numerics-money) | 3 | 0 | 0 | 9 |
| `libstdlib.a` | [Platform.Info](#unit-platform-info) | 0 | 0 | 0 | 2 |
| `libstdlib.a` | [Process](#unit-process) | 1 | 0 | 0 | 0 |
| `libstdlib.a` | [Security.Crypto](#unit-security-crypto) | 4 | 0 | 0 | 26 |
| `libstdlib.a` | [Streams](#unit-streams) | 21 | 0 | 0 | 13 |
| `libstdlib.a` | [StrUtils](#unit-strutils) | 1 | 0 | 0 | 36 |
| `libstdlib.a` | [Sync.ThreadPool](#unit-sync-threadpool) | 8 | 0 | 0 | 0 |
| `libstdlib.a` | [SysUtils](#unit-sysutils) | 9 | 0 | 0 | 27 |
| `libstdlib.a` | [Text.Html](#unit-text-html) | 0 | 0 | 0 | 3 |
| `libstdlib.a` | [Text.Regex](#unit-text-regex) | 11 | 3 | 0 | 1 |
| `libstdlib.a` | [Text.Template](#unit-text-template) | 1 | 0 | 0 | 1 |
| `libstdlib.a` | [Time.Stopwatch](#unit-time-stopwatch) | 1 | 0 | 0 | 0 |
| `libstdlib.a` | [Toml.Parser](#unit-toml-parser) | 2 | 0 | 0 | 0 |
| `libstdlib.a` | [Toml.Reader](#unit-toml-reader) | 0 | 0 | 0 | 1 |
| `libstdlib.a` | [Toml.Types](#unit-toml-types) | 11 | 0 | 0 | 1 |
| `libstdlib.a` | [Toml.Writer](#unit-toml-writer) | 4 | 0 | 0 | 5 |
| `libstdlib.a` | [Uuid](#unit-uuid) | 4 | 0 | 0 | 0 |
| `libstdlib.a` | [Win32.Paths](#unit-win32-paths) | 0 | 0 | 0 | 9 |
| `libstdlib.a` | [Win32.Registry](#unit-win32-registry) | 1 | 3 | 0 | 0 |
| `libstdlib.a` | [Xml.Parser](#unit-xml-parser) | 2 | 0 | 0 | 0 |
| `libstdlib.a` | [Xml.Reader](#unit-xml-reader) | 0 | 0 | 0 | 1 |
| `libstdlib.a` | [Xml.Types](#unit-xml-types) | 8 | 0 | 0 | 0 |
| `libstdlib.a` | [Xml.Writer](#unit-xml-writer) | 2 | 0 | 0 | 2 |

---

## Unit `async.deque`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0

### Cây kế thừa Class
```text
TObject
  `-- TWorkStealDeque
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  PDequeBuf = ^TDequeBuf;
```

#### record `TDequeBuf`

```pascal
  TDequeBuf = record
    public Cap: Int64;
    public Mask: Int64;
    public Slots: Pointer;
    public OldBuf: PDequeBuf;
  end;
```

#### class `TWorkStealDeque`

- **Kế thừa**: `TObject`

```pascal
  TWorkStealDeque = class
    private FTop: Int64;
    private FBottom: Int64;
    private FBuf: PDequeBuf;
    private procedure Grow();
    public constructor Create(AInitCap: Int64 = <default>);
    public procedure Destroy(); override;
    public procedure PushBottom(AItem: Pointer);
    public function PopBottom(): Pointer;
    public function Steal(): Pointer;
    public function ApproxCount(): Int64;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Grow();` |
| `public` | `constructor Create(AInitCap: Int64 = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure PushBottom(AItem: Pointer);` |
| `public` | `function PopBottom(): Pointer;` |
| `public` | `function Steal(): Pointer;` |
| `public` | `function ApproxCount(): Int64;` |

**Mẫu sử dụng (`TWorkStealDeque`):**
```pascal
uses async.deque;
var
  Obj: TWorkStealDeque;
begin
  Obj := TWorkStealDeque.Create(0);
  try
    Obj.PushBottom(AAItem);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `async.fibers.context`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 2 | **Vars**: 0 | **Routines**: 9

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `FiberDefaultStackSize` | `65536` |
| `FiberPageSize` | `4096` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  PFiberContext = ^TFiberContext;
  TFiberProc = procedure(AArg: Pointer);
  PFiber = ^TFiber;
```

#### record `TFiberContext`

```pascal
  TFiberContext = record
    public SP: Pointer;
    public ExcTop: Pointer;
    public ExcCurrent: Pointer;
  end;
```

#### record `TFiber`

```pascal
  TFiber = record
    public Ctx: TFiberContext;
    public StackBase: Pointer;
    public StackTotal: Int64;
    public EntryProc: TFiberProc;
    public EntryArg: Pointer;
    public ReturnTo: PFiber;
    public Done: Boolean;
    public OsStackBase: Pointer;
    public OsStackLimit: Pointer;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function FiberCreateMain(): PFiber;` | `Res := FiberCreateMain();` |
| `function FiberSpawn(AProc: TFiberProc; AArg: Pointer; AStackSize: Int64): PFiber;` | `Res := FiberSpawn(AAProc, AAArg, 0);` |
| `procedure FiberSwitch(AFrom: PFiber; ATo: PFiber);` | `FiberSwitch(AAFrom, AATo);` |
| `function CurrentFiber(): PFiber;` | `Res := CurrentFiber();` |
| `function FiberIsDone(AFib: PFiber): Boolean;` | `Res := FiberIsDone(AAFib);` |
| `procedure FiberFree(AFib: PFiber);` | `FiberFree(AAFib);` |
| `function FiberStackAcquire(AUsable: Int64; out ATotal: Int64): Pointer;` | `Res := FiberStackAcquire(0, OutATotal);` |
| `procedure FiberStackReturn(ABase: Pointer; ATotal: Int64);` | `FiberStackReturn(AABase, 0);` |
| `function FiberStackPoolCount(): Int;` | `Res := FiberStackPoolCount();` |

---

## Unit `async.fibers`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 23
- **Uses**: `SysUtils,generics.collections,async.fibers.context,async.deque`

### Cây kế thừa Class
```text
Exception
  `-- EFiberCancelled
TObject
  `-- TFiberTask
TObject
  `-- TRunQueue
TObject
  `-- TTimerHeap
TObject
  `-- TWorker
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFiberState = (fsReady, fsRunning, fsSleeping, fsDone, fsFailed, fsCancelled, fsBlocked);
  TFiberClosure = reference to procedure();
  TFiberReadyHook = reference to procedure();
  TFiberFailedHook = reference to procedure(ATask: TFiberTask);
```

#### class `EFiberCancelled`

- **Kế thừa**: `Exception`

```pascal
  EFiberCancelled = class(Exception)
  end;
```

**Mẫu sử dụng (`EFiberCancelled`):**
```pascal
uses async.fibers;
var
  Obj: EFiberCancelled;
begin
  Obj := EFiberCancelled.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFiberTask`

- **Kế thừa**: `TObject`

```pascal
  TFiberTask = class
    public Fib: PFiber;
    public Proc: TFiberProc;
    public Arg: Pointer;
    public Closure: TFiberClosure;
    public State: TFiberState;
    public NextReady: TFiberTask;
    public Deadline: Int64;
    public HeapIndex: Int32;
    public Cancelled: Boolean;
    public FailMessage: string;
    public ParkState: Int64;
    public constructor Create();
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |

**Mẫu sử dụng (`TFiberTask`):**
```pascal
uses async.fibers;
var
  Obj: TFiberTask;
begin
  Obj := TFiberTask.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TRunQueue`

- **Kế thừa**: `TObject`

```pascal
  TRunQueue = class
    private FHead: Pointer;
    private FTail: Pointer;
    private FCount: Int32;
    public procedure Push(ATask: TFiberTask);
    public function Pop(): TFiberTask;
    public property Count: Int32 read FCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Push(ATask: TFiberTask);` |
| `public` | `function Pop(): TFiberTask;` |

**Mẫu sử dụng (`TRunQueue`):**
```pascal
uses async.fibers;
var
  Obj: TRunQueue;
begin
  Obj := TRunQueue.Create();
  try
    { Doc thuoc tinh: Obj.Count (: Int32) }
    Obj.Push(AATask);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTimerHeap`

- **Kế thừa**: `TObject`

```pascal
  TTimerHeap = class
    private FItems: TList<async.fibers.TFiberTask>;
    private procedure SiftUp(AIdx: Int);
    private procedure SiftDown(AIdx: Int);
    private function GetCount(): Int;
    public constructor Create();
    public procedure Push(ATask: TFiberTask);
    public function PeekMin(): TFiberTask;
    public function PopMin(): TFiberTask;
    public procedure Remove(ATask: TFiberTask);
    public function HeapItem(AIdx: Int): TFiberTask;
    public property Count: Int32 read GetCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure SiftUp(AIdx: Int);` |
| `private` | `procedure SiftDown(AIdx: Int);` |
| `private` | `function GetCount(): Int;` |
| `public` | `constructor Create();` |
| `public` | `procedure Push(ATask: TFiberTask);` |
| `public` | `function PeekMin(): TFiberTask;` |
| `public` | `function PopMin(): TFiberTask;` |
| `public` | `procedure Remove(ATask: TFiberTask);` |
| `public` | `function HeapItem(AIdx: Int): TFiberTask;` |

**Mẫu sử dụng (`TTimerHeap`):**
```pascal
uses async.fibers;
var
  Obj: TTimerHeap;
begin
  Obj := TTimerHeap.Create();
  try
    { Doc thuoc tinh: Obj.Count (: Int32) }
    Obj.Push(AATask);
  finally
    Obj.Free();
  end;
end.
```

#### class `TWorker`

- **Kế thừa**: `TObject`

```pascal
  TWorker = class
    public RunQ: TRunQueue;
    public Timers: TTimerHeap;
    public SchedFib: PFiber;
    public Current: TFiberTask;
    public Tasks: TList<async.fibers.TFiberTask>;
    public LiveCount: Int32;
    public Running: Boolean;
    public Id: Int32;
    public Deque: TWorkStealDeque;
    public Handoff: TFiberTask;
    public ParkWord: Int32;
    public constructor Create();
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |

**Mẫu sử dụng (`TWorker`):**
```pascal
uses async.fibers;
var
  Obj: TWorker;
begin
  Obj := TWorker.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function SpawnFiber(AProc: TFiberProc; AArg: Pointer; AStackSize: Int64 = <default>): TFiberTask;` | `Res := SpawnFiber(AAProc, AAArg, 0);` |
| `function SpawnFiber(AProc: TFiberClosure; AStackSize: Int64 = <default>): TFiberTask;` | `Res := SpawnFiber(AAProc, 0);` |
| `procedure RunScheduler();` | `RunScheduler();` |
| `procedure FiberYield();` | `FiberYield();` |
| `procedure FiberSleep(AMillis: Int64);` | `FiberSleep(0);` |
| `procedure FiberCancel(ATask: TFiberTask);` | `FiberCancel(AATask);` |
| `function SchedulerLiveCount(): Int;` | `Res := SchedulerLiveCount();` |
| `procedure ResetScheduler();` | `ResetScheduler();` |
| `function MonotonicNowNs(): Int64;` | `Res := MonotonicNowNs();` |
| `function FiberRunReady(): Int;` | `Res := FiberRunReady();` |
| `function FiberReadyCount(): Int;` | `Res := FiberReadyCount();` |
| `function FiberNextDeadline(): Int64;` | `Res := FiberNextDeadline();` |
| `procedure SetFiberReadyHook(AHook: TFiberReadyHook);` | `SetFiberReadyHook(AAHook);` |
| `procedure SetFiberFailedHook(AHook: TFiberFailedHook);` | `SetFiberFailedHook(AAHook);` |
| `procedure RunSchedulerMC(ANumWorkers: Int = <default>);` | `RunSchedulerMC(0);` |
| `function SchedulerIsMulticore(): Boolean;` | `Res := SchedulerIsMulticore();` |
| `procedure FiberPoolStart(ANumWorkers: Int = <default>);` | `FiberPoolStart(0);` |
| `procedure FiberPoolRun();` | `FiberPoolRun();` |
| `procedure FiberPoolShutdown();` | `FiberPoolShutdown();` |
| `function FiberPoolIsActive(): Boolean;` | `Res := FiberPoolIsActive();` |
| `function CurrentFiberTask(): TFiberTask;` | `Res := CurrentFiberTask();` |
| `procedure FiberParkCurrent();` | `FiberParkCurrent();` |
| `procedure FiberResume(ATask: TFiberTask);` | `FiberResume(AATask);` |

---

## Unit `async.io`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 1 | **Vars**: 1 | **Routines**: 10
- **Uses**: `Net.Sockets`
- **External Libs**: `pthread`

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `IO_ETIMEDOUT` | `-2` |

### Biến toàn cục (`var`)
| Tên | Kiểu |
|---|---|
| `GResolveFunc` | `TResolveFunc` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TResolveFunc = function(const AHost: string; APort: UInt16): TResolvedAddrs;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function FiberRecv(AFd: Int; ABuf: Pointer; ALen: Int64): Int64;` | `Res := FiberRecv(0, AABuf, 0);` |
| `function FiberRecvT(AFd: Int; ABuf: Pointer; ALen: Int64; ADeadlineMs: Int64): Int64;` | `Res := FiberRecvT(0, AABuf, 0, 0);` |
| `function FiberSend(AFd: Int; ABuf: Pointer; ALen: Int64): Int64;` | `Res := FiberSend(0, AABuf, 0);` |
| `function FiberSendT(AFd: Int; ABuf: Pointer; ALen: Int64; ADeadlineMs: Int64): Int64;` | `Res := FiberSendT(0, AABuf, 0, 0);` |
| `function FiberAccept(AListenFd: Int): Int;` | `Res := FiberAccept(0);` |
| `function FiberAcceptT(AListenFd: Int; ADeadlineMs: Int64): Int;` | `Res := FiberAcceptT(0, 0);` |
| `function FiberConnect(AFd: Int; AAddr: Pointer; AAddrLen: Int): Int;` | `Res := FiberConnect(0, AAAddr, 0);` |
| `function FiberConnectT(AFd: Int; AAddr: Pointer; AAddrLen: Int; ADeadlineMs: Int64): Int;` | `Res := FiberConnectT(0, AAAddr, 0, 0);` |
| `procedure SetNonBlocking(AFd: Int);` | `SetNonBlocking(0);` |
| `function ResolveHostFiber(const AHost: string; APort: UInt16): TResolvedAddrs;` | `Res := ResolveHostFiber('...', 0);` |

---

## Unit `async.reactor`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 0 | **Vars**: 2 | **Routines**: 2
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
TObject
  `-- TReactor
```

### Biến toàn cục (`var`)
| Tên | Kiểu |
|---|---|
| `GReactor` | `TReactor` |
| `GReactorFactory` | `TReactorFactory` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TIoInterest = (ioRead, ioWrite);
  TIoInterests = set of TIoInterest;
  TReadyList = array of async.reactor.TReadyEntry;
  TReactorFactory = function(): TReactor;
```

#### record `TReadyEntry`

```pascal
  TReadyEntry = record
    public Token: Pointer;
    public Events: TIoInterests;
  end;
```

#### class `TReactor`

- **Kế thừa**: `TObject`

```pascal
  TReactor = class
    public procedure Add(AFd: Int; AInterest: TIoInterests; AToken: Pointer); virtual;
    public procedure Modify(AFd: Int; AInterest: TIoInterests; AToken: Pointer); virtual;
    public procedure Remove(AFd: Int); virtual;
    public function Wait(ATimeoutMs: Int; var AReady: TReadyList): Int; virtual;
    public procedure Wake(); virtual;
    public function WaitPending(ATimeoutMs: Int): Boolean; virtual;
    public function FdCount(): Int; virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Add(AFd: Int; AInterest: TIoInterests; AToken: Pointer); virtual;` |
| `public` | `procedure Modify(AFd: Int; AInterest: TIoInterests; AToken: Pointer); virtual;` |
| `public` | `procedure Remove(AFd: Int); virtual;` |
| `public` | `function Wait(ATimeoutMs: Int; var AReady: TReadyList): Int; virtual;` |
| `public` | `procedure Wake(); virtual;` |
| `public` | `function WaitPending(ATimeoutMs: Int): Boolean; virtual;` |
| `public` | `function FdCount(): Int; virtual;` |

**Mẫu sử dụng (`TReactor`):**
```pascal
uses async.reactor;
var
  Obj: TReactor;
begin
  Obj := TReactor.Create();
  try
    Obj.Add(0, 0, AAToken);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GetReactor(): TReactor;` | `Res := GetReactor();` |
| `function ReactorFdCount(): Int;` | `Res := ReactorFdCount();` |

---

## Unit `async.reactor.poll`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,Classes,async.reactor`

### Cây kế thừa Class
```text
TReactor
  `-- TPollReactor
```

#### record `TPollEntry`

```pascal
  TPollEntry = record
    public Fd: Int;
    public Interest: TIoInterests;
    public Token: Pointer;
    public Armed: Boolean;
    public Serial: Int64;
  end;
```

#### class `TPollReactor`

- **Kế thừa**: `TReactor`

```pascal
  TPollReactor = class(TReactor)
    private FLock: TCriticalSection;
    private FEntries: array of async.reactor.poll.TPollEntry;
    private FCount: Int;
    private FSerial: Int64;
    private FWakeRead: Int;
    private FWakeWrite: Int;
    private FWaiting: Int;
    private function IndexOf(AFd: Int): Int;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Add(AFd: Int; AInterest: TIoInterests; AToken: Pointer); override;
    public procedure Modify(AFd: Int; AInterest: TIoInterests; AToken: Pointer); override;
    public procedure Remove(AFd: Int); override;
    public function Wait(ATimeoutMs: Int; var AReady: TReadyList): Int; override;
    public procedure Wake(); override;
    public function WaitPending(ATimeoutMs: Int): Boolean; override;
    public function FdCount(): Int; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `function IndexOf(AFd: Int): Int;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Add(AFd: Int; AInterest: TIoInterests; AToken: Pointer); override;` |
| `public` | `procedure Modify(AFd: Int; AInterest: TIoInterests; AToken: Pointer); override;` |
| `public` | `procedure Remove(AFd: Int); override;` |
| `public` | `function Wait(ATimeoutMs: Int; var AReady: TReadyList): Int; override;` |
| `public` | `procedure Wake(); override;` |
| `public` | `function WaitPending(ATimeoutMs: Int): Boolean; override;` |
| `public` | `function FdCount(): Int; override;` |

**Mẫu sử dụng (`TPollReactor`):**
```pascal
uses async.reactor.poll;
var
  Obj: TPollReactor;
begin
  Obj := TPollReactor.Create();
  try
    Obj.Add(0, 0, AAToken);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function CreateOsReactor(): TReactor;` | `Res := CreateOsReactor();` |

---

## Unit `async.sync`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 8 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,generics.collections,async.fibers,async.fibers.context`

### Cây kế thừa Class
```text
TObject
  `-- TWaiterQueue
TObject
  `-- TFiberMutex
TObject
  `-- TFiberEvent
TObject
  `-- TFiberWaitGroup
TObject
  `-- TSpawnBox
TObject
  `-- TTaskGroup
TObject
  `-- TChannel<T>
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TSpawnProc = reference to procedure();
```

#### class `TWaiterQueue`

- **Kế thừa**: `TObject`

```pascal
  TWaiterQueue = class
    private FItems: TQueue<async.fibers.TFiberTask>;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Push(ATask: TFiberTask);
    public function Pop(): TFiberTask;
    public function Count(): Int;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Push(ATask: TFiberTask);` |
| `public` | `function Pop(): TFiberTask;` |
| `public` | `function Count(): Int;` |

**Mẫu sử dụng (`TWaiterQueue`):**
```pascal
uses async.sync;
var
  Obj: TWaiterQueue;
begin
  Obj := TWaiterQueue.Create();
  try
    Obj.Push(AATask);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFiberMutex`

- **Kế thừa**: `TObject`

```pascal
  TFiberMutex = class
    private FMtx: array[0..7] of Int64;
    private FHeld: Boolean;
    private FWaiters: TWaiterQueue;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Lock();
    public procedure Unlock();
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Lock();` |
| `public` | `procedure Unlock();` |

**Mẫu sử dụng (`TFiberMutex`):**
```pascal
uses async.sync;
var
  Obj: TFiberMutex;
begin
  Obj := TFiberMutex.Create();
  try
    Obj.Lock();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFiberEvent`

- **Kế thừa**: `TObject`

```pascal
  TFiberEvent = class
    private FMtx: array[0..7] of Int64;
    private FSet: Boolean;
    private FAutoReset: Boolean;
    private FWaiters: TWaiterQueue;
    public constructor Create(AAutoReset: Boolean = <default>);
    public procedure Destroy(); override;
    public procedure Wait();
    public procedure Signal();
    public procedure Reset();
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AAutoReset: Boolean = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Wait();` |
| `public` | `procedure Signal();` |
| `public` | `procedure Reset();` |

**Mẫu sử dụng (`TFiberEvent`):**
```pascal
uses async.sync;
var
  Obj: TFiberEvent;
begin
  Obj := TFiberEvent.Create(True);
  try
    Obj.Wait();
  finally
    Obj.Free();
  end;
end.
```

#### class `TFiberWaitGroup`

- **Kế thừa**: `TObject`

```pascal
  TFiberWaitGroup = class
    private FMtx: array[0..7] of Int64;
    private FCount: Int;
    private FWaiters: TWaiterQueue;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Add(ADelta: Int);
    public procedure Done();
    public procedure Wait();
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Add(ADelta: Int);` |
| `public` | `procedure Done();` |
| `public` | `procedure Wait();` |

**Mẫu sử dụng (`TFiberWaitGroup`):**
```pascal
uses async.sync;
var
  Obj: TFiberWaitGroup;
begin
  Obj := TFiberWaitGroup.Create();
  try
    Obj.Add(0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TSpawnBox`

- **Kế thừa**: `TObject`

```pascal
  TSpawnBox = class
    public Group: TTaskGroup;
    public Proc: TSpawnProc;
  end;
```

**Mẫu sử dụng (`TSpawnBox`):**
```pascal
uses async.sync;
var
  Obj: TSpawnBox;
begin
  Obj := TSpawnBox.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TTaskGroup`

- **Kế thừa**: `TObject`

```pascal
  TTaskGroup = class
    private FMtx: array[0..7] of Int64;
    private FChildren: TList<async.fibers.TFiberTask>;
    private FBoxes: TList<async.sync.TSpawnBox>;
    private FRemaining: Int;
    private FWaiter: TFiberTask;
    private FDeadlineMs: Int64;
    private FDeadlineTask: TFiberTask;
    private FFailed: Boolean;
    private FFailMessage: string;
    private FCancelling: Boolean;
    private procedure ChildFinished(AFailed: Boolean; const AMsg: string);
    private procedure CancelAll();
    public constructor Create(ADeadlineMs: Int64 = <default>);
    public procedure Destroy(); override;
    public function Spawn(AProc: TFiberProc; AArg: Pointer): TFiberTask; overload;
    public function Spawn(AProc: TSpawnProc): TFiberTask; overload;
    public function Wait(): Boolean;
    public property Failed: Boolean read FFailed;
    public property FailMessage: string read FFailMessage;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Failed` | `Boolean` | `read` |
| `FailMessage` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure ChildFinished(AFailed: Boolean; const AMsg: string);` |
| `private` | `procedure CancelAll();` |
| `public` | `constructor Create(ADeadlineMs: Int64 = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Spawn(AProc: TFiberProc; AArg: Pointer): TFiberTask; overload;` |
| `public` | `function Spawn(AProc: TSpawnProc): TFiberTask; overload;` |
| `public` | `function Wait(): Boolean;` |

**Mẫu sử dụng (`TTaskGroup`):**
```pascal
uses async.sync;
var
  Obj: TTaskGroup;
begin
  Obj := TTaskGroup.Create(0);
  try
    { Doc thuoc tinh: Obj.Failed (: Boolean) }
    Res := Obj.Spawn(AAProc, AAArg);
  finally
    Obj.Free();
  end;
end.
```

#### class `TChannel<T>`

- **Kế thừa**: `TObject`

```pascal
  TChannel<T> = class
    private FMtx: array[0..7] of Int64;
    private FBuf: TQueue<T>;
    private FCap: Int;
    private FClosed: Boolean;
    private FSenders: TWaiterQueue;
    private FReceivers: TWaiterQueue;
    public constructor Create(ACapacity: Int = <default>);
    public procedure Destroy(); override;
    public function Send(const AValue: T): Boolean;
    public function Recv(out AValue: T): Boolean;
    public procedure Close();
    public function Count(): Int;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(ACapacity: Int = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Send(const AValue: T): Boolean;` |
| `public` | `function Recv(out AValue: T): Boolean;` |
| `public` | `procedure Close();` |
| `public` | `function Count(): Int;` |

**Mẫu sử dụng (`TChannel<T>`):**
```pascal
uses async.sync;
var
  Obj: TChannel<T>;
begin
  Obj := TChannel<T>.Create(0);
  try
    Res := Obj.Send(AAValue);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `blaise.testing`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 16 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4
- **Uses**: `Classes,Generics.Collections,SysUtils`

### Cây kế thừa Class
```text
TObject
  `-- TTestResult
TObject
  `-- TTest
      `-- TAssert
          `-- TTestCase
TCustomAttribute
  `-- ThreadedAttribute
TCustomAttribute
  `-- TestCaseAttribute
TCustomAttribute
  `-- IgnoreAttribute
TCustomAttribute
  `-- CategoryAttribute
TCustomAttribute
  `-- RetryAttribute
TObject
  `-- EAssertionFailed
TObject
  `-- EIgnoredTest
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRunMethod = procedure() of object;
  TCaseMethod = procedure(A1: UInt; A2: UInt; A3: UInt; A4: UInt; A5: UInt) of object;
  TAssertProc = reference to procedure();
  TTestCaseClass = class of TTestCase;
```

#### record `TTestOutcome`

```pascal
  TTestOutcome = record
    public Suite: string;
    public Test: string;
    public Outcome: string;
    public Message: string;
  end;
```

#### class `TTestResult`

- **Kế thừa**: `TObject`

```pascal
  TTestResult = class(TObject)
    private FNumberOfTests: Int;
    private FNumberOfFailures: Int;
    private FNumberOfErrors: Int;
    private FNumberOfIgnored: Int;
    private FFailureList: TList<String>;
    private FErrorList: TList<String>;
    private FVerbose: Boolean;
    private FCurrentClassName: string;
    private FCurrentTestName: string;
    private FCurrentMessage: string;
    private FLastOutcome: TTestOutcome;
    private FJsonOutput: Boolean;
    public constructor Create();
    public procedure StartTest(AClassName: string; ATestName: string);
    public procedure EndTest(AOutcome: string);
    public procedure AddFailure(AName: string; AMessage: string);
    public procedure AddError(AName: string; AMessage: string);
    public procedure AddIgnored(AName: string; AMessage: string);
    public procedure MergeFrom(ASource: TTestResult);
    public function Summary(): string;
    public property NumberOfTests: Int read FNumberOfTests;
    public property NumberOfFailures: Int read FNumberOfFailures;
    public property NumberOfErrors: Int read FNumberOfErrors;
    public property NumberOfIgnored: Int read FNumberOfIgnored;
    public property Failures: TList<String> read FFailureList;
    public property Errors: TList<String> read FErrorList;
    public property Verbose: Boolean read FVerbose write FVerbose;
    public property LastOutcome: TTestOutcome read FLastOutcome;
    public property JsonOutput: Boolean read FJsonOutput write FJsonOutput;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `NumberOfTests` | `Int` | `read` |
| `NumberOfFailures` | `Int` | `read` |
| `NumberOfErrors` | `Int` | `read` |
| `NumberOfIgnored` | `Int` | `read` |
| `Failures` | `TList<String>` | `read` |
| `Errors` | `TList<String>` | `read` |
| `Verbose` | `Boolean` | `read / write` |
| `LastOutcome` | `TTestOutcome` | `read` |
| `JsonOutput` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure StartTest(AClassName: string; ATestName: string);` |
| `public` | `procedure EndTest(AOutcome: string);` |
| `public` | `procedure AddFailure(AName: string; AMessage: string);` |
| `public` | `procedure AddError(AName: string; AMessage: string);` |
| `public` | `procedure AddIgnored(AName: string; AMessage: string);` |
| `public` | `procedure MergeFrom(ASource: TTestResult);` |
| `public` | `function Summary(): string;` |

**Mẫu sử dụng (`TTestResult`):**
```pascal
uses blaise.testing;
var
  Obj: TTestResult;
begin
  Obj := TTestResult.Create();
  try
    Obj.Verbose := True;
    Obj.StartTest('...', '...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TTest`

- **Kế thừa**: `TObject`

```pascal
  TTest = class(TObject)
    public procedure Run(AResult: TTestResult); virtual;
    public function CountTestCases(): Int; virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Run(AResult: TTestResult); virtual;` |
| `public` | `function CountTestCases(): Int; virtual;` |

**Mẫu sử dụng (`TTest`):**
```pascal
uses blaise.testing;
var
  Obj: TTest;
begin
  Obj := TTest.Create();
  try
    Obj.Run(AAResult);
  finally
    Obj.Free();
  end;
end.
```

#### class `TAssert`

- **Kế thừa**: `TTest`

```pascal
  TAssert = class(TTest)
    public procedure AssertTrue(AMsg: string; ACondition: Boolean); overload;
    public procedure AssertTrue(ACondition: Boolean); overload;
    public procedure AssertFalse(AMsg: string; ACondition: Boolean); overload;
    public procedure AssertFalse(ACondition: Boolean); overload;
    public procedure AssertEquals(AMsg: string; AExpected: Int32; AActual: Int32); overload;
    public procedure AssertEquals(AExpected: Int32; AActual: Int32); overload;
    public procedure AssertEquals(AMsg: string; AExpected: Int64; AActual: Int64); overload;
    public procedure AssertEquals(AExpected: Int64; AActual: Int64); overload;
    public procedure AssertEquals(AMsg: string; AExpected: string; AActual: string); overload;
    public procedure AssertEquals(AExpected: string; AActual: string); overload;
    public procedure AssertEquals(AMsg: string; AExpected: Pointer; AActual: Pointer); overload;
    public procedure AssertEquals(AExpected: Pointer; AActual: Pointer); overload;
    public procedure AssertEquals(AMsg: string; AExpected: Boolean; AActual: Boolean); overload;
    public procedure AssertEquals(AExpected: Boolean; AActual: Boolean); overload;
    public procedure AssertEquals(AMsg: string; AExpected: Float64; AActual: Float64; ADelta: Float64); overload;
    public procedure AssertEquals(AExpected: Float64; AActual: Float64; ADelta: Float64); overload;
    public procedure AssertNotEquals(AMsg: string; AExpected: Int32; AActual: Int32); overload;
    public procedure AssertNotEquals(AExpected: Int32; AActual: Int32); overload;
    public procedure AssertNotEquals(AMsg: string; AExpected: Int64; AActual: Int64); overload;
    public procedure AssertNotEquals(AExpected: Int64; AActual: Int64); overload;
    public procedure AssertNotEquals(AMsg: string; AExpected: string; AActual: string); overload;
    public procedure AssertNotEquals(AExpected: string; AActual: string); overload;
    public procedure AssertNotEquals(AMsg: string; AExpected: Boolean; AActual: Boolean); overload;
    public procedure AssertNotEquals(AExpected: Boolean; AActual: Boolean); overload;
    public procedure AssertNotEquals(AMsg: string; AExpected: Pointer; AActual: Pointer); overload;
    public procedure AssertNotEquals(AExpected: Pointer; AActual: Pointer); overload;
    public procedure AssertNotNull(AMsg: string; AObject: TObject); overload;
    public procedure AssertNotNull(AObject: TObject); overload;
    public procedure AssertNull(AMsg: string; AObject: TObject); overload;
    public procedure AssertNull(AObject: TObject); overload;
    public procedure AssertNotNil(AMsg: string; APtr: Pointer); overload;
    public procedure AssertNotNil(APtr: Pointer); overload;
    public procedure AssertSame(AMsg: string; AExpected: TObject; AActual: TObject); overload;
    public procedure AssertSame(AExpected: TObject; AActual: TObject); overload;
    public procedure AssertContains(AMsg: string; const ASubstring: string; const AHaystack: string); overload;
    public procedure AssertContains(const ASubstring: string; const AHaystack: string); overload;
    public procedure AssertRaises(AMsg: string; AExpectedClassName: string; AProc: TAssertProc); overload;
    public procedure AssertRaises(AExpectedClassName: string; AProc: TAssertProc); overload;
    public procedure AssertNotRaises(AMsg: string; AProc: TAssertProc); overload;
    public procedure AssertNotRaises(AProc: TAssertProc); overload;
    public procedure Fail(AMsg: string);
    public procedure Ignore(AMsg: string);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure AssertTrue(AMsg: string; ACondition: Boolean); overload;` |
| `public` | `procedure AssertTrue(ACondition: Boolean); overload;` |
| `public` | `procedure AssertFalse(AMsg: string; ACondition: Boolean); overload;` |
| `public` | `procedure AssertFalse(ACondition: Boolean); overload;` |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Int32; AActual: Int32); overload;` |
| `public` | `procedure AssertEquals(AExpected: Int32; AActual: Int32); overload;` |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Int64; AActual: Int64); overload;` |
| `public` | `procedure AssertEquals(AExpected: Int64; AActual: Int64); overload;` |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: string; AActual: string); overload;` |
| `public` | `procedure AssertEquals(AExpected: string; AActual: string); overload;` |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Pointer; AActual: Pointer); overload;` |
| `public` | `procedure AssertEquals(AExpected: Pointer; AActual: Pointer); overload;` |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Boolean; AActual: Boolean); overload;` |
| `public` | `procedure AssertEquals(AExpected: Boolean; AActual: Boolean); overload;` |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Float64; AActual: Float64; ADelta: Float64); overload;` |
| `public` | `procedure AssertEquals(AExpected: Float64; AActual: Float64; ADelta: Float64); overload;` |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Int32; AActual: Int32); overload;` |
| `public` | `procedure AssertNotEquals(AExpected: Int32; AActual: Int32); overload;` |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Int64; AActual: Int64); overload;` |
| `public` | `procedure AssertNotEquals(AExpected: Int64; AActual: Int64); overload;` |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: string; AActual: string); overload;` |
| `public` | `procedure AssertNotEquals(AExpected: string; AActual: string); overload;` |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Boolean; AActual: Boolean); overload;` |
| `public` | `procedure AssertNotEquals(AExpected: Boolean; AActual: Boolean); overload;` |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Pointer; AActual: Pointer); overload;` |
| `public` | `procedure AssertNotEquals(AExpected: Pointer; AActual: Pointer); overload;` |
| `public` | `procedure AssertNotNull(AMsg: string; AObject: TObject); overload;` |
| `public` | `procedure AssertNotNull(AObject: TObject); overload;` |
| `public` | `procedure AssertNull(AMsg: string; AObject: TObject); overload;` |
| `public` | `procedure AssertNull(AObject: TObject); overload;` |
| `public` | `procedure AssertNotNil(AMsg: string; APtr: Pointer); overload;` |
| `public` | `procedure AssertNotNil(APtr: Pointer); overload;` |
| `public` | `procedure AssertSame(AMsg: string; AExpected: TObject; AActual: TObject); overload;` |
| `public` | `procedure AssertSame(AExpected: TObject; AActual: TObject); overload;` |
| `public` | `procedure AssertContains(AMsg: string; const ASubstring: string; const AHaystack: string); overload;` |
| `public` | `procedure AssertContains(const ASubstring: string; const AHaystack: string); overload;` |
| `public` | `procedure AssertRaises(AMsg: string; AExpectedClassName: string; AProc: TAssertProc); overload;` |
| `public` | `procedure AssertRaises(AExpectedClassName: string; AProc: TAssertProc); overload;` |
| `public` | `procedure AssertNotRaises(AMsg: string; AProc: TAssertProc); overload;` |
| `public` | `procedure AssertNotRaises(AProc: TAssertProc); overload;` |
| `public` | `procedure Fail(AMsg: string);` |
| `public` | `procedure Ignore(AMsg: string);` |

**Mẫu sử dụng (`TAssert`):**
```pascal
uses blaise.testing;
var
  Obj: TAssert;
begin
  Obj := TAssert.Create();
  try
    Obj.AssertTrue('...', True);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTestCase`

- **Kế thừa**: `TAssert`

```pascal
  TTestCase = class(TAssert)
    private FName: string;
    private FClassName: string;
    private FCaseName: string;
    private FCaseArgs: string;
    private FCaseSig: string;
    protected procedure SetUp(); virtual;
    protected procedure TearDown(); virtual;
    public constructor Create(AName: string);
    public procedure SetClassName(AClassName: string);
    public procedure SetCase(ACaseName: string; ACaseArgs: string; ACaseSig: string);
    public function DisplayName(): string;
    public procedure RunTest(); virtual;
    public procedure Run(AResult: TTestResult); override;
    public function CountTestCases(): Int; override;
    public property TestName: string read FName;
    public property ClassName: string read FClassName;
    public property CaseName: string read FCaseName;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `TestName` | `string` | `read` |
| `ClassName` | `string` | `read` |
| `CaseName` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure SetUp(); virtual;` |
| `protected` | `procedure TearDown(); virtual;` |
| `public` | `constructor Create(AName: string);` |
| `public` | `procedure SetClassName(AClassName: string);` |
| `public` | `procedure SetCase(ACaseName: string; ACaseArgs: string; ACaseSig: string);` |
| `public` | `function DisplayName(): string;` |
| `public` | `procedure RunTest(); virtual;` |
| `public` | `procedure Run(AResult: TTestResult); override;` |
| `public` | `function CountTestCases(): Int; override;` |

**Mẫu sử dụng (`TTestCase`):**
```pascal
uses blaise.testing;
var
  Obj: TTestCase;
begin
  Obj := TTestCase.Create('...');
  try
    { Doc thuoc tinh: Obj.TestName (: string) }
    Obj.SetClassName('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `ThreadedAttribute`

- **Kế thừa**: `TCustomAttribute`

```pascal
  ThreadedAttribute = class(TCustomAttribute)
  end;
```

**Mẫu sử dụng (`ThreadedAttribute`):**
```pascal
uses blaise.testing;
var
  Obj: ThreadedAttribute;
begin
  Obj := ThreadedAttribute.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TestCaseAttribute`

- **Kế thừa**: `TCustomAttribute`

```pascal
  TestCaseAttribute = class(TCustomAttribute)
    private FName: string;
    private FArgs: string;
    public constructor Create(AName: string); overload;
    public constructor Create(AName: string; AArgs: string); overload;
    public property Name: string read FName;
    public property Args: string read FArgs;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Name` | `string` | `read` |
| `Args` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AName: string); overload;` |
| `public` | `constructor Create(AName: string; AArgs: string); overload;` |

**Mẫu sử dụng (`TestCaseAttribute`):**
```pascal
uses blaise.testing;
var
  Obj: TestCaseAttribute;
begin
  Obj := TestCaseAttribute.Create('...', '...');
  try
    { Doc thuoc tinh: Obj.Name (: string) }
  finally
    Obj.Free();
  end;
end.
```

#### class `IgnoreAttribute`

- **Kế thừa**: `TCustomAttribute`

```pascal
  IgnoreAttribute = class(TCustomAttribute)
    private FReason: string;
    public constructor Create(AReason: string);
    public property Reason: string read FReason;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Reason` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AReason: string);` |

**Mẫu sử dụng (`IgnoreAttribute`):**
```pascal
uses blaise.testing;
var
  Obj: IgnoreAttribute;
begin
  Obj := IgnoreAttribute.Create('...');
  try
    { Doc thuoc tinh: Obj.Reason (: string) }
  finally
    Obj.Free();
  end;
end.
```

#### class `CategoryAttribute`

- **Kế thừa**: `TCustomAttribute`

```pascal
  CategoryAttribute = class(TCustomAttribute)
    private FName: string;
    public constructor Create(AName: string);
    public property Name: string read FName;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Name` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AName: string);` |

**Mẫu sử dụng (`CategoryAttribute`):**
```pascal
uses blaise.testing;
var
  Obj: CategoryAttribute;
begin
  Obj := CategoryAttribute.Create('...');
  try
    { Doc thuoc tinh: Obj.Name (: string) }
  finally
    Obj.Free();
  end;
end.
```

#### class `RetryAttribute`

- **Kế thừa**: `TCustomAttribute`

```pascal
  RetryAttribute = class(TCustomAttribute)
    private FCount: Int;
    public constructor Create(ACount: Int);
    public property Count: Int read FCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(ACount: Int);` |

**Mẫu sử dụng (`RetryAttribute`):**
```pascal
uses blaise.testing;
var
  Obj: RetryAttribute;
begin
  Obj := RetryAttribute.Create(0);
  try
    { Doc thuoc tinh: Obj.Count (: Int) }
  finally
    Obj.Free();
  end;
end.
```

#### class `EAssertionFailed`

- **Kế thừa**: `TObject`

```pascal
  EAssertionFailed = class(TObject)
    private FMessage: string;
    public constructor Create(AMessage: string);
    public function ToString(): string; override;
    public property Message: string read FMessage;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Message` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AMessage: string);` |
| `public` | `function ToString(): string; override;` |

**Mẫu sử dụng (`EAssertionFailed`):**
```pascal
uses blaise.testing;
var
  Obj: EAssertionFailed;
begin
  Obj := EAssertionFailed.Create('...');
  try
    { Doc thuoc tinh: Obj.Message (: string) }
    Res := Obj.ToString();
  finally
    Obj.Free();
  end;
end.
```

#### class `EIgnoredTest`

- **Kế thừa**: `TObject`

```pascal
  EIgnoredTest = class(TObject)
    private FMessage: string;
    public constructor Create(AMessage: string);
    public property Message: string read FMessage;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Message` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AMessage: string);` |

**Mẫu sử dụng (`EIgnoredTest`):**
```pascal
uses blaise.testing;
var
  Obj: EIgnoredTest;
begin
  Obj := EIgnoredTest.Create('...');
  try
    { Doc thuoc tinh: Obj.Message (: string) }
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function TestOutcomeJson(const AOutcome: TTestOutcome): string;` | `Res := TestOutcomeJson(AAOutcome);` |
| `procedure RegisterTest(ATestClass: TTestCaseClass);` | `RegisterTest(AATestClass);` |
| `function GetRegisteredTestCount(): Int;` | `Res := GetRegisteredTestCount();` |
| `function GetRegisteredTest(AIndex: Int): TTestCaseClass;` | `Res := GetRegisteredTest(0);` |

---

## Unit `blaise.testing.runner.text`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 11
- **Uses**: `blaise.testing,Classes,Generics.Collections,SysUtils,Process`

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRunnerArgsResult = (raRun, raHelp, raError);
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function RunRegisteredTests(): TTestResult;` | `Res := RunRegisteredTests();` |
| `procedure PrintSummary(AResult: TTestResult);` | `PrintSummary(AAResult);` |
| `function RunAll(): Int;` | `Res := RunAll();` |
| `procedure SplitSuiteSpec(const ASpec: string; out ASuite: string; out AMethod: string);` | `SplitSuiteSpec('...', OutASuite, OutAMethod);` |
| `procedure AppendSuiteFilter(AFilters: TList<String>; const ASpec: string);` | `AppendSuiteFilter(AAFilters, '...');` |
| `function MatchesFilters(AFilters: TList<String>; const ASuite: string; const AMethod: string): Boolean;` | `Res := MatchesFilters(AAFilters, '...', '...');` |
| `procedure ParseSubprocessOutput(const AOutput: string; AResult: TTestResult);` | `ParseSubprocessOutput('...', AAResult);` |
| `function ParseRunnerArgs(AArgs: TList<String>; AFilters: TList<String>; out AVerbose: Boolean; out AExclCategory: string; out AError: string): TRunnerArgsResult;` | `Res := ParseRunnerArgs(AAArgs, AAFilters, OutAVerbose, OutAExclCategory, OutAError);` |
| `function ParseRunnerArgs(AArgs: TList<String>; AFilters: TList<String>; out AVerbose: Boolean; out AExclCategory: string; out AJson: Boolean; out AError: string): TRunnerArgsResult;` | `Res := ParseRunnerArgs(AAArgs, AAFilters, OutAVerbose, OutAExclCategory, OutAJson, OutAError);` |
| `procedure ParseSubprocessJson(const AOutput: string; AResult: TTestResult);` | `ParseSubprocessJson('...', AAResult);` |
| `function RunnerUsage(const AProgName: string): string;` | `Res := RunnerUsage('...');` |

---

## Unit `Classes`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 1 | **Vars**: 0 | **Routines**: 2
- **Uses**: `runtime.arc,runtime.thread,StrUtils`

### Cây kế thừa Class
```text
TObject
  `-- TComponent
TObject
  `-- TCriticalSection
TObject
  `-- TEvent
TObject
  `-- TThread
TObject
  `-- TStringListEnumerator
TObject
  `-- TStringList
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `INFINITE` | `4294967295` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDuplicates = (dupAccept, dupIgnore, dupError);
  TStringListSortCompare = function(const A: string; const B: string): Int32;
  TWaitResult = (wrSignaled, wrTimeout, wrAbandoned, wrError);
  TThreadProc = procedure(Arg: Pointer);
```

#### class `TComponent`

- **Kế thừa**: `TObject`

```pascal
  TComponent = class
    private FName: string;
    private FOwner: TComponent;
    private FChildren: ^Pointer;
    private FChildCap: Int;
    private FChildCnt: Int;
    private procedure GrowChildren();
    private procedure AddComponent(AComp: TComponent);
    private procedure RemoveComponent(AComp: TComponent);
    private function GetComponent(AIndex: Int): TComponent;
    public constructor Create(AOwner: TComponent);
    public procedure Destroy(); override;
    public property Name: string read FName write FName;
    public property Owner: TComponent read FOwner;
    public property ComponentCount: Int read FChildCnt;
    public property Components[Index: Int]: TComponent read GetComponent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Name` | `string` | `read / write` |
| `Owner` | `TComponent` | `read` |
| `ComponentCount` | `Int` | `read` |
| `Components` | `TComponent` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure GrowChildren();` |
| `private` | `procedure AddComponent(AComp: TComponent);` |
| `private` | `procedure RemoveComponent(AComp: TComponent);` |
| `private` | `function GetComponent(AIndex: Int): TComponent;` |
| `public` | `constructor Create(AOwner: TComponent);` |
| `public` | `procedure Destroy(); override;` |

**Mẫu sử dụng (`TComponent`):**
```pascal
uses Classes;
var
  Obj: TComponent;
begin
  Obj := TComponent.Create(AAOwner);
  try
    Obj.Name := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TCriticalSection`

- **Kế thừa**: `TObject`

```pascal
  TCriticalSection = class
    private FMutexBuf: array[0..7] of Int64;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Enter();
    public procedure Leave();
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Enter();` |
| `public` | `procedure Leave();` |

**Mẫu sử dụng (`TCriticalSection`):**
```pascal
uses Classes;
var
  Obj: TCriticalSection;
begin
  Obj := TCriticalSection.Create();
  try
    Obj.Enter();
  finally
    Obj.Free();
  end;
end.
```

#### class `TEvent`

- **Kế thừa**: `TObject`

```pascal
  TEvent = class
    private FLock: TCriticalSection;
    private FManualReset: Boolean;
    private FSignalled: Boolean;
    private FGeneration: Int32;
    public constructor Create(AManualReset: Boolean; AInitialState: Boolean);
    public procedure SetEvent();
    public procedure ResetEvent();
    public function WaitFor(ATimeout: UInt32): TWaitResult;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AManualReset: Boolean; AInitialState: Boolean);` |
| `public` | `procedure SetEvent();` |
| `public` | `procedure ResetEvent();` |
| `public` | `function WaitFor(ATimeout: UInt32): TWaitResult;` |

**Mẫu sử dụng (`TEvent`):**
```pascal
uses Classes;
var
  Obj: TEvent;
begin
  Obj := TEvent.Create(True, True);
  try
    Obj.SetEvent();
  finally
    Obj.Free();
  end;
end.
```

#### class `TThread`

- **Kế thừa**: `TObject`

```pascal
  TThread = class
    private FHandle: Int64;
    private FFinished: Boolean;
    private FTerminated: Boolean;
    private FFreeOnTerminate: Boolean;
    private FStartWhenConstructed: Boolean;
    private procedure Run();
    private procedure SetFreeOnTerminate(AValue: Boolean);
    protected procedure Execute(); virtual;
    public constructor Create(ACreateSuspended: Boolean);
    public procedure AfterConstruction(); override;
    public procedure Destroy(); override;
    public procedure Start();
    public procedure Terminate();
    public procedure WaitFor();
    public property Finished: Boolean read FFinished;
    public property Terminated: Boolean read FTerminated;
    public property FreeOnTerminate: Boolean read FFreeOnTerminate write SetFreeOnTerminate;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Finished` | `Boolean` | `read` |
| `Terminated` | `Boolean` | `read` |
| `FreeOnTerminate` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Run();` |
| `private` | `procedure SetFreeOnTerminate(AValue: Boolean);` |
| `protected` | `procedure Execute(); virtual;` |
| `public` | `constructor Create(ACreateSuspended: Boolean);` |
| `public` | `procedure AfterConstruction(); override;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Start();` |
| `public` | `procedure Terminate();` |
| `public` | `procedure WaitFor();` |

**Mẫu sử dụng (`TThread`):**
```pascal
uses Classes;
var
  Obj: TThread;
begin
  Obj := TThread.Create(True);
  try
    Obj.FreeOnTerminate := True;
    Obj.AfterConstruction();
  finally
    Obj.Free();
  end;
end.
```

#### class `TStringListEnumerator`

- **Kế thừa**: `TObject`

```pascal
  TStringListEnumerator = class
    public FList: TStringList;
    public FIndex: Int;
    public constructor Create(AList: TStringList);
    public function MoveNext(): Boolean;
    public function GetCurrent(): string;
    public property Current: string read GetCurrent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Current` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AList: TStringList);` |
| `public` | `function MoveNext(): Boolean;` |
| `public` | `function GetCurrent(): string;` |

**Mẫu sử dụng (`TStringListEnumerator`):**
```pascal
uses Classes;
var
  Obj: TStringListEnumerator;
begin
  Obj := TStringListEnumerator.Create(AAList);
  try
    { Doc thuoc tinh: Obj.Current (: string) }
    Res := Obj.MoveNext();
  finally
    Obj.Free();
  end;
end.
```

#### class `TStringList`

- **Kế thừa**: `TObject`

```pascal
  TStringList = class
    public FStrings: ^string;
    public FObjects: ^Pointer;
    public FCount: Int;
    public FCapacity: Int;
    public FCaseSensitive: Boolean;
    public FSorted: Boolean;
    public FDuplicates: TDuplicates;
    public FHashSlots: ^Int;
    public FHashCap: Int;
    public FHashUsed: Int;
    public procedure Grow();
    public function Compare(const S1: string; const S2: string): Int32;
    public function FindSorted(const S: string; var Idx: Int): Boolean;
    public function HashOf(const S: string): Int32;
    public function KeyEquals(const S1: string; const S2: string): Boolean;
    public procedure HashInvalidate();
    public procedure HashInsertIdx(AIdx: Int);
    public procedure HashRebuild();
    public procedure SetSorted(AValue: Boolean);
    public procedure SetCaseSensitive(AValue: Boolean);
    public constructor Create();
    public procedure Destroy(); override;
    public function Add(S: string): Int;
    public procedure AddObject(S: string; AObject: Pointer);
    public function Find(const S: string; var Index: Int): Boolean;
    public function IndexOf(const S: string): Int;
    public function Get(AIndex: Int): string;
    public procedure Put(AIndex: Int; S: string);
    public function GetObject(AIndex: Int): Pointer;
    public procedure SetObject(AIndex: Int; AObject: Pointer);
    public procedure Delete(AIndex: Int);
    public procedure Clear();
    public procedure Insert(AIndex: Int; S: string);
    public procedure AddStrings(ASource: TStringList);
    public function GetText(): string;
    public procedure SetText(AText: string);
    public procedure LoadFromFile(APath: string);
    public procedure SaveToFile(APath: string);
    public function GetEnumerator(): TStringListEnumerator;
    public procedure CustomSort(ACompare: TStringListSortCompare);
    public procedure Sort();
    public function GetCommaText(): string;
    public procedure SetCommaText(const S: string);
    public property Count: Int read FCount;
    public property CaseSensitive: Boolean read FCaseSensitive write SetCaseSensitive;
    public property Sorted: Boolean read FSorted write SetSorted;
    public property Duplicates: TDuplicates read FDuplicates write FDuplicates;
    public property Text: string read GetText write SetText;
    public property CommaText: string read GetCommaText write SetCommaText;
    public property Strings[Index: Int]: string read Get write Put; default;
    public property Objects[Index: Int]: Pointer read GetObject write SetObject;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |
| `CaseSensitive` | `Boolean` | `read / write` |
| `Sorted` | `Boolean` | `read / write` |
| `Duplicates` | `TDuplicates` | `read / write` |
| `Text` | `string` | `read / write` |
| `CommaText` | `string` | `read / write` |
| `Strings` | `string` | `read / write` |
| `Objects` | `Pointer` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `function Compare(const S1: string; const S2: string): Int32;` |
| `public` | `function FindSorted(const S: string; var Idx: Int): Boolean;` |
| `public` | `function HashOf(const S: string): Int32;` |
| `public` | `function KeyEquals(const S1: string; const S2: string): Boolean;` |
| `public` | `procedure HashInvalidate();` |
| `public` | `procedure HashInsertIdx(AIdx: Int);` |
| `public` | `procedure HashRebuild();` |
| `public` | `procedure SetSorted(AValue: Boolean);` |
| `public` | `procedure SetCaseSensitive(AValue: Boolean);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Add(S: string): Int;` |
| `public` | `procedure AddObject(S: string; AObject: Pointer);` |
| `public` | `function Find(const S: string; var Index: Int): Boolean;` |
| `public` | `function IndexOf(const S: string): Int;` |
| `public` | `function Get(AIndex: Int): string;` |
| `public` | `procedure Put(AIndex: Int; S: string);` |
| `public` | `function GetObject(AIndex: Int): Pointer;` |
| `public` | `procedure SetObject(AIndex: Int; AObject: Pointer);` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `procedure Clear();` |
| `public` | `procedure Insert(AIndex: Int; S: string);` |
| `public` | `procedure AddStrings(ASource: TStringList);` |
| `public` | `function GetText(): string;` |
| `public` | `procedure SetText(AText: string);` |
| `public` | `procedure LoadFromFile(APath: string);` |
| `public` | `procedure SaveToFile(APath: string);` |
| `public` | `function GetEnumerator(): TStringListEnumerator;` |
| `public` | `procedure CustomSort(ACompare: TStringListSortCompare);` |
| `public` | `procedure Sort();` |
| `public` | `function GetCommaText(): string;` |
| `public` | `procedure SetCommaText(const S: string);` |

**Mẫu sử dụng (`TStringList`):**
```pascal
uses Classes;
var
  Obj: TStringList;
begin
  Obj := TStringList.Create();
  try
    Obj.CaseSensitive := True;
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure SplitIntoList(const S: string; ASep: Int; AList: TStringList);` | `SplitIntoList('...', 0, AAList);` |
| `procedure SplitLinesIntoList(const S: string; AList: TStringList);` | `SplitLinesIntoList('...', AAList);` |

---

## Unit `ClassicPascalTypes`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 34 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  Integer = Int32;
  Cardinal = UInt32;
  SmallInt = Int16;
  Word = UInt16;
  QWord = UInt64;
  PtrUInt = UInt;
  Single = Float32;
  Double = Float64;
  ShortInt = Int8;
  LongInt = Int32;
  LongWord = UInt32;
  NativeInt = Int;
  NativeUInt = UInt;
  PtrInt = Int;
  Real = Float64;
  Extended = Float64;
  Comp = Int64;
  PInteger = ^Integer;
  PCardinal = ^Cardinal;
  PSmallInt = ^SmallInt;
  PWord = ^Word;
  PQWord = ^QWord;
  PPtrUInt = ^PtrUInt;
  PSingle = ^Single;
  PDouble = ^Double;
  PShortInt = ^ShortInt;
  PLongInt = ^LongInt;
  PLongWord = ^LongWord;
  PNativeInt = ^NativeInt;
  PNativeUInt = ^NativeUInt;
  PPtrInt = ^PtrInt;
  PReal = ^Real;
  PExtended = ^Extended;
  PComp = ^Comp;
```

---

## Unit `CLI.Args`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `Classes`

### Cây kế thừa Class
```text
TObject
  `-- TArgParser
```

#### record `TArgSpec`

```pascal
  TArgSpec = record
    public LongName: string;
    public ShortName: string;
    public ExpectsValue: Boolean;
    public HelpText: string;
    public DefaultValue: string;
  end;
```

#### class `TArgParser`

- **Kế thừa**: `TObject`

```pascal
  TArgParser = class
    private FSpecs: array of CLI.Args.TArgSpec;
    private FOptNames: TStringList;
    private FOptVals: TStringList;
    private FFlags: TStringList;
    private FPositionals: TStringList;
    private FProgramName: string;
    private FProgramDesc: string;
    private FHelpRequested: Boolean;
    private function FindSpecByLong(const ALong: string): Int;
    private function FindSpecByShort(const AShort: string): Int;
    private procedure SetOpt(const AName: string; const AVal: string);
    private procedure SetFlag(const AName: string);
    public constructor Create(const AProgramName: string = <default>; const ADesc: string = <default>);
    public procedure Destroy(); override;
    public procedure AddFlag(const ALongName: string; const AShortName: string; const AHelpText: string);
    public procedure AddOption(const ALongName: string; const AShortName: string; const AHelpText: string; const ADefaultValue: string = <default>);
    public procedure ParseStrings(AArgs: TStringList);
    public procedure ParseProcessArgs();
    public function HasFlag(const AName: string): Boolean;
    public function GetOption(const AName: string; const ADefault: string = <default>): string;
    public function GetIntOption(const AName: string; ADefault: Int64 = <default>): Int64;
    public function PositionalCount(): Int;
    public function Positional(AIndex: Int): string;
    public function Subcommand(): string;
    public function FormatHelp(): string;
    public property HelpRequested: Boolean read FHelpRequested;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `HelpRequested` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function FindSpecByLong(const ALong: string): Int;` |
| `private` | `function FindSpecByShort(const AShort: string): Int;` |
| `private` | `procedure SetOpt(const AName: string; const AVal: string);` |
| `private` | `procedure SetFlag(const AName: string);` |
| `public` | `constructor Create(const AProgramName: string = <default>; const ADesc: string = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure AddFlag(const ALongName: string; const AShortName: string; const AHelpText: string);` |
| `public` | `procedure AddOption(const ALongName: string; const AShortName: string; const AHelpText: string; const ADefaultValue: string = <default>);` |
| `public` | `procedure ParseStrings(AArgs: TStringList);` |
| `public` | `procedure ParseProcessArgs();` |
| `public` | `function HasFlag(const AName: string): Boolean;` |
| `public` | `function GetOption(const AName: string; const ADefault: string = <default>): string;` |
| `public` | `function GetIntOption(const AName: string; ADefault: Int64 = <default>): Int64;` |
| `public` | `function PositionalCount(): Int;` |
| `public` | `function Positional(AIndex: Int): string;` |
| `public` | `function Subcommand(): string;` |
| `public` | `function FormatHelp(): string;` |

**Mẫu sử dụng (`TArgParser`):**
```pascal
uses CLI.Args;
var
  Obj: TArgParser;
begin
  Obj := TArgParser.Create('...', '...');
  try
    { Doc thuoc tinh: Obj.HelpRequested (: Boolean) }
    Obj.AddFlag('...', '...', '...');
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Compression.Checksums`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function Crc32(const AData: string): UInt32;` | `Res := Crc32('...');` |
| `function Crc32Update(ACrc: UInt32; const AData: string): UInt32;` | `Res := Crc32Update(0, '...');` |
| `function Crc32UpdateBuf(ACrc: UInt32; ABuf: Pointer; ACount: Int): UInt32;` | `Res := Crc32UpdateBuf(0, AABuf, 0);` |
| `function Adler32(const AData: string): UInt32;` | `Res := Adler32('...');` |
| `function Adler32Update(AAdler: UInt32; const AData: string): UInt32;` | `Res := Adler32Update(0, '...');` |
| `function Adler32UpdateBuf(AAdler: UInt32; ABuf: Pointer; ACount: Int): UInt32;` | `Res := Adler32UpdateBuf(0, AABuf, 0);` |

---

## Unit `Compression.Deflate`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- ECompressionError
```

#### class `ECompressionError`

- **Kế thừa**: `Exception`

```pascal
  ECompressionError = class(Exception)
  end;
```

**Mẫu sử dụng (`ECompressionError`):**
```pascal
uses Compression.Deflate;
var
  Obj: ECompressionError;
begin
  Obj := ECompressionError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function Deflate(const AData: string; ALevel: Int = <default>): string;` | `Res := Deflate('...', 0);` |
| `function Inflate(const AData: string): string;` | `Res := Inflate('...');` |
| `function InflateAt(const AData: string; AStart: Int; out AEnd: Int): string;` | `Res := InflateAt('...', 0, OutAEnd);` |
| `function ZlibCompress(const AData: string; ALevel: Int = <default>): string;` | `Res := ZlibCompress('...', 0);` |
| `function ZlibDecompress(const AData: string): string;` | `Res := ZlibDecompress('...');` |

---

## Unit `Compression.Gzip`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4
- **Uses**: `Compression.Deflate`

#### record `TGzipHeader`

```pascal
  TGzipHeader = record
    public FileName: string;
    public Comment: string;
    public Extra: string;
    public ModTime: Int64;
    public OS: Int;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GzipCompress(const AData: string; ALevel: Int = <default>; const AFileName: string = <default>; AModTime: Int64 = <default>): string;` | `Res := GzipCompress('...', 0, '...', 0);` |
| `function GzipDecompress(const AData: string): string;` | `Res := GzipDecompress('...');` |
| `function GzipDecompress(const AData: string; out AHeader: TGzipHeader): string;` | `Res := GzipDecompress('...', OutAHeader);` |
| `function IsGzip(const AData: string): Boolean;` | `Res := IsGzip('...');` |

---

## Unit `Compression.Zip`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 2 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,Generics.Collections,DateUtils,Streams,Compression.Deflate`

### Cây kế thừa Class
```text
ECompressionError
  `-- EZipError
      `-- EZipUnsupported
TObject
  `-- TZipEntry
TObject
  `-- TZipReader
TObject
  `-- TZipWriter
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `ZIP_STORED` | `0` |
| `ZIP_DEFLATED` | `8` |

#### class `EZipError`

- **Kế thừa**: `ECompressionError`

```pascal
  EZipError = class(ECompressionError)
  end;
```

**Mẫu sử dụng (`EZipError`):**
```pascal
uses Compression.Zip;
var
  Obj: EZipError;
begin
  Obj := EZipError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EZipUnsupported`

- **Kế thừa**: `EZipError`

```pascal
  EZipUnsupported = class(EZipError)
  end;
```

**Mẫu sử dụng (`EZipUnsupported`):**
```pascal
uses Compression.Zip;
var
  Obj: EZipUnsupported;
begin
  Obj := EZipUnsupported.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TZipEntry`

- **Kế thừa**: `TObject`

```pascal
  TZipEntry = class
    private FName: string;
    private FComment: string;
    private FMethod: Int;
    private FFlags: Int;
    private FCrc: UInt32;
    private FCompressedSize: Int64;
    private FUncompressedSize: Int64;
    private FLocalOffset: Int64;
    private FModifiedTime: TDateTime;
    private function GetIsDirectory(): Boolean;
    private function GetIsEncrypted(): Boolean;
    public property Name: string read FName;
    public property Comment: string read FComment;
    public property Method: Int read FMethod;
    public property Flags: Int read FFlags;
    public property Crc: UInt32 read FCrc;
    public property CompressedSize: Int64 read FCompressedSize;
    public property UncompressedSize: Int64 read FUncompressedSize;
    public property ModifiedTime: TDateTime read FModifiedTime;
    public property IsDirectory: Boolean read GetIsDirectory;
    public property IsEncrypted: Boolean read GetIsEncrypted;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Name` | `string` | `read` |
| `Comment` | `string` | `read` |
| `Method` | `Int` | `read` |
| `Flags` | `Int` | `read` |
| `Crc` | `UInt32` | `read` |
| `CompressedSize` | `Int64` | `read` |
| `UncompressedSize` | `Int64` | `read` |
| `ModifiedTime` | `TDateTime` | `read` |
| `IsDirectory` | `Boolean` | `read` |
| `IsEncrypted` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetIsDirectory(): Boolean;` |
| `private` | `function GetIsEncrypted(): Boolean;` |

**Mẫu sử dụng (`TZipEntry`):**
```pascal
uses Compression.Zip;
var
  Obj: TZipEntry;
begin
  Obj := TZipEntry.Create();
  try
    { Doc thuoc tinh: Obj.Name (: string) }
  finally
    Obj.Free();
  end;
end.
```

#### class `TZipReader`

- **Kế thừa**: `TObject`

```pascal
  TZipReader = class
    private FFile: TFileInputStream;
    private FData: string;
    private FSize: Int64;
    private FEntries: TList<Compression.Zip.TZipEntry>;
    private FIndex: TDictionary<string,Int64>;
    private FComment: string;
    private function ReadAt(AOffset: Int64; ACount: Int): string;
    private procedure ReadDirectory();
    private function GetEntry(AIndex: Int): TZipEntry;
    private function GetCount(): Int;
    public constructor Create(const APath: string);
    public constructor CreateFromBytes(const AData: string);
    public procedure Destroy(); override;
    public procedure Close();
    public function Find(const AName: string): TZipEntry;
    public function ReadBytes(AEntry: TZipEntry): string; overload;
    public function ReadBytes(const AName: string): string; overload;
    public procedure ExtractTo(AEntry: TZipEntry; const ATargetDir: string);
    public procedure ExtractAll(const ATargetDir: string);
    public property Count: Int read GetCount;
    public property Entries[AIndex: Int]: TZipEntry read GetEntry; default;
    public property Comment: string read FComment;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |
| `Entries` | `TZipEntry` | `read` |
| `Comment` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function ReadAt(AOffset: Int64; ACount: Int): string;` |
| `private` | `procedure ReadDirectory();` |
| `private` | `function GetEntry(AIndex: Int): TZipEntry;` |
| `private` | `function GetCount(): Int;` |
| `public` | `constructor Create(const APath: string);` |
| `public` | `constructor CreateFromBytes(const AData: string);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Close();` |
| `public` | `function Find(const AName: string): TZipEntry;` |
| `public` | `function ReadBytes(AEntry: TZipEntry): string; overload;` |
| `public` | `function ReadBytes(const AName: string): string; overload;` |
| `public` | `procedure ExtractTo(AEntry: TZipEntry; const ATargetDir: string);` |
| `public` | `procedure ExtractAll(const ATargetDir: string);` |

**Mẫu sử dụng (`TZipReader`):**
```pascal
uses Compression.Zip;
var
  Obj: TZipReader;
begin
  Obj := TZipReader.Create('...');
  try
    { Doc thuoc tinh: Obj.Count (: Int) }
    Obj.Close();
  finally
    Obj.Free();
  end;
end.
```

#### class `TZipWriter`

- **Kế thừa**: `TObject`

```pascal
  TZipWriter = class
    private FStream: TOutputStream;
    private FMemory: TMemoryOutputStream;
    private FOffset: Int64;
    private FEntries: TList<Compression.Zip.TZipEntry>;
    private FNames: TDictionary<string,Int64>;
    private FClosed: Boolean;
    private FModifiedTime: TDateTime;
    private procedure Emit(const ABytes: string);
    private procedure AddRaw(const AName: string; const AData: string; AMethod: Int; ALevel: Int);
    public constructor Create(const APath: string);
    public constructor CreateInMemory();
    public procedure Destroy(); override;
    public procedure AddEntry(const AName: string; const AData: string; AMethod: Int = <default>; ALevel: Int = <default>);
    public procedure AddFile(const AName: string; const ASourcePath: string; AMethod: Int = <default>; ALevel: Int = <default>);
    public procedure AddDirectory(const AName: string);
    public procedure Close();
    public function Bytes(): string;
    public property ModifiedTime: TDateTime read FModifiedTime write FModifiedTime;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ModifiedTime` | `TDateTime` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Emit(const ABytes: string);` |
| `private` | `procedure AddRaw(const AName: string; const AData: string; AMethod: Int; ALevel: Int);` |
| `public` | `constructor Create(const APath: string);` |
| `public` | `constructor CreateInMemory();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure AddEntry(const AName: string; const AData: string; AMethod: Int = <default>; ALevel: Int = <default>);` |
| `public` | `procedure AddFile(const AName: string; const ASourcePath: string; AMethod: Int = <default>; ALevel: Int = <default>);` |
| `public` | `procedure AddDirectory(const AName: string);` |
| `public` | `procedure Close();` |
| `public` | `function Bytes(): string;` |

**Mẫu sử dụng (`TZipWriter`):**
```pascal
uses Compression.Zip;
var
  Obj: TZipWriter;
begin
  Obj := TZipWriter.Create('...');
  try
    { Obj.ModifiedTime: TDateTime }
    Obj.AddEntry('...', '...', 0, 0);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function ZipSafePath(const ATargetDir: string; const AEntryName: string): string;` | `Res := ZipSafePath('...', '...');` |

---

## Unit `Config.Env`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2
- **Uses**: `Classes`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TObject
  `-- TEnvConfig
```

#### class `TEnvConfig`

- **Kế thừa**: `TObject`

```pascal
  TEnvConfig = class
    private FKeys: TStringList;
    private FVals: TStringList;
    private function IndexOfKey(const AKey: string): Int;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Clear();
    public function LoadFromText(const AText: string): Int;
    public function LoadFromFile(const APath: string): Boolean;
    public function SaveToFile(const APath: string): Boolean;
    public function HasKey(const AKey: string): Boolean;
    public function Get(const AKey: string; const ADefault: string = <default>): string;
    public procedure SetValue(const AKey: string; const AValue: string);
    public procedure Remove(const AKey: string);
    public function Count(): Int;
    public function KeyAt(AIndex: Int): string;
    public function ValueAt(AIndex: Int): string;
    public procedure ApplyToProcess(AOverwrite: Boolean = <default>);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `function IndexOfKey(const AKey: string): Int;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Clear();` |
| `public` | `function LoadFromText(const AText: string): Int;` |
| `public` | `function LoadFromFile(const APath: string): Boolean;` |
| `public` | `function SaveToFile(const APath: string): Boolean;` |
| `public` | `function HasKey(const AKey: string): Boolean;` |
| `public` | `function Get(const AKey: string; const ADefault: string = <default>): string;` |
| `public` | `procedure SetValue(const AKey: string; const AValue: string);` |
| `public` | `procedure Remove(const AKey: string);` |
| `public` | `function Count(): Int;` |
| `public` | `function KeyAt(AIndex: Int): string;` |
| `public` | `function ValueAt(AIndex: Int): string;` |
| `public` | `procedure ApplyToProcess(AOverwrite: Boolean = <default>);` |

**Mẫu sử dụng (`TEnvConfig`):**
```pascal
uses Config.Env;
var
  Obj: TEnvConfig;
begin
  Obj := TEnvConfig.Create();
  try
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GetEnvVar(const AName: string; const ADefault: string = <default>): string;` | `Res := GetEnvVar('...', '...');` |
| `function SetEnvVar(const AName: string; const AValue: string): Boolean;` | `Res := SetEnvVar('...', '...');` |

---

## Unit `Config.Ini`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `Classes`

### Cây kế thừa Class
```text
TObject
  `-- TIniSection
TObject
  `-- TIniFile
```

#### class `TIniSection`

- **Kế thừa**: `TObject`

```pascal
  TIniSection = class
    public Name: string;
    public Keys: TStringList;
    public Vals: TStringList;
    public constructor Create(const AName: string);
    public procedure Destroy(); override;
    public function IndexOfKey(const AKey: string): Int;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const AName: string);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function IndexOfKey(const AKey: string): Int;` |

**Mẫu sử dụng (`TIniSection`):**
```pascal
uses Config.Ini;
var
  Obj: TIniSection;
begin
  Obj := TIniSection.Create('...');
  try
    Res := Obj.IndexOfKey('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TIniFile`

- **Kế thừa**: `TObject`

```pascal
  TIniFile = class
    private FSections: array of Config.Ini.TIniSection;
    private FFilePath: string;
    private function FindSection(const ASection: string): TIniSection;
    private function EnsureSection(const ASection: string): TIniSection;
    public constructor Create(const AFilePath: string = <default>);
    public procedure Destroy(); override;
    public procedure Clear();
    public procedure LoadFromText(const AText: string);
    public function LoadFromFile(const APath: string = <default>): Boolean;
    public function ToText(): string;
    public function SaveToFile(const APath: string = <default>): Boolean;
    public function SectionExists(const ASection: string): Boolean;
    public function ValueExists(const ASection: string; const AKey: string): Boolean;
    public function ReadString(const ASection: string; const AKey: string; const ADefault: string = <default>): string;
    public procedure WriteString(const ASection: string; const AKey: string; const AValue: string);
    public function ReadInt(const ASection: string; const AKey: string; ADefault: Int64 = <default>): Int64;
    public procedure WriteInt(const ASection: string; const AKey: string; AValue: Int64);
    public function ReadBool(const ASection: string; const AKey: string; ADefault: Boolean = <default>): Boolean;
    public procedure WriteBool(const ASection: string; const AKey: string; AValue: Boolean);
    public procedure ReadSection(const ASection: string; ADest: TStringList);
    public procedure ReadSectionValues(const ASection: string; ADest: TStringList);
    public procedure ReadSections(ADest: TStringList);
    public procedure DeleteKey(const ASection: string; const AKey: string);
    public procedure EraseSection(const ASection: string);
    public property FilePath: string read FFilePath write FFilePath;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `FilePath` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function FindSection(const ASection: string): TIniSection;` |
| `private` | `function EnsureSection(const ASection: string): TIniSection;` |
| `public` | `constructor Create(const AFilePath: string = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Clear();` |
| `public` | `procedure LoadFromText(const AText: string);` |
| `public` | `function LoadFromFile(const APath: string = <default>): Boolean;` |
| `public` | `function ToText(): string;` |
| `public` | `function SaveToFile(const APath: string = <default>): Boolean;` |
| `public` | `function SectionExists(const ASection: string): Boolean;` |
| `public` | `function ValueExists(const ASection: string; const AKey: string): Boolean;` |
| `public` | `function ReadString(const ASection: string; const AKey: string; const ADefault: string = <default>): string;` |
| `public` | `procedure WriteString(const ASection: string; const AKey: string; const AValue: string);` |
| `public` | `function ReadInt(const ASection: string; const AKey: string; ADefault: Int64 = <default>): Int64;` |
| `public` | `procedure WriteInt(const ASection: string; const AKey: string; AValue: Int64);` |
| `public` | `function ReadBool(const ASection: string; const AKey: string; ADefault: Boolean = <default>): Boolean;` |
| `public` | `procedure WriteBool(const ASection: string; const AKey: string; AValue: Boolean);` |
| `public` | `procedure ReadSection(const ASection: string; ADest: TStringList);` |
| `public` | `procedure ReadSectionValues(const ASection: string; ADest: TStringList);` |
| `public` | `procedure ReadSections(ADest: TStringList);` |
| `public` | `procedure DeleteKey(const ASection: string; const AKey: string);` |
| `public` | `procedure EraseSection(const ASection: string);` |

**Mẫu sử dụng (`TIniFile`):**
```pascal
uses Config.Ini;
var
  Obj: TIniFile;
begin
  Obj := TIniFile.Create('...');
  try
    Obj.FilePath := '...';
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Contnrs`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `runtime.arc`

### Cây kế thừa Class
```text
TObject
  `-- TObjectListEnumerator
TObject
  `-- TObjectList
```

#### class `TObjectListEnumerator`

- **Kế thừa**: `TObject`

```pascal
  TObjectListEnumerator = class
    public FList: TObjectList;
    public FIndex: Int;
    public constructor Create(AList: TObjectList);
    public function MoveNext(): Boolean;
    public function GetCurrent(): Pointer;
    public property Current: Pointer read GetCurrent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Current` | `Pointer` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AList: TObjectList);` |
| `public` | `function MoveNext(): Boolean;` |
| `public` | `function GetCurrent(): Pointer;` |

**Mẫu sử dụng (`TObjectListEnumerator`):**
```pascal
uses Contnrs;
var
  Obj: TObjectListEnumerator;
begin
  Obj := TObjectListEnumerator.Create(AAList);
  try
    { Doc thuoc tinh: Obj.Current (: Pointer) }
    Res := Obj.MoveNext();
  finally
    Obj.Free();
  end;
end.
```

#### class `TObjectList`

- **Kế thừa**: `TObject`

```pascal
  TObjectList = class
    public FData: ^Pointer;
    public FCount: Int;
    public FCapacity: Int;
    public FOwnsObjects: Boolean;
    public procedure Grow();
    public constructor Create(AOwnsObjects: Boolean);
    public procedure Destroy(); override;
    public function Add(AObject: Pointer): Int;
    public procedure Insert(AIndex: Int; AObject: Pointer);
    public function Get(AIndex: Int): Pointer;
    public procedure Put(AIndex: Int; AObject: Pointer);
    public function IndexOf(AObject: Pointer): Int;
    public procedure Delete(AIndex: Int);
    public function Remove(AObject: Pointer): Int;
    public function Extract(AObject: Pointer): Pointer;
    public procedure Clear();
    public function GetEnumerator(): TObjectListEnumerator;
    public property Count: Int read FCount;
    public property Items[Index: Int]: Pointer read Get write Put; default;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |
| `Items` | `Pointer` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `constructor Create(AOwnsObjects: Boolean);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Add(AObject: Pointer): Int;` |
| `public` | `procedure Insert(AIndex: Int; AObject: Pointer);` |
| `public` | `function Get(AIndex: Int): Pointer;` |
| `public` | `procedure Put(AIndex: Int; AObject: Pointer);` |
| `public` | `function IndexOf(AObject: Pointer): Int;` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `function Remove(AObject: Pointer): Int;` |
| `public` | `function Extract(AObject: Pointer): Pointer;` |
| `public` | `procedure Clear();` |
| `public` | `function GetEnumerator(): TObjectListEnumerator;` |

**Mẫu sử dụng (`TObjectList`):**
```pascal
uses Contnrs;
var
  Obj: TObjectList;
begin
  Obj := TObjectList.Create(True);
  try
    { Obj.Items: Pointer }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Data.Binary`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- EBinaryReadError
TObject
  `-- TBinaryWriter
TObject
  `-- TBinaryReader
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TEndianness = (enLittle, enBig);
  TBinaryBytes = array of Byte;
```

#### class `EBinaryReadError`

- **Kế thừa**: `Exception`

```pascal
  EBinaryReadError = class(Exception)
  end;
```

**Mẫu sử dụng (`EBinaryReadError`):**
```pascal
uses Data.Binary;
var
  Obj: EBinaryReadError;
begin
  Obj := EBinaryReadError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TBinaryWriter`

- **Kế thừa**: `TObject`

```pascal
  TBinaryWriter = class
    private FEndian: TEndianness;
    private FData: TBinaryBytes;
    private FLen: Int;
    private FCap: Int;
    private procedure EnsureCap(AExtra: Int);
    private procedure SetEndian(AValue: TEndianness);
    public constructor Create(AEndian: TEndianness = <default>; AInitialCap: Int = <default>);
    public procedure Destroy(); override;
    public procedure Clear();
    public procedure WriteUInt8(AValue: UInt8);
    public procedure WriteUInt16(AValue: UInt16);
    public procedure WriteInt16(AValue: Int16);
    public procedure WriteUInt32(AValue: UInt32);
    public procedure WriteInt32(AValue: Int32);
    public procedure WriteUInt64(AValue: UInt64);
    public procedure WriteInt64(AValue: Int64);
    public procedure WriteFloat32(AValue: Float32);
    public procedure WriteFloat64(AValue: Float64);
    public procedure WriteVarUInt(AValue: UInt64);
    public procedure WriteBytes(const ABytes: array of UInt8);
    public procedure WriteRawString(const S: string);
    public procedure WriteLengthString(const S: string);
    public function ToBytes(): TBinaryBytes;
    public function ToString(): string;
    public property Size: Int read FLen;
    public property Endian: TEndianness read FEndian write SetEndian;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Size` | `Int` | `read` |
| `Endian` | `TEndianness` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure EnsureCap(AExtra: Int);` |
| `private` | `procedure SetEndian(AValue: TEndianness);` |
| `public` | `constructor Create(AEndian: TEndianness = <default>; AInitialCap: Int = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Clear();` |
| `public` | `procedure WriteUInt8(AValue: UInt8);` |
| `public` | `procedure WriteUInt16(AValue: UInt16);` |
| `public` | `procedure WriteInt16(AValue: Int16);` |
| `public` | `procedure WriteUInt32(AValue: UInt32);` |
| `public` | `procedure WriteInt32(AValue: Int32);` |
| `public` | `procedure WriteUInt64(AValue: UInt64);` |
| `public` | `procedure WriteInt64(AValue: Int64);` |
| `public` | `procedure WriteFloat32(AValue: Float32);` |
| `public` | `procedure WriteFloat64(AValue: Float64);` |
| `public` | `procedure WriteVarUInt(AValue: UInt64);` |
| `public` | `procedure WriteBytes(const ABytes: array of UInt8);` |
| `public` | `procedure WriteRawString(const S: string);` |
| `public` | `procedure WriteLengthString(const S: string);` |
| `public` | `function ToBytes(): TBinaryBytes;` |
| `public` | `function ToString(): string;` |

**Mẫu sử dụng (`TBinaryWriter`):**
```pascal
uses Data.Binary;
var
  Obj: TBinaryWriter;
begin
  Obj := TBinaryWriter.Create(AAEndian, 0);
  try
    { Obj.Endian: TEndianness }
    Obj.Clear();
  finally
    Obj.Free();
  end;
end.
```

#### class `TBinaryReader`

- **Kế thừa**: `TObject`

```pascal
  TBinaryReader = class
    private FEndian: TEndianness;
    private FData: TBinaryBytes;
    private FPos: Int;
    private function Remain(): Int;
    private procedure Require(ANeed: Int);
    public constructor Create(const ABytes: array of UInt8; AEndian: TEndianness = <default>);
    public constructor CreateFromString(const AData: string; AEndian: TEndianness = <default>);
    public procedure Destroy(); override;
    public procedure Reset();
    public procedure Seek(APos: Int);
    public function Eof(): Boolean;
    public function ReadUInt8(): UInt8;
    public function ReadUInt16(): UInt16;
    public function ReadInt16(): Int16;
    public function ReadUInt32(): UInt32;
    public function ReadInt32(): Int32;
    public function ReadUInt64(): UInt64;
    public function ReadInt64(): Int64;
    public function ReadFloat32(): Float32;
    public function ReadFloat64(): Float64;
    public function ReadVarUInt(): UInt64;
    public function ReadBytes(ACount: Int): TBinaryBytes;
    public function ReadLengthString(): string;
    public property Position: Int read FPos;
    public property Remaining: Int read Remain;
    public property Endian: TEndianness read FEndian write FEndian;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Position` | `Int` | `read` |
| `Remaining` | `Int` | `read` |
| `Endian` | `TEndianness` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function Remain(): Int;` |
| `private` | `procedure Require(ANeed: Int);` |
| `public` | `constructor Create(const ABytes: array of UInt8; AEndian: TEndianness = <default>);` |
| `public` | `constructor CreateFromString(const AData: string; AEndian: TEndianness = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Reset();` |
| `public` | `procedure Seek(APos: Int);` |
| `public` | `function Eof(): Boolean;` |
| `public` | `function ReadUInt8(): UInt8;` |
| `public` | `function ReadUInt16(): UInt16;` |
| `public` | `function ReadInt16(): Int16;` |
| `public` | `function ReadUInt32(): UInt32;` |
| `public` | `function ReadInt32(): Int32;` |
| `public` | `function ReadUInt64(): UInt64;` |
| `public` | `function ReadInt64(): Int64;` |
| `public` | `function ReadFloat32(): Float32;` |
| `public` | `function ReadFloat64(): Float64;` |
| `public` | `function ReadVarUInt(): UInt64;` |
| `public` | `function ReadBytes(ACount: Int): TBinaryBytes;` |
| `public` | `function ReadLengthString(): string;` |

**Mẫu sử dụng (`TBinaryReader`):**
```pascal
uses Data.Binary;
var
  Obj: TBinaryReader;
begin
  Obj := TBinaryReader.Create(0, AAEndian);
  try
    { Obj.Endian: TEndianness }
    Obj.Reset();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Data.Csv`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4
- **Uses**: `SysUtils,StrUtils,Streams`

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TCsvRow = array of string;
  TCsvTable = array of array of string;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function ParseCsv(const AText: string; const ADelimiter: string = <default>): TCsvTable;` | `Res := ParseCsv('...', '...');` |
| `function ParseCsvFile(const APath: string; const ADelimiter: string = <default>): TCsvTable;` | `Res := ParseCsvFile('...', '...');` |
| `function FormatCsv(const ATable: TCsvTable; const ADelimiter: string = <default>; AIncludeBom: Boolean = <default>): string;` | `Res := FormatCsv(AATable, '...', True);` |
| `procedure WriteCsvFile(const APath: string; const ATable: TCsvTable; const ADelimiter: string = <default>; AIncludeBom: Boolean = <default>);` | `WriteCsvFile('...', AATable, '...', True);` |

---

## Unit `Data.Sqlite`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 4 | **Vars**: 0 | **Routines**: 2
- **Uses**: `SysUtils`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
Exception
  `-- ESqliteError
TObject
  `-- TSqliteStmt
TObject
  `-- TSqliteDb
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `SQLITE_OK` | `0` |
| `SQLITE_ROW` | `100` |
| `SQLITE_DONE` | `101` |
| `SQLITE_NULL` | `5` |

#### class `ESqliteError`

- **Kế thừa**: `Exception`

```pascal
  ESqliteError = class(Exception)
  end;
```

**Mẫu sử dụng (`ESqliteError`):**
```pascal
uses Data.Sqlite;
var
  Obj: ESqliteError;
begin
  Obj := ESqliteError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TSqliteStmt`

- **Kế thừa**: `TObject`

```pascal
  TSqliteStmt = class
    private FDb: Pointer;
    private FStmt: Pointer;
    public constructor Create(ADb: Pointer; AStmt: Pointer);
    public procedure Destroy(); override;
    public procedure FinalizeStmt();
    public procedure Reset();
    public procedure BindInt64(AParam1Based: Int32; AVal: Int64);
    public procedure BindDouble(AParam1Based: Int32; AVal: Float64);
    public procedure BindText(AParam1Based: Int32; const AVal: string);
    public procedure BindNull(AParam1Based: Int32);
    public function Step(): Boolean;
    public function ColumnCount(): Int32;
    public function ColumnName(ACol0: Int32): string;
    public function ColumnIsNull(ACol0: Int32): Boolean;
    public function ColumnInt64(ACol0: Int32): Int64;
    public function ColumnDouble(ACol0: Int32): Float64;
    public function ColumnText(ACol0: Int32): string;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(ADb: Pointer; AStmt: Pointer);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure FinalizeStmt();` |
| `public` | `procedure Reset();` |
| `public` | `procedure BindInt64(AParam1Based: Int32; AVal: Int64);` |
| `public` | `procedure BindDouble(AParam1Based: Int32; AVal: Float64);` |
| `public` | `procedure BindText(AParam1Based: Int32; const AVal: string);` |
| `public` | `procedure BindNull(AParam1Based: Int32);` |
| `public` | `function Step(): Boolean;` |
| `public` | `function ColumnCount(): Int32;` |
| `public` | `function ColumnName(ACol0: Int32): string;` |
| `public` | `function ColumnIsNull(ACol0: Int32): Boolean;` |
| `public` | `function ColumnInt64(ACol0: Int32): Int64;` |
| `public` | `function ColumnDouble(ACol0: Int32): Float64;` |
| `public` | `function ColumnText(ACol0: Int32): string;` |

**Mẫu sử dụng (`TSqliteStmt`):**
```pascal
uses Data.Sqlite;
var
  Obj: TSqliteStmt;
begin
  Obj := TSqliteStmt.Create(AADb, AAStmt);
  try
    Obj.FinalizeStmt();
  finally
    Obj.Free();
  end;
end.
```

#### class `TSqliteDb`

- **Kế thừa**: `TObject`

```pascal
  TSqliteDb = class
    private FHandle: Pointer;
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Open(const APath: string);
    public procedure Close();
    public procedure Exec(const ASql: string);
    public function Prepare(const ASql: string): TSqliteStmt;
    public procedure BeginTransaction();
    public procedure Commit();
    public procedure Rollback();
    public function LastInsertRowId(): Int64;
    public function Changes(): Int32;
    public function IsOpen(): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Open(const APath: string);` |
| `public` | `procedure Close();` |
| `public` | `procedure Exec(const ASql: string);` |
| `public` | `function Prepare(const ASql: string): TSqliteStmt;` |
| `public` | `procedure BeginTransaction();` |
| `public` | `procedure Commit();` |
| `public` | `procedure Rollback();` |
| `public` | `function LastInsertRowId(): Int64;` |
| `public` | `function Changes(): Int32;` |
| `public` | `function IsOpen(): Boolean;` |

**Mẫu sử dụng (`TSqliteDb`):**
```pascal
uses Data.Sqlite;
var
  Obj: TSqliteDb;
begin
  Obj := TSqliteDb.Create();
  try
    Obj.Open('...');
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function IsSqliteAvailable(): Boolean;` | `Res := IsSqliteAvailable();` |
| `function SqliteVersion(): string;` | `Res := SqliteVersion();` |

---

## Unit `DateUtils`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 7 | **Consts**: 0 | **Vars**: 0 | **Routines**: 40
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- EDateTimeError
```

#### class `EDateTimeError`

- **Kế thừa**: `Exception`

```pascal
  EDateTimeError = class(Exception)
  end;
```

**Mẫu sử dụng (`EDateTimeError`):**
```pascal
uses DateUtils;
var
  Obj: EDateTimeError;
begin
  Obj := EDateTimeError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### record `TTimeZoneOffset`

```pascal
  TTimeZoneOffset = record
    public TotalSeconds: Int;
    public function Hours(): Int;
    public function Minutes(): Int;
    public function ToString(): string;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Hours(): Int;` |
| `public` | `function Minutes(): Int;` |
| `public` | `function ToString(): string;` |

#### record `TDate`

```pascal
  TDate = record
    public Year: Int;
    public Month: Int;
    public Day: Int;
    public function DayOfWeek(): Int;
    public function IsLeapYear(): Boolean;
    public function DaysInMonth(): Int;
    public function ToString(): string;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function DayOfWeek(): Int;` |
| `public` | `function IsLeapYear(): Boolean;` |
| `public` | `function DaysInMonth(): Int;` |
| `public` | `function ToString(): string;` |

#### record `TTime`

```pascal
  TTime = record
    public Hour: Int;
    public Minute: Int;
    public Second: Int;
    public Nanosecond: Int;
    public function ToString(): string;
    public function ToStringNano(): string;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function ToString(): string;` |
| `public` | `function ToStringNano(): string;` |

#### record `TDateTime`

```pascal
  TDateTime = record
    public Date: TDate;
    public Time: TTime;
    public function ToString(): string;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function ToString(): string;` |

#### record `TDuration`

```pascal
  TDuration = record
    public Nanoseconds: Int64;
    public function TotalSeconds(): Int64;
    public function TotalMilliseconds(): Int64;
    public function TotalMinutes(): Int64;
    public function TotalHours(): Int64;
    public function TotalDays(): Int64;
    public function IsNegative(): Boolean;
    public function Abs(): TDuration;
    public function ToString(): string;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function TotalSeconds(): Int64;` |
| `public` | `function TotalMilliseconds(): Int64;` |
| `public` | `function TotalMinutes(): Int64;` |
| `public` | `function TotalHours(): Int64;` |
| `public` | `function TotalDays(): Int64;` |
| `public` | `function IsNegative(): Boolean;` |
| `public` | `function Abs(): TDuration;` |
| `public` | `function ToString(): string;` |

#### record `TInstant`

```pascal
  TInstant = record
    public Nanoseconds: Int64;
    public function ToUtcDateTime(): TDateTime;
    public function ToLocalDateTime(Offset: TTimeZoneOffset): TDateTime;
    public function ToUnixSeconds(): Int64;
    public function ToUnixMillis(): Int64;
    public function ToString(): string;
    public function ToStringOffset(Offset: TTimeZoneOffset): string;
    public function Subtract(Other: TInstant): TDuration;
    public function AddDuration(D: TDuration): TInstant;
    public function SubtractDuration(D: TDuration): TInstant;
    public function IsAfter(Other: TInstant): Boolean;
    public function IsBefore(Other: TInstant): Boolean;
    public function Equals(Other: TInstant): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function ToUtcDateTime(): TDateTime;` |
| `public` | `function ToLocalDateTime(Offset: TTimeZoneOffset): TDateTime;` |
| `public` | `function ToUnixSeconds(): Int64;` |
| `public` | `function ToUnixMillis(): Int64;` |
| `public` | `function ToString(): string;` |
| `public` | `function ToStringOffset(Offset: TTimeZoneOffset): string;` |
| `public` | `function Subtract(Other: TInstant): TDuration;` |
| `public` | `function AddDuration(D: TDuration): TInstant;` |
| `public` | `function SubtractDuration(D: TDuration): TInstant;` |
| `public` | `function IsAfter(Other: TInstant): Boolean;` |
| `public` | `function IsBefore(Other: TInstant): Boolean;` |
| `public` | `function Equals(Other: TInstant): Boolean;` |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _TimeNow(): Int64; external name '_TimeNow';` | `Res := _TimeNow();` |
| `function _TimeLocalOffsetSecs(): Int32; external name '_TimeLocalOffsetSecs';` | `Res := _TimeLocalOffsetSecs();` |
| `procedure _TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); external name '_TimeSplit';` | `_TimeSplit(0, OutYear, OutMonth, OutDay, OutHour, OutMin, OutSec, OutNSec);` |
| `function _TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; external name '_TimeJoin';` | `Res := _TimeJoin(0, 0, 0, 0, 0, 0, 0);` |
| `function _TimeIsLeapYear(Year: Int32): Int32; external name '_TimeIsLeapYear';` | `Res := _TimeIsLeapYear(0);` |
| `function _TimeDaysInMonth(Year: Int32; Month: Int32): Int32; external name '_TimeDaysInMonth';` | `Res := _TimeDaysInMonth(0, 0);` |
| `function MakeDate(Year: Int; Month: Int; Day: Int): TDate;` | `Res := MakeDate(0, 0, 0);` |
| `function MakeTime(Hour: Int; Minute: Int; Second: Int): TTime;` | `Res := MakeTime(0, 0, 0);` |
| `function MakeTimeNano(Hour: Int; Minute: Int; Second: Int; Nanosecond: Int): TTime;` | `Res := MakeTimeNano(0, 0, 0, 0);` |
| `function MakeDateTime(ADate: TDate; ATime: TTime): TDateTime;` | `Res := MakeDateTime(AADate, AATime);` |
| `function MakeDurationSeconds(Seconds: Int64): TDuration;` | `Res := MakeDurationSeconds(0);` |
| `function MakeDurationMillis(Millis: Int64): TDuration;` | `Res := MakeDurationMillis(0);` |
| `function MakeDurationNanos(Nanos: Int64): TDuration;` | `Res := MakeDurationNanos(0);` |
| `function MakeInstantUnix(Seconds: Int64): TInstant;` | `Res := MakeInstantUnix(0);` |
| `function MakeInstantUnixMillis(Millis: Int64): TInstant;` | `Res := MakeInstantUnixMillis(0);` |
| `function MakeInstantUtc(ADate: TDate; ATime: TTime): TInstant;` | `Res := MakeInstantUtc(AADate, AATime);` |
| `function MakeInstantLocal(ADate: TDate; ATime: TTime; Offset: TTimeZoneOffset): TInstant;` | `Res := MakeInstantLocal(AADate, AATime, AOffset);` |
| `function MakeOffset(Hours: Int; Minutes: Int): TTimeZoneOffset;` | `Res := MakeOffset(0, 0);` |
| `function InstantNow(): TInstant;` | `Res := InstantNow();` |
| `function LocalNow(Offset: TTimeZoneOffset): TDateTime;` | `Res := LocalNow(AOffset);` |
| `function SystemOffset(): TTimeZoneOffset;` | `Res := SystemOffset();` |
| `function ParseDate(const S: string): TDate;` | `Res := ParseDate('...');` |
| `function ParseTime(const S: string): TTime;` | `Res := ParseTime('...');` |
| `function ParseDateTime(const S: string): TDateTime;` | `Res := ParseDateTime('...');` |
| `function ParseInstant(const S: string): TInstant;` | `Res := ParseInstant('...');` |
| `function ParseDuration(const S: string): TDuration;` | `Res := ParseDuration('...');` |
| `function ParseOffset(const S: string): TTimeZoneOffset;` | `Res := ParseOffset('...');` |
| `function DateAddDays(D: TDate; Days: Int): TDate;` | `Res := DateAddDays(AD, 0);` |
| `function DateAddMonths(D: TDate; Months: Int): TDate;` | `Res := DateAddMonths(AD, 0);` |
| `function DateAddYears(D: TDate; Years: Int): TDate;` | `Res := DateAddYears(AD, 0);` |
| `function DateDiffDays(A: TDate; B: TDate): Int;` | `Res := DateDiffDays(AA, AB);` |
| `function DateEquals(A: TDate; B: TDate): Boolean;` | `Res := DateEquals(AA, AB);` |
| `function DateBefore(A: TDate; B: TDate): Boolean;` | `Res := DateBefore(AA, AB);` |
| `function DateAfter(A: TDate; B: TDate): Boolean;` | `Res := DateAfter(AA, AB);` |
| `function DurationAdd(A: TDuration; B: TDuration): TDuration;` | `Res := DurationAdd(AA, AB);` |
| `function DurationSubtract(A: TDuration; B: TDuration): TDuration;` | `Res := DurationSubtract(AA, AB);` |
| `function DurationNegate(D: TDuration): TDuration;` | `Res := DurationNegate(AD);` |
| `function IsLeapYear(Year: Int): Boolean;` | `Res := IsLeapYear(0);` |
| `function DaysInMonth(Year: Int; Month: Int): Int;` | `Res := DaysInMonth(0, 0);` |
| `function DayOfWeek(D: TDate): Int;` | `Res := DayOfWeek(AD);` |

---

## Unit `Encoding.Base64`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function Base64Encode(const S: string): string;` | `Res := Base64Encode('...');` |
| `function Base64Decode(const S: string): string;` | `Res := Base64Decode('...');` |

---

## Unit `Encoding.Hex`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  THexBytes = array of Byte;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function BytesToHex(const ABytes: array of UInt8; AUpperCase: Boolean = <default>): string;` | `Res := BytesToHex(0, True);` |
| `function HexToBytes(const AHex: string; out ABytes: THexBytes): Boolean;` | `Res := HexToBytes('...', OutABytes);` |
| `function HexEncode(const AData: string; AUpperCase: Boolean = <default>): string;` | `Res := HexEncode('...', True);` |
| `function HexDecode(const AHex: string): string;` | `Res := HexDecode('...');` |
| `function IsValidHex(const AHex: string): Boolean;` | `Res := IsValidHex('...');` |

---

## Unit `Encoding.Url`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4
- **Uses**: `Classes`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function UrlEncode(const AValue: string; AFormPlus: Boolean = <default>): string;` | `Res := UrlEncode('...', True);` |
| `function UrlDecode(const AValue: string; AFormPlus: Boolean = <default>): string;` | `Res := UrlDecode('...', True);` |
| `procedure ParseQueryString(const AQuery: string; ADest: TStringList; AFormPlus: Boolean = <default>);` | `ParseQueryString('...', AADest, True);` |
| `function BuildQueryString(APairs: TStringList; AFormPlus: Boolean = <default>): string;` | `Res := BuildQueryString(AAPairs, True);` |

---

## Unit `Encoding.Utf16`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function Utf16Decode(AData: Pointer; AUnitCount: Int): string;` | `Res := Utf16Decode(AAData, 0);` |
| `function Utf16Encode(const S: string): string;` | `Res := Utf16Encode('...');` |

---

## Unit `Functional`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `Generics.Defaults`

### Cây kế thừa Class
```text
IComparer<T>
  `-- TDelegatedComparer<T>
```

#### class `TDelegatedComparer<T>`

- **Kế thừa**: `IComparer<T>`

```pascal
  TDelegatedComparer<T> = class(IComparer<T>)
    private FComparison: TComparison<T>;
    public constructor Create(AComparison: TComparison<T>);
    public function Compare(A: T; B: T): Int32;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AComparison: TComparison<T>);` |
| `public` | `function Compare(A: T; B: T): Int32;` |

**Mẫu sử dụng (`TDelegatedComparer<T>`):**
```pascal
uses Functional;
var
  Obj: TDelegatedComparer<T>;
begin
  Obj := TDelegatedComparer<T>.Create(AAComparison);
  try
    Res := Obj.Compare(AA, AB);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Generics.Collections`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 1 | **Vars**: 0 | **Routines**: 6
- **Uses**: `SysUtils,Functional`

### Cây kế thừa Class
```text
TObject
  `-- TListEnumerator<T>
TObject
  `-- TList<T>
TObject
  `-- TStack<T>
TObject
  `-- TQueue<T>
TObject
  `-- TSet<T>
IMap<K,V>
  `-- TDictionary<K,V>
IMap<K,V>
  `-- TOrderedDictionary<K,V>
TObject
  `-- THashSet<T>
TObject
  `-- TPriorityQueue<T>
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `GCHashThreshold` | `16` |

#### class `TListEnumerator<T>`

- **Kế thừa**: `TObject`

```pascal
  TListEnumerator<T> = class
    public FData: ^T;
    public FIndex: Int;
    public FCount: Int;
    public constructor Create(AData: ^T; ACount: Int);
    public function MoveNext(): Boolean;
    public function GetCurrent(): T;
    public property Current: T read GetCurrent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Current` | `T` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AData: ^T; ACount: Int);` |
| `public` | `function MoveNext(): Boolean;` |
| `public` | `function GetCurrent(): T;` |

**Mẫu sử dụng (`TListEnumerator<T>`):**
```pascal
uses Generics.Collections;
var
  Obj: TListEnumerator<T>;
begin
  Obj := TListEnumerator<T>.Create(AAData, 0);
  try
    { Doc thuoc tinh: Obj.Current (: T) }
    Res := Obj.MoveNext();
  finally
    Obj.Free();
  end;
end.
```

#### class `TList<T>`

- **Kế thừa**: `TObject`

```pascal
  TList<T> = class
    public FData: ^T;
    public FCount: Int;
    public FCapacity: Int;
    public procedure Grow();
    public class function From(const AItems: array of T): TList<T>;
    public procedure Add(Value: T);
    public function Get(AIndex: Int): T;
    public procedure SetItem(AIndex: Int; Value: T);
    public function IndexOf(const Value: T): Int;
    public procedure Insert(AIndex: Int; Value: T);
    public procedure AddRange(AItems: TList<T>);
    public procedure Delete(AIndex: Int);
    public procedure Clear();
    public procedure Destroy(); override;
    public function GetEnumerator(): TListEnumerator<T>;
    public function Map<R>(F: TFunc<T,R>): TList<R>;
    public function Where(P: TPredicate<T>): TList<T>;
    public function Reduce<R>(AInit: R; F: TFunc2<R,T,R>): R;
    public procedure ForEach(A: TAction<T>);
    public function Any(P: TPredicate<T>): Boolean;
    public function All(P: TPredicate<T>): Boolean;
    public function Find(P: TPredicate<T>; out AValue: T): Boolean;
    public procedure Sort(C: TComparison<T>);
    public function BinarySearch(AItem: T; C: TComparison<T>; out AIndex: Int): Boolean;
    public function IsEmpty(): Boolean;
    public property Count: Int read FCount;
    public property Items[AIndex: Int]: T read Get write SetItem; default;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |
| `Items` | `T` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `class function From(const AItems: array of T): TList<T>;` |
| `public` | `procedure Add(Value: T);` |
| `public` | `function Get(AIndex: Int): T;` |
| `public` | `procedure SetItem(AIndex: Int; Value: T);` |
| `public` | `function IndexOf(const Value: T): Int;` |
| `public` | `procedure Insert(AIndex: Int; Value: T);` |
| `public` | `procedure AddRange(AItems: TList<T>);` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `procedure Clear();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function GetEnumerator(): TListEnumerator<T>;` |
| `public` | `function Map<R>(F: TFunc<T,R>): TList<R>;` |
| `public` | `function Where(P: TPredicate<T>): TList<T>;` |
| `public` | `function Reduce<R>(AInit: R; F: TFunc2<R,T,R>): R;` |
| `public` | `procedure ForEach(A: TAction<T>);` |
| `public` | `function Any(P: TPredicate<T>): Boolean;` |
| `public` | `function All(P: TPredicate<T>): Boolean;` |
| `public` | `function Find(P: TPredicate<T>; out AValue: T): Boolean;` |
| `public` | `procedure Sort(C: TComparison<T>);` |
| `public` | `function BinarySearch(AItem: T; C: TComparison<T>; out AIndex: Int): Boolean;` |
| `public` | `function IsEmpty(): Boolean;` |

**Mẫu sử dụng (`TList<T>`):**
```pascal
uses Generics.Collections;
var
  Obj: TList<T>;
begin
  Obj := TList<T>.Create();
  try
    { Obj.Items: T }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

#### class `TStack<T>`

- **Kế thừa**: `TObject`

```pascal
  TStack<T> = class
    public FData: ^T;
    public FCount: Int;
    public FCapacity: Int;
    public procedure Grow();
    public procedure Push(Value: T);
    public function Pop(): T;
    public function Peek(): T;
    public procedure Clear();
    public procedure Destroy(); override;
    public function IsEmpty(): Boolean;
    public property Count: Int read FCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `procedure Push(Value: T);` |
| `public` | `function Pop(): T;` |
| `public` | `function Peek(): T;` |
| `public` | `procedure Clear();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function IsEmpty(): Boolean;` |

**Mẫu sử dụng (`TStack<T>`):**
```pascal
uses Generics.Collections;
var
  Obj: TStack<T>;
begin
  Obj := TStack<T>.Create();
  try
    { Doc thuoc tinh: Obj.Count (: Int) }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

#### class `TQueue<T>`

- **Kế thừa**: `TObject`

```pascal
  TQueue<T> = class
    public FData: ^T;
    public FCount: Int;
    public FCapacity: Int;
    public FHead: Int;
    public FTail: Int;
    public procedure Grow();
    public procedure ReleaseElements();
    public procedure Enqueue(Value: T);
    public function Dequeue(): T;
    public function Peek(): T;
    public procedure Clear();
    public procedure Destroy(); override;
    public function IsEmpty(): Boolean;
    public property Count: Int read FCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `procedure ReleaseElements();` |
| `public` | `procedure Enqueue(Value: T);` |
| `public` | `function Dequeue(): T;` |
| `public` | `function Peek(): T;` |
| `public` | `procedure Clear();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function IsEmpty(): Boolean;` |

**Mẫu sử dụng (`TQueue<T>`):**
```pascal
uses Generics.Collections;
var
  Obj: TQueue<T>;
begin
  Obj := TQueue<T>.Create();
  try
    { Doc thuoc tinh: Obj.Count (: Int) }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

#### class `TSet<T>`

- **Kế thừa**: `TObject`

```pascal
  TSet<T> = class
    public FData: ^T;
    public FCount: Int;
    public FCapacity: Int;
    public FHashSlots: ^Int;
    public FHashCap: Int;
    public procedure Grow();
    public procedure HashInvalidate();
    public procedure HashInsertIdx(AIdx: Int);
    public procedure HashRebuild();
    public function IndexOf(const Value: T): Int;
    public procedure Include(Value: T);
    public procedure Exclude(Value: T);
    public function Contains(const Value: T): Boolean;
    public procedure Clear();
    public procedure Destroy(); override;
    public class function From(const AItems: array of T): TSet<T>;
    public function IsEmpty(): Boolean;
    public property Count: Int read FCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `procedure HashInvalidate();` |
| `public` | `procedure HashInsertIdx(AIdx: Int);` |
| `public` | `procedure HashRebuild();` |
| `public` | `function IndexOf(const Value: T): Int;` |
| `public` | `procedure Include(Value: T);` |
| `public` | `procedure Exclude(Value: T);` |
| `public` | `function Contains(const Value: T): Boolean;` |
| `public` | `procedure Clear();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `class function From(const AItems: array of T): TSet<T>;` |
| `public` | `function IsEmpty(): Boolean;` |

**Mẫu sử dụng (`TSet<T>`):**
```pascal
uses Generics.Collections;
var
  Obj: TSet<T>;
begin
  Obj := TSet<T>.Create();
  try
    { Doc thuoc tinh: Obj.Count (: Int) }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

#### interface `IMap<K,V>`

#### class `TDictionary<K,V>`

- **Kế thừa**: `IMap<K,V>`

```pascal
  TDictionary<K,V> = class(IMap<K,V>)
    public FKeys: ^K;
    public FValues: ^V;
    public FCount: Int;
    public FUsed: Int;
    public FDead: ^Byte;
    public FCapacity: Int;
    public FHashSlots: ^Int;
    public FHashCap: Int;
    public procedure Grow();
    public procedure Compact();
    public function IsDead(AIdx: Int): Boolean;
    public procedure HashInvalidate();
    public procedure HashInsertIdx(AIdx: Int);
    public procedure HashRemoveIdx(AIdx: Int);
    public procedure HashRebuild();
    public function FindKey(const Key: K): Int;
    public procedure ReleaseEntries();
    public class function From(const AKeys: array of K; const AValues: array of V): TDictionary<K,V>;
    public procedure Add(Key: K; Value: V);
    public function GetItem(const Key: K): V;
    public procedure SetItem(Key: K; Value: V);
    public function TryGetValue(const Key: K; var Value: V): Boolean;
    public function ContainsKey(const Key: K): Boolean;
    public procedure Remove(const Key: K);
    public procedure Clear();
    public function GetCount(): Int;
    public function Keys(): TList<K>;
    public function Values(): TList<V>;
    public procedure Destroy(); override;
    public function IsEmpty(): Boolean;
    public property Count: Int read FCount;
    public property Items[Key: K]: V read GetItem write SetItem; default;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |
| `Items` | `V` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `procedure Compact();` |
| `public` | `function IsDead(AIdx: Int): Boolean;` |
| `public` | `procedure HashInvalidate();` |
| `public` | `procedure HashInsertIdx(AIdx: Int);` |
| `public` | `procedure HashRemoveIdx(AIdx: Int);` |
| `public` | `procedure HashRebuild();` |
| `public` | `function FindKey(const Key: K): Int;` |
| `public` | `procedure ReleaseEntries();` |
| `public` | `class function From(const AKeys: array of K; const AValues: array of V): TDictionary<K,V>;` |
| `public` | `procedure Add(Key: K; Value: V);` |
| `public` | `function GetItem(const Key: K): V;` |
| `public` | `procedure SetItem(Key: K; Value: V);` |
| `public` | `function TryGetValue(const Key: K; var Value: V): Boolean;` |
| `public` | `function ContainsKey(const Key: K): Boolean;` |
| `public` | `procedure Remove(const Key: K);` |
| `public` | `procedure Clear();` |
| `public` | `function GetCount(): Int;` |
| `public` | `function Keys(): TList<K>;` |
| `public` | `function Values(): TList<V>;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function IsEmpty(): Boolean;` |

**Mẫu sử dụng (`TDictionary<K,V>`):**
```pascal
uses Generics.Collections;
var
  Obj: TDictionary<K,V>;
begin
  Obj := TDictionary<K,V>.Create();
  try
    { Obj.Items: V }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

#### class `TOrderedDictionary<K,V>`

- **Kế thừa**: `IMap<K,V>`

```pascal
  TOrderedDictionary<K,V> = class(IMap<K,V>)
    public FKeys: ^K;
    public FValues: ^V;
    public FCount: Int;
    public FCapacity: Int;
    public FHashSlots: ^Int;
    public FHashCap: Int;
    public procedure Grow();
    public procedure HashInvalidate();
    public procedure HashInsertIdx(AIdx: Int);
    public procedure HashRebuild();
    public function FindKey(const Key: K): Int;
    public procedure ReleaseEntries();
    public class function From(const AKeys: array of K; const AValues: array of V): TOrderedDictionary<K,V>;
    public procedure Add(Key: K; Value: V);
    public function GetItem(const Key: K): V;
    public procedure SetItem(Key: K; Value: V);
    public function TryGetValue(const Key: K; var Value: V): Boolean;
    public function ContainsKey(const Key: K): Boolean;
    public procedure Remove(const Key: K);
    public function GetKey(AIndex: Int): K;
    public function GetValue(AIndex: Int): V;
    public function GetCount(): Int;
    public procedure Destroy(); override;
    public function IsEmpty(): Boolean;
    public property Count: Int read FCount;
    public property Items[Key: K]: V read GetItem write SetItem; default;
    public property Keys[Index: Int]: K read GetKey;
    public property Values[Index: Int]: V read GetValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |
| `Items` | `V` | `read / write` |
| `Keys` | `K` | `read` |
| `Values` | `V` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `procedure HashInvalidate();` |
| `public` | `procedure HashInsertIdx(AIdx: Int);` |
| `public` | `procedure HashRebuild();` |
| `public` | `function FindKey(const Key: K): Int;` |
| `public` | `procedure ReleaseEntries();` |
| `public` | `class function From(const AKeys: array of K; const AValues: array of V): TOrderedDictionary<K,V>;` |
| `public` | `procedure Add(Key: K; Value: V);` |
| `public` | `function GetItem(const Key: K): V;` |
| `public` | `procedure SetItem(Key: K; Value: V);` |
| `public` | `function TryGetValue(const Key: K; var Value: V): Boolean;` |
| `public` | `function ContainsKey(const Key: K): Boolean;` |
| `public` | `procedure Remove(const Key: K);` |
| `public` | `function GetKey(AIndex: Int): K;` |
| `public` | `function GetValue(AIndex: Int): V;` |
| `public` | `function GetCount(): Int;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function IsEmpty(): Boolean;` |

**Mẫu sử dụng (`TOrderedDictionary<K,V>`):**
```pascal
uses Generics.Collections;
var
  Obj: TOrderedDictionary<K,V>;
begin
  Obj := TOrderedDictionary<K,V>.Create();
  try
    { Obj.Items: V }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

#### class `THashSet<T>`

- **Kế thừa**: `TObject`

```pascal
  THashSet<T> = class
    public FMap: TDictionary<T,Byte>;
    public procedure EnsureMap();
    public constructor Create();
    public procedure Destroy(); override;
    public function Add(Value: T): Boolean;
    public function Remove(const Value: T): Boolean;
    public function Contains(const Value: T): Boolean;
    public procedure Clear();
    public function GetCount(): Int;
    public function IsEmpty(): Boolean;
    public function ToList(): TList<T>;
    public procedure UnionWith(AOther: THashSet<T>);
    public procedure IntersectWith(AOther: THashSet<T>);
    public procedure ExceptWith(AOther: THashSet<T>);
    public property Count: Int read GetCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure EnsureMap();` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Add(Value: T): Boolean;` |
| `public` | `function Remove(const Value: T): Boolean;` |
| `public` | `function Contains(const Value: T): Boolean;` |
| `public` | `procedure Clear();` |
| `public` | `function GetCount(): Int;` |
| `public` | `function IsEmpty(): Boolean;` |
| `public` | `function ToList(): TList<T>;` |
| `public` | `procedure UnionWith(AOther: THashSet<T>);` |
| `public` | `procedure IntersectWith(AOther: THashSet<T>);` |
| `public` | `procedure ExceptWith(AOther: THashSet<T>);` |

**Mẫu sử dụng (`THashSet<T>`):**
```pascal
uses Generics.Collections;
var
  Obj: THashSet<T>;
begin
  Obj := THashSet<T>.Create();
  try
    { Doc thuoc tinh: Obj.Count (: Int) }
    Obj.EnsureMap();
  finally
    Obj.Free();
  end;
end.
```

#### class `TPriorityQueue<T>`

- **Kế thừa**: `TObject`

```pascal
  TPriorityQueue<T> = class
    public FData: ^T;
    public FCount: Int;
    public FCapacity: Int;
    public FCompare: TComparison<T>;
    public procedure Grow();
    public procedure SiftUp(AIdx: Int);
    public procedure SiftDown(AIdx: Int);
    public constructor Create(ACompare: TComparison<T>);
    public procedure Destroy(); override;
    public procedure Push(Value: T);
    public function Pop(): T;
    public function Peek(): T;
    public procedure Clear();
    public function IsEmpty(): Boolean;
    public property Count: Int read FCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Count` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `procedure Grow();` |
| `public` | `procedure SiftUp(AIdx: Int);` |
| `public` | `procedure SiftDown(AIdx: Int);` |
| `public` | `constructor Create(ACompare: TComparison<T>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Push(Value: T);` |
| `public` | `function Pop(): T;` |
| `public` | `function Peek(): T;` |
| `public` | `procedure Clear();` |
| `public` | `function IsEmpty(): Boolean;` |

**Mẫu sử dụng (`TPriorityQueue<T>`):**
```pascal
uses Generics.Collections;
var
  Obj: TPriorityQueue<T>;
begin
  Obj := TPriorityQueue<T>.Create(AACompare);
  try
    { Doc thuoc tinh: Obj.Count (: Int) }
    Obj.Grow();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GCHashOf(const AValue: string): Int32;` | `Res := GCHashOf('...');` |
| `function GCHashOf(AValue: Int32): Int32;` | `Res := GCHashOf(0);` |
| `function GCHashOf(AValue: Int64): Int32;` | `Res := GCHashOf(0);` |
| `function GCHashOf(AValue: Pointer): Int32;` | `Res := GCHashOf(AAValue);` |
| `function GCHashOf(AValue: Boolean): Int32;` | `Res := GCHashOf(True);` |
| `function GCHashOf(AValue: Float64): Int32;` | `Res := GCHashOf(1.0);` |

---

## Unit `Generics.Defaults`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0

### Cây kế thừa Class
```text
TObject
  `-- TIntegerEqualityComparer
TObject
  `-- TIntegerComparer
```

#### interface `IEqualityComparer<T>`

#### interface `IComparer<T>`

#### class `TIntegerEqualityComparer`

- **Kế thừa**: `TObject`

```pascal
  TIntegerEqualityComparer = class
    public function Equals(A: Int32; B: Int32): Boolean;
    public function GetHashCode(Value: Int32): Int32;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Equals(A: Int32; B: Int32): Boolean;` |
| `public` | `function GetHashCode(Value: Int32): Int32;` |

**Mẫu sử dụng (`TIntegerEqualityComparer`):**
```pascal
uses Generics.Defaults;
var
  Obj: TIntegerEqualityComparer;
begin
  Obj := TIntegerEqualityComparer.Create();
  try
    Res := Obj.Equals(0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TIntegerComparer`

- **Kế thừa**: `TObject`

```pascal
  TIntegerComparer = class
    public function Compare(A: Int32; B: Int32): Int32;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Compare(A: Int32; B: Int32): Int32;` |

**Mẫu sử dụng (`TIntegerComparer`):**
```pascal
uses Generics.Defaults;
var
  Obj: TIntegerComparer;
begin
  Obj := TIntegerComparer.Create();
  try
    Res := Obj.Compare(0, 0);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `IO.Files`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 26
- **Uses**: `SysUtils,Generics.Collections,Functional,DateUtils`

### Cây kế thừa Class
```text
EInOutError
  `-- EDirectoryNotFound
EInOutError
  `-- EFileSystemError
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFileKind = (fkNone, fkFile, fkDirectory, fkSymlink, fkOther);
```

#### class `EDirectoryNotFound`

- **Kế thừa**: `EInOutError`

```pascal
  EDirectoryNotFound = class(EInOutError)
  end;
```

**Mẫu sử dụng (`EDirectoryNotFound`):**
```pascal
uses IO.Files;
var
  Obj: EDirectoryNotFound;
begin
  Obj := EDirectoryNotFound.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EFileSystemError`

- **Kế thừa**: `EInOutError`

```pascal
  EFileSystemError = class(EInOutError)
    private FPath: string;
    private FOsError: Int;
    public constructor Create(const AOperation: string; const APath: string; AOsError: Int);
    public property Path: string read FPath;
    public property OsError: Int read FOsError;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Path` | `string` | `read` |
| `OsError` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const AOperation: string; const APath: string; AOsError: Int);` |

**Mẫu sử dụng (`EFileSystemError`):**
```pascal
uses IO.Files;
var
  Obj: EFileSystemError;
begin
  Obj := EFileSystemError.Create('...', '...', 0);
  try
    { Doc thuoc tinh: Obj.Path (: string) }
  finally
    Obj.Free();
  end;
end.
```

#### record `TDirEntry`

```pascal
  TDirEntry = record
    public Name: string;
    public Kind: TFileKind;
    public Size: Int64;
    public ModifiedMillis: Int64;
    public Permissions: Int32;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function FindFiles(const ARoot: string; const APattern: string): TList<String>;` | `Res := FindFiles('...', '...');` |
| `function FindFiles(const ARoot: string; AMatch: TPredicate<String>): TList<String>;` | `Res := FindFiles('...', AAMatch);` |
| `function MatchGlob(const AName: string; const APattern: string): Boolean;` | `Res := MatchGlob('...', '...');` |
| `function GetFileKind(const APath: string; AFollowLinks: Boolean = <default>): TFileKind;` | `Res := GetFileKind('...', True);` |
| `function FileSize(const APath: string): Int64;` | `Res := FileSize('...');` |
| `function GetModifiedMillis(const APath: string): Int64;` | `Res := GetModifiedMillis('...');` |
| `function GetModified(const APath: string): TInstant;` | `Res := GetModified('...');` |
| `procedure SetModifiedMillis(const APath: string; AMillis: Int64);` | `SetModifiedMillis('...', 0);` |
| `procedure SetModified(const APath: string; const AWhen: TInstant);` | `SetModified('...', AAWhen);` |
| `function GetPermissions(const APath: string): Int32;` | `Res := GetPermissions('...');` |
| `procedure SetPermissions(const APath: string; AMode: Int32);` | `SetPermissions('...', 0);` |
| `function IsReadable(const APath: string): Boolean;` | `Res := IsReadable('...');` |
| `function IsWritable(const APath: string): Boolean;` | `Res := IsWritable('...');` |
| `function IsExecutable(const APath: string): Boolean;` | `Res := IsExecutable('...');` |
| `function IsHidden(const APath: string): Boolean;` | `Res := IsHidden('...');` |
| `procedure CreateSymlink(const ATarget: string; const ALinkPath: string);` | `CreateSymlink('...', '...');` |
| `function ReadSymlink(const ALinkPath: string): string;` | `Res := ReadSymlink('...');` |
| `procedure DeleteDirectory(const APath: string);` | `DeleteDirectory('...');` |
| `procedure DeleteTree(const APath: string);` | `DeleteTree('...');` |
| `procedure CopyFile(const ASource: string; const ATarget: string; AReplace: Boolean = <default>; AKeepModified: Boolean = <default>);` | `CopyFile('...', '...', True, True);` |
| `procedure CopyTree(const ASource: string; const ATarget: string; AKeepModified: Boolean = <default>);` | `CopyTree('...', '...', True);` |
| `procedure MovePath(const ASource: string; const ATarget: string; AReplace: Boolean = <default>);` | `MovePath('...', '...', True);` |
| `procedure MoveByCopy(const ASource: string; const ATarget: string);` | `MoveByCopy('...', '...');` |
| `function ListDirectory(const APath: string): TList<IO.Files.TDirEntry>;` | `Res := ListDirectory('...');` |
| `function MoveToTrash(const APath: string): Boolean;` | `Res := MoveToTrash('...');` |
| `function TrashTo(const APath: string; const ATrashDir: string): Boolean;` | `Res := TrashTo('...', '...');` |

---

## Unit `IO.Process`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,StrUtils,Generics.Collections`

### Cây kế thừa Class
```text
Exception
  `-- EProcessStartError
TObject
  `-- TSubprocess
```

#### class `EProcessStartError`

- **Kế thừa**: `Exception`

```pascal
  EProcessStartError = class(Exception)
  end;
```

**Mẫu sử dụng (`EProcessStartError`):**
```pascal
uses IO.Process;
var
  Obj: EProcessStartError;
begin
  Obj := EProcessStartError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TSubprocess`

- **Kế thừa**: `TObject`

```pascal
  TSubprocess = class
    private FExecutable: string;
    private FArgs: TList<String>;
    private FWorkingDirectory: string;
    private FEnvironment: TDictionary<string,string>;
    private FStarted: Boolean;
    private FChild: Int64;
    private FIn: Int32;
    private FOut: Int32;
    private FErr: Int32;
    private FExited: Boolean;
    private FExitCode: Int32;
    private function GetEnvironment(): TDictionary<string,string>;
    public constructor Create(const AExecutable: string);
    public procedure Destroy(); override;
    public procedure Start();
    public function WriteInput(const AData: string): Boolean;
    public procedure CloseInput();
    public function Read(ATimeoutMs: Int32; out AOutput: string; out AError: string): Boolean;
    public procedure ReadToEnd(out AOutput: string; out AError: string);
    public function Running(): Boolean;
    public function WaitForExit(): Int32;
    public procedure Terminate();
    public procedure Kill();
    public function Pid(): Int32;
    public property Executable: string read FExecutable;
    public property Args: TList<String> read FArgs;
    public property WorkingDirectory: string read FWorkingDirectory write FWorkingDirectory;
    public property Environment: TDictionary<string,string> read GetEnvironment;
    public property ExitCode: Int32 read FExitCode;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Executable` | `string` | `read` |
| `Args` | `TList<String>` | `read` |
| `WorkingDirectory` | `string` | `read / write` |
| `Environment` | `TDictionary<string,string>` | `read` |
| `ExitCode` | `Int32` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetEnvironment(): TDictionary<string,string>;` |
| `public` | `constructor Create(const AExecutable: string);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Start();` |
| `public` | `function WriteInput(const AData: string): Boolean;` |
| `public` | `procedure CloseInput();` |
| `public` | `function Read(ATimeoutMs: Int32; out AOutput: string; out AError: string): Boolean;` |
| `public` | `procedure ReadToEnd(out AOutput: string; out AError: string);` |
| `public` | `function Running(): Boolean;` |
| `public` | `function WaitForExit(): Int32;` |
| `public` | `procedure Terminate();` |
| `public` | `procedure Kill();` |
| `public` | `function Pid(): Int32;` |

**Mẫu sử dụng (`TSubprocess`):**
```pascal
uses IO.Process;
var
  Obj: TSubprocess;
begin
  Obj := TSubprocess.Create('...');
  try
    Obj.WorkingDirectory := '...';
    Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

#### record `TProcessOutput`

```pascal
  TProcessOutput = record
    public Output: string;
    public Error: string;
    public ExitCode: Int32;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function RunProcess(const AExecutable: string; const AArgs: array of string; const AWorkingDirectory: string): TProcessOutput;` | `Res := RunProcess('...', '...', '...');` |

---

## Unit `IO.Watch`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Generics.Collections`

### Cây kế thừa Class
```text
TObject
  `-- TFileWatcher
Exception
  `-- EFileWatchError
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFileChangeKind = (fcChanged, fcDeleted);
```

#### record `TFileChange`

```pascal
  TFileChange = record
    public Path: string;
    public Kind: TFileChangeKind;
  end;
```

#### class `TFileWatcher`

- **Kế thừa**: `TObject`

```pascal
  TFileWatcher = class
    private FSet: Int64;
    private FPaths: TDictionary<Int64,string>;
    private FIds: TDictionary<string,Int64>;
    private FBuf: Pointer;
    private procedure Drop(AId: Int64);
    private procedure Note(AChanges: TList<IO.Watch.TFileChange>; const APath: string; AKind: TFileChangeKind);
    public constructor Create();
    public procedure Destroy(); override;
    public function Watch(const APath: string): Boolean;
    public procedure Unwatch(const APath: string);
    public function Watching(const APath: string): Boolean;
    public function Wait(ATimeoutMs: Int32): TList<IO.Watch.TFileChange>;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Drop(AId: Int64);` |
| `private` | `procedure Note(AChanges: TList<IO.Watch.TFileChange>; const APath: string; AKind: TFileChangeKind);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Watch(const APath: string): Boolean;` |
| `public` | `procedure Unwatch(const APath: string);` |
| `public` | `function Watching(const APath: string): Boolean;` |
| `public` | `function Wait(ATimeoutMs: Int32): TList<IO.Watch.TFileChange>;` |

**Mẫu sử dụng (`TFileWatcher`):**
```pascal
uses IO.Watch;
var
  Obj: TFileWatcher;
begin
  Obj := TFileWatcher.Create();
  try
    Res := Obj.Watch('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `EFileWatchError`

- **Kế thừa**: `Exception`

```pascal
  EFileWatchError = class(Exception)
  end;
```

**Mẫu sử dụng (`EFileWatchError`):**
```pascal
uses IO.Watch;
var
  Obj: EFileWatchError;
begin
  Obj := EFileWatchError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Json.Parser`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,StrUtils,Json.Types`

### Cây kế thừa Class
```text
Exception
  `-- EJSONParseError
TObject
  `-- TJSONParser
```

#### class `EJSONParseError`

- **Kế thừa**: `Exception`

```pascal
  EJSONParseError = class(Exception)
  end;
```

**Mẫu sử dụng (`EJSONParseError`):**
```pascal
uses Json.Parser;
var
  Obj: EJSONParseError;
begin
  Obj := EJSONParseError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONParser`

- **Kế thừa**: `TObject`

```pascal
  TJSONParser = class
    private FText: string;
    private FPos: Int;
    private FLen: Int;
    private procedure Fail(const AMsg: string);
    private procedure SkipWhitespace();
    private function Peek(): Int;
    private function ParseValue(): TJSONData;
    private function ParseObject(): TJSONObject;
    private function ParseArray(): TJSONArray;
    private function ParseStringRaw(): string;
    private function ParseHex4(): Int;
    private function ParseNumber(): TJSONData;
    private function ParseLiteral(): TJSONData;
    public constructor Create(const AText: string);
    public function Parse(): TJSONData;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Fail(const AMsg: string);` |
| `private` | `procedure SkipWhitespace();` |
| `private` | `function Peek(): Int;` |
| `private` | `function ParseValue(): TJSONData;` |
| `private` | `function ParseObject(): TJSONObject;` |
| `private` | `function ParseArray(): TJSONArray;` |
| `private` | `function ParseStringRaw(): string;` |
| `private` | `function ParseHex4(): Int;` |
| `private` | `function ParseNumber(): TJSONData;` |
| `private` | `function ParseLiteral(): TJSONData;` |
| `public` | `constructor Create(const AText: string);` |
| `public` | `function Parse(): TJSONData;` |

**Mẫu sử dụng (`TJSONParser`):**
```pascal
uses Json.Parser;
var
  Obj: TJSONParser;
begin
  Obj := TJSONParser.Create('...');
  try
    Res := Obj.Parse();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Json.Reader`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `Json.Types,Json.Parser`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GetJSON(const AText: string): TJSONData;` | `Res := GetJSON('...');` |

---

## Unit `Json.Types`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3
- **Uses**: `SysUtils,Json.Writer`

### Cây kế thừa Class
```text
Exception
  `-- EJSONTypeError
TObject
  `-- TJSONData
      |-- TJSONNull
      |-- TJSONBoolean
      |-- TJSONString
      |-- TJSONNumber
      |-- TJSONArray
      `-- TJSONObject
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TJSONType = (jtNull, jtBoolean, jtNumber, jtString, jtArray, jtObject);
```

#### class `EJSONTypeError`

- **Kế thừa**: `Exception`

```pascal
  EJSONTypeError = class(Exception)
  end;
```

**Mẫu sử dụng (`EJSONTypeError`):**
```pascal
uses Json.Types;
var
  Obj: EJSONTypeError;
begin
  Obj := EJSONTypeError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONData`

- **Kế thừa**: `TObject`

```pascal
  TJSONData = class
    protected function GetJSONType(): TJSONType; virtual;
    protected function GetCount(): Int; virtual;
    protected function GetAsString(): string; virtual;
    protected function GetAsInt64(): Int64; virtual;
    protected function GetAsFloat(): Float64; virtual;
    protected function GetAsBoolean(): Boolean; virtual;
    protected procedure WriteTo(AWriter: TJSONWriter); virtual;
    public function IsNull(): Boolean;
    public function AsJSON(): string;
    public function FormatJSON(): string; overload;
    public function FormatJSON(AIndent: Int): string; overload;
    public function FindPath(const APath: string): TJSONData;
    public property JSONType: TJSONType read GetJSONType;
    public property Count: Int read GetCount;
    public property AsString: string read GetAsString;
    public property AsInt64: Int64 read GetAsInt64;
    public property AsFloat: Float64 read GetAsFloat;
    public property AsBoolean: Boolean read GetAsBoolean;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `JSONType` | `TJSONType` | `read` |
| `Count` | `Int` | `read` |
| `AsString` | `string` | `read` |
| `AsInt64` | `Int64` | `read` |
| `AsFloat` | `Float64` | `read` |
| `AsBoolean` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetJSONType(): TJSONType; virtual;` |
| `protected` | `function GetCount(): Int; virtual;` |
| `protected` | `function GetAsString(): string; virtual;` |
| `protected` | `function GetAsInt64(): Int64; virtual;` |
| `protected` | `function GetAsFloat(): Float64; virtual;` |
| `protected` | `function GetAsBoolean(): Boolean; virtual;` |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); virtual;` |
| `public` | `function IsNull(): Boolean;` |
| `public` | `function AsJSON(): string;` |
| `public` | `function FormatJSON(): string; overload;` |
| `public` | `function FormatJSON(AIndent: Int): string; overload;` |
| `public` | `function FindPath(const APath: string): TJSONData;` |

**Mẫu sử dụng (`TJSONData`):**
```pascal
uses Json.Types;
var
  Obj: TJSONData;
begin
  Obj := TJSONData.Create();
  try
    { Doc thuoc tinh: Obj.JSONType (: TJSONType) }
    Res := Obj.IsNull();
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONNull`

- **Kế thừa**: `TJSONData`

```pascal
  TJSONNull = class(TJSONData)
    protected function GetJSONType(): TJSONType; override;
    protected function GetAsString(): string; override;
    protected procedure WriteTo(AWriter: TJSONWriter); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` |

**Mẫu sử dụng (`TJSONNull`):**
```pascal
uses Json.Types;
var
  Obj: TJSONNull;
begin
  Obj := TJSONNull.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONBoolean`

- **Kế thừa**: `TJSONData`

```pascal
  TJSONBoolean = class(TJSONData)
    protected FValue: Boolean;
    protected function GetJSONType(): TJSONType; override;
    protected function GetAsString(): string; override;
    protected function GetAsBoolean(): Boolean; override;
    protected function GetAsInt64(): Int64; override;
    protected procedure WriteTo(AWriter: TJSONWriter); override;
    public constructor Create(AValue: Boolean);
    public property Value: Boolean read FValue write FValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `protected` | `function GetAsBoolean(): Boolean; override;` |
| `protected` | `function GetAsInt64(): Int64; override;` |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` |
| `public` | `constructor Create(AValue: Boolean);` |

**Mẫu sử dụng (`TJSONBoolean`):**
```pascal
uses Json.Types;
var
  Obj: TJSONBoolean;
begin
  Obj := TJSONBoolean.Create(True);
  try
    Obj.Value := True;
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONString`

- **Kế thừa**: `TJSONData`

```pascal
  TJSONString = class(TJSONData)
    protected FValue: string;
    protected function GetJSONType(): TJSONType; override;
    protected function GetAsString(): string; override;
    protected function GetAsInt64(): Int64; override;
    protected function GetAsFloat(): Float64; override;
    protected function GetAsBoolean(): Boolean; override;
    protected procedure WriteTo(AWriter: TJSONWriter); override;
    public constructor Create(const AValue: string);
    public property Value: string read FValue write FValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `protected` | `function GetAsInt64(): Int64; override;` |
| `protected` | `function GetAsFloat(): Float64; override;` |
| `protected` | `function GetAsBoolean(): Boolean; override;` |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` |
| `public` | `constructor Create(const AValue: string);` |

**Mẫu sử dụng (`TJSONString`):**
```pascal
uses Json.Types;
var
  Obj: TJSONString;
begin
  Obj := TJSONString.Create('...');
  try
    Obj.Value := '...';
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONNumber`

- **Kế thừa**: `TJSONData`

```pascal
  TJSONNumber = class(TJSONData)
    protected FInt: Int64;
    protected FFloat: Float64;
    protected FIsInt: Boolean;
    protected FText: string;
    protected function GetJSONType(): TJSONType; override;
    protected function GetAsString(): string; override;
    protected function GetAsInt64(): Int64; override;
    protected function GetAsFloat(): Float64; override;
    protected function GetAsBoolean(): Boolean; override;
    protected procedure WriteTo(AWriter: TJSONWriter); override;
    public constructor CreateInt(AValue: Int64);
    public constructor CreateFloat(AValue: Float64);
    public constructor CreateText(const AText: string; AIsInt: Boolean);
    public property IsInteger: Boolean read FIsInt;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `IsInteger` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `protected` | `function GetAsInt64(): Int64; override;` |
| `protected` | `function GetAsFloat(): Float64; override;` |
| `protected` | `function GetAsBoolean(): Boolean; override;` |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` |
| `public` | `constructor CreateInt(AValue: Int64);` |
| `public` | `constructor CreateFloat(AValue: Float64);` |
| `public` | `constructor CreateText(const AText: string; AIsInt: Boolean);` |

**Mẫu sử dụng (`TJSONNumber`):**
```pascal
uses Json.Types;
var
  Obj: TJSONNumber;
begin
  Obj := TJSONNumber.Create();
  try
    { Doc thuoc tinh: Obj.IsInteger (: Boolean) }
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONArray`

- **Kế thừa**: `TJSONData`

```pascal
  TJSONArray = class(TJSONData)
    private FItems: array of Json.Types.TJSONData;
    protected function GetJSONType(): TJSONType; override;
    protected function GetCount(): Int; override;
    protected procedure WriteTo(AWriter: TJSONWriter); override;
    public function Add(AValue: TJSONData): Int; overload;
    public function Add(const AValue: string): Int; overload;
    public function Add(AValue: Int64): Int; overload;
    public function Add(AValue: Boolean): Int; overload;
    public function Add(AValue: Float64): Int; overload;
    public function AddNull(): Int;
    public function Extract(AIndex: Int): TJSONData;
    public procedure Delete(AIndex: Int);
    public procedure Clear();
    public function GetItem(AIndex: Int): TJSONData;
    public function GetStrings(AIndex: Int): string;
    public function GetIntegers(AIndex: Int): Int64;
    public function GetBooleans(AIndex: Int): Boolean;
    public function GetObjects(AIndex: Int): TJSONObject;
    public function GetArrays(AIndex: Int): TJSONArray;
    public property Items[AIndex: Int]: TJSONData read GetItem; default;
    public property Strings[AIndex: Int]: string read GetStrings;
    public property Integers[AIndex: Int]: Int64 read GetIntegers;
    public property Booleans[AIndex: Int]: Boolean read GetBooleans;
    public property Objects[AIndex: Int]: TJSONObject read GetObjects;
    public property Arrays[AIndex: Int]: TJSONArray read GetArrays;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Items` | `TJSONData` | `read` |
| `Strings` | `string` | `read` |
| `Integers` | `Int64` | `read` |
| `Booleans` | `Boolean` | `read` |
| `Objects` | `TJSONObject` | `read` |
| `Arrays` | `TJSONArray` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` |
| `protected` | `function GetCount(): Int; override;` |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` |
| `public` | `function Add(AValue: TJSONData): Int; overload;` |
| `public` | `function Add(const AValue: string): Int; overload;` |
| `public` | `function Add(AValue: Int64): Int; overload;` |
| `public` | `function Add(AValue: Boolean): Int; overload;` |
| `public` | `function Add(AValue: Float64): Int; overload;` |
| `public` | `function AddNull(): Int;` |
| `public` | `function Extract(AIndex: Int): TJSONData;` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `procedure Clear();` |
| `public` | `function GetItem(AIndex: Int): TJSONData;` |
| `public` | `function GetStrings(AIndex: Int): string;` |
| `public` | `function GetIntegers(AIndex: Int): Int64;` |
| `public` | `function GetBooleans(AIndex: Int): Boolean;` |
| `public` | `function GetObjects(AIndex: Int): TJSONObject;` |
| `public` | `function GetArrays(AIndex: Int): TJSONArray;` |

**Mẫu sử dụng (`TJSONArray`):**
```pascal
uses Json.Types;
var
  Obj: TJSONArray;
begin
  Obj := TJSONArray.Create();
  try
    { Doc thuoc tinh: Obj.Items (: TJSONData) }
    Res := Obj.Add(AAValue);
  finally
    Obj.Free();
  end;
end.
```

#### class `TJSONObject`

- **Kế thừa**: `TJSONData`

```pascal
  TJSONObject = class(TJSONData)
    private FNames: array of string;
    private FValues: array of Json.Types.TJSONData;
    private procedure RemoveIndex(AIndex: Int);
    private function Member(const AName: string; AType: TJSONType): TJSONData;
    protected function GetJSONType(): TJSONType; override;
    protected function GetCount(): Int; override;
    protected procedure WriteTo(AWriter: TJSONWriter); override;
    public function Add(const AName: string; AValue: TJSONData): Int; overload;
    public function Add(const AName: string; const AValue: string): Int; overload;
    public function Add(const AName: string; AValue: Int64): Int; overload;
    public function Add(const AName: string; AValue: Boolean): Int; overload;
    public function Add(const AName: string; AValue: Float64): Int; overload;
    public function AddNull(const AName: string): Int;
    public function Find(const AName: string): TJSONData;
    public function Contains(const AName: string): Boolean;
    public function Extract(const AName: string): TJSONData;
    public function Remove(const AName: string): Boolean;
    public procedure Delete(AIndex: Int);
    public procedure Clear();
    public function GetByName(const AName: string): TJSONData;
    public function GetName(AIndex: Int): string;
    public function GetItem(AIndex: Int): TJSONData;
    public function IndexOfName(const AName: string): Int;
    public function GetStrings(const AName: string): string;
    public function GetIntegers(const AName: string): Int64;
    public function GetBooleans(const AName: string): Boolean;
    public function GetObjects(const AName: string): TJSONObject;
    public function GetArrays(const AName: string): TJSONArray;
    public property Values[AName: string]: TJSONData read GetByName; default;
    public property Names[AIndex: Int]: string read GetName;
    public property ItemsByIndex[AIndex: Int]: TJSONData read GetItem;
    public property Strings[AName: string]: string read GetStrings;
    public property Integers[AName: string]: Int64 read GetIntegers;
    public property Booleans[AName: string]: Boolean read GetBooleans;
    public property Objects[AName: string]: TJSONObject read GetObjects;
    public property Arrays[AName: string]: TJSONArray read GetArrays;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Values` | `TJSONData` | `read` |
| `Names` | `string` | `read` |
| `ItemsByIndex` | `TJSONData` | `read` |
| `Strings` | `string` | `read` |
| `Integers` | `Int64` | `read` |
| `Booleans` | `Boolean` | `read` |
| `Objects` | `TJSONObject` | `read` |
| `Arrays` | `TJSONArray` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure RemoveIndex(AIndex: Int);` |
| `private` | `function Member(const AName: string; AType: TJSONType): TJSONData;` |
| `protected` | `function GetJSONType(): TJSONType; override;` |
| `protected` | `function GetCount(): Int; override;` |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` |
| `public` | `function Add(const AName: string; AValue: TJSONData): Int; overload;` |
| `public` | `function Add(const AName: string; const AValue: string): Int; overload;` |
| `public` | `function Add(const AName: string; AValue: Int64): Int; overload;` |
| `public` | `function Add(const AName: string; AValue: Boolean): Int; overload;` |
| `public` | `function Add(const AName: string; AValue: Float64): Int; overload;` |
| `public` | `function AddNull(const AName: string): Int;` |
| `public` | `function Find(const AName: string): TJSONData;` |
| `public` | `function Contains(const AName: string): Boolean;` |
| `public` | `function Extract(const AName: string): TJSONData;` |
| `public` | `function Remove(const AName: string): Boolean;` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `procedure Clear();` |
| `public` | `function GetByName(const AName: string): TJSONData;` |
| `public` | `function GetName(AIndex: Int): string;` |
| `public` | `function GetItem(AIndex: Int): TJSONData;` |
| `public` | `function IndexOfName(const AName: string): Int;` |
| `public` | `function GetStrings(const AName: string): string;` |
| `public` | `function GetIntegers(const AName: string): Int64;` |
| `public` | `function GetBooleans(const AName: string): Boolean;` |
| `public` | `function GetObjects(const AName: string): TJSONObject;` |
| `public` | `function GetArrays(const AName: string): TJSONArray;` |

**Mẫu sử dụng (`TJSONObject`):**
```pascal
uses Json.Types;
var
  Obj: TJSONObject;
begin
  Obj := TJSONObject.Create();
  try
    { Doc thuoc tinh: Obj.Values (: TJSONData) }
    Res := Obj.Add('...', AAValue);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function AsJSON(AData: TJSONData): string;` | `Res := AsJSON(AAData);` |
| `function FormatJSON(AData: TJSONData): string;` | `Res := FormatJSON(AAData);` |
| `function FormatJSON(AData: TJSONData; AIndent: Int): string;` | `Res := FormatJSON(AAData, 0);` |

---

## Unit `Json.Writer`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,StrUtils`

### Cây kế thừa Class
```text
Exception
  `-- EJSONWriterError
TObject
  `-- TJSONWriter
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TJSONContainerKind = (ckObject, ckArray);
```

#### class `EJSONWriterError`

- **Kế thừa**: `Exception`

```pascal
  EJSONWriterError = class(Exception)
  end;
```

**Mẫu sử dụng (`EJSONWriterError`):**
```pascal
uses Json.Writer;
var
  Obj: EJSONWriterError;
begin
  Obj := EJSONWriterError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### record `TJSONFrame`

```pascal
  TJSONFrame = record
    public Kind: TJSONContainerKind;
    public Count: Int;
  end;
```

#### class `TJSONWriter`

- **Kế thừa**: `TObject`

```pascal
  TJSONWriter = class
    private FSB: TStringBuilder;
    private FPretty: Boolean;
    private FIndent: Int;
    private FStack: array of Json.Writer.TJSONFrame;
    private FPending: Boolean;
    private procedure NewlineIndent(ALevel: Int);
    private procedure PreValue();
    private procedure WriteEscaped(const S: string);
    public constructor Create();
    public procedure Destroy(); override;
    public procedure BeginObject();
    public procedure EndObject();
    public procedure BeginArray();
    public procedure EndArray();
    public procedure WriteString(const AName: string; const AValue: string); overload;
    public procedure WriteInt(const AName: string; AValue: Int64); overload;
    public procedure WriteBool(const AName: string; AValue: Boolean); overload;
    public procedure WriteFloat(const AName: string; AValue: Float64); overload;
    public procedure WriteNull(const AName: string);
    public procedure WriteStringValue(const AValue: string);
    public procedure WriteIntValue(AValue: Int64);
    public procedure WriteBoolValue(AValue: Boolean);
    public procedure WriteFloatValue(AValue: Float64);
    public procedure WriteNullValue();
    public procedure WriteKey(const AName: string);
    public procedure WriteRaw(const AJSONFragment: string);
    public function ToString(): string; override;
    public procedure Reset();
    public property Pretty: Boolean read FPretty write FPretty;
    public property Indent: Int read FIndent write FIndent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Pretty` | `Boolean` | `read / write` |
| `Indent` | `Int` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure NewlineIndent(ALevel: Int);` |
| `private` | `procedure PreValue();` |
| `private` | `procedure WriteEscaped(const S: string);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure BeginObject();` |
| `public` | `procedure EndObject();` |
| `public` | `procedure BeginArray();` |
| `public` | `procedure EndArray();` |
| `public` | `procedure WriteString(const AName: string; const AValue: string); overload;` |
| `public` | `procedure WriteInt(const AName: string; AValue: Int64); overload;` |
| `public` | `procedure WriteBool(const AName: string; AValue: Boolean); overload;` |
| `public` | `procedure WriteFloat(const AName: string; AValue: Float64); overload;` |
| `public` | `procedure WriteNull(const AName: string);` |
| `public` | `procedure WriteStringValue(const AValue: string);` |
| `public` | `procedure WriteIntValue(AValue: Int64);` |
| `public` | `procedure WriteBoolValue(AValue: Boolean);` |
| `public` | `procedure WriteFloatValue(AValue: Float64);` |
| `public` | `procedure WriteNullValue();` |
| `public` | `procedure WriteKey(const AName: string);` |
| `public` | `procedure WriteRaw(const AJSONFragment: string);` |
| `public` | `function ToString(): string; override;` |
| `public` | `procedure Reset();` |

**Mẫu sử dụng (`TJSONWriter`):**
```pascal
uses Json.Writer;
var
  Obj: TJSONWriter;
begin
  Obj := TJSONWriter.Create();
  try
    Obj.Pretty := True;
    Obj.BeginObject();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function JSONEscape(const S: string): string;` | `Res := JSONEscape('...');` |

---

## Unit `Log.Logger`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TObject
  `-- TLogger
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TLogLevel = (llDebug, llInfo, llWarn, llError);
```

#### class `TLogger`

- **Kế thừa**: `TObject`

```pascal
  TLogger = class
    private FName: string;
    private FMinLevel: TLogLevel;
    private FConsoleEnabled: Boolean;
    private FFilePath: string;
    private FMaxFileBytes: Int64;
    private FMaxBackups: Int32;
    private FCurrentBytes: Int64;
    private procedure RotateIfNeeded(AIncomingBytes: Int);
    private procedure WriteFileLine(const ALine: string);
    public constructor Create(const AName: string = <default>);
    public procedure Log(ALevel: TLogLevel; const AMsg: string);
    public procedure Debug(const AMsg: string);
    public procedure Info(const AMsg: string);
    public procedure Warn(const AMsg: string);
    public procedure Error(const AMsg: string);
    public property Name: string read FName write FName;
    public property MinLevel: TLogLevel read FMinLevel write FMinLevel;
    public property ConsoleEnabled: Boolean read FConsoleEnabled write FConsoleEnabled;
    public property LogFilePath: string read FFilePath write FFilePath;
    public property MaxFileBytes: Int64 read FMaxFileBytes write FMaxFileBytes;
    public property MaxBackups: Int32 read FMaxBackups write FMaxBackups;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Name` | `string` | `read / write` |
| `MinLevel` | `TLogLevel` | `read / write` |
| `ConsoleEnabled` | `Boolean` | `read / write` |
| `LogFilePath` | `string` | `read / write` |
| `MaxFileBytes` | `Int64` | `read / write` |
| `MaxBackups` | `Int32` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure RotateIfNeeded(AIncomingBytes: Int);` |
| `private` | `procedure WriteFileLine(const ALine: string);` |
| `public` | `constructor Create(const AName: string = <default>);` |
| `public` | `procedure Log(ALevel: TLogLevel; const AMsg: string);` |
| `public` | `procedure Debug(const AMsg: string);` |
| `public` | `procedure Info(const AMsg: string);` |
| `public` | `procedure Warn(const AMsg: string);` |
| `public` | `procedure Error(const AMsg: string);` |

**Mẫu sử dụng (`TLogger`):**
```pascal
uses Log.Logger;
var
  Obj: TLogger;
begin
  Obj := TLogger.Create('...');
  try
    Obj.Name := '...';
    Obj.Log(AALevel, '...');
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Math`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 1 | **Vars**: 0 | **Routines**: 53
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- ERandomError
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `Pi` | `3.14159265358979323846` |

#### class `ERandomError`

- **Kế thừa**: `Exception`

```pascal
  ERandomError = class(Exception)
  end;
```

**Mẫu sử dụng (`ERandomError`):**
```pascal
uses Math;
var
  Obj: ERandomError;
begin
  Obj := ERandomError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### record `TRandom`

```pascal
  TRandom = record
    private FS0: UInt64;
    private FS1: UInt64;
    private FS2: UInt64;
    private FS3: UInt64;
    private FSeed: UInt64;
    private function Bounded(ABound: UInt64): UInt64;
    public class function Create(ASeed: UInt64): TRandom; overload;
    public class function Create(): TRandom; overload;
    public function NextUInt64(): UInt64;
    public function Next(N: Int): Int; overload;
    public function Next(Lo: Int; Hi: Int): Int; overload;
    public function NextFloat(): Float64;
    public function Gaussian(Mean: Float64; StdDev: Float64): Float64;
    public property Seed: UInt64 read FSeed;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Seed` | `UInt64` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function Bounded(ABound: UInt64): UInt64;` |
| `public` | `class function Create(ASeed: UInt64): TRandom; overload;` |
| `public` | `class function Create(): TRandom; overload;` |
| `public` | `function NextUInt64(): UInt64;` |
| `public` | `function Next(N: Int): Int; overload;` |
| `public` | `function Next(Lo: Int; Hi: Int): Int; overload;` |
| `public` | `function NextFloat(): Float64;` |
| `public` | `function Gaussian(Mean: Float64; StdDev: Float64): Float64;` |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function Exp(X: Float64): Float64; external name '_BlaiseExp';` | `Res := Exp(1.0);` |
| `function Exp(X: Float32): Float32;` | `Res := Exp(1.0);` |
| `function Expm1(X: Float64): Float64; external name '_BlaiseExpm1';` | `Res := Expm1(1.0);` |
| `function Expm1(X: Float32): Float32;` | `Res := Expm1(1.0);` |
| `function Ln(X: Float64): Float64; external name '_BlaiseLn';` | `Res := Ln(1.0);` |
| `function Log2(X: Float64): Float64; external name '_BlaiseLog2';` | `Res := Log2(1.0);` |
| `function Log10(X: Float64): Float64; external name '_BlaiseLog10';` | `Res := Log10(1.0);` |
| `function Power(Base: Float64; Exponent: Float64): Float64; external name '_BlaisePow';` | `Res := Power(1.0, 1.0);` |
| `function Sin(X: Float64): Float64; external name '_BlaiseSin';` | `Res := Sin(1.0);` |
| `function Sin(X: Float32): Float32;` | `Res := Sin(1.0);` |
| `function Cos(X: Float64): Float64; external name '_BlaiseCos';` | `Res := Cos(1.0);` |
| `function Cos(X: Float32): Float32;` | `Res := Cos(1.0);` |
| `function Tan(X: Float64): Float64; external name '_BlaiseTan';` | `Res := Tan(1.0);` |
| `function Tan(X: Float32): Float32;` | `Res := Tan(1.0);` |
| `function ArcSin(X: Float64): Float64; external name '_BlaiseArcSin';` | `Res := ArcSin(1.0);` |
| `function ArcSin(X: Float32): Float32;` | `Res := ArcSin(1.0);` |
| `function ArcCos(X: Float64): Float64; external name '_BlaiseArcCos';` | `Res := ArcCos(1.0);` |
| `function ArcCos(X: Float32): Float32;` | `Res := ArcCos(1.0);` |
| `function ArcTan(X: Float64): Float64; external name '_BlaiseArcTan';` | `Res := ArcTan(1.0);` |
| `function ArcTan(X: Float32): Float32;` | `Res := ArcTan(1.0);` |
| `function ArcTan2(Y: Float64; X: Float64): Float64; external name '_BlaiseArcTan2';` | `Res := ArcTan2(1.0, 1.0);` |
| `function ArcTan2(Y: Float32; X: Float32): Float32;` | `Res := ArcTan2(1.0, 1.0);` |
| `function Sinh(X: Float64): Float64; external name '_BlaiseSinh';` | `Res := Sinh(1.0);` |
| `function Sinh(X: Float32): Float32;` | `Res := Sinh(1.0);` |
| `function Cosh(X: Float64): Float64; external name '_BlaiseCosh';` | `Res := Cosh(1.0);` |
| `function Cosh(X: Float32): Float32;` | `Res := Cosh(1.0);` |
| `function Tanh(X: Float64): Float64; external name '_BlaiseTanh';` | `Res := Tanh(1.0);` |
| `function Tanh(X: Float32): Float32;` | `Res := Tanh(1.0);` |
| `function IsNaN(X: Float64): Boolean;` | `Res := IsNaN(1.0);` |
| `function IsInfinite(X: Float64): Boolean;` | `Res := IsInfinite(1.0);` |
| `function Min(A: Int32; B: Int32): Int32;` | `Res := Min(0, 0);` |
| `function Max(A: Int32; B: Int32): Int32;` | `Res := Max(0, 0);` |
| `function Min(A: Int64; B: Int64): Int64;` | `Res := Min(0, 0);` |
| `function Max(A: Int64; B: Int64): Int64;` | `Res := Max(0, 0);` |
| `function Min(A: Float64; B: Float64): Float64;` | `Res := Min(1.0, 1.0);` |
| `function Max(A: Float64; B: Float64): Float64;` | `Res := Max(1.0, 1.0);` |
| `function Sign(X: Int32): Int32;` | `Res := Sign(0);` |
| `function Sign(X: Int64): Int32;` | `Res := Sign(0);` |
| `function Sign(X: Float64): Int;` | `Res := Sign(1.0);` |
| `procedure DivMod(Dividend: Int; Divisor: Int; out Quotient: Int; out Remainder: Int);` | `DivMod(0, 0, OutQuotient, OutRemainder);` |
| `function InRange(Value: Int; Low: Int; High: Int): Boolean;` | `Res := InRange(0, 0, 0);` |
| `function InRange(Value: Float64; Low: Float64; High: Float64): Boolean;` | `Res := InRange(1.0, 1.0, 1.0);` |
| `function EnsureRange(Value: Int; Low: Int; High: Int): Int;` | `Res := EnsureRange(0, 0, 0);` |
| `function EnsureRange(Value: Float64; Low: Float64; High: Float64): Float64;` | `Res := EnsureRange(1.0, 1.0, 1.0);` |
| `function Frac(X: Float64): Float64;` | `Res := Frac(1.0);` |
| `function Frac(X: Float32): Float32;` | `Res := Frac(1.0);` |
| `function DegToRad(Degrees: Float64): Float64;` | `Res := DegToRad(1.0);` |
| `function DegToRad(Degrees: Float32): Float32;` | `Res := DegToRad(1.0);` |
| `function RadToDeg(Radians: Float64): Float64;` | `Res := RadToDeg(1.0);` |
| `function RadToDeg(Radians: Float32): Float32;` | `Res := RadToDeg(1.0);` |
| `function Random(): Float64;` | `Res := Random();` |
| `function Random(N: Int): Int;` | `Res := Random(0);` |
| `function Random(Lo: Int; Hi: Int): Int;` | `Res := Random(0, 0);` |

---

## Unit `Net.Http.Client`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 1 | **Vars**: 0 | **Routines**: 3
- **Uses**: `SysUtils,StrUtils,Classes,Generics.Collections,Net.Uri,Net.Tcp`

### Cây kế thừa Class
```text
TObject
  `-- THttpTlsDialer
TObject
  `-- THttpConn
TObject
  `-- THttpClientResponse
TObject
  `-- THttpClient
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `DEFAULT_MAX_REDIRECTS` | `5` |

#### interface `IHttpTlsStream`
```pascal
  IHttpTlsStream = interface
    function Read(AMaxBytes: Int): string;
    function Write(const AData: string): Boolean;
    procedure Close();
    function IsClosed(): Boolean;
  end;
```

#### class `THttpTlsDialer`

- **Kế thừa**: `TObject`

```pascal
  THttpTlsDialer = class
    public function Dial(const AHost: string; APort: UInt16; AVerify: Boolean; const ACaFile: string; AConnectTimeoutMs: Int64; AIoTimeoutMs: Int64): IHttpTlsStream; virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Dial(const AHost: string; APort: UInt16; AVerify: Boolean; const ACaFile: string; AConnectTimeoutMs: Int64; AIoTimeoutMs: Int64): IHttpTlsStream; virtual;` |

**Mẫu sử dụng (`THttpTlsDialer`):**
```pascal
uses Net.Http.Client;
var
  Obj: THttpTlsDialer;
begin
  Obj := THttpTlsDialer.Create();
  try
    Res := Obj.Dial('...', 0, True, '...', 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `THttpConn`

- **Kế thừa**: `TObject`

```pascal
  THttpConn = class
    private FTcp: TTcpConn;
    private FTls: IHttpTlsStream;
    private FBuf: string;
    private FClosed: Boolean;
    private function RawRead(AMaxBytes: Int): string;
    public constructor CreateTcp(ATcp: TTcpConn);
    public constructor CreateTls(ATls: IHttpTlsStream);
    public procedure Destroy(); override;
    public function Read(AMaxBytes: Int): string;
    public function ReadFull(ACount: Int): string;
    public function ReadLine(out ALine: string): Boolean;
    public procedure Unread(const AData: string);
    public function Write(const AData: string): Boolean;
    public procedure Close();
    public function IsClosed(): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `function RawRead(AMaxBytes: Int): string;` |
| `public` | `constructor CreateTcp(ATcp: TTcpConn);` |
| `public` | `constructor CreateTls(ATls: IHttpTlsStream);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Read(AMaxBytes: Int): string;` |
| `public` | `function ReadFull(ACount: Int): string;` |
| `public` | `function ReadLine(out ALine: string): Boolean;` |
| `public` | `procedure Unread(const AData: string);` |
| `public` | `function Write(const AData: string): Boolean;` |
| `public` | `procedure Close();` |
| `public` | `function IsClosed(): Boolean;` |

**Mẫu sử dụng (`THttpConn`):**
```pascal
uses Net.Http.Client;
var
  Obj: THttpConn;
begin
  Obj := THttpConn.Create();
  try
    Res := Obj.Read(0);
  finally
    Obj.Free();
  end;
end.
```

#### class `THttpClientResponse`

- **Kế thừa**: `TObject`

```pascal
  THttpClientResponse = class
    private FStatus: Int;
    private FStatusText: string;
    private FBody: string;
    private FHeaders: TOrderedDictionary<string,string>;
    private FKeepAlive: Boolean;
    public constructor Create();
    public procedure Destroy(); override;
    public function Header(const AName: string): string;
    public function HasHeader(const AName: string): Boolean;
    public property Status: Int read FStatus write FStatus;
    public property StatusText: string read FStatusText write FStatusText;
    public property Body: string read FBody write FBody;
    public property Headers: TOrderedDictionary<string,string> read FHeaders;
    public property KeepAlive: Boolean read FKeepAlive write FKeepAlive;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Status` | `Int` | `read / write` |
| `StatusText` | `string` | `read / write` |
| `Body` | `string` | `read / write` |
| `Headers` | `TOrderedDictionary<string,string>` | `read` |
| `KeepAlive` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Header(const AName: string): string;` |
| `public` | `function HasHeader(const AName: string): Boolean;` |

**Mẫu sử dụng (`THttpClientResponse`):**
```pascal
uses Net.Http.Client;
var
  Obj: THttpClientResponse;
begin
  Obj := THttpClientResponse.Create();
  try
    Obj.Status := 0;
    Res := Obj.Header('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `THttpClient`

- **Kế thừa**: `TObject`

```pascal
  THttpClient = class
    private FPool: TOrderedDictionary<string,Net.Http.Client.THttpConn>;
    private FPoolLock: TCriticalSection;
    private FMaxRedirects: Int;
    private FInsecureSkipVerify: Boolean;
    private FTrustCaFile: string;
    private FConnectTimeoutMs: Int64;
    private FReadTimeoutMs: Int64;
    private function PoolKey(AUri: TUri): string;
    private function TakeConn(AUri: TUri): THttpConn;
    private procedure ReturnConn(const AKey: string; AConn: THttpConn);
    private function DoRequest(const AMethod: string; AUri: TUri; AHeaders: TList<String>; const ABody: string): THttpClientResponse;
    public constructor Create();
    public procedure Destroy(); override;
    public function Get(const AUrl: string): THttpClientResponse;
    public function Post(const AUrl: string; const ABody: string; const AContentType: string): THttpClientResponse;
    public function Request(const AMethod: string; const AUrl: string; AHeaders: TList<String>; const ABody: string): THttpClientResponse;
    public property MaxRedirects: Int read FMaxRedirects write FMaxRedirects;
    public property InsecureSkipVerify: Boolean read FInsecureSkipVerify write FInsecureSkipVerify;
    public property TrustCaFile: string read FTrustCaFile write FTrustCaFile;
    public property ConnectTimeoutMs: Int64 read FConnectTimeoutMs write FConnectTimeoutMs;
    public property ReadTimeoutMs: Int64 read FReadTimeoutMs write FReadTimeoutMs;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `MaxRedirects` | `Int` | `read / write` |
| `InsecureSkipVerify` | `Boolean` | `read / write` |
| `TrustCaFile` | `string` | `read / write` |
| `ConnectTimeoutMs` | `Int64` | `read / write` |
| `ReadTimeoutMs` | `Int64` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function PoolKey(AUri: TUri): string;` |
| `private` | `function TakeConn(AUri: TUri): THttpConn;` |
| `private` | `procedure ReturnConn(const AKey: string; AConn: THttpConn);` |
| `private` | `function DoRequest(const AMethod: string; AUri: TUri; AHeaders: TList<String>; const ABody: string): THttpClientResponse;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Get(const AUrl: string): THttpClientResponse;` |
| `public` | `function Post(const AUrl: string; const ABody: string; const AContentType: string): THttpClientResponse;` |
| `public` | `function Request(const AMethod: string; const AUrl: string; AHeaders: TList<String>; const ABody: string): THttpClientResponse;` |

**Mẫu sử dụng (`THttpClient`):**
```pascal
uses Net.Http.Client;
var
  Obj: THttpClient;
begin
  Obj := THttpClient.Create();
  try
    Obj.MaxRedirects := 0;
    Res := Obj.Get('...');
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function ParseResponse(const ARaw: string): THttpClientResponse;` | `Res := ParseResponse('...');` |
| `procedure SetHttpTlsDialer(ADialer: THttpTlsDialer);` | `SetHttpTlsDialer(AADialer);` |
| `function HttpTlsDialer(): THttpTlsDialer;` | `Res := HttpTlsDialer();` |

---

## Unit `Net.Http.Server`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2
- **Uses**: `Generics.Collections,Net.Tcp`

### Cây kế thừa Class
```text
TObject
  `-- THttpRequest
TObject
  `-- THttpResponse
TObject
  `-- THttpServer
TObject
  `-- THttpFiberServer
```

#### class `THttpRequest`

- **Kế thừa**: `TObject`

```pascal
  THttpRequest = class
    public Method: string;
    public Path: string;
    public Query: TOrderedDictionary<string,string>;
    public RawHeaders: TList<String>;
    public WebSocketKey: string;
    public constructor Create();
    public procedure Destroy(); override;
    public function QueryParam(const AName: string): string;
    public function IsWebSocketUpgrade(): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function QueryParam(const AName: string): string;` |
| `public` | `function IsWebSocketUpgrade(): Boolean;` |

**Mẫu sử dụng (`THttpRequest`):**
```pascal
uses Net.Http.Server;
var
  Obj: THttpRequest;
begin
  Obj := THttpRequest.Create();
  try
    Res := Obj.QueryParam('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `THttpResponse`

- **Kế thừa**: `TObject`

```pascal
  THttpResponse = class
    public Status: Int;
    public ContentType: string;
    public Body: string;
    public ExtraHeaders: string;
    public constructor Create();
    public procedure SetText(AStatus: Int; const AContentType: string; const ABody: string);
    public procedure AddHeader(const AName: string; const AValue: string);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure SetText(AStatus: Int; const AContentType: string; const ABody: string);` |
| `public` | `procedure AddHeader(const AName: string; const AValue: string);` |

**Mẫu sử dụng (`THttpResponse`):**
```pascal
uses Net.Http.Server;
var
  Obj: THttpResponse;
begin
  Obj := THttpResponse.Create();
  try
    Obj.SetText(0, '...', '...');
  finally
    Obj.Free();
  end;
end.
```

#### interface `IRequestHandler`
```pascal
  IRequestHandler = interface
    procedure Handle(ARequest: THttpRequest; AResponse: THttpResponse);
  end;
```

#### class `THttpServer`

- **Kế thừa**: `TObject`

```pascal
  THttpServer = class
    private FListenFd: Int;
    private FPort: Int;
    private FRunning: Boolean;
    private FWsClients: TList<Int64>;
    private function ReadRequest(AConnFd: Int): string;
    private procedure SendResponse(AConnFd: Int; AResp: THttpResponse);
    private procedure DoWebSocketHandshake(AConnFd: Int; const AKey: string);
    private procedure ServeConn(AConnFd: Int; AHandler: IRequestHandler);
    public constructor Create(APort: Int);
    public procedure Destroy(); override;
    public function Start(): Boolean;
    public function StartAny(): Boolean;
    public function StartOn(AAddr: UInt32): Boolean;
    public procedure SetNonBlocking();
    public procedure ServeOnce(AHandler: IRequestHandler);
    public function PollOnce(AHandler: IRequestHandler): Boolean;
    public procedure Broadcast(const APayload: string);
    public property Port: Int read FPort;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Port` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function ReadRequest(AConnFd: Int): string;` |
| `private` | `procedure SendResponse(AConnFd: Int; AResp: THttpResponse);` |
| `private` | `procedure DoWebSocketHandshake(AConnFd: Int; const AKey: string);` |
| `private` | `procedure ServeConn(AConnFd: Int; AHandler: IRequestHandler);` |
| `public` | `constructor Create(APort: Int);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Start(): Boolean;` |
| `public` | `function StartAny(): Boolean;` |
| `public` | `function StartOn(AAddr: UInt32): Boolean;` |
| `public` | `procedure SetNonBlocking();` |
| `public` | `procedure ServeOnce(AHandler: IRequestHandler);` |
| `public` | `function PollOnce(AHandler: IRequestHandler): Boolean;` |
| `public` | `procedure Broadcast(const APayload: string);` |

**Mẫu sử dụng (`THttpServer`):**
```pascal
uses Net.Http.Server;
var
  Obj: THttpServer;
begin
  Obj := THttpServer.Create(0);
  try
    { Doc thuoc tinh: Obj.Port (: Int) }
    Res := Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

#### class `THttpFiberServer`

- **Kế thừa**: `TObject`

```pascal
  THttpFiberServer = class
    private FPort: Int;
    private FReusePort: Boolean;
    private FServer: TTcpServer;
    private FMaxKeepAlive: Int;
    public constructor Create(APort: Int; AReusePort: Boolean = <default>);
    public procedure Destroy(); override;
    public function Start(): Boolean;
    public function StartAny(): Boolean;
    public procedure Serve(AHandler: IRequestHandler);
    public procedure Stop();
    public property Port: Int read FPort;
    public property MaxKeepAlive: Int read FMaxKeepAlive write FMaxKeepAlive;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Port` | `Int` | `read` |
| `MaxKeepAlive` | `Int` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(APort: Int; AReusePort: Boolean = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Start(): Boolean;` |
| `public` | `function StartAny(): Boolean;` |
| `public` | `procedure Serve(AHandler: IRequestHandler);` |
| `public` | `procedure Stop();` |

**Mẫu sử dụng (`THttpFiberServer`):**
```pascal
uses Net.Http.Server;
var
  Obj: THttpFiberServer;
begin
  Obj := THttpFiberServer.Create(0, True);
  try
    Obj.MaxKeepAlive := 0;
    Res := Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function ParseRequest(const ARaw: string): THttpRequest;` | `Res := ParseRequest('...');` |
| `function UrlDecode(const S: string): string;` | `Res := UrlDecode('...');` |

---

## Unit `Net.Sockets`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 7 | **Vars**: 0 | **Routines**: 39

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `AF_INET` | `2` |
| `SOCK_STREAM` | `1` |
| `SHUT_RD` | `0` |
| `SHUT_WR` | `1` |
| `SHUT_RDWR` | `2` |
| `INADDR_ANY` | `0` |
| `INADDR_LOOPBACK` | `16777343` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TResolvedAddrs = array of Net.Sockets.TResolvedAddr;
```

#### record `TSockAddrIn`

```pascal
  TSockAddrIn = record
    public sin_family: UInt16;
    public sin_port: UInt16;
    public sin_addr: UInt32;
    public sin_zero: array[0..7] of Byte;
  end;
```

#### record `TResolvedAddr`

```pascal
  TResolvedAddr = record
    public Family: Int32;
    public SockType: Int32;
    public Protocol: Int32;
    public Addr: string;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function SOL_SOCKET(): Int32; external name '_SolSocket';` | `Res := SOL_SOCKET();` |
| `function SO_REUSEADDR(): Int32; external name '_SoReuseAddr';` | `Res := SO_REUSEADDR();` |
| `function SO_REUSEPORT(): Int32; external name '_SoReusePort';` | `Res := SO_REUSEPORT();` |
| `function MSG_NOSIGNAL(): Int32; external name '_MsgNoSignal';` | `Res := MSG_NOSIGNAL();` |
| `function SO_NOSIGPIPE(): Int32; external name '_SoNoSigPipe';` | `Res := SO_NOSIGPIPE();` |
| `function Socket(ADomain: Int32; AType: Int32; AProtocol: Int32): Int32; external name 'socket';` | `Res := Socket(0, 0, 0);` |
| `function Bind(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32; external name 'bind';` | `Res := Bind(0, AAAddr, 0);` |
| `function Listen(AFd: Int32; ABacklog: Int32): Int32; external name 'listen';` | `Res := Listen(0, 0);` |
| `function Accept(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32; external name 'accept';` | `Res := Accept(0, AAAddr, AAAddrLen);` |
| `function Connect(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32; external name 'connect';` | `Res := Connect(0, AAAddr, 0);` |
| `function SetSockOpt(AFd: Int32; ALevel: Int32; AOptName: Int32; AOptVal: Pointer; AOptLen: Int32): Int32; external name 'setsockopt';` | `Res := SetSockOpt(0, 0, 0, AAOptVal, 0);` |
| `function Recv(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64; external name 'recv';` | `Res := Recv(0, AABuf, 0, 0);` |
| `function Send(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64; external name 'send';` | `Res := Send(0, AABuf, 0, 0);` |
| `function CloseSocket(AFd: Int32): Int32; external name 'close';` | `Res := CloseSocket(0);` |
| `function Shutdown(AFd: Int32; AHow: Int32): Int32; external name 'shutdown';` | `Res := Shutdown(0, 0);` |
| `function Htons(AHostShort: UInt16): UInt16; external name 'htons';` | `Res := Htons(0);` |
| `function Ntohs(ANetShort: UInt16): UInt16; external name 'ntohs';` | `Res := Ntohs(0);` |
| `function GetSockName(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32; external name 'getsockname';` | `Res := GetSockName(0, AAAddr, AAAddrLen);` |
| `function IPv4(A: Byte; B: Byte; C: Byte; D: Byte): UInt32;` | `Res := IPv4(0, 0, 0, 0);` |
| `function ParseIPv4(const AText: string; out AAddr: UInt32): Boolean;` | `Res := ParseIPv4('...', OutAAddr);` |
| `procedure FillSockAddr(var AAddr: TSockAddrIn; AIp: UInt32; APort: UInt16);` | `FillSockAddr(OutAAddr, 0, 0);` |
| `function TcpListen(AAddr: UInt32; APort: UInt16; ABacklog: Int): Int;` | `Res := TcpListen(0, 0, 0);` |
| `function TcpListenLocal(APort: UInt16; ABacklog: Int): Int;` | `Res := TcpListenLocal(0, 0);` |
| `function TcpListenReusePort(AAddr: UInt32; APort: UInt16; ABacklog: Int): Int;` | `Res := TcpListenReusePort(0, 0, 0);` |
| `function TcpListenEphemeral(AAddr: UInt32; ABacklog: Int; out APort: UInt16): Int;` | `Res := TcpListenEphemeral(0, 0, OutAPort);` |
| `function TcpConnect(AAddr: UInt32; APort: UInt16): Int;` | `Res := TcpConnect(0, 0);` |
| `function TcpConnectLocal(APort: UInt16): Int;` | `Res := TcpConnectLocal(0);` |
| `function AcceptConn(AListenFd: Int): Int;` | `Res := AcceptConn(0);` |
| `function RecvString(AFd: Int; AMaxBytes: Int): string;` | `Res := RecvString(0, 0);` |
| `procedure Close(AFd: Int);` | `Close(0);` |
| `procedure MakeNonBlocking(AFd: Int);` | `MakeNonBlocking(0);` |
| `procedure MakeBlocking(AFd: Int);` | `MakeBlocking(0);` |
| `function IsNonBlocking(AFd: Int): Boolean;` | `Res := IsNonBlocking(0);` |
| `function SendAll(AFd: Int; const S: string): Boolean;` | `Res := SendAll(0, '...');` |
| `function BytesToString(ABuf: Pointer; ACount: Int): string;` | `Res := BytesToString(AABuf, 0);` |
| `procedure SuppressSigPipe(AFd: Int);` | `SuppressSigPipe(0);` |
| `procedure IgnoreSigPipe();` | `IgnoreSigPipe();` |
| `function ResolveHost(const AHost: string; APort: UInt16): TResolvedAddrs;` | `Res := ResolveHost('...', 0);` |
| `function WaitFd(AFd: Int; AForWrite: Boolean; ATimeoutMs: Int64): Int;` | `Res := WaitFd(0, True, 0);` |

---

## Unit `Net.Tcp`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,async.fibers,Net.Sockets`

### Cây kế thừa Class
```text
TObject
  `-- TTcpConn
TObject
  `-- TTcpClient
TObject
  `-- TTcpServer
```

#### class `TTcpConn`

- **Kế thừa**: `TObject`

```pascal
  TTcpConn = class
    private FFd: Int;
    private FClosed: Boolean;
    private FPending: string;
    private FReadTimeoutMs: Int64;
    private FWriteTimeoutMs: Int64;
    public constructor Create(AFd: Int);
    public procedure Destroy(); override;
    public function Read(AMaxBytes: Int): string;
    public function ReadFull(ACount: Int): string;
    public function Write(const AData: string): Boolean;
    public function ReadLine(out ALine: string): Boolean;
    public procedure Unread(const AData: string);
    public procedure Close();
    public property Fd: Int read FFd;
    public property Closed: Boolean read FClosed;
    public property ReadTimeoutMs: Int64 read FReadTimeoutMs write FReadTimeoutMs;
    public property WriteTimeoutMs: Int64 read FWriteTimeoutMs write FWriteTimeoutMs;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Fd` | `Int` | `read` |
| `Closed` | `Boolean` | `read` |
| `ReadTimeoutMs` | `Int64` | `read / write` |
| `WriteTimeoutMs` | `Int64` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AFd: Int);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Read(AMaxBytes: Int): string;` |
| `public` | `function ReadFull(ACount: Int): string;` |
| `public` | `function Write(const AData: string): Boolean;` |
| `public` | `function ReadLine(out ALine: string): Boolean;` |
| `public` | `procedure Unread(const AData: string);` |
| `public` | `procedure Close();` |

**Mẫu sử dụng (`TTcpConn`):**
```pascal
uses Net.Tcp;
var
  Obj: TTcpConn;
begin
  Obj := TTcpConn.Create(0);
  try
    Obj.ReadTimeoutMs := 0;
    Res := Obj.Read(0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTcpClient`

- **Kế thừa**: `TObject`

```pascal
  TTcpClient = class
    private FConnectTimeoutMs: Int64;
    public function Connect(const AHost: string; APort: UInt16): TTcpConn;
    public property ConnectTimeoutMs: Int64 read FConnectTimeoutMs write FConnectTimeoutMs;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `ConnectTimeoutMs` | `Int64` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Connect(const AHost: string; APort: UInt16): TTcpConn;` |

**Mẫu sử dụng (`TTcpClient`):**
```pascal
uses Net.Tcp;
var
  Obj: TTcpClient;
begin
  Obj := TTcpClient.Create();
  try
    Obj.ConnectTimeoutMs := 0;
    Res := Obj.Connect('...', 0);
  finally
    Obj.Free();
  end;
end.
```

#### interface `IConnHandler`
```pascal
  IConnHandler = interface
    procedure Handle(AConn: TTcpConn);
  end;
```

#### class `TTcpServer`

- **Kế thừa**: `TObject`

```pascal
  TTcpServer = class
    private FListenFd: Int;
    private FPort: UInt16;
    private FAddr: UInt32;
    private FRunning: Boolean;
    private FReusePort: Boolean;
    private FHandler: IConnHandler;
    public constructor Create(APort: UInt16; AReusePort: Boolean = <default>);
    public procedure Destroy(); override;
    public function Start(): Boolean;
    public function StartOn(AAddr: UInt32): Boolean;
    public procedure Serve(AHandler: IConnHandler);
    public procedure Stop();
    public property Port: UInt16 read FPort;
    public property ListenFd: Int read FListenFd;
    public property Running: Boolean read FRunning;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Port` | `UInt16` | `read` |
| `ListenFd` | `Int` | `read` |
| `Running` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(APort: UInt16; AReusePort: Boolean = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Start(): Boolean;` |
| `public` | `function StartOn(AAddr: UInt32): Boolean;` |
| `public` | `procedure Serve(AHandler: IConnHandler);` |
| `public` | `procedure Stop();` |

**Mẫu sử dụng (`TTcpServer`):**
```pascal
uses Net.Tcp;
var
  Obj: TTcpServer;
begin
  Obj := TTcpServer.Create(0, True);
  try
    { Doc thuoc tinh: Obj.Port (: UInt16) }
    Res := Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Tls.Provider`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 1 | **Vars**: 1 | **Routines**: 4
- **Uses**: `SysUtils`
- **External Libs**: `kernel32,crypt32`

### Cây kế thừa Class
```text
TObject
  `-- TTlsConn
TObject
  `-- TTlsContext
TObject
  `-- TTlsProvider
      `-- TOpenSSLProvider
Exception
  `-- ETlsUnavailable
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `OpenSSLInstallHint` | `'Install the x64 OpenSSL 3 DLLs (libssl-3-x64.dll and libcrypto-3-x64.dll), for example "Win64 OpenSSL Light" from https://slproweb.com/products/Win32OpenSSL.html, or copy both DLLs next to the program.'` |

### Biến toàn cục (`var`)
| Tên | Kiểu |
|---|---|
| `GTlsProvider` | `TTlsProvider` |

#### class `TTlsConn`

- **Kế thừa**: `TObject`

```pascal
  TTlsConn = class
    private FSsl: Pointer;
    private FRbio: Pointer;
    private FWbio: Pointer;
    protected FFd: Int;
    protected FClosed: Boolean;
    protected FServer: Boolean;
    protected FIoTimeoutMs: Int64;
    private function FlushOut(): Boolean;
    private function PumpIn(): Int64;
    private function DriveIo(AErr: Int): Boolean;
    protected constructor CreateBase(AFd: Int; AIsServer: Boolean);
    public constructor Create(ASsl: Pointer; AFd: Int; AIsServer: Boolean);
    public procedure Destroy(); override;
    public function Handshake(): Boolean; virtual;
    public function Read(AMaxBytes: Int): string; virtual;
    public function Write(const AData: string): Boolean; virtual;
    public procedure Close(); virtual;
    public property Fd: Int read FFd;
    public property Closed: Boolean read FClosed;
    public property IoTimeoutMs: Int64 read FIoTimeoutMs write FIoTimeoutMs;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Fd` | `Int` | `read` |
| `Closed` | `Boolean` | `read` |
| `IoTimeoutMs` | `Int64` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function FlushOut(): Boolean;` |
| `private` | `function PumpIn(): Int64;` |
| `private` | `function DriveIo(AErr: Int): Boolean;` |
| `protected` | `constructor CreateBase(AFd: Int; AIsServer: Boolean);` |
| `public` | `constructor Create(ASsl: Pointer; AFd: Int; AIsServer: Boolean);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Handshake(): Boolean; virtual;` |
| `public` | `function Read(AMaxBytes: Int): string; virtual;` |
| `public` | `function Write(const AData: string): Boolean; virtual;` |
| `public` | `procedure Close(); virtual;` |

**Mẫu sử dụng (`TTlsConn`):**
```pascal
uses Net.Tls.Provider;
var
  Obj: TTlsConn;
begin
  Obj := TTlsConn.Create(AASsl, 0, True);
  try
    Obj.IoTimeoutMs := 0;
    Res := Obj.Handshake();
  finally
    Obj.Free();
  end;
end.
```

#### class `TTlsContext`

- **Kế thừa**: `TObject`

```pascal
  TTlsContext = class
    private FCtx: Pointer;
    protected FIsServer: Boolean;
    protected constructor CreateBase(AIsServer: Boolean);
    public constructor Create(ACtx: Pointer; AIsServer: Boolean);
    public procedure Destroy(); override;
    public function NewConn(AFd: Int; const AHostName: string): TTlsConn; virtual;
    public function TrustCertFile(const APemPath: string): Boolean; virtual;
    public property Ctx: Pointer read FCtx;
    public property IsServer: Boolean read FIsServer;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Ctx` | `Pointer` | `read` |
| `IsServer` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `constructor CreateBase(AIsServer: Boolean);` |
| `public` | `constructor Create(ACtx: Pointer; AIsServer: Boolean);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function NewConn(AFd: Int; const AHostName: string): TTlsConn; virtual;` |
| `public` | `function TrustCertFile(const APemPath: string): Boolean; virtual;` |

**Mẫu sử dụng (`TTlsContext`):**
```pascal
uses Net.Tls.Provider;
var
  Obj: TTlsContext;
begin
  Obj := TTlsContext.Create(AACtx, True);
  try
    { Doc thuoc tinh: Obj.Ctx (: Pointer) }
    Res := Obj.NewConn(0, '...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TTlsProvider`

- **Kế thừa**: `TObject`

```pascal
  TTlsProvider = class
    public function CreateClientContext(const AVerify: Boolean): TTlsContext; virtual;
    public function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function CreateClientContext(const AVerify: Boolean): TTlsContext; virtual;` |
| `public` | `function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; virtual;` |

**Mẫu sử dụng (`TTlsProvider`):**
```pascal
uses Net.Tls.Provider;
var
  Obj: TTlsProvider;
begin
  Obj := TTlsProvider.Create();
  try
    Res := Obj.CreateClientContext(True);
  finally
    Obj.Free();
  end;
end.
```

#### class `TOpenSSLProvider`

- **Kế thừa**: `TTlsProvider`

```pascal
  TOpenSSLProvider = class(TTlsProvider)
    public constructor Create();
    public function CreateClientContext(const AVerify: Boolean): TTlsContext; override;
    public function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `function CreateClientContext(const AVerify: Boolean): TTlsContext; override;` |
| `public` | `function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;` |

**Mẫu sử dụng (`TOpenSSLProvider`):**
```pascal
uses Net.Tls.Provider;
var
  Obj: TOpenSSLProvider;
begin
  Obj := TOpenSSLProvider.Create();
  try
    Res := Obj.CreateClientContext(True);
  finally
    Obj.Free();
  end;
end.
```

#### class `ETlsUnavailable`

- **Kế thừa**: `Exception`

```pascal
  ETlsUnavailable = class(Exception)
  end;
```

**Mẫu sử dụng (`ETlsUnavailable`):**
```pascal
uses Net.Tls.Provider;
var
  Obj: ETlsUnavailable;
begin
  Obj := ETlsUnavailable.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure InstallOpenSSLProvider();` | `InstallOpenSSLProvider();` |
| `function TryLoadOpenSSL(out AReason: string): Boolean;` | `Res := TryLoadOpenSSL(OutAReason);` |
| `function TryLoadOpenSSLFrom(const ASslNames: array of string; const ACryptoNames: array of string; out AReason: string): Boolean;` | `Res := TryLoadOpenSSLFrom('...', '...', OutAReason);` |
| `function OpenSSLLoaded(): Boolean;` | `Res := OpenSSLLoaded();` |

---

## Unit `Net.Tls.SChannel`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,Net.Tls.Provider`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TTlsConn
  `-- TSChannelConn
TTlsContext
  `-- TSChannelContext
TTlsProvider
  `-- TSChannelProvider
```

#### class `TSChannelConn`

- **Kế thừa**: `TTlsConn`

```pascal
  TSChannelConn = class(TTlsConn)
    private FHostName: string;
    private FVerify: Boolean;
    private FCredLow: UInt64;
    private FCredHigh: UInt64;
    private FCtxtLow: UInt64;
    private FCtxtHigh: UInt64;
    private FHaveCred: Boolean;
    private FHaveCtxt: Boolean;
    private FHeaderSz: UInt32;
    private FTrailerSz: UInt32;
    private FMaxMsgSz: UInt32;
    private FInBuf: PChar;
    private FInLen: Int64;
    private FInCap: Int64;
    private FDecBuf: PChar;
    private FDecLen: Int64;
    private FDecOff: Int64;
    private FDecCap: Int64;
    private function SendAllRaw(P: Pointer; Len: Int64): Boolean;
    private function RecvChunk(): Int64;
    private procedure AppendIn(P: Pointer; Len: Int64);
    private procedure ConsumeIn(N: Int64);
    private procedure SetDecrypted(P: Pointer; Len: Int64);
    public constructor CreateSChannel(AFd: Int; const AHostName: string; AVerify: Boolean);
    public procedure Destroy(); override;
    public function Handshake(): Boolean; override;
    public function Read(AMaxBytes: Int): string; override;
    public function Write(const AData: string): Boolean; override;
    public procedure Close(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `function SendAllRaw(P: Pointer; Len: Int64): Boolean;` |
| `private` | `function RecvChunk(): Int64;` |
| `private` | `procedure AppendIn(P: Pointer; Len: Int64);` |
| `private` | `procedure ConsumeIn(N: Int64);` |
| `private` | `procedure SetDecrypted(P: Pointer; Len: Int64);` |
| `public` | `constructor CreateSChannel(AFd: Int; const AHostName: string; AVerify: Boolean);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Handshake(): Boolean; override;` |
| `public` | `function Read(AMaxBytes: Int): string; override;` |
| `public` | `function Write(const AData: string): Boolean; override;` |
| `public` | `procedure Close(); override;` |

**Mẫu sử dụng (`TSChannelConn`):**
```pascal
uses Net.Tls.SChannel;
var
  Obj: TSChannelConn;
begin
  Obj := TSChannelConn.Create();
  try
    Res := Obj.Handshake();
  finally
    Obj.Free();
  end;
end.
```

#### class `TSChannelContext`

- **Kế thừa**: `TTlsContext`

```pascal
  TSChannelContext = class(TTlsContext)
    private FVerify: Boolean;
    public constructor CreateSChannel(AVerify: Boolean);
    public function NewConn(AFd: Int; const AHostName: string): TTlsConn; override;
    public function TrustCertFile(const APemPath: string): Boolean; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor CreateSChannel(AVerify: Boolean);` |
| `public` | `function NewConn(AFd: Int; const AHostName: string): TTlsConn; override;` |
| `public` | `function TrustCertFile(const APemPath: string): Boolean; override;` |

**Mẫu sử dụng (`TSChannelContext`):**
```pascal
uses Net.Tls.SChannel;
var
  Obj: TSChannelContext;
begin
  Obj := TSChannelContext.Create();
  try
    Res := Obj.NewConn(0, '...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TSChannelProvider`

- **Kế thừa**: `TTlsProvider`

```pascal
  TSChannelProvider = class(TTlsProvider)
    public constructor Create();
    public function CreateClientContext(const AVerify: Boolean): TTlsContext; override;
    public function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `function CreateClientContext(const AVerify: Boolean): TTlsContext; override;` |
| `public` | `function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;` |

**Mẫu sử dụng (`TSChannelProvider`):**
```pascal
uses Net.Tls.SChannel;
var
  Obj: TSChannelProvider;
begin
  Obj := TSChannelProvider.Create();
  try
    Res := Obj.CreateClientContext(True);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure InstallSChannelProvider(AForce: Boolean = <default>);` | `InstallSChannelProvider(True);` |

---

## Unit `Net.Tls`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,async.fibers,Net.Tcp,Net.Tls.Provider`

### Cây kế thừa Class
```text
Exception
  `-- ETlsError
TObject
  `-- TTlsStream
TObject
  `-- TTlsClient
TObject
  `-- TTlsServer
```

#### class `ETlsError`

- **Kế thừa**: `Exception`

```pascal
  ETlsError = class(Exception)
  end;
```

**Mẫu sử dụng (`ETlsError`):**
```pascal
uses Net.Tls;
var
  Obj: ETlsError;
begin
  Obj := ETlsError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TTlsStream`

- **Kế thừa**: `TObject`

```pascal
  TTlsStream = class
    private FTcp: TTcpConn;
    private FTls: TTlsConn;
    private FCtx: TTlsContext;
    private FClosed: Boolean;
    public constructor Create(ATcp: TTcpConn; ACtx: TTlsContext; ATls: TTlsConn);
    public procedure Destroy(); override;
    public function Read(AMaxBytes: Int): string;
    public function Write(const AData: string): Boolean;
    public procedure Close();
    public property Closed: Boolean read FClosed;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Closed` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(ATcp: TTcpConn; ACtx: TTlsContext; ATls: TTlsConn);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Read(AMaxBytes: Int): string;` |
| `public` | `function Write(const AData: string): Boolean;` |
| `public` | `procedure Close();` |

**Mẫu sử dụng (`TTlsStream`):**
```pascal
uses Net.Tls;
var
  Obj: TTlsStream;
begin
  Obj := TTlsStream.Create(AATcp, AACtx, AATls);
  try
    { Doc thuoc tinh: Obj.Closed (: Boolean) }
    Res := Obj.Read(0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTlsClient`

- **Kế thừa**: `TObject`

```pascal
  TTlsClient = class
    public function Connect(const AHost: string; APort: UInt16; const ASniHost: string; AVerify: Boolean = <default>; const ACaFile: string = <default>; AConnectTimeoutMs: Int64 = <default>; AIoTimeoutMs: Int64 = <default>): TTlsStream;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Connect(const AHost: string; APort: UInt16; const ASniHost: string; AVerify: Boolean = <default>; const ACaFile: string = <default>; AConnectTimeoutMs: Int64 = <default>; AIoTimeoutMs: Int64 = <default>): TTlsStream;` |

**Mẫu sử dụng (`TTlsClient`):**
```pascal
uses Net.Tls;
var
  Obj: TTlsClient;
begin
  Obj := TTlsClient.Create();
  try
    Res := Obj.Connect('...', 0, '...', True, '...', 0, 0);
  finally
    Obj.Free();
  end;
end.
```

#### interface `ITlsConnHandler`
```pascal
  ITlsConnHandler = interface
    procedure Handle(AStream: TTlsStream);
  end;
```

#### class `TTlsServer`

- **Kế thừa**: `TObject`

```pascal
  TTlsServer = class
    private FTcp: TTcpServer;
    private FCtx: TTlsContext;
    private FAppHandler: ITlsConnHandler;
    private FTlsAdapter: IConnHandler;
    public constructor Create(APort: UInt16; const ACertPemPath: string; const AKeyPemPath: string);
    public procedure Destroy(); override;
    public function Start(): Boolean;
    public procedure Serve(AHandler: ITlsConnHandler);
    public procedure Stop();
    private function GetPort(): UInt16;
    public property Port: UInt16 read GetPort;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Port` | `UInt16` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(APort: UInt16; const ACertPemPath: string; const AKeyPemPath: string);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Start(): Boolean;` |
| `public` | `procedure Serve(AHandler: ITlsConnHandler);` |
| `public` | `procedure Stop();` |
| `private` | `function GetPort(): UInt16;` |

**Mẫu sử dụng (`TTlsServer`):**
```pascal
uses Net.Tls;
var
  Obj: TTlsServer;
begin
  Obj := TTlsServer.Create(0, '...', '...');
  try
    { Doc thuoc tinh: Obj.Port (: UInt16) }
    Res := Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Http.Client.Tls`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,Net.Http.Client,Net.Tls`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure InstallHttpTlsDialer();` | `InstallHttpTlsDialer();` |

---

## Unit `Net.Uri`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3
- **Uses**: `SysUtils,Generics.Collections,StrUtils`

### Cây kế thừa Class
```text
TObject
  `-- TUri
```

#### class `TUri`

- **Kế thừa**: `TObject`

```pascal
  TUri = class
    private FScheme: string;
    private FUserInfo: string;
    private FHost: string;
    private FPort: Int;
    private FPath: string;
    private FQuery: string;
    private FFragment: string;
    private FParams: TOrderedDictionary<string,string>;
    private FParamsBuilt: Boolean;
    private procedure EnsureParams();
    public constructor Create();
    public procedure Destroy(); override;
    public class function Parse(const AUrl: string): TUri;
    public function ToString(): string; override;
    public function QueryParam(const AName: string): string;
    public function HasQueryParam(const AName: string): Boolean;
    public property Scheme: string read FScheme write FScheme;
    public property UserInfo: string read FUserInfo write FUserInfo;
    public property Host: string read FHost write FHost;
    public property Port: Int read FPort write FPort;
    public property Path: string read FPath write FPath;
    public property Query: string read FQuery write FQuery;
    public property Fragment: string read FFragment write FFragment;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Scheme` | `string` | `read / write` |
| `UserInfo` | `string` | `read / write` |
| `Host` | `string` | `read / write` |
| `Port` | `Int` | `read / write` |
| `Path` | `string` | `read / write` |
| `Query` | `string` | `read / write` |
| `Fragment` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure EnsureParams();` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `class function Parse(const AUrl: string): TUri;` |
| `public` | `function ToString(): string; override;` |
| `public` | `function QueryParam(const AName: string): string;` |
| `public` | `function HasQueryParam(const AName: string): Boolean;` |

**Mẫu sử dụng (`TUri`):**
```pascal
uses Net.Uri;
var
  Obj: TUri;
begin
  Obj := TUri.Create();
  try
    Obj.Scheme := '...';
    Res := Obj.Parse('...');
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function DefaultPortForScheme(const AScheme: string): Int;` | `Res := DefaultPortForScheme('...');` |
| `function EncodeComponent(const S: string): string;` | `Res := EncodeComponent('...');` |
| `function DecodeComponent(const S: string): string;` | `Res := DecodeComponent('...');` |

---

## Unit `Net.WebSocket.Client`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Net.Tcp,Net.WebSockets`

### Cây kế thừa Class
```text
TObject
  `-- TWebSocketClient
```

#### class `TWebSocketClient`

- **Kế thừa**: `TObject`

```pascal
  TWebSocketClient = class
    private FConn: TTcpConn;
    private FBuf: string;
    private FConnected: Boolean;
    private FClosed: Boolean;
    private function NextFrame(): TWsFrame;
    public constructor Create();
    public procedure Destroy(); override;
    public function Connect(const AUrl: string): Boolean;
    public function SendText(const AData: string): Boolean;
    public function SendBinary(const AData: string): Boolean;
    public function SendPing(const AData: string): Boolean;
    public function ReadMessage(out AData: string; out AIsBinary: Boolean): Boolean;
    public procedure Close();
    public property Connected: Boolean read FConnected;
    public property Closed: Boolean read FClosed;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Connected` | `Boolean` | `read` |
| `Closed` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function NextFrame(): TWsFrame;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Connect(const AUrl: string): Boolean;` |
| `public` | `function SendText(const AData: string): Boolean;` |
| `public` | `function SendBinary(const AData: string): Boolean;` |
| `public` | `function SendPing(const AData: string): Boolean;` |
| `public` | `function ReadMessage(out AData: string; out AIsBinary: Boolean): Boolean;` |
| `public` | `procedure Close();` |

**Mẫu sử dụng (`TWebSocketClient`):**
```pascal
uses Net.WebSocket.Client;
var
  Obj: TWebSocketClient;
begin
  Obj := TWebSocketClient.Create();
  try
    { Doc thuoc tinh: Obj.Connected (: Boolean) }
    Res := Obj.Connect('...');
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.WebSocket.Server`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,Net.Tcp,Net.WebSockets`

### Cây kế thừa Class
```text
TObject
  `-- TWebSocketConn
TObject
  `-- TWebSocketServer
```

#### interface `IWebSocketHandler`
```pascal
  IWebSocketHandler = interface
    procedure OnMessage(AConn: TWebSocketConn; const AData: string; AIsBinary: Boolean);
  end;
```

#### class `TWebSocketConn`

- **Kế thừa**: `TObject`

```pascal
  TWebSocketConn = class
    private FConn: TTcpConn;
    private FBuf: string;
    private FClosed: Boolean;
    private function NextFrame(): TWsFrame;
    public constructor Create(AConn: TTcpConn);
    public function SendText(const AData: string): Boolean;
    public function SendBinary(const AData: string): Boolean;
    public function SendPing(const AData: string): Boolean;
    public function SendFrame(AOpcode: Int; const AData: string): Boolean;
    public function ReadMessage(out AData: string; out AIsBinary: Boolean): Boolean;
    public procedure Close();
    public property Closed: Boolean read FClosed;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Closed` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function NextFrame(): TWsFrame;` |
| `public` | `constructor Create(AConn: TTcpConn);` |
| `public` | `function SendText(const AData: string): Boolean;` |
| `public` | `function SendBinary(const AData: string): Boolean;` |
| `public` | `function SendPing(const AData: string): Boolean;` |
| `public` | `function SendFrame(AOpcode: Int; const AData: string): Boolean;` |
| `public` | `function ReadMessage(out AData: string; out AIsBinary: Boolean): Boolean;` |
| `public` | `procedure Close();` |

**Mẫu sử dụng (`TWebSocketConn`):**
```pascal
uses Net.WebSocket.Server;
var
  Obj: TWebSocketConn;
begin
  Obj := TWebSocketConn.Create(AAConn);
  try
    { Doc thuoc tinh: Obj.Closed (: Boolean) }
    Res := Obj.SendText('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TWebSocketServer`

- **Kế thừa**: `TObject`

```pascal
  TWebSocketServer = class
    private FServer: TTcpServer;
    private FPort: Int;
    public constructor Create(APort: Int; AReusePort: Boolean = <default>);
    public procedure Destroy(); override;
    public function Start(): Boolean;
    public procedure Serve(AHandler: IWebSocketHandler);
    public procedure Stop();
    public property Port: Int read FPort;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Port` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(APort: Int; AReusePort: Boolean = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Start(): Boolean;` |
| `public` | `procedure Serve(AHandler: IWebSocketHandler);` |
| `public` | `procedure Stop();` |

**Mẫu sử dụng (`TWebSocketServer`):**
```pascal
uses Net.WebSocket.Server;
var
  Obj: TWebSocketServer;
begin
  Obj := TWebSocketServer.Create(0, True);
  try
    { Doc thuoc tinh: Obj.Port (: Int) }
    Res := Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function WebSocketAcceptHandshake(AConn: TTcpConn): Boolean;` | `Res := WebSocketAcceptHandshake(AAConn);` |

---

## Unit `Net.WebSockets`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 6 | **Vars**: 0 | **Routines**: 6

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `WS_OP_CONTINUATION` | `0` |
| `WS_OP_TEXT` | `1` |
| `WS_OP_BINARY` | `2` |
| `WS_OP_CLOSE` | `8` |
| `WS_OP_PING` | `9` |
| `WS_OP_PONG` | `10` |

#### record `TWsFrame`

```pascal
  TWsFrame = record
    public Valid: Boolean;
    public Fin: Boolean;
    public Opcode: Int;
    public Payload: string;
    public Consumed: Int;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function WebSocketAccept(const AKey: string): string;` | `Res := WebSocketAccept('...');` |
| `function EncodeTextFrame(const APayload: string): string;` | `Res := EncodeTextFrame('...');` |
| `function EncodeFrame(AOpcode: Int; const APayload: string): string;` | `Res := EncodeFrame(0, '...');` |
| `function EncodeMaskedFrame(AOpcode: Int; const APayload: string): string;` | `Res := EncodeMaskedFrame(0, '...');` |
| `function EncodeMaskedTextFrame(const APayload: string): string;` | `Res := EncodeMaskedTextFrame('...');` |
| `function DecodeFrame(const ABuffer: string): TWsFrame;` | `Res := DecodeFrame('...');` |

---

## Unit `Numerics.Decimal`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- EDecimalError
      |-- EDecimalParse
      |-- EDecimalOverflow
      `-- EDecimalRounding
TObject
  `-- TStandardRounding
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDigitMag = array of UInt32;
  TRoundingMode = (rmUp, rmDown, rmCeiling, rmFloor, rmHalfUp, rmHalfDown, rmHalfEven, rmUnnecessary);
```

#### class `EDecimalError`

- **Kế thừa**: `Exception`

```pascal
  EDecimalError = class(Exception)
  end;
```

**Mẫu sử dụng (`EDecimalError`):**
```pascal
uses Numerics.Decimal;
var
  Obj: EDecimalError;
begin
  Obj := EDecimalError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EDecimalParse`

- **Kế thừa**: `EDecimalError`

```pascal
  EDecimalParse = class(EDecimalError)
  end;
```

**Mẫu sử dụng (`EDecimalParse`):**
```pascal
uses Numerics.Decimal;
var
  Obj: EDecimalParse;
begin
  Obj := EDecimalParse.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EDecimalOverflow`

- **Kế thừa**: `EDecimalError`

```pascal
  EDecimalOverflow = class(EDecimalError)
  end;
```

**Mẫu sử dụng (`EDecimalOverflow`):**
```pascal
uses Numerics.Decimal;
var
  Obj: EDecimalOverflow;
begin
  Obj := EDecimalOverflow.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EDecimalRounding`

- **Kế thừa**: `EDecimalError`

```pascal
  EDecimalRounding = class(EDecimalError)
  end;
```

**Mẫu sử dụng (`EDecimalRounding`):**
```pascal
uses Numerics.Decimal;
var
  Obj: EDecimalRounding;
begin
  Obj := EDecimalRounding.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### interface `IRoundingStrategy`
```pascal
  IRoundingStrategy = interface
    function RoundIncrement(Negative: Boolean; LastKeptDigit: Int; DiscardedCompareHalf: Int; AnyDiscarded: Boolean): Boolean;
  end;
```

#### class `TStandardRounding`

- **Kế thừa**: `TObject`

```pascal
  TStandardRounding = class(TObject)
    public FMode: TRoundingMode;
    public constructor Create(AMode: TRoundingMode);
    public function RoundIncrement(Negative: Boolean; LastKeptDigit: Int; DiscardedCompareHalf: Int; AnyDiscarded: Boolean): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AMode: TRoundingMode);` |
| `public` | `function RoundIncrement(Negative: Boolean; LastKeptDigit: Int; DiscardedCompareHalf: Int; AnyDiscarded: Boolean): Boolean;` |

**Mẫu sử dụng (`TStandardRounding`):**
```pascal
uses Numerics.Decimal;
var
  Obj: TStandardRounding;
begin
  Obj := TStandardRounding.Create(AAMode);
  try
    Res := Obj.RoundIncrement(True, 0, 0, True);
  finally
    Obj.Free();
  end;
end.
```

#### record `TDecimal`

```pascal
  TDecimal = record
    public FCompact: Int64;
    public FMag: TDigitMag;
    public FScale: Int;
    public FNegative: Boolean;
    public FInflated: Boolean;
    public function Scale(): Int;
    public function IsZero(): Boolean;
    public function Sign(): Int;
    public function Add(const B: TDecimal): TDecimal;
    public function Subtract(const B: TDecimal): TDecimal;
    public function Multiply(const B: TDecimal): TDecimal;
    public function Negate(): TDecimal;
    public function Abs(): TDecimal;
    public function Divide(const B: TDecimal; TargetScale: Int; Mode: TRoundingMode): TDecimal; overload;
    public function Divide(const B: TDecimal; TargetScale: Int; const Strategy: IRoundingStrategy): TDecimal; overload;
    public function RoundTo(NewScale: Int; Mode: TRoundingMode): TDecimal; overload;
    public function RoundTo(NewScale: Int; const Strategy: IRoundingStrategy): TDecimal; overload;
    public function SetScale(NewScale: Int; Mode: TRoundingMode): TDecimal;
    public function Compare(const B: TDecimal): Int32;
    public function Equals(const B: TDecimal): Boolean;
    public function GetHashCode(): Int32;
    public function ToString(): string;
    public function ToPlainString(): string;
    public function StripTrailingZeros(): TDecimal;
    public function ToDouble(): Float64;
    public function ToInt64(): Int64;
    public class operator Add(const A: TDecimal; const B: TDecimal): TDecimal; overload;
    public class operator Subtract(const A: TDecimal; const B: TDecimal): TDecimal; overload;
    public class operator Multiply(const A: TDecimal; const B: TDecimal): TDecimal; overload;
    public class operator Multiply(const A: TDecimal; B: Int): TDecimal; overload;
    public class operator Multiply(A: Int; const B: TDecimal): TDecimal; overload;
    public class operator Negative(const A: TDecimal): TDecimal; overload;
    public class operator Equal(const A: TDecimal; const B: TDecimal): Boolean; overload;
    public class operator NotEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;
    public class operator LessThan(const A: TDecimal; const B: TDecimal): Boolean; overload;
    public class operator GreaterThan(const A: TDecimal; const B: TDecimal): Boolean; overload;
    public class operator LessThanOrEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;
    public class operator GreaterThanOrEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Scale(): Int;` |
| `public` | `function IsZero(): Boolean;` |
| `public` | `function Sign(): Int;` |
| `public` | `function Add(const B: TDecimal): TDecimal;` |
| `public` | `function Subtract(const B: TDecimal): TDecimal;` |
| `public` | `function Multiply(const B: TDecimal): TDecimal;` |
| `public` | `function Negate(): TDecimal;` |
| `public` | `function Abs(): TDecimal;` |
| `public` | `function Divide(const B: TDecimal; TargetScale: Int; Mode: TRoundingMode): TDecimal; overload;` |
| `public` | `function Divide(const B: TDecimal; TargetScale: Int; const Strategy: IRoundingStrategy): TDecimal; overload;` |
| `public` | `function RoundTo(NewScale: Int; Mode: TRoundingMode): TDecimal; overload;` |
| `public` | `function RoundTo(NewScale: Int; const Strategy: IRoundingStrategy): TDecimal; overload;` |
| `public` | `function SetScale(NewScale: Int; Mode: TRoundingMode): TDecimal;` |
| `public` | `function Compare(const B: TDecimal): Int32;` |
| `public` | `function Equals(const B: TDecimal): Boolean;` |
| `public` | `function GetHashCode(): Int32;` |
| `public` | `function ToString(): string;` |
| `public` | `function ToPlainString(): string;` |
| `public` | `function StripTrailingZeros(): TDecimal;` |
| `public` | `function ToDouble(): Float64;` |
| `public` | `function ToInt64(): Int64;` |
| `public` | `class operator Add(const A: TDecimal; const B: TDecimal): TDecimal; overload;` |
| `public` | `class operator Subtract(const A: TDecimal; const B: TDecimal): TDecimal; overload;` |
| `public` | `class operator Multiply(const A: TDecimal; const B: TDecimal): TDecimal; overload;` |
| `public` | `class operator Multiply(const A: TDecimal; B: Int): TDecimal; overload;` |
| `public` | `class operator Multiply(A: Int; const B: TDecimal): TDecimal; overload;` |
| `public` | `class operator Negative(const A: TDecimal): TDecimal; overload;` |
| `public` | `class operator Equal(const A: TDecimal; const B: TDecimal): Boolean; overload;` |
| `public` | `class operator NotEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;` |
| `public` | `class operator LessThan(const A: TDecimal; const B: TDecimal): Boolean; overload;` |
| `public` | `class operator GreaterThan(const A: TDecimal; const B: TDecimal): Boolean; overload;` |
| `public` | `class operator LessThanOrEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;` |
| `public` | `class operator GreaterThanOrEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;` |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function DecFromInt(V: Int): TDecimal;` | `Res := DecFromInt(0);` |
| `function DecFromInt64(V: Int64): TDecimal;` | `Res := DecFromInt64(0);` |
| `function DecFromStr(const S: string): TDecimal;` | `Res := DecFromStr('...');` |
| `function DecFromFloat(V: Float64): TDecimal;` | `Res := DecFromFloat(1.0);` |
| `function DecFromFloatExact(V: Float64): TDecimal;` | `Res := DecFromFloatExact(1.0);` |
| `function StandardRounding(Mode: TRoundingMode): IRoundingStrategy;` | `Res := StandardRounding(AMode);` |

---

## Unit `Numerics.Money`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9
- **Uses**: `SysUtils,Numerics.Decimal`

### Cây kế thừa Class
```text
Exception
  `-- EMoneyError
      `-- EMoneyMismatch
```

#### class `EMoneyError`

- **Kế thừa**: `Exception`

```pascal
  EMoneyError = class(Exception)
  end;
```

**Mẫu sử dụng (`EMoneyError`):**
```pascal
uses Numerics.Money;
var
  Obj: EMoneyError;
begin
  Obj := EMoneyError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EMoneyMismatch`

- **Kế thừa**: `EMoneyError`

```pascal
  EMoneyMismatch = class(EMoneyError)
  end;
```

**Mẫu sử dụng (`EMoneyMismatch`):**
```pascal
uses Numerics.Money;
var
  Obj: EMoneyMismatch;
begin
  Obj := EMoneyMismatch.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### record `TMoney`

```pascal
  TMoney = record
    public FAmount: TDecimal;
    public FCurrency: string;
    public function Amount(): TDecimal;
    public function CurrencyCode(): string;
    public function IsZero(): Boolean;
    public function Sign(): Int;
    public function Add(const B: TMoney): TMoney; overload;
    public function Add(const B: TMoney; Mode: TRoundingMode): TMoney; overload;
    public function Add(const B: TMoney; const Strategy: IRoundingStrategy): TMoney; overload;
    public function Subtract(const B: TMoney): TMoney; overload;
    public function Subtract(const B: TMoney; Mode: TRoundingMode): TMoney; overload;
    public function Subtract(const B: TMoney; const Strategy: IRoundingStrategy): TMoney; overload;
    public function Negate(): TMoney;
    public function Multiply(const Factor: TDecimal): TMoney; overload;
    public function Multiply(const Factor: TDecimal; Mode: TRoundingMode): TMoney; overload;
    public function Multiply(const Factor: TDecimal; const Strategy: IRoundingStrategy): TMoney; overload;
    public function MultiplyInt(Quantity: Int): TMoney;
    public function Compare(const B: TMoney): Int32;
    public function Equals(const B: TMoney): Boolean;
    public function AmountString(): string;
    public function ToString(): string;
    public class operator Add(const A: TMoney; const B: TMoney): TMoney; overload;
    public class operator Subtract(const A: TMoney; const B: TMoney): TMoney; overload;
    public class operator Negative(const A: TMoney): TMoney; overload;
    public class operator Multiply(const A: TMoney; const B: TDecimal): TMoney; overload;
    public class operator Multiply(const A: TDecimal; const B: TMoney): TMoney; overload;
    public class operator Multiply(const A: TMoney; B: Int): TMoney; overload;
    public class operator Multiply(A: Int; const B: TMoney): TMoney; overload;
    public class operator Equal(const A: TMoney; const B: TMoney): Boolean; overload;
    public class operator NotEqual(const A: TMoney; const B: TMoney): Boolean; overload;
    public class operator LessThan(const A: TMoney; const B: TMoney): Boolean; overload;
    public class operator GreaterThan(const A: TMoney; const B: TMoney): Boolean; overload;
    public class operator LessThanOrEqual(const A: TMoney; const B: TMoney): Boolean; overload;
    public class operator GreaterThanOrEqual(const A: TMoney; const B: TMoney): Boolean; overload;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Amount(): TDecimal;` |
| `public` | `function CurrencyCode(): string;` |
| `public` | `function IsZero(): Boolean;` |
| `public` | `function Sign(): Int;` |
| `public` | `function Add(const B: TMoney): TMoney; overload;` |
| `public` | `function Add(const B: TMoney; Mode: TRoundingMode): TMoney; overload;` |
| `public` | `function Add(const B: TMoney; const Strategy: IRoundingStrategy): TMoney; overload;` |
| `public` | `function Subtract(const B: TMoney): TMoney; overload;` |
| `public` | `function Subtract(const B: TMoney; Mode: TRoundingMode): TMoney; overload;` |
| `public` | `function Subtract(const B: TMoney; const Strategy: IRoundingStrategy): TMoney; overload;` |
| `public` | `function Negate(): TMoney;` |
| `public` | `function Multiply(const Factor: TDecimal): TMoney; overload;` |
| `public` | `function Multiply(const Factor: TDecimal; Mode: TRoundingMode): TMoney; overload;` |
| `public` | `function Multiply(const Factor: TDecimal; const Strategy: IRoundingStrategy): TMoney; overload;` |
| `public` | `function MultiplyInt(Quantity: Int): TMoney;` |
| `public` | `function Compare(const B: TMoney): Int32;` |
| `public` | `function Equals(const B: TMoney): Boolean;` |
| `public` | `function AmountString(): string;` |
| `public` | `function ToString(): string;` |
| `public` | `class operator Add(const A: TMoney; const B: TMoney): TMoney; overload;` |
| `public` | `class operator Subtract(const A: TMoney; const B: TMoney): TMoney; overload;` |
| `public` | `class operator Negative(const A: TMoney): TMoney; overload;` |
| `public` | `class operator Multiply(const A: TMoney; const B: TDecimal): TMoney; overload;` |
| `public` | `class operator Multiply(const A: TDecimal; const B: TMoney): TMoney; overload;` |
| `public` | `class operator Multiply(const A: TMoney; B: Int): TMoney; overload;` |
| `public` | `class operator Multiply(A: Int; const B: TMoney): TMoney; overload;` |
| `public` | `class operator Equal(const A: TMoney; const B: TMoney): Boolean; overload;` |
| `public` | `class operator NotEqual(const A: TMoney; const B: TMoney): Boolean; overload;` |
| `public` | `class operator LessThan(const A: TMoney; const B: TMoney): Boolean; overload;` |
| `public` | `class operator GreaterThan(const A: TMoney; const B: TMoney): Boolean; overload;` |
| `public` | `class operator LessThanOrEqual(const A: TMoney; const B: TMoney): Boolean; overload;` |
| `public` | `class operator GreaterThanOrEqual(const A: TMoney; const B: TMoney): Boolean; overload;` |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function MoneyFromStr(const AAmount: string; const ACurrency: string): TMoney;` | `Res := MoneyFromStr('...', '...');` |
| `function MoneyFromStr(const AAmount: string; const ACurrency: string; Mode: TRoundingMode): TMoney;` | `Res := MoneyFromStr('...', '...', AMode);` |
| `function MoneyFromStr(const AAmount: string; const ACurrency: string; const Strategy: IRoundingStrategy): TMoney;` | `Res := MoneyFromStr('...', '...', AStrategy);` |
| `function MoneyFromDecimal(const AAmount: TDecimal; const ACurrency: string): TMoney;` | `Res := MoneyFromDecimal(AAAmount, '...');` |
| `function MoneyFromDecimal(const AAmount: TDecimal; const ACurrency: string; Mode: TRoundingMode): TMoney;` | `Res := MoneyFromDecimal(AAAmount, '...', AMode);` |
| `function MoneyFromDecimal(const AAmount: TDecimal; const ACurrency: string; const Strategy: IRoundingStrategy): TMoney;` | `Res := MoneyFromDecimal(AAAmount, '...', AStrategy);` |
| `function MoneyFromInt(AAmount: Int; const ACurrency: string): TMoney;` | `Res := MoneyFromInt(0, '...');` |
| `function MoneyZero(const ACurrency: string): TMoney;` | `Res := MoneyZero('...');` |
| `function CurrencyScale(const ACurrency: string): Int;` | `Res := CurrencyScale('...');` |

---

## Unit `Platform.Info`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function OSDisplayName(const AOS: string): string;` | `Res := OSDisplayName('...');` |
| `function TargetOSDisplayName(): string;` | `Res := TargetOSDisplayName();` |

---

## Unit `Process`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `Generics.Collections`

### Cây kế thừa Class
```text
TObject
  `-- TProcess
```

#### class `TProcess`

- **Kế thừa**: `TObject`

```pascal
  TProcess = class
    public FHandle: Pointer;
    public FExe: string;
    public FParameters: TList<string>;
    public function GetRunning(): Boolean;
    public function GetExitCode(): Int;
    public constructor Create(AOwner: TObject);
    public procedure Destroy(); override;
    public procedure Execute();
    public function ReadOutput(): string;
    public procedure WaitOnExit();
    public property Executable: string read FExe write FExe;
    public property Parameters: TList<string> read FParameters;
    public property Running: Boolean read GetRunning;
    public property ExitCode: Int read GetExitCode;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Executable` | `string` | `read / write` |
| `Parameters` | `TList<string>` | `read` |
| `Running` | `Boolean` | `read` |
| `ExitCode` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `function GetRunning(): Boolean;` |
| `public` | `function GetExitCode(): Int;` |
| `public` | `constructor Create(AOwner: TObject);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Execute();` |
| `public` | `function ReadOutput(): string;` |
| `public` | `procedure WaitOnExit();` |

**Mẫu sử dụng (`TProcess`):**
```pascal
uses Process;
var
  Obj: TProcess;
begin
  Obj := TProcess.Create(AAOwner);
  try
    Obj.Executable := '...';
    Res := Obj.GetRunning();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Security.Crypto`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 26
- **Uses**: `Streams`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TObject
  `-- THashDigest
      |-- TSha1Digest
      |-- TSha256Digest
      `-- TSha512Digest
```

#### class `THashDigest`

- **Kế thừa**: `TObject`

```pascal
  THashDigest = class
    protected FBlock: array[0..127] of Byte;
    protected FBlockLen: Int;
    protected FBlockSize: Int;
    protected FLengthBytes: Int;
    protected FTotal: Int64;
    protected procedure Compress(); virtual;
    protected procedure InitState(); virtual;
    protected function StateBytes(): string; virtual;
    public constructor Create();
    public procedure Update(const AData: string);
    public procedure UpdateBuf(ABuf: Pointer; ACount: Int);
    public procedure UpdateStream(AStream: TInputStream);
    public procedure UpdateFile(const APath: string);
    public function Finish(): string;
    public function FinishHex(): string;
    public procedure Reset();
    public function DigestSize(): Int; virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure Compress(); virtual;` |
| `protected` | `procedure InitState(); virtual;` |
| `protected` | `function StateBytes(): string; virtual;` |
| `public` | `constructor Create();` |
| `public` | `procedure Update(const AData: string);` |
| `public` | `procedure UpdateBuf(ABuf: Pointer; ACount: Int);` |
| `public` | `procedure UpdateStream(AStream: TInputStream);` |
| `public` | `procedure UpdateFile(const APath: string);` |
| `public` | `function Finish(): string;` |
| `public` | `function FinishHex(): string;` |
| `public` | `procedure Reset();` |
| `public` | `function DigestSize(): Int; virtual;` |

**Mẫu sử dụng (`THashDigest`):**
```pascal
uses Security.Crypto;
var
  Obj: THashDigest;
begin
  Obj := THashDigest.Create();
  try
    Obj.Update('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TSha1Digest`

- **Kế thừa**: `THashDigest`

```pascal
  TSha1Digest = class(THashDigest)
    private FH: array[0..4] of UInt32;
    protected procedure Compress(); override;
    protected procedure InitState(); override;
    protected function StateBytes(): string; override;
    public function DigestSize(): Int; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure Compress(); override;` |
| `protected` | `procedure InitState(); override;` |
| `protected` | `function StateBytes(): string; override;` |
| `public` | `function DigestSize(): Int; override;` |

**Mẫu sử dụng (`TSha1Digest`):**
```pascal
uses Security.Crypto;
var
  Obj: TSha1Digest;
begin
  Obj := TSha1Digest.Create();
  try
    Res := Obj.DigestSize();
  finally
    Obj.Free();
  end;
end.
```

#### class `TSha256Digest`

- **Kế thừa**: `THashDigest`

```pascal
  TSha256Digest = class(THashDigest)
    private FH: array[0..7] of UInt32;
    protected procedure Compress(); override;
    protected procedure InitState(); override;
    protected function StateBytes(): string; override;
    public function DigestSize(): Int; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure Compress(); override;` |
| `protected` | `procedure InitState(); override;` |
| `protected` | `function StateBytes(): string; override;` |
| `public` | `function DigestSize(): Int; override;` |

**Mẫu sử dụng (`TSha256Digest`):**
```pascal
uses Security.Crypto;
var
  Obj: TSha256Digest;
begin
  Obj := TSha256Digest.Create();
  try
    Res := Obj.DigestSize();
  finally
    Obj.Free();
  end;
end.
```

#### class `TSha512Digest`

- **Kế thừa**: `THashDigest`

```pascal
  TSha512Digest = class(THashDigest)
    private FH: array[0..7] of UInt64;
    protected procedure Compress(); override;
    protected procedure InitState(); override;
    protected function StateBytes(): string; override;
    public function DigestSize(): Int; override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure Compress(); override;` |
| `protected` | `procedure InitState(); override;` |
| `protected` | `function StateBytes(): string; override;` |
| `public` | `function DigestSize(): Int; override;` |

**Mẫu sử dụng (`TSha512Digest`):**
```pascal
uses Security.Crypto;
var
  Obj: TSha512Digest;
begin
  Obj := TSha512Digest.Create();
  try
    Res := Obj.DigestSize();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function Sha1(const AData: string): string;` | `Res := Sha1('...');` |
| `function Sha1Hex(const AData: string): string;` | `Res := Sha1Hex('...');` |
| `function Sha256(const AData: string): string;` | `Res := Sha256('...');` |
| `function Sha256Hex(const AData: string): string;` | `Res := Sha256Hex('...');` |
| `function Sha512(const AData: string): string;` | `Res := Sha512('...');` |
| `function Sha512Hex(const AData: string): string;` | `Res := Sha512Hex('...');` |
| `function Sha1FileHex(const APath: string): string;` | `Res := Sha1FileHex('...');` |
| `function Sha256FileHex(const APath: string): string;` | `Res := Sha256FileHex('...');` |
| `function Sha512FileHex(const APath: string): string;` | `Res := Sha512FileHex('...');` |
| `function Md5(const AData: string): string;` | `Res := Md5('...');` |
| `function Md5Hex(const AData: string): string;` | `Res := Md5Hex('...');` |
| `function HmacSha256(const AKey: string; const AData: string): string;` | `Res := HmacSha256('...', '...');` |
| `function HmacSha256Hex(const AKey: string; const AData: string): string;` | `Res := HmacSha256Hex('...', '...');` |
| `function ConstantTimeEqual(const A: string; const B: string): Boolean;` | `Res := ConstantTimeEqual('...', '...');` |
| `function RandomBytes(ACount: Int): string;` | `Res := RandomBytes(0);` |
| `function RandomHex(AByteCount: Int): string;` | `Res := RandomHex(0);` |
| `function HmacSha512(const AKey: string; const AData: string): string;` | `Res := HmacSha512('...', '...');` |
| `function HmacSha512Hex(const AKey: string; const AData: string): string;` | `Res := HmacSha512Hex('...', '...');` |
| `function Pbkdf2HmacSha256(const APassword: string; const ASalt: string; AIterations: Int; AKeyLen: Int): string;` | `Res := Pbkdf2HmacSha256('...', '...', 0, 0);` |
| `function HkdfExtractSha256(const ASalt: string; const AIkm: string): string;` | `Res := HkdfExtractSha256('...', '...');` |
| `function HkdfExpandSha256(const APrk: string; const AInfo: string; ALen: Int): string;` | `Res := HkdfExpandSha256('...', '...', 0);` |
| `function HkdfSha256(const ASalt: string; const AIkm: string; const AInfo: string; ALen: Int): string;` | `Res := HkdfSha256('...', '...', '...', 0);` |
| `function ChaCha20Xor(const AKey32: string; const ANonce12: string; ACounter: UInt32; const AData: string): string;` | `Res := ChaCha20Xor('...', '...', 0, '...');` |
| `function Poly1305Tag(const AKey32: string; const AData: string): string;` | `Res := Poly1305Tag('...', '...');` |
| `procedure ChaCha20Poly1305Encrypt(const AKey32: string; const ANonce12: string; const AAad: string; const APlain: string; out ACipher: string; out ATag16: string);` | `ChaCha20Poly1305Encrypt('...', '...', '...', '...', OutACipher, OutATag16);` |
| `function ChaCha20Poly1305Decrypt(const AKey32: string; const ANonce12: string; const AAad: string; const ACipher: string; const ATag16: string; out APlain: string): Boolean;` | `Res := ChaCha20Poly1305Decrypt('...', '...', '...', '...', '...', OutAPlain);` |

---

## Unit `Streams`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 21 | **Consts**: 0 | **Vars**: 0 | **Routines**: 13
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- EStreamError
TObject
  `-- TInputStream
      |-- TFileInputStream
      |-- TMemoryInputStream
      |-- TBufferedInputStream
      `-- TStreamReader
TObject
  `-- TOutputStream
      |-- TFileOutputStream
      |-- TMemoryOutputStream
      |-- TStreamWriter
      `-- TBufferedOutputStream
TObject
  `-- TBufferSegment
TObject
  `-- TBuffer
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFileMode = (fmOpenRead, fmCreate, fmAppend);
  TSeekOrigin = (soBeginning, soCurrent, soEnd);
```

#### class `EStreamError`

- **Kế thừa**: `Exception`

```pascal
  EStreamError = class(Exception)
  end;
```

**Mẫu sử dụng (`EStreamError`):**
```pascal
uses Streams;
var
  Obj: EStreamError;
begin
  Obj := EStreamError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### interface `ICloseable`
```pascal
  ICloseable = interface
    procedure Close();
  end;
```

#### interface `IInputStream`
```pascal
  IInputStream = interface
    function Read(Buf: Pointer; Count: Int): Int;
  end;
```

#### interface `IOutputStream`
```pascal
  IOutputStream = interface
    function Write(Buf: Pointer; Count: Int): Int;
    procedure Flush();
  end;
```

#### interface `ISeekable`
```pascal
  ISeekable = interface
    function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;
    function Size(): Int64;
    function Position(): Int64;
  end;
```

#### class `TInputStream`

- **Kế thừa**: `TObject`

```pascal
  TInputStream = class
    public function Read(Buf: Pointer; Count: Int): Int; virtual;
    public procedure Close(); virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Read(Buf: Pointer; Count: Int): Int; virtual;` |
| `public` | `procedure Close(); virtual;` |

**Mẫu sử dụng (`TInputStream`):**
```pascal
uses Streams;
var
  Obj: TInputStream;
begin
  Obj := TInputStream.Create();
  try
    Res := Obj.Read(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TOutputStream`

- **Kế thừa**: `TObject`

```pascal
  TOutputStream = class
    public function Write(Buf: Pointer; Count: Int): Int; virtual;
    public procedure Flush(); virtual;
    public procedure Close(); virtual;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function Write(Buf: Pointer; Count: Int): Int; virtual;` |
| `public` | `procedure Flush(); virtual;` |
| `public` | `procedure Close(); virtual;` |

**Mẫu sử dụng (`TOutputStream`):**
```pascal
uses Streams;
var
  Obj: TOutputStream;
begin
  Obj := TOutputStream.Create();
  try
    Res := Obj.Write(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFileInputStream`

- **Kế thừa**: `TInputStream`

```pascal
  TFileInputStream = class(TInputStream)
    public FFd: Int32;
    public FClosed: Boolean;
    public FOwnsHandle: Boolean;
    public constructor Create(const APath: string);
    public constructor FromHandle(AHandle: Int32);
    public procedure Destroy(); override;
    public function Read(Buf: Pointer; Count: Int): Int; override;
    public procedure Close(); override;
    public function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;
    public function Size(): Int64;
    public function Position(): Int64;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const APath: string);` |
| `public` | `constructor FromHandle(AHandle: Int32);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Close(); override;` |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` |
| `public` | `function Size(): Int64;` |
| `public` | `function Position(): Int64;` |

**Mẫu sử dụng (`TFileInputStream`):**
```pascal
uses Streams;
var
  Obj: TFileInputStream;
begin
  Obj := TFileInputStream.Create('...');
  try
    Res := Obj.Read(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TFileOutputStream`

- **Kế thừa**: `TOutputStream`

```pascal
  TFileOutputStream = class(TOutputStream)
    public FFd: Int32;
    public FClosed: Boolean;
    public FOwnsHandle: Boolean;
    public constructor Create(const APath: string); overload;
    public constructor Create(const APath: string; AMode: TFileMode); overload;
    public constructor FromHandle(AHandle: Int32);
    public procedure Destroy(); override;
    public function Write(Buf: Pointer; Count: Int): Int; override;
    public procedure Flush(); override;
    public procedure Close(); override;
    public function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;
    public function Size(): Int64;
    public function Position(): Int64;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const APath: string); overload;` |
| `public` | `constructor Create(const APath: string; AMode: TFileMode); overload;` |
| `public` | `constructor FromHandle(AHandle: Int32);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Flush(); override;` |
| `public` | `procedure Close(); override;` |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` |
| `public` | `function Size(): Int64;` |
| `public` | `function Position(): Int64;` |

**Mẫu sử dụng (`TFileOutputStream`):**
```pascal
uses Streams;
var
  Obj: TFileOutputStream;
begin
  Obj := TFileOutputStream.Create('...', AAMode);
  try
    Res := Obj.Write(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TMemoryInputStream`

- **Kế thừa**: `TInputStream`

```pascal
  TMemoryInputStream = class(TInputStream)
    public FData: string;
    public FPos: Int64;
    public constructor Create(const AData: string);
    public function Read(Buf: Pointer; Count: Int): Int; override;
    public procedure Close(); override;
    public function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;
    public function Size(): Int64;
    public function Position(): Int64;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const AData: string);` |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Close(); override;` |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` |
| `public` | `function Size(): Int64;` |
| `public` | `function Position(): Int64;` |

**Mẫu sử dụng (`TMemoryInputStream`):**
```pascal
uses Streams;
var
  Obj: TMemoryInputStream;
begin
  Obj := TMemoryInputStream.Create('...');
  try
    Res := Obj.Read(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TMemoryOutputStream`

- **Kế thừa**: `TOutputStream`

```pascal
  TMemoryOutputStream = class(TOutputStream)
    public FBuf: Pointer;
    public FCapacity: Int;
    public FSize: Int;
    public FPos: Int;
    public constructor Create();
    public procedure Destroy(); override;
    public function Write(Buf: Pointer; Count: Int): Int; override;
    public procedure Flush(); override;
    public procedure Close(); override;
    public function ToString(): string; override;
    public function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;
    public function Size(): Int64;
    public function Position(): Int64;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Flush(); override;` |
| `public` | `procedure Close(); override;` |
| `public` | `function ToString(): string; override;` |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` |
| `public` | `function Size(): Int64;` |
| `public` | `function Position(): Int64;` |

**Mẫu sử dụng (`TMemoryOutputStream`):**
```pascal
uses Streams;
var
  Obj: TMemoryOutputStream;
begin
  Obj := TMemoryOutputStream.Create();
  try
    Res := Obj.Write(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TBufferedInputStream`

- **Kế thừa**: `TInputStream`

```pascal
  TBufferedInputStream = class(TInputStream)
    public FInner: TInputStream;
    public FOwnsInner: Boolean;
    public FBuf: Pointer;
    public FBufSize: Int;
    public FBufPos: Int;
    public FBufEnd: Int;
    public FClosed: Boolean;
    public constructor Create(AInner: TInputStream); overload;
    public constructor Create(AInner: TInputStream; ABufSize: Int); overload;
    public constructor Create(AInner: TInputStream; ABufSize: Int; AOwnsInner: Boolean); overload;
    public procedure Destroy(); override;
    public function Read(Buf: Pointer; Count: Int): Int; override;
    public procedure Close(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AInner: TInputStream); overload;` |
| `public` | `constructor Create(AInner: TInputStream; ABufSize: Int); overload;` |
| `public` | `constructor Create(AInner: TInputStream; ABufSize: Int; AOwnsInner: Boolean); overload;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Close(); override;` |

**Mẫu sử dụng (`TBufferedInputStream`):**
```pascal
uses Streams;
var
  Obj: TBufferedInputStream;
begin
  Obj := TBufferedInputStream.Create(AAInner, 0, True);
  try
    Res := Obj.Read(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TStreamReader`

- **Kế thừa**: `TInputStream`

```pascal
  TStreamReader = class(TInputStream)
    public FInner: TInputStream;
    public FOwnsInner: Boolean;
    public FAtEof: Boolean;
    public FClosed: Boolean;
    public FPending: Byte;
    public FHasPending: Boolean;
    public constructor Create(AInner: TInputStream); overload;
    public constructor Create(AInner: TInputStream; AOwnsInner: Boolean); overload;
    public procedure Destroy(); override;
    public function Read(Buf: Pointer; Count: Int): Int; override;
    public procedure Close(); override;
    public function ReadLine(): string;
    public function ReadAll(): string;
    public function EndOfStream(): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AInner: TInputStream); overload;` |
| `public` | `constructor Create(AInner: TInputStream; AOwnsInner: Boolean); overload;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Close(); override;` |
| `public` | `function ReadLine(): string;` |
| `public` | `function ReadAll(): string;` |
| `public` | `function EndOfStream(): Boolean;` |

**Mẫu sử dụng (`TStreamReader`):**
```pascal
uses Streams;
var
  Obj: TStreamReader;
begin
  Obj := TStreamReader.Create(AAInner, True);
  try
    Res := Obj.Read(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TStreamWriter`

- **Kế thừa**: `TOutputStream`

```pascal
  TStreamWriter = class(TOutputStream)
    public FInner: TOutputStream;
    public FOwnsInner: Boolean;
    public FClosed: Boolean;
    public constructor Create(AInner: TOutputStream); overload;
    public constructor Create(AInner: TOutputStream; AOwnsInner: Boolean); overload;
    public procedure Destroy(); override;
    public function Write(Buf: Pointer; Count: Int): Int; override;
    public procedure Flush(); override;
    public procedure Close(); override;
    public procedure WriteString(const S: string);
    public procedure WriteLine(const S: string);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AInner: TOutputStream); overload;` |
| `public` | `constructor Create(AInner: TOutputStream; AOwnsInner: Boolean); overload;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Flush(); override;` |
| `public` | `procedure Close(); override;` |
| `public` | `procedure WriteString(const S: string);` |
| `public` | `procedure WriteLine(const S: string);` |

**Mẫu sử dụng (`TStreamWriter`):**
```pascal
uses Streams;
var
  Obj: TStreamWriter;
begin
  Obj := TStreamWriter.Create(AAInner, True);
  try
    Res := Obj.Write(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### interface `IReaderFrom`
```pascal
  IReaderFrom = interface
    function ReadFrom(Src: TInputStream): Int64;
  end;
```

#### interface `IWriterTo`
```pascal
  IWriterTo = interface
    function WriteTo(Dst: TOutputStream): Int64;
  end;
```

#### class `TBufferSegment`

- **Kế thừa**: `TObject`

```pascal
  TBufferSegment = class
    public FData: Pointer;
    public FPos: Int;
    public FLimit: Int;
    public FNext: TBufferSegment;
  end;
```

**Mẫu sử dụng (`TBufferSegment`):**
```pascal
uses Streams;
var
  Obj: TBufferSegment;
begin
  Obj := TBufferSegment.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TBuffer`

- **Kế thừa**: `TObject`

```pascal
  TBuffer = class(TObject)
    public FHead: TBufferSegment;
    public FTail: TBufferSegment;
    public FSize: Int64;
    public FClosed: Boolean;
    public constructor Create();
    public procedure Destroy(); override;
    public function Read(Buf: Pointer; Count: Int): Int;
    public function Write(Buf: Pointer; Count: Int): Int;
    public procedure Flush();
    public procedure Close();
    public function Size(): Int64;
    public procedure Clear();
    public procedure TransferTo(Dst: TBuffer; Count: Int64);
    public function IndexOf(B: Byte): Int64;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Read(Buf: Pointer; Count: Int): Int;` |
| `public` | `function Write(Buf: Pointer; Count: Int): Int;` |
| `public` | `procedure Flush();` |
| `public` | `procedure Close();` |
| `public` | `function Size(): Int64;` |
| `public` | `procedure Clear();` |
| `public` | `procedure TransferTo(Dst: TBuffer; Count: Int64);` |
| `public` | `function IndexOf(B: Byte): Int64;` |

**Mẫu sử dụng (`TBuffer`):**
```pascal
uses Streams;
var
  Obj: TBuffer;
begin
  Obj := TBuffer.Create();
  try
    Res := Obj.Read(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

#### class `TBufferedOutputStream`

- **Kế thừa**: `TOutputStream`

```pascal
  TBufferedOutputStream = class(TOutputStream)
    public FInner: TOutputStream;
    public FOwnsInner: Boolean;
    public FBuf: Pointer;
    public FBufSize: Int;
    public FBufFill: Int;
    public FClosed: Boolean;
    public constructor Create(AInner: TOutputStream); overload;
    public constructor Create(AInner: TOutputStream; ABufSize: Int); overload;
    public constructor Create(AInner: TOutputStream; ABufSize: Int; AOwnsInner: Boolean); overload;
    public procedure Destroy(); override;
    public function Write(Buf: Pointer; Count: Int): Int; override;
    public procedure Flush(); override;
    public procedure Close(); override;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AInner: TOutputStream); overload;` |
| `public` | `constructor Create(AInner: TOutputStream; ABufSize: Int); overload;` |
| `public` | `constructor Create(AInner: TOutputStream; ABufSize: Int; AOwnsInner: Boolean); overload;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` |
| `public` | `procedure Flush(); override;` |
| `public` | `procedure Close(); override;` |

**Mẫu sử dụng (`TBufferedOutputStream`):**
```pascal
uses Streams;
var
  Obj: TBufferedOutputStream;
begin
  Obj := TBufferedOutputStream.Create(AAInner, 0, True);
  try
    Res := Obj.Write(ABuf, 0);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function _FdOpenRead(Path: Pointer): Int32; external name '_FdOpenRead';` | `Res := _FdOpenRead(APath);` |
| `function _FdOpenWrite(Path: Pointer): Int32; external name '_FdOpenWrite';` | `Res := _FdOpenWrite(APath);` |
| `function _FdOpenAppend(Path: Pointer): Int32; external name '_FdOpenAppend';` | `Res := _FdOpenAppend(APath);` |
| `function _FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; external name '_FdRead';` | `Res := _FdRead(0, ABuf, 0);` |
| `function _FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; external name '_FdWrite';` | `Res := _FdWrite(0, ABuf, 0);` |
| `function _FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; external name '_FdSeek';` | `Res := _FdSeek(0, 0, 0);` |
| `function _FdSize(Fd: Int32): Int64; external name '_FdSize';` | `Res := _FdSize(0);` |
| `procedure _FdClose(Fd: Int32); external name '_FdClose';` | `_FdClose(0);` |
| `function memcpy(Dst: Pointer; Src: Pointer; Count: Int64): Pointer; external name 'memcpy';` | `Res := memcpy(ADst, ASrc, 0);` |
| `function malloc(Count: Int64): Pointer; external name '_BlaiseGetMem';` | `Res := malloc(0);` |
| `procedure free(P: Pointer); external name '_BlaiseFreeMem';` | `free(AP);` |
| `function realloc(P: Pointer; Count: Int64): Pointer; external name '_BlaiseReallocMem';` | `Res := realloc(AP, 0);` |
| `function CopyStream(Src: TInputStream; Dst: TOutputStream): Int64;` | `Res := CopyStream(ASrc, ADst);` |

---

## Unit `StrUtils`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 36
- **Uses**: `Generics.Collections`

### Cây kế thừa Class
```text
TObject
  `-- TStringBuilder
```

#### class `TStringBuilder`

- **Kế thừa**: `TObject`

```pascal
  TStringBuilder = class
    private FData: PChar;
    private FLen: Int;
    private FCap: Int;
    private procedure Grow(ANeed: Int);
    public constructor Create();
    public procedure Destroy(); override;
    public procedure Append(const S: string); overload;
    public procedure AppendByte(B: Byte); overload;
    public procedure AppendLine(); overload;
    public procedure AppendLine(const S: string); overload;
    public procedure Clear();
    public procedure Truncate(ALen: Int);
    public function ContainsFrom(AFrom: Int; const ANeedle: string): Boolean;
    public function CountFrom(AFrom: Int; const ANeedle: string): Int;
    public function ToString(): string;
    public property Length: Int read FLen;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Length` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Grow(ANeed: Int);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Append(const S: string); overload;` |
| `public` | `procedure AppendByte(B: Byte); overload;` |
| `public` | `procedure AppendLine(); overload;` |
| `public` | `procedure AppendLine(const S: string); overload;` |
| `public` | `procedure Clear();` |
| `public` | `procedure Truncate(ALen: Int);` |
| `public` | `function ContainsFrom(AFrom: Int; const ANeedle: string): Boolean;` |
| `public` | `function CountFrom(AFrom: Int; const ANeedle: string): Int;` |
| `public` | `function ToString(): string;` |

**Mẫu sử dụng (`TStringBuilder`):**
```pascal
uses StrUtils;
var
  Obj: TStringBuilder;
begin
  Obj := TStringBuilder.Create();
  try
    { Doc thuoc tinh: Obj.Length (: Int) }
    Obj.Append('...');
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function ContainsStr(const S: string; const Sub: string): Boolean;` | `Res := ContainsStr('...', '...');` |
| `function ContainsText(const S: string; const Sub: string): Boolean;` | `Res := ContainsText('...', '...');` |
| `function StartsStr(const Prefix: string; const S: string): Boolean;` | `Res := StartsStr('...', '...');` |
| `function StartsText(const Prefix: string; const S: string): Boolean;` | `Res := StartsText('...', '...');` |
| `function EndsStr(const Suffix: string; const S: string): Boolean;` | `Res := EndsStr('...', '...');` |
| `function EndsText(const Suffix: string; const S: string): Boolean;` | `Res := EndsText('...', '...');` |
| `function LeftStr(const S: string; Count: Int): string;` | `Res := LeftStr('...', 0);` |
| `function RightStr(const S: string; Count: Int): string;` | `Res := RightStr('...', 0);` |
| `function MidStr(const S: string; Start: Int; Count: Int): string;` | `Res := MidStr('...', 0, 0);` |
| `function IndexStr(const Str: string; const Arr: array of string): Int;` | `Res := IndexStr('...', '...');` |
| `function IndexText(const Str: string; const Arr: array of string): Int;` | `Res := IndexText('...', '...');` |
| `function Replace(const S: string; const OldPattern: string; const NewPattern: string): string;` | `Res := Replace('...', '...', '...');` |
| `function ReplaceAll(const S: string; const OldPattern: string; const NewPattern: string): string;` | `Res := ReplaceAll('...', '...', '...');` |
| `function DupeString(const S: string; Count: Int): string;` | `Res := DupeString('...', 0);` |
| `function ReverseString(const S: string): string;` | `Res := ReverseString('...');` |
| `function StuffString(const S: string; Start: Int; Len: Int; const Replacement: string): string;` | `Res := StuffString('...', 0, 0, '...');` |
| `function TrimLeft(const S: string): string;` | `Res := TrimLeft('...');` |
| `function TrimRight(const S: string): string;` | `Res := TrimRight('...');` |
| `function PadLeft(const S: string; Width: Int; PadByte: Byte = <default>): string;` | `Res := PadLeft('...', 0, 0);` |
| `function PadRight(const S: string; Width: Int; PadByte: Byte = <default>): string;` | `Res := PadRight('...', 0, 0);` |
| `function CountOccurrences(const Sub: string; const S: string): Int;` | `Res := CountOccurrences('...', '...');` |
| `function RemovePrefix(const S: string; const Prefix: string): string;` | `Res := RemovePrefix('...', '...');` |
| `function RemoveSuffix(const S: string; const Suffix: string): string;` | `Res := RemoveSuffix('...', '...');` |
| `function IsEmptyOrWhitespace(const S: string): Boolean;` | `Res := IsEmptyOrWhitespace('...');` |
| `function JoinStr(const Sep: string; const Parts: array of string): string;` | `Res := JoinStr('...', '...');` |
| `function SplitChar(const S: string; ADelim: Byte): TList<String>;` | `Res := SplitChar('...', 0);` |
| `function SplitLines(const S: string): TList<String>;` | `Res := SplitLines('...');` |
| `function JoinList(AList: TList<String>; const ASep: string): string;` | `Res := JoinList(AAList, '...');` |
| `function CodePointSize(LeadByte: Byte): Int;` | `Res := CodePointSize(0);` |
| `function CodePointLength(const S: string): Int;` | `Res := CodePointLength('...');` |
| `function CodePointCopy(const S: string; Index: Int; Count: Int): string;` | `Res := CodePointCopy('...', 0, 0);` |
| `function CodePointAt(const S: string; Index: Int): Int;` | `Res := CodePointAt('...', 0);` |
| `function CodePointPos(const Sub: string; const S: string): Int;` | `Res := CodePointPos('...', '...');` |
| `function CodePointByteIndex(const S: string; CPIndex: Int): Int;` | `Res := CodePointByteIndex('...', 0);` |
| `function CodePointFromByteIndex(const S: string; ByteIndex: Int): Int;` | `Res := CodePointFromByteIndex('...', 0);` |
| `function CodePointToString(CP: Int): string;` | `Res := CodePointToString(0);` |

---

## Unit `Sync.ThreadPool`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 8 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Classes`
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TThread
  `-- TPoolWorker
TObject
  `-- TThreadPool
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TWorkProc = procedure(AArg: Pointer);
  TParallelForProc = procedure(AIndex: Int; AContext: Pointer);
  PWorkItem = ^TWorkItem;
  PPoolState = ^TPoolState;
```

#### record `TWorkItem`

```pascal
  TWorkItem = record
    public IsFor: Boolean;
    public Proc: TWorkProc;
    public ForProc: TParallelForProc;
    public Arg: Pointer;
    public ForIndex: Int;
  end;
```

#### record `TPoolState`

```pascal
  TPoolState = record
    public Lock: Int64;
    public CondWork: Int64;
    public CondIdle: Int64;
    public Queue: PWorkItem;
    public Head: Int;
    public Tail: Int;
    public Count: Int;
    public Cap: Int;
    public ActiveWorkers: Int;
    public Stop: Boolean;
  end;
```

#### class `TPoolWorker`

- **Kế thừa**: `TThread`

```pascal
  TPoolWorker = class(TThread)
    private FState: PPoolState;
    protected procedure Execute(); override;
    public constructor Create(AState: PPoolState);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `protected` | `procedure Execute(); override;` |
| `public` | `constructor Create(AState: PPoolState);` |

**Mẫu sử dụng (`TPoolWorker`):**
```pascal
uses Sync.ThreadPool;
var
  Obj: TPoolWorker;
begin
  Obj := TPoolWorker.Create(AAState);
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TThreadPool`

- **Kế thừa**: `TObject`

```pascal
  TThreadPool = class
    private FState: PPoolState;
    private FWorkers: array of Sync.ThreadPool.TPoolWorker;
    private FWorkerCount: Int;
    private procedure PushItem(const AItem: TWorkItem);
    public constructor Create(AWorkerCount: Int = <default>);
    public procedure Destroy(); override;
    public procedure Submit(AProc: TWorkProc; AArg: Pointer = <default>);
    public procedure WaitIdle();
    public procedure ParallelFor(AFrom: Int; ATo: Int; ABody: TParallelForProc; AContext: Pointer = <default>);
    public property WorkerCount: Int read FWorkerCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `WorkerCount` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure PushItem(const AItem: TWorkItem);` |
| `public` | `constructor Create(AWorkerCount: Int = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure Submit(AProc: TWorkProc; AArg: Pointer = <default>);` |
| `public` | `procedure WaitIdle();` |
| `public` | `procedure ParallelFor(AFrom: Int; ATo: Int; ABody: TParallelForProc; AContext: Pointer = <default>);` |

**Mẫu sử dụng (`TThreadPool`):**
```pascal
uses Sync.ThreadPool;
var
  Obj: TThreadPool;
begin
  Obj := TThreadPool.Create(0);
  try
    { Doc thuoc tinh: Obj.WorkerCount (: Int) }
    Obj.Submit(AAProc, AAArg);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `SysUtils`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 27

### Cây kế thừa Class
```text
TObject
  `-- Exception
      |-- EInOutError
      |-- EConvertError
      |-- EListError
      |-- EDivByZero
      |-- EInvalidCast
      `-- ERangeError
TObject
  `-- TFdLineReader
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TFloatFormat = (ffGeneral, ffExponent, ffFixed, ffNumber);
```

#### class `Exception`

- **Kế thừa**: `TObject`

```pascal
  Exception = class
    public FMessage: string;
    public constructor Create(AMessage: string);
    public property Message: string read FMessage;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Message` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AMessage: string);` |

**Mẫu sử dụng (`Exception`):**
```pascal
uses SysUtils;
var
  Obj: Exception;
begin
  Obj := Exception.Create('...');
  try
    { Doc thuoc tinh: Obj.Message (: string) }
  finally
    Obj.Free();
  end;
end.
```

#### class `EInOutError`

- **Kế thừa**: `Exception`

```pascal
  EInOutError = class(Exception)
    public ErrorCode: Int32;
    public constructor CreateCode(const AMessage: string; ACode: Int32);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor CreateCode(const AMessage: string; ACode: Int32);` |

**Mẫu sử dụng (`EInOutError`):**
```pascal
uses SysUtils;
var
  Obj: EInOutError;
begin
  Obj := EInOutError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EConvertError`

- **Kế thừa**: `Exception`

```pascal
  EConvertError = class(Exception)
  end;
```

**Mẫu sử dụng (`EConvertError`):**
```pascal
uses SysUtils;
var
  Obj: EConvertError;
begin
  Obj := EConvertError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EListError`

- **Kế thừa**: `Exception`

```pascal
  EListError = class(Exception)
  end;
```

**Mẫu sử dụng (`EListError`):**
```pascal
uses SysUtils;
var
  Obj: EListError;
begin
  Obj := EListError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EDivByZero`

- **Kế thừa**: `Exception`

```pascal
  EDivByZero = class(Exception)
  end;
```

**Mẫu sử dụng (`EDivByZero`):**
```pascal
uses SysUtils;
var
  Obj: EDivByZero;
begin
  Obj := EDivByZero.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EInvalidCast`

- **Kế thừa**: `Exception`

```pascal
  EInvalidCast = class(Exception)
  end;
```

**Mẫu sử dụng (`EInvalidCast`):**
```pascal
uses SysUtils;
var
  Obj: EInvalidCast;
begin
  Obj := EInvalidCast.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `ERangeError`

- **Kế thừa**: `Exception`

```pascal
  ERangeError = class(Exception)
  end;
```

**Mẫu sử dụng (`ERangeError`):**
```pascal
uses SysUtils;
var
  Obj: ERangeError;
begin
  Obj := ERangeError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFdLineReader`

- **Kế thừa**: `TObject`

```pascal
  TFdLineReader = class
    private FFd: Int32;
    private FBuf: string;
    private FPos: Int;
    private FEnded: Boolean;
    private function Fill(): Boolean;
    public constructor Create(AFd: Int32);
    public function ReadLine(out ALine: string): Boolean;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `function Fill(): Boolean;` |
| `public` | `constructor Create(AFd: Int32);` |
| `public` | `function ReadLine(out ALine: string): Boolean;` |

**Mẫu sử dụng (`TFdLineReader`):**
```pascal
uses SysUtils;
var
  Obj: TFdLineReader;
begin
  Obj := TFdLineReader.Create(0);
  try
    Res := Obj.ReadLine(OutALine);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `procedure _RaiseDivByZero();` | `_RaiseDivByZero();` |
| `procedure _RaiseInvalidCast();` | `_RaiseInvalidCast();` |
| `function StrToIntDef(const S: string; ADefault: Int): Int;` | `Res := StrToIntDef('...', 0);` |
| `function StrToInt64Def(const S: string; ADefault: Int64): Int64;` | `Res := StrToInt64Def('...', 0);` |
| `function TryStrToInt(const S: string; out AValue: Int32): Boolean;` | `Res := TryStrToInt('...', OutAValue);` |
| `function TryStrToInt64(const S: string; out AValue: Int64): Boolean;` | `Res := TryStrToInt64('...', OutAValue);` |
| `function TryStrToUInt64(const S: string; out AValue: UInt64): Boolean;` | `Res := TryStrToUInt64('...', OutAValue);` |
| `function TryStrToFloat(const S: string; out AValue: Float64): Boolean;` | `Res := TryStrToFloat('...', OutAValue);` |
| `function _StrToIntChecked(const S: string): Int;` | `Res := _StrToIntChecked('...');` |
| `function _StrToInt64Checked(const S: string): Int64;` | `Res := _StrToInt64Checked('...');` |
| `function BoolToStr(B: Boolean; AUseBoolStrs: Boolean = <default>): string;` | `Res := BoolToStr(True, True);` |
| `function BoolToStr(B: Boolean; const ATrueS: string; const AFalseS: string): string;` | `Res := BoolToStr(True, '...', '...');` |
| `function IntToHex(AValue: Int64; ADigits: Int): string;` | `Res := IntToHex(0, 0);` |
| `function IntToHex(AValue: UInt64; ADigits: Int): string;` | `Res := IntToHex(0, 0);` |
| `function FloatToStrF(AValue: Float64; AFormat: TFloatFormat; APrecision: Int; ADigits: Int): string;` | `Res := FloatToStrF(1.0, 1.0, 0, 0);` |
| `function FloatToStr(AValue: Float64): string;` | `Res := FloatToStr(1.0);` |
| `function ExtractFileDrive(const APath: string): string;` | `Res := ExtractFileDrive('...');` |
| `function ExpandFileName(const APath: string): string;` | `Res := ExpandFileName('...');` |
| `function SameFileName(const S1: string; const S2: string): Boolean;` | `Res := SameFileName('...', '...');` |
| `function GetEnvironmentVariableCount(): Int;` | `Res := GetEnvironmentVariableCount();` |
| `function GetEnvironmentString(AIndex: Int): string;` | `Res := GetEnvironmentString(0);` |
| `function SecureRandomBytes(ABuf: Pointer; ACount: Int): Boolean;` | `Res := SecureRandomBytes(AABuf, 0);` |
| `function IsTerminal(AHandle: Int): Boolean;` | `Res := IsTerminal(0);` |
| `function SysErrorMessage(AErrorCode: Int32): string;` | `Res := SysErrorMessage(0);` |
| `function GetUserDir(): string;` | `Res := GetUserDir();` |
| `function ReadLn(out ALine: string): Boolean;` | `Res := ReadLn(OutALine);` |
| `function ReadLn(): Boolean;` | `Res := ReadLn();` |

---

## Unit `Text.Html`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function HtmlEscape(const AText: string): string;` | `Res := HtmlEscape('...');` |
| `function HtmlUnescape(const AHtml: string): string;` | `Res := HtmlUnescape('...');` |
| `function StripHtmlTags(const AHtml: string): string;` | `Res := StripHtmlTags('...');` |

---

## Unit `Text.Regex`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 3 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,StrUtils,Generics.Collections`

### Cây kế thừa Class
```text
Exception
  `-- ERegexSyntaxError
Exception
  `-- ERegexComplexity
TObject
  `-- TRegexNode
TObject
  `-- TRegex
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `DEFAULT_STEP_LIMIT` | `10000000` |
| `MAX_REPEAT_BOUND` | `1000` |
| `MAX_BACKREF` | `9` |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRegexOption = (roIgnoreCase, roMultiLine, roDotMatchesNewLine);
  TRegexOptions = set of TRegexOption;
  TCharClass = set of Byte;
  TRegexOp = (opChar, opAny, opClass, opConcat, opAlt, opRepeat, opGroup, opBackref, opBOL, opEOL, opWordB, opNotWordB, opLookahead, opLookbehind, opCapStart, opCapEnd, opEmpty);
```

#### class `ERegexSyntaxError`

- **Kế thừa**: `Exception`

```pascal
  ERegexSyntaxError = class(Exception)
    private FPosition: Int;
    public constructor Create(const AMessage: string; APosition: Int);
    public property Position: Int read FPosition;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Position` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(const AMessage: string; APosition: Int);` |

**Mẫu sử dụng (`ERegexSyntaxError`):**
```pascal
uses Text.Regex;
var
  Obj: ERegexSyntaxError;
begin
  Obj := ERegexSyntaxError.Create('...', 0);
  try
    { Doc thuoc tinh: Obj.Position (: Int) }
  finally
    Obj.Free();
  end;
end.
```

#### class `ERegexComplexity`

- **Kế thừa**: `Exception`

```pascal
  ERegexComplexity = class(Exception)
  end;
```

**Mẫu sử dụng (`ERegexComplexity`):**
```pascal
uses Text.Regex;
var
  Obj: ERegexComplexity;
begin
  Obj := ERegexComplexity.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### record `TGroup`

```pascal
  TGroup = record
    public Index: Int;
    public Length: Int;
    public Value: string;
  end;
```

#### record `TMatch`

```pascal
  TMatch = record
    private FGroups: array of Text.Regex.TGroup;
    public Success: Boolean;
    public Index: Int;
    public Length: Int;
    public Value: string;
    public function GroupCount(): Int;
    public function Group(AIndex: Int): TGroup;
    public function GroupValue(AIndex: Int): string;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `function GroupCount(): Int;` |
| `public` | `function Group(AIndex: Int): TGroup;` |
| `public` | `function GroupValue(AIndex: Int): string;` |

#### record `TEscape`

```pascal
  TEscape = record
    public IsClass: Boolean;
    public Cls: TCharClass;
    public Value: Int;
  end;
```

#### class `TRegexNode`

- **Kế thừa**: `TObject`

```pascal
  TRegexNode = class
    public Op: TRegexOp;
    public Ch: Byte;
    public Cls: TCharClass;
    public Negate: Boolean;
    public Kids: TList<Text.Regex.TRegexNode>;
    public RepMin: Int;
    public RepMax: Int;
    public Lazy: Boolean;
    public Possessive: Boolean;
    public GroupNum: Int;
    public Atomic: Boolean;
    public RefNum: Int;
    public constructor Create(AOp: TRegexOp);
    public procedure Destroy(); override;
    public procedure AddKid(ANode: TRegexNode);
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AOp: TRegexOp);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure AddKid(ANode: TRegexNode);` |

**Mẫu sử dụng (`TRegexNode`):**
```pascal
uses Text.Regex;
var
  Obj: TRegexNode;
begin
  Obj := TRegexNode.Create(AAOp);
  try
    Obj.AddKid(AANode);
  finally
    Obj.Free();
  end;
end.
```

#### class `TRegex`

- **Kế thừa**: `TObject`

```pascal
  TRegex = class
    private FPattern: string;
    private FOptions: TRegexOptions;
    private FRoot: TRegexNode;
    private FGroupCount: Int;
    private FStepLimit: Int;
    private FPat: string;
    private FPos: Int;
    private FLen: Int;
    private procedure Fail(const AMsg: string);
    private procedure FailAt(const AMsg: string; APos: Int);
    private function PeekByte(): Int;
    private function ParseAlternation(): TRegexNode;
    private function ParseConcat(): TRegexNode;
    private function ParseQuantified(): TRegexNode;
    private function ParseAtom(): TRegexNode;
    private function ParseGroup(): TRegexNode;
    private function ParseClass(): TRegexNode;
    private function ParseEscape(AInClass: Boolean): TEscape;
    private procedure ApplyQuantifier(var ANode: TRegexNode);
    private function ParseBound(out AMin: Int; out AMax: Int): Boolean;
    private function FoldClass(const ACls: TCharClass): TCharClass;
    private function GetStepLimit(): Int;
    private procedure SetStepLimit(AValue: Int);
    public constructor Create(const APattern: string); overload;
    public constructor Create(const APattern: string; AOptions: TRegexOptions); overload;
    public procedure Destroy(); override;
    public function IsMatch(const AInput: string): Boolean; overload;
    public function IsMatch(const AInput: string; AStartAt: Int): Boolean; overload;
    public function Match(const AInput: string): TMatch; overload;
    public function Match(const AInput: string; AStartAt: Int): TMatch; overload;
    public function Matches(const AInput: string): TList<Text.Regex.TMatch>;
    public function Replace(const AInput: string; const AReplacement: string): string; overload;
    public function Split(const AInput: string): TList<String>; overload;
    public class function IsMatch(const AInput: string; const APattern: string): Boolean; overload;
    public class function IsMatch(const AInput: string; const APattern: string; AOptions: TRegexOptions): Boolean; overload;
    public class function Match(const AInput: string; const APattern: string): TMatch; overload;
    public class function Match(const AInput: string; const APattern: string; AOptions: TRegexOptions): TMatch; overload;
    public class function Replace(const AInput: string; const APattern: string; const AReplacement: string): string; overload;
    public class function Split(const AInput: string; const APattern: string): TList<String>; overload;
    public property Pattern: string read FPattern;
    public property Options: TRegexOptions read FOptions;
    public property GroupCount: Int read FGroupCount;
    public property StepLimit: Int read GetStepLimit write SetStepLimit;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Pattern` | `string` | `read` |
| `Options` | `TRegexOptions` | `read` |
| `GroupCount` | `Int` | `read` |
| `StepLimit` | `Int` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Fail(const AMsg: string);` |
| `private` | `procedure FailAt(const AMsg: string; APos: Int);` |
| `private` | `function PeekByte(): Int;` |
| `private` | `function ParseAlternation(): TRegexNode;` |
| `private` | `function ParseConcat(): TRegexNode;` |
| `private` | `function ParseQuantified(): TRegexNode;` |
| `private` | `function ParseAtom(): TRegexNode;` |
| `private` | `function ParseGroup(): TRegexNode;` |
| `private` | `function ParseClass(): TRegexNode;` |
| `private` | `function ParseEscape(AInClass: Boolean): TEscape;` |
| `private` | `procedure ApplyQuantifier(var ANode: TRegexNode);` |
| `private` | `function ParseBound(out AMin: Int; out AMax: Int): Boolean;` |
| `private` | `function FoldClass(const ACls: TCharClass): TCharClass;` |
| `private` | `function GetStepLimit(): Int;` |
| `private` | `procedure SetStepLimit(AValue: Int);` |
| `public` | `constructor Create(const APattern: string); overload;` |
| `public` | `constructor Create(const APattern: string; AOptions: TRegexOptions); overload;` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function IsMatch(const AInput: string): Boolean; overload;` |
| `public` | `function IsMatch(const AInput: string; AStartAt: Int): Boolean; overload;` |
| `public` | `function Match(const AInput: string): TMatch; overload;` |
| `public` | `function Match(const AInput: string; AStartAt: Int): TMatch; overload;` |
| `public` | `function Matches(const AInput: string): TList<Text.Regex.TMatch>;` |
| `public` | `function Replace(const AInput: string; const AReplacement: string): string; overload;` |
| `public` | `function Split(const AInput: string): TList<String>; overload;` |
| `public` | `class function IsMatch(const AInput: string; const APattern: string): Boolean; overload;` |
| `public` | `class function IsMatch(const AInput: string; const APattern: string; AOptions: TRegexOptions): Boolean; overload;` |
| `public` | `class function Match(const AInput: string; const APattern: string): TMatch; overload;` |
| `public` | `class function Match(const AInput: string; const APattern: string; AOptions: TRegexOptions): TMatch; overload;` |
| `public` | `class function Replace(const AInput: string; const APattern: string; const AReplacement: string): string; overload;` |
| `public` | `class function Split(const AInput: string; const APattern: string): TList<String>; overload;` |

**Mẫu sử dụng (`TRegex`):**
```pascal
uses Text.Regex;
var
  Obj: TRegex;
begin
  Obj := TRegex.Create('...', AAOptions);
  try
    Obj.StepLimit := 0;
    Res := Obj.IsMatch('...');
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function NoOptions(): TRegexOptions;` | `Res := NoOptions();` |

---

## Unit `Text.Template`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `Classes`

### Cây kế thừa Class
```text
TObject
  `-- TTextTemplate
```

#### class `TTextTemplate`

- **Kế thừa**: `TObject`

```pascal
  TTextTemplate = class
    private FTemplate: string;
    private FKeys: TStringList;
    private FVals: TStringList;
    private FEscapeHtml: Boolean;
    private function FindVal(const AKey: string; out AVal: string): Boolean;
    private function IsTruthy(const AKey: string): Boolean;
    private function RenderSlice(const ASrc: string): string;
    public constructor Create(const ATemplate: string = <default>; AEscapeHtml: Boolean = <default>);
    public procedure Destroy(); override;
    public procedure ClearVars();
    public procedure SetVar(const AKey: string; const AValue: string);
    public function Render(): string;
    public property Template: string read FTemplate write FTemplate;
    public property EscapeHtml: Boolean read FEscapeHtml write FEscapeHtml;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Template` | `string` | `read / write` |
| `EscapeHtml` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function FindVal(const AKey: string; out AVal: string): Boolean;` |
| `private` | `function IsTruthy(const AKey: string): Boolean;` |
| `private` | `function RenderSlice(const ASrc: string): string;` |
| `public` | `constructor Create(const ATemplate: string = <default>; AEscapeHtml: Boolean = <default>);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure ClearVars();` |
| `public` | `procedure SetVar(const AKey: string; const AValue: string);` |
| `public` | `function Render(): string;` |

**Mẫu sử dụng (`TTextTemplate`):**
```pascal
uses Text.Template;
var
  Obj: TTextTemplate;
begin
  Obj := TTextTemplate.Create('...', True);
  try
    Obj.Template := '...';
    Obj.ClearVars();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function RenderTemplate(const ATemplate: string; AVars: TStringList; AEscapeHtml: Boolean = <default>): string;` | `Res := RenderTemplate('...', AAVars, True);` |

---

## Unit `Time.Stopwatch`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **External Libs**: `kernel32`

### Cây kế thừa Class
```text
TObject
  `-- TStopwatch
```

#### class `TStopwatch`

- **Kế thừa**: `TObject`

```pascal
  TStopwatch = class
    private FFreq: Int64;
    private FStartTick: Int64;
    private FAccumTicks: Int64;
    private FRunning: Boolean;
    private function RawTicks(): Int64;
    private function QueryTick(): Int64;
    public constructor Create(AAutoStart: Boolean = <default>);
    public class function StartNew(): TStopwatch;
    public procedure Start();
    public procedure Stop();
    public procedure Reset();
    public procedure Restart();
    public function ElapsedNs(): Int64;
    public function ElapsedUs(): Float64;
    public function ElapsedMs(): Float64;
    public function ElapsedSec(): Float64;
    public property Running: Boolean read FRunning;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Running` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function RawTicks(): Int64;` |
| `private` | `function QueryTick(): Int64;` |
| `public` | `constructor Create(AAutoStart: Boolean = <default>);` |
| `public` | `class function StartNew(): TStopwatch;` |
| `public` | `procedure Start();` |
| `public` | `procedure Stop();` |
| `public` | `procedure Reset();` |
| `public` | `procedure Restart();` |
| `public` | `function ElapsedNs(): Int64;` |
| `public` | `function ElapsedUs(): Float64;` |
| `public` | `function ElapsedMs(): Float64;` |
| `public` | `function ElapsedSec(): Float64;` |

**Mẫu sử dụng (`TStopwatch`):**
```pascal
uses Time.Stopwatch;
var
  Obj: TStopwatch;
begin
  Obj := TStopwatch.Create(True);
  try
    { Doc thuoc tinh: Obj.Running (: Boolean) }
    Res := Obj.StartNew();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Toml.Parser`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,StrUtils,Toml.Types`

### Cây kế thừa Class
```text
ETOMLError
  `-- ETOMLParseError
TObject
  `-- TTOMLParser
```

#### class `ETOMLParseError`

- **Kế thừa**: `ETOMLError`

```pascal
  ETOMLParseError = class(ETOMLError)
    private FLine: Int;
    private FColumn: Int;
    public constructor CreateAt(const AMsg: string; ALine: Int; AColumn: Int);
    public property Line: Int read FLine;
    public property Column: Int read FColumn;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Line` | `Int` | `read` |
| `Column` | `Int` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor CreateAt(const AMsg: string; ALine: Int; AColumn: Int);` |

**Mẫu sử dụng (`ETOMLParseError`):**
```pascal
uses Toml.Parser;
var
  Obj: ETOMLParseError;
begin
  Obj := ETOMLParseError.Create();
  try
    { Doc thuoc tinh: Obj.Line (: Int) }
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLParser`

- **Kế thừa**: `TObject`

```pascal
  TTOMLParser = class
    private FText: string;
    private FPos: Int;
    private FLen: Int;
    private FRoot: TTOMLTable;
    private FCurrent: TTOMLTable;
    private FHeaderTables: array of Toml.Types.TTOMLTable;
    private FDottedTables: array of Toml.Types.TTOMLTable;
    private FTableArrays: array of Toml.Types.TTOMLArray;
    private procedure FailAt(APos: Int; const AMsg: string);
    private procedure Fail(const AMsg: string);
    private function Peek(): Int;
    private function PeekAt(AOffset: Int): Int;
    private function IsDigitAt(AOffset: Int): Boolean;
    private procedure SkipSpaces();
    private procedure SkipComment();
    private procedure SkipBlankLines();
    private procedure ExpectLineEnd();
    private function AtNewline(): Boolean;
    private procedure ConsumeNewline();
    private function InHeaderTables(T: TTOMLTable): Boolean;
    private function InDottedTables(T: TTOMLTable): Boolean;
    private function InTableArrays(A: TTOMLArray): Boolean;
    private function ParseKey(): TTOMLKeyPath;
    private function ParseBareKey(): string;
    private procedure ParseHeader();
    private procedure ParseKeyValue(ATable: TTOMLTable);
    private procedure InsertKeyValue(ATable: TTOMLTable; const AKeys: TTOMLKeyPath; AValue: TTOMLData; AKeyPos: Int);
    private function ParseValue(): TTOMLData;
    private function ParseArray(): TTOMLArray;
    private function ParseInlineTable(): TTOMLTable;
    private function ParseBasicString(): string;
    private function ParseLiteralString(): string;
    private function ParseMultiLineBasicString(): string;
    private function ParseMultiLineLiteralString(): string;
    private procedure ParseEscape(ASB: TStringBuilder);
    private procedure CheckStringByte(C: Int);
    private function ParseNumber(): TTOMLData;
    private function ParseDateTime(): TTOMLData;
    private function ReadDigits(ACount: Int; const AWhat: string): Int;
    private procedure ParseTimePart();
    public constructor Create(const AText: string);
    public function Parse(): TTOMLTable;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure FailAt(APos: Int; const AMsg: string);` |
| `private` | `procedure Fail(const AMsg: string);` |
| `private` | `function Peek(): Int;` |
| `private` | `function PeekAt(AOffset: Int): Int;` |
| `private` | `function IsDigitAt(AOffset: Int): Boolean;` |
| `private` | `procedure SkipSpaces();` |
| `private` | `procedure SkipComment();` |
| `private` | `procedure SkipBlankLines();` |
| `private` | `procedure ExpectLineEnd();` |
| `private` | `function AtNewline(): Boolean;` |
| `private` | `procedure ConsumeNewline();` |
| `private` | `function InHeaderTables(T: TTOMLTable): Boolean;` |
| `private` | `function InDottedTables(T: TTOMLTable): Boolean;` |
| `private` | `function InTableArrays(A: TTOMLArray): Boolean;` |
| `private` | `function ParseKey(): TTOMLKeyPath;` |
| `private` | `function ParseBareKey(): string;` |
| `private` | `procedure ParseHeader();` |
| `private` | `procedure ParseKeyValue(ATable: TTOMLTable);` |
| `private` | `procedure InsertKeyValue(ATable: TTOMLTable; const AKeys: TTOMLKeyPath; AValue: TTOMLData; AKeyPos: Int);` |
| `private` | `function ParseValue(): TTOMLData;` |
| `private` | `function ParseArray(): TTOMLArray;` |
| `private` | `function ParseInlineTable(): TTOMLTable;` |
| `private` | `function ParseBasicString(): string;` |
| `private` | `function ParseLiteralString(): string;` |
| `private` | `function ParseMultiLineBasicString(): string;` |
| `private` | `function ParseMultiLineLiteralString(): string;` |
| `private` | `procedure ParseEscape(ASB: TStringBuilder);` |
| `private` | `procedure CheckStringByte(C: Int);` |
| `private` | `function ParseNumber(): TTOMLData;` |
| `private` | `function ParseDateTime(): TTOMLData;` |
| `private` | `function ReadDigits(ACount: Int; const AWhat: string): Int;` |
| `private` | `procedure ParseTimePart();` |
| `public` | `constructor Create(const AText: string);` |
| `public` | `function Parse(): TTOMLTable;` |

**Mẫu sử dụng (`TTOMLParser`):**
```pascal
uses Toml.Parser;
var
  Obj: TTOMLParser;
begin
  Obj := TTOMLParser.Create('...');
  try
    Res := Obj.Parse();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Toml.Reader`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `Toml.Types,Toml.Parser`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GetTOML(const AText: string): TTOMLTable;` | `Res := GetTOML('...');` |

---

## Unit `Toml.Types`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `SysUtils,Toml.Writer`

### Cây kế thừa Class
```text
Exception
  `-- ETOMLError
TObject
  `-- TTOMLData
      |-- TTOMLString
      |-- TTOMLInteger
      |-- TTOMLFloat
      |-- TTOMLBoolean
      |-- TTOMLDateTime
      |-- TTOMLArray
      `-- TTOMLTable
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TTOMLType = (ttString, ttInteger, ttFloat, ttBoolean, ttOffsetDateTime, ttLocalDateTime, ttLocalDate, ttLocalTime, ttArray, ttTable);
  TTOMLKeyPath = array of string;
```

#### class `ETOMLError`

- **Kế thừa**: `Exception`

```pascal
  ETOMLError = class(Exception)
  end;
```

**Mẫu sử dụng (`ETOMLError`):**
```pascal
uses Toml.Types;
var
  Obj: ETOMLError;
begin
  Obj := ETOMLError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLData`

- **Kế thừa**: `TObject`

```pascal
  TTOMLData = class
    protected function GetTOMLType(): TTOMLType; virtual;
    protected function GetCount(): Int; virtual;
    protected function GetAsString(): string; virtual;
    protected function GetAsInt64(): Int64; virtual;
    protected function GetAsFloat(): Float64; virtual;
    protected function GetAsBoolean(): Boolean; virtual;
    public procedure WriteValue(AWriter: TTOMLWriter); virtual;
    public function IsString(): Boolean;
    public function IsInteger(): Boolean;
    public function IsFloat(): Boolean;
    public function IsBoolean(): Boolean;
    public function IsDateTime(): Boolean;
    public function IsArray(): Boolean;
    public function IsTable(): Boolean;
    public function AsTOML(): string; virtual;
    public property TOMLType: TTOMLType read GetTOMLType;
    public property Count: Int read GetCount;
    public property AsString: string read GetAsString;
    public property AsInt64: Int64 read GetAsInt64;
    public property AsFloat: Float64 read GetAsFloat;
    public property AsBoolean: Boolean read GetAsBoolean;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `TOMLType` | `TTOMLType` | `read` |
| `Count` | `Int` | `read` |
| `AsString` | `string` | `read` |
| `AsInt64` | `Int64` | `read` |
| `AsFloat` | `Float64` | `read` |
| `AsBoolean` | `Boolean` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; virtual;` |
| `protected` | `function GetCount(): Int; virtual;` |
| `protected` | `function GetAsString(): string; virtual;` |
| `protected` | `function GetAsInt64(): Int64; virtual;` |
| `protected` | `function GetAsFloat(): Float64; virtual;` |
| `protected` | `function GetAsBoolean(): Boolean; virtual;` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); virtual;` |
| `public` | `function IsString(): Boolean;` |
| `public` | `function IsInteger(): Boolean;` |
| `public` | `function IsFloat(): Boolean;` |
| `public` | `function IsBoolean(): Boolean;` |
| `public` | `function IsDateTime(): Boolean;` |
| `public` | `function IsArray(): Boolean;` |
| `public` | `function IsTable(): Boolean;` |
| `public` | `function AsTOML(): string; virtual;` |

**Mẫu sử dụng (`TTOMLData`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLData;
begin
  Obj := TTOMLData.Create();
  try
    { Doc thuoc tinh: Obj.TOMLType (: TTOMLType) }
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLString`

- **Kế thừa**: `TTOMLData`

```pascal
  TTOMLString = class(TTOMLData)
    protected FValue: string;
    protected function GetTOMLType(): TTOMLType; override;
    protected function GetAsString(): string; override;
    public constructor Create(const AValue: string);
    public procedure WriteValue(AWriter: TTOMLWriter); override;
    public property Value: string read FValue write FValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `public` | `constructor Create(const AValue: string);` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` |

**Mẫu sử dụng (`TTOMLString`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLString;
begin
  Obj := TTOMLString.Create('...');
  try
    Obj.Value := '...';
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLInteger`

- **Kế thừa**: `TTOMLData`

```pascal
  TTOMLInteger = class(TTOMLData)
    protected FValue: Int64;
    protected FText: string;
    protected function GetTOMLType(): TTOMLType; override;
    protected function GetAsString(): string; override;
    protected function GetAsInt64(): Int64; override;
    protected function GetAsFloat(): Float64; override;
    protected function GetAsBoolean(): Boolean; override;
    protected procedure SetValue(AValue: Int64);
    public constructor Create(AValue: Int64);
    public constructor CreateText(const AText: string; AValue: Int64);
    public procedure WriteValue(AWriter: TTOMLWriter); override;
    public property Value: Int64 read FValue write SetValue;
    public property Text: string read FText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `Int64` | `read / write` |
| `Text` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `protected` | `function GetAsInt64(): Int64; override;` |
| `protected` | `function GetAsFloat(): Float64; override;` |
| `protected` | `function GetAsBoolean(): Boolean; override;` |
| `protected` | `procedure SetValue(AValue: Int64);` |
| `public` | `constructor Create(AValue: Int64);` |
| `public` | `constructor CreateText(const AText: string; AValue: Int64);` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` |

**Mẫu sử dụng (`TTOMLInteger`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLInteger;
begin
  Obj := TTOMLInteger.Create(0);
  try
    Obj.Value := 0;
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLFloat`

- **Kế thừa**: `TTOMLData`

```pascal
  TTOMLFloat = class(TTOMLData)
    protected FValue: Float64;
    protected FText: string;
    protected function GetTOMLType(): TTOMLType; override;
    protected function GetAsString(): string; override;
    protected function GetAsInt64(): Int64; override;
    protected function GetAsFloat(): Float64; override;
    protected function GetAsBoolean(): Boolean; override;
    protected procedure SetValue(AValue: Float64);
    public constructor Create(AValue: Float64);
    public constructor CreateText(const AText: string; AValue: Float64);
    public procedure WriteValue(AWriter: TTOMLWriter); override;
    public property Value: Float64 read FValue write SetValue;
    public property Text: string read FText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `Float64` | `read / write` |
| `Text` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `protected` | `function GetAsInt64(): Int64; override;` |
| `protected` | `function GetAsFloat(): Float64; override;` |
| `protected` | `function GetAsBoolean(): Boolean; override;` |
| `protected` | `procedure SetValue(AValue: Float64);` |
| `public` | `constructor Create(AValue: Float64);` |
| `public` | `constructor CreateText(const AText: string; AValue: Float64);` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` |

**Mẫu sử dụng (`TTOMLFloat`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLFloat;
begin
  Obj := TTOMLFloat.Create(1.0);
  try
    { Obj.Value: Float64 }
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLBoolean`

- **Kế thừa**: `TTOMLData`

```pascal
  TTOMLBoolean = class(TTOMLData)
    protected FValue: Boolean;
    protected function GetTOMLType(): TTOMLType; override;
    protected function GetAsString(): string; override;
    protected function GetAsInt64(): Int64; override;
    protected function GetAsBoolean(): Boolean; override;
    public constructor Create(AValue: Boolean);
    public procedure WriteValue(AWriter: TTOMLWriter); override;
    public property Value: Boolean read FValue write FValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `protected` | `function GetAsInt64(): Int64; override;` |
| `protected` | `function GetAsBoolean(): Boolean; override;` |
| `public` | `constructor Create(AValue: Boolean);` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` |

**Mẫu sử dụng (`TTOMLBoolean`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLBoolean;
begin
  Obj := TTOMLBoolean.Create(True);
  try
    Obj.Value := True;
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLDateTime`

- **Kế thừa**: `TTOMLData`

```pascal
  TTOMLDateTime = class(TTOMLData)
    protected FKind: TTOMLType;
    protected FText: string;
    protected function GetTOMLType(): TTOMLType; override;
    protected function GetAsString(): string; override;
    public constructor Create(AKind: TTOMLType; const AText: string);
    public procedure WriteValue(AWriter: TTOMLWriter); override;
    public property Text: string read FText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Text` | `string` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` |
| `protected` | `function GetAsString(): string; override;` |
| `public` | `constructor Create(AKind: TTOMLType; const AText: string);` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` |

**Mẫu sử dụng (`TTOMLDateTime`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLDateTime;
begin
  Obj := TTOMLDateTime.Create(AAKind, '...');
  try
    { Doc thuoc tinh: Obj.Text (: string) }
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLArray`

- **Kế thừa**: `TTOMLData`

```pascal
  TTOMLArray = class(TTOMLData)
    private FItems: array of Toml.Types.TTOMLData;
    protected function GetTOMLType(): TTOMLType; override;
    protected function GetCount(): Int; override;
    public procedure WriteValue(AWriter: TTOMLWriter); override;
    public function Add(AValue: TTOMLData): Int; overload;
    public function Add(const AValue: string): Int; overload;
    public function Add(AValue: Int64): Int; overload;
    public function Add(AValue: Boolean): Int; overload;
    public function Add(AValue: Float64): Int; overload;
    public function Extract(AIndex: Int): TTOMLData;
    public procedure Delete(AIndex: Int);
    public procedure Clear();
    public function IsArrayOfTables(): Boolean;
    public function GetItem(AIndex: Int): TTOMLData;
    public property Items[AIndex: Int]: TTOMLData read GetItem; default;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Items` | `TTOMLData` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` |
| `protected` | `function GetCount(): Int; override;` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` |
| `public` | `function Add(AValue: TTOMLData): Int; overload;` |
| `public` | `function Add(const AValue: string): Int; overload;` |
| `public` | `function Add(AValue: Int64): Int; overload;` |
| `public` | `function Add(AValue: Boolean): Int; overload;` |
| `public` | `function Add(AValue: Float64): Int; overload;` |
| `public` | `function Extract(AIndex: Int): TTOMLData;` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `procedure Clear();` |
| `public` | `function IsArrayOfTables(): Boolean;` |
| `public` | `function GetItem(AIndex: Int): TTOMLData;` |

**Mẫu sử dụng (`TTOMLArray`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLArray;
begin
  Obj := TTOMLArray.Create();
  try
    { Doc thuoc tinh: Obj.Items (: TTOMLData) }
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TTOMLTable`

- **Kế thừa**: `TTOMLData`

```pascal
  TTOMLTable = class(TTOMLData)
    private FNames: array of string;
    private FValues: array of Toml.Types.TTOMLData;
    private FInline: Boolean;
    private function IndexOfName(const AName: string): Int;
    private procedure RemoveIndex(AIndex: Int);
    private function HasPlainEntries(): Boolean;
    private procedure WriteBody(AWriter: TTOMLWriter; const APath: TTOMLKeyPath);
    protected function GetTOMLType(): TTOMLType; override;
    protected function GetCount(): Int; override;
    public procedure WriteValue(AWriter: TTOMLWriter); override;
    public procedure WriteDocument(AWriter: TTOMLWriter);
    public function AsTOML(): string; override;
    public function Add(const AName: string; AValue: TTOMLData): Int;
    public procedure Put(const AName: string; AValue: TTOMLData); overload;
    public procedure Put(const AName: string; const AValue: string); overload;
    public procedure Put(const AName: string; AValue: Int64); overload;
    public procedure Put(const AName: string; AValue: Boolean); overload;
    public procedure Put(const AName: string; AValue: Float64); overload;
    public function Find(const AName: string): TTOMLData;
    public function Contains(const AName: string): Boolean;
    public function Extract(const AName: string): TTOMLData;
    public function Remove(const AName: string): Boolean;
    public procedure Delete(AIndex: Int);
    public procedure Clear();
    public function FindTable(const AName: string): TTOMLTable;
    public function FindArray(const AName: string): TTOMLArray;
    public function EnsureTable(const AName: string): TTOMLTable;
    public function TryGetString(const AName: string; out AValue: string): Boolean;
    public function TryGetInt64(const AName: string; out AValue: Int64): Boolean;
    public function TryGetFloat(const AName: string; out AValue: Float64): Boolean;
    public function TryGetBoolean(const AName: string; out AValue: Boolean): Boolean;
    public function GetString(const AName: string; const ADefault: string): string;
    public function GetInt64(const AName: string; ADefault: Int64): Int64;
    public function GetFloat(const AName: string; ADefault: Float64): Float64;
    public function GetBoolean(const AName: string; ADefault: Boolean): Boolean;
    public function GetByName(const AName: string): TTOMLData;
    public function GetName(AIndex: Int): string;
    public function GetItem(AIndex: Int): TTOMLData;
    public property Values[AName: string]: TTOMLData read GetByName; default;
    public property Names[AIndex: Int]: string read GetName;
    public property ItemsByIndex[AIndex: Int]: TTOMLData read GetItem;
    public property IsInline: Boolean read FInline write FInline;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Values` | `TTOMLData` | `read` |
| `Names` | `string` | `read` |
| `ItemsByIndex` | `TTOMLData` | `read` |
| `IsInline` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function IndexOfName(const AName: string): Int;` |
| `private` | `procedure RemoveIndex(AIndex: Int);` |
| `private` | `function HasPlainEntries(): Boolean;` |
| `private` | `procedure WriteBody(AWriter: TTOMLWriter; const APath: TTOMLKeyPath);` |
| `protected` | `function GetTOMLType(): TTOMLType; override;` |
| `protected` | `function GetCount(): Int; override;` |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` |
| `public` | `procedure WriteDocument(AWriter: TTOMLWriter);` |
| `public` | `function AsTOML(): string; override;` |
| `public` | `function Add(const AName: string; AValue: TTOMLData): Int;` |
| `public` | `procedure Put(const AName: string; AValue: TTOMLData); overload;` |
| `public` | `procedure Put(const AName: string; const AValue: string); overload;` |
| `public` | `procedure Put(const AName: string; AValue: Int64); overload;` |
| `public` | `procedure Put(const AName: string; AValue: Boolean); overload;` |
| `public` | `procedure Put(const AName: string; AValue: Float64); overload;` |
| `public` | `function Find(const AName: string): TTOMLData;` |
| `public` | `function Contains(const AName: string): Boolean;` |
| `public` | `function Extract(const AName: string): TTOMLData;` |
| `public` | `function Remove(const AName: string): Boolean;` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `procedure Clear();` |
| `public` | `function FindTable(const AName: string): TTOMLTable;` |
| `public` | `function FindArray(const AName: string): TTOMLArray;` |
| `public` | `function EnsureTable(const AName: string): TTOMLTable;` |
| `public` | `function TryGetString(const AName: string; out AValue: string): Boolean;` |
| `public` | `function TryGetInt64(const AName: string; out AValue: Int64): Boolean;` |
| `public` | `function TryGetFloat(const AName: string; out AValue: Float64): Boolean;` |
| `public` | `function TryGetBoolean(const AName: string; out AValue: Boolean): Boolean;` |
| `public` | `function GetString(const AName: string; const ADefault: string): string;` |
| `public` | `function GetInt64(const AName: string; ADefault: Int64): Int64;` |
| `public` | `function GetFloat(const AName: string; ADefault: Float64): Float64;` |
| `public` | `function GetBoolean(const AName: string; ADefault: Boolean): Boolean;` |
| `public` | `function GetByName(const AName: string): TTOMLData;` |
| `public` | `function GetName(AIndex: Int): string;` |
| `public` | `function GetItem(AIndex: Int): TTOMLData;` |

**Mẫu sử dụng (`TTOMLTable`):**
```pascal
uses Toml.Types;
var
  Obj: TTOMLTable;
begin
  Obj := TTOMLTable.Create();
  try
    Obj.IsInline := True;
    Obj.WriteValue(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function AsTOML(ATable: TTOMLTable): string;` | `Res := AsTOML(AATable);` |

---

## Unit `Toml.Writer`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5
- **Uses**: `SysUtils,StrUtils`

### Cây kế thừa Class
```text
Exception
  `-- ETOMLWriterError
TObject
  `-- TTOMLWriter
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TTOMLContainerKind = (tckArray, tckInlineTable);
```

#### class `ETOMLWriterError`

- **Kế thừa**: `Exception`

```pascal
  ETOMLWriterError = class(Exception)
  end;
```

**Mẫu sử dụng (`ETOMLWriterError`):**
```pascal
uses Toml.Writer;
var
  Obj: ETOMLWriterError;
begin
  Obj := ETOMLWriterError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### record `TTOMLFrame`

```pascal
  TTOMLFrame = record
    public Kind: TTOMLContainerKind;
    public Count: Int;
  end;
```

#### class `TTOMLWriter`

- **Kế thừa**: `TObject`

```pascal
  TTOMLWriter = class
    private FSB: TStringBuilder;
    private FStack: array of Toml.Writer.TTOMLFrame;
    private FPending: Boolean;
    private FLineOpen: Boolean;
    private procedure PreValue();
    private procedure PostValue();
    private procedure WriteHeader(const AKeys: array of string; const AOpen: string; const AClose: string);
    public constructor Create();
    public procedure Destroy(); override;
    public procedure BeginTable(const AKeys: array of string);
    public procedure BeginArrayTable(const AKeys: array of string);
    public procedure BeginArray();
    public procedure EndArray();
    public procedure BeginInlineTable();
    public procedure EndInlineTable();
    public procedure WriteString(const AName: string; const AValue: string);
    public procedure WriteInt(const AName: string; AValue: Int64);
    public procedure WriteBool(const AName: string; AValue: Boolean);
    public procedure WriteFloat(const AName: string; AValue: Float64);
    public procedure WriteStringValue(const AValue: string);
    public procedure WriteIntValue(AValue: Int64);
    public procedure WriteBoolValue(AValue: Boolean);
    public procedure WriteFloatValue(AValue: Float64);
    public procedure WriteKey(const AName: string);
    public procedure WriteRaw(const ATOMLFragment: string);
    public function ToString(): string; override;
    public procedure Reset();
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure PreValue();` |
| `private` | `procedure PostValue();` |
| `private` | `procedure WriteHeader(const AKeys: array of string; const AOpen: string; const AClose: string);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure BeginTable(const AKeys: array of string);` |
| `public` | `procedure BeginArrayTable(const AKeys: array of string);` |
| `public` | `procedure BeginArray();` |
| `public` | `procedure EndArray();` |
| `public` | `procedure BeginInlineTable();` |
| `public` | `procedure EndInlineTable();` |
| `public` | `procedure WriteString(const AName: string; const AValue: string);` |
| `public` | `procedure WriteInt(const AName: string; AValue: Int64);` |
| `public` | `procedure WriteBool(const AName: string; AValue: Boolean);` |
| `public` | `procedure WriteFloat(const AName: string; AValue: Float64);` |
| `public` | `procedure WriteStringValue(const AValue: string);` |
| `public` | `procedure WriteIntValue(AValue: Int64);` |
| `public` | `procedure WriteBoolValue(AValue: Boolean);` |
| `public` | `procedure WriteFloatValue(AValue: Float64);` |
| `public` | `procedure WriteKey(const AName: string);` |
| `public` | `procedure WriteRaw(const ATOMLFragment: string);` |
| `public` | `function ToString(): string; override;` |
| `public` | `procedure Reset();` |

**Mẫu sử dụng (`TTOMLWriter`):**
```pascal
uses Toml.Writer;
var
  Obj: TTOMLWriter;
begin
  Obj := TTOMLWriter.Create();
  try
    Obj.BeginTable('...');
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function TOMLEscape(const S: string): string;` | `Res := TOMLEscape('...');` |
| `function TOMLQuoteString(const S: string): string;` | `Res := TOMLQuoteString('...');` |
| `function TOMLIsBareKey(const AName: string): Boolean;` | `Res := TOMLIsBareKey('...');` |
| `function TOMLFormatKey(const AName: string): string;` | `Res := TOMLFormatKey('...');` |
| `function TOMLFormatFloat(AValue: Float64): string;` | `Res := TOMLFormatFloat(1.0);` |

---

## Unit `Uuid`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- EUuidError
      |-- EUuidParse
      `-- EUuidRandomFailure
```

#### class `EUuidError`

- **Kế thừa**: `Exception`

```pascal
  EUuidError = class(Exception)
  end;
```

**Mẫu sử dụng (`EUuidError`):**
```pascal
uses Uuid;
var
  Obj: EUuidError;
begin
  Obj := EUuidError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EUuidParse`

- **Kế thừa**: `EUuidError`

```pascal
  EUuidParse = class(EUuidError)
  end;
```

**Mẫu sử dụng (`EUuidParse`):**
```pascal
uses Uuid;
var
  Obj: EUuidParse;
begin
  Obj := EUuidParse.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `EUuidRandomFailure`

- **Kế thừa**: `EUuidError`

```pascal
  EUuidRandomFailure = class(EUuidError)
  end;
```

**Mẫu sử dụng (`EUuidRandomFailure`):**
```pascal
uses Uuid;
var
  Obj: EUuidRandomFailure;
begin
  Obj := EUuidRandomFailure.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### record `TUuid`

```pascal
  TUuid = record
    public FMostSigBits: Int64;
    public FLeastSigBits: Int64;
    public class function RandomUuid(): TUuid;
    public class function Parse(const S: string): TUuid;
    public class function TryParse(const S: string; out AUuid: TUuid): Boolean;
    public class function FromBytes(const ARaw: string): TUuid;
    public class function Empty(): TUuid;
    public function ToString(): string;
    public function ToBytes(): string;
    public function CompareTo(const AOther: TUuid): Int32;
    public function Equals(const AOther: TUuid): Boolean;
    public function GetHashCode(): Int32;
    public function IsEmpty(): Boolean;
    public function Version(): Int;
  end;
```

| Phạm vi | Phương thức |
|---|---|
| `public` | `class function RandomUuid(): TUuid;` |
| `public` | `class function Parse(const S: string): TUuid;` |
| `public` | `class function TryParse(const S: string; out AUuid: TUuid): Boolean;` |
| `public` | `class function FromBytes(const ARaw: string): TUuid;` |
| `public` | `class function Empty(): TUuid;` |
| `public` | `function ToString(): string;` |
| `public` | `function ToBytes(): string;` |
| `public` | `function CompareTo(const AOther: TUuid): Int32;` |
| `public` | `function Equals(const AOther: TUuid): Boolean;` |
| `public` | `function GetHashCode(): Int32;` |
| `public` | `function IsEmpty(): Boolean;` |
| `public` | `function Version(): Int;` |

---

## Unit `Win32.Paths`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9
- **External Libs**: `kernel32,shell32`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GetExePath(): string;` | `Res := GetExePath();` |
| `function GetExeDir(): string;` | `Res := GetExeDir();` |
| `function GetTempDir(): string;` | `Res := GetTempDir();` |
| `function GetAppDataDir(): string;` | `Res := GetAppDataDir();` |
| `function GetLocalAppDataDir(): string;` | `Res := GetLocalAppDataDir();` |
| `function GetUserProfileDir(): string;` | `Res := GetUserProfileDir();` |
| `function JoinPath(const ABase: string; const AChild: string): string;` | `Res := JoinPath('...', '...');` |
| `function CreateTempFilePath(const APrefix: string = <default>; const AExt: string = <default>): string;` | `Res := CreateTempFilePath('...', '...');` |
| `function CreateTempDir(const APrefix: string = <default>): string;` | `Res := CreateTempDir('...');` |

---

## Unit `Win32.Registry`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 3 | **Vars**: 0 | **Routines**: 0
- **External Libs**: `advapi32`

### Cây kế thừa Class
```text
TObject
  `-- TWinRegistry
```

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `HKEY_CLASSES_ROOT` | `2147483648` |
| `HKEY_CURRENT_USER` | `2147483649` |
| `HKEY_LOCAL_MACHINE` | `2147483650` |

#### class `TWinRegistry`

- **Kế thừa**: `TObject`

```pascal
  TWinRegistry = class
    private FRootKey: UInt64;
    public constructor Create(ARootKey: UInt64 = <default>);
    public function KeyExists(const ASubKey: string): Boolean;
    public function ValueExists(const ASubKey: string; const AName: string): Boolean;
    public function ReadString(const ASubKey: string; const AName: string; const ADefault: string = <default>): string;
    public function WriteString(const ASubKey: string; const AName: string; const AValue: string): Boolean;
    public function ReadDWord(const ASubKey: string; const AName: string; ADefault: UInt32 = <default>): UInt32;
    public function WriteDWord(const ASubKey: string; const AName: string; AValue: UInt32): Boolean;
    public function DeleteValue(const ASubKey: string; const AName: string): Boolean;
    public function DeleteKey(const ASubKey: string): Boolean;
    public property RootKey: UInt64 read FRootKey write FRootKey;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `RootKey` | `UInt64` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(ARootKey: UInt64 = <default>);` |
| `public` | `function KeyExists(const ASubKey: string): Boolean;` |
| `public` | `function ValueExists(const ASubKey: string; const AName: string): Boolean;` |
| `public` | `function ReadString(const ASubKey: string; const AName: string; const ADefault: string = <default>): string;` |
| `public` | `function WriteString(const ASubKey: string; const AName: string; const AValue: string): Boolean;` |
| `public` | `function ReadDWord(const ASubKey: string; const AName: string; ADefault: UInt32 = <default>): UInt32;` |
| `public` | `function WriteDWord(const ASubKey: string; const AName: string; AValue: UInt32): Boolean;` |
| `public` | `function DeleteValue(const ASubKey: string; const AName: string): Boolean;` |
| `public` | `function DeleteKey(const ASubKey: string): Boolean;` |

**Mẫu sử dụng (`TWinRegistry`):**
```pascal
uses Win32.Registry;
var
  Obj: TWinRegistry;
begin
  Obj := TWinRegistry.Create(0);
  try
    Obj.RootKey := 0;
    Res := Obj.KeyExists('...');
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Xml.Parser`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,StrUtils,Xml.Types`

### Cây kế thừa Class
```text
Exception
  `-- EXMLParseError
TObject
  `-- TXMLParser
```

#### class `EXMLParseError`

- **Kế thừa**: `Exception`

```pascal
  EXMLParseError = class(Exception)
  end;
```

**Mẫu sử dụng (`EXMLParseError`):**
```pascal
uses Xml.Parser;
var
  Obj: EXMLParseError;
begin
  Obj := EXMLParseError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLParser`

- **Kế thừa**: `TObject`

```pascal
  TXMLParser = class
    private FText: string;
    private FPos: Int;
    private FLen: Int;
    private FPreserveWhitespace: Boolean;
    private procedure Fail(const AMsg: string);
    private function Peek(): Int;
    private function Match(const S: string): Boolean;
    private procedure Expect(const S: string);
    private procedure SkipWhitespace();
    private procedure SkipMisc();
    private procedure SkipDoctype();
    private function ParseName(): string;
    private function ParseAttrValue(): string;
    private function DecodeEntity(): string;
    private function ParseTextRun(): string;
    private function ParseComment(): string;
    private function ParseCData(): string;
    private procedure ParsePI(var ATarget: string; var AContent: string);
    private procedure ParseDeclaration(ADoc: TXMLDocument);
    private function ParseElement(): TXMLElement;
    private procedure ParseContent(AElem: TXMLElement);
    public constructor Create(const AText: string);
    public function Parse(): TXMLDocument;
    public property PreserveWhitespace: Boolean read FPreserveWhitespace write FPreserveWhitespace;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `PreserveWhitespace` | `Boolean` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure Fail(const AMsg: string);` |
| `private` | `function Peek(): Int;` |
| `private` | `function Match(const S: string): Boolean;` |
| `private` | `procedure Expect(const S: string);` |
| `private` | `procedure SkipWhitespace();` |
| `private` | `procedure SkipMisc();` |
| `private` | `procedure SkipDoctype();` |
| `private` | `function ParseName(): string;` |
| `private` | `function ParseAttrValue(): string;` |
| `private` | `function DecodeEntity(): string;` |
| `private` | `function ParseTextRun(): string;` |
| `private` | `function ParseComment(): string;` |
| `private` | `function ParseCData(): string;` |
| `private` | `procedure ParsePI(var ATarget: string; var AContent: string);` |
| `private` | `procedure ParseDeclaration(ADoc: TXMLDocument);` |
| `private` | `function ParseElement(): TXMLElement;` |
| `private` | `procedure ParseContent(AElem: TXMLElement);` |
| `public` | `constructor Create(const AText: string);` |
| `public` | `function Parse(): TXMLDocument;` |

**Mẫu sử dụng (`TXMLParser`):**
```pascal
uses Xml.Parser;
var
  Obj: TXMLParser;
begin
  Obj := TXMLParser.Create('...');
  try
    Obj.PreserveWhitespace := True;
    Res := Obj.Parse();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Xml.Reader`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1
- **Uses**: `Xml.Types,Xml.Parser`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function GetXML(const AText: string): TXMLDocument;` | `Res := GetXML('...');` |

---

## Unit `Xml.Types`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 8 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,StrUtils,Generics.Collections,Xml.Writer`

### Cây kế thừa Class
```text
TObject
  `-- TXMLNode
      |-- TXMLText
      |-- TXMLCData
      |-- TXMLComment
      |-- TXMLProcessingInstruction
      `-- TXMLElement
TObject
  `-- TXMLDocument
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TXMLNodeType = (xtElement, xtText, xtCData, xtComment, xtProcessingInstruction);
```

#### class `TXMLNode`

- **Kế thừa**: `TObject`

```pascal
  TXMLNode = class
    protected function GetNodeType(): TXMLNodeType; virtual;
    public procedure WriteTo(AWriter: TXMLWriter); virtual;
    public function AsXML(): string;
    public function FormatXML(): string; overload;
    public function FormatXML(AIndent: Int): string; overload;
    public property NodeType: TXMLNodeType read GetNodeType;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `NodeType` | `TXMLNodeType` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; virtual;` |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); virtual;` |
| `public` | `function AsXML(): string;` |
| `public` | `function FormatXML(): string; overload;` |
| `public` | `function FormatXML(AIndent: Int): string; overload;` |

**Mẫu sử dụng (`TXMLNode`):**
```pascal
uses Xml.Types;
var
  Obj: TXMLNode;
begin
  Obj := TXMLNode.Create();
  try
    { Doc thuoc tinh: Obj.NodeType (: TXMLNodeType) }
    Obj.WriteTo(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLText`

- **Kế thừa**: `TXMLNode`

```pascal
  TXMLText = class(TXMLNode)
    protected FValue: string;
    protected function GetNodeType(): TXMLNodeType; override;
    public constructor Create(const AValue: string);
    public procedure WriteTo(AWriter: TXMLWriter); override;
    public property Value: string read FValue write FValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` |
| `public` | `constructor Create(const AValue: string);` |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` |

**Mẫu sử dụng (`TXMLText`):**
```pascal
uses Xml.Types;
var
  Obj: TXMLText;
begin
  Obj := TXMLText.Create('...');
  try
    Obj.Value := '...';
    Obj.WriteTo(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLCData`

- **Kế thừa**: `TXMLNode`

```pascal
  TXMLCData = class(TXMLNode)
    protected FValue: string;
    protected function GetNodeType(): TXMLNodeType; override;
    public constructor Create(const AValue: string);
    public procedure WriteTo(AWriter: TXMLWriter); override;
    public property Value: string read FValue write FValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` |
| `public` | `constructor Create(const AValue: string);` |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` |

**Mẫu sử dụng (`TXMLCData`):**
```pascal
uses Xml.Types;
var
  Obj: TXMLCData;
begin
  Obj := TXMLCData.Create('...');
  try
    Obj.Value := '...';
    Obj.WriteTo(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLComment`

- **Kế thừa**: `TXMLNode`

```pascal
  TXMLComment = class(TXMLNode)
    protected FValue: string;
    protected function GetNodeType(): TXMLNodeType; override;
    public constructor Create(const AValue: string);
    public procedure WriteTo(AWriter: TXMLWriter); override;
    public property Value: string read FValue write FValue;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Value` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` |
| `public` | `constructor Create(const AValue: string);` |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` |

**Mẫu sử dụng (`TXMLComment`):**
```pascal
uses Xml.Types;
var
  Obj: TXMLComment;
begin
  Obj := TXMLComment.Create('...');
  try
    Obj.Value := '...';
    Obj.WriteTo(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLProcessingInstruction`

- **Kế thừa**: `TXMLNode`

```pascal
  TXMLProcessingInstruction = class(TXMLNode)
    protected FTarget: string;
    protected FContent: string;
    protected function GetNodeType(): TXMLNodeType; override;
    public constructor Create(const ATarget: string; const AContent: string);
    public procedure WriteTo(AWriter: TXMLWriter); override;
    public property Target: string read FTarget write FTarget;
    public property Content: string read FContent write FContent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Target` | `string` | `read / write` |
| `Content` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` |
| `public` | `constructor Create(const ATarget: string; const AContent: string);` |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` |

**Mẫu sử dụng (`TXMLProcessingInstruction`):**
```pascal
uses Xml.Types;
var
  Obj: TXMLProcessingInstruction;
begin
  Obj := TXMLProcessingInstruction.Create('...', '...');
  try
    Obj.Target := '...';
    Obj.WriteTo(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLElement`

- **Kế thừa**: `TXMLNode`

```pascal
  TXMLElement = class(TXMLNode)
    private FName: string;
    private FAttrs: TOrderedDictionary<string,string>;
    private FChildren: TList<Xml.Types.TXMLNode>;
    private function GetCount(): Int;
    private function GetItem(AIndex: Int): TXMLNode;
    private function GetText(): string;
    private procedure SetText(const AValue: string);
    private function GetAttributeCount(): Int;
    protected function GetNodeType(): TXMLNodeType; override;
    public constructor Create(const AName: string);
    public procedure WriteTo(AWriter: TXMLWriter); override;
    public function GetAttribute(const AName: string): string;
    public procedure SetAttribute(const AName: string; const AValue: string);
    public function HasAttribute(const AName: string): Boolean;
    public function RemoveAttribute(const AName: string): Boolean;
    public function AttributeName(AIndex: Int): string;
    public function AttributeValue(AIndex: Int): string;
    public function Add(ANode: TXMLNode): Int;
    public function AddElement(const AName: string): TXMLElement; overload;
    public function AddElement(const AName: string; const AText: string): TXMLElement; overload;
    public procedure AddText(const AText: string);
    public procedure AddCData(const AText: string);
    public procedure AddComment(const AText: string);
    public function Find(const AName: string): TXMLElement;
    public function ChildText(const AName: string): string;
    public function Elements(): TList<Xml.Types.TXMLElement>; overload;
    public function Elements(const AName: string): TList<Xml.Types.TXMLElement>; overload;
    public function Extract(AIndex: Int): TXMLNode;
    public procedure Delete(AIndex: Int);
    public procedure Clear();
    public property AttributeCount: Int read GetAttributeCount;
    public property Attributes[AName: string]: string read GetAttribute write SetAttribute;
    public property Name: string read FName write FName;
    public property Count: Int read GetCount;
    public property Items[AIndex: Int]: TXMLNode read GetItem; default;
    public property Text: string read GetText write SetText;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `AttributeCount` | `Int` | `read` |
| `Attributes` | `string` | `read / write` |
| `Name` | `string` | `read / write` |
| `Count` | `Int` | `read` |
| `Items` | `TXMLNode` | `read` |
| `Text` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function GetCount(): Int;` |
| `private` | `function GetItem(AIndex: Int): TXMLNode;` |
| `private` | `function GetText(): string;` |
| `private` | `procedure SetText(const AValue: string);` |
| `private` | `function GetAttributeCount(): Int;` |
| `protected` | `function GetNodeType(): TXMLNodeType; override;` |
| `public` | `constructor Create(const AName: string);` |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` |
| `public` | `function GetAttribute(const AName: string): string;` |
| `public` | `procedure SetAttribute(const AName: string; const AValue: string);` |
| `public` | `function HasAttribute(const AName: string): Boolean;` |
| `public` | `function RemoveAttribute(const AName: string): Boolean;` |
| `public` | `function AttributeName(AIndex: Int): string;` |
| `public` | `function AttributeValue(AIndex: Int): string;` |
| `public` | `function Add(ANode: TXMLNode): Int;` |
| `public` | `function AddElement(const AName: string): TXMLElement; overload;` |
| `public` | `function AddElement(const AName: string; const AText: string): TXMLElement; overload;` |
| `public` | `procedure AddText(const AText: string);` |
| `public` | `procedure AddCData(const AText: string);` |
| `public` | `procedure AddComment(const AText: string);` |
| `public` | `function Find(const AName: string): TXMLElement;` |
| `public` | `function ChildText(const AName: string): string;` |
| `public` | `function Elements(): TList<Xml.Types.TXMLElement>; overload;` |
| `public` | `function Elements(const AName: string): TList<Xml.Types.TXMLElement>; overload;` |
| `public` | `function Extract(AIndex: Int): TXMLNode;` |
| `public` | `procedure Delete(AIndex: Int);` |
| `public` | `procedure Clear();` |

**Mẫu sử dụng (`TXMLElement`):**
```pascal
uses Xml.Types;
var
  Obj: TXMLElement;
begin
  Obj := TXMLElement.Create('...');
  try
    Obj.Attributes := '...';
    Obj.WriteTo(AAWriter);
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLDocument`

- **Kế thừa**: `TObject`

```pascal
  TXMLDocument = class
    private FRoot: TXMLElement;
    private FVersion: string;
    private FEncoding: string;
    public constructor Create();
    public function AsXML(): string;
    public function FormatXML(): string; overload;
    public function FormatXML(AIndent: Int): string; overload;
    public property Root: TXMLElement read FRoot write FRoot;
    public property Version: string read FVersion write FVersion;
    public property Encoding: string read FEncoding write FEncoding;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Root` | `TXMLElement` | `read / write` |
| `Version` | `string` | `read / write` |
| `Encoding` | `string` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create();` |
| `public` | `function AsXML(): string;` |
| `public` | `function FormatXML(): string; overload;` |
| `public` | `function FormatXML(AIndent: Int): string; overload;` |

**Mẫu sử dụng (`TXMLDocument`):**
```pascal
uses Xml.Types;
var
  Obj: TXMLDocument;
begin
  Obj := TXMLDocument.Create();
  try
    { Obj.Root: TXMLElement }
    Res := Obj.AsXML();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Xml.Writer`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2
- **Uses**: `SysUtils,StrUtils`

### Cây kế thừa Class
```text
Exception
  `-- EXMLWriterError
TObject
  `-- TXMLWriter
```

#### class `EXMLWriterError`

- **Kế thừa**: `Exception`

```pascal
  EXMLWriterError = class(Exception)
  end;
```

**Mẫu sử dụng (`EXMLWriterError`):**
```pascal
uses Xml.Writer;
var
  Obj: EXMLWriterError;
begin
  Obj := EXMLWriterError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TXMLWriter`

- **Kế thừa**: `TObject`

```pascal
  TXMLWriter = class
    private FSB: TStringBuilder;
    private FPretty: Boolean;
    private FIndent: Int;
    private FNames: array of string;
    private FHasContent: array of Boolean;
    private FHasElemContent: array of Boolean;
    private FTagOpen: Boolean;
    private procedure NewlineIndent(ALevel: Int);
    private procedure CloseOpenTag();
    private procedure MarkContent(AElementContent: Boolean);
    private procedure RequireElement(const AWhat: string);
    public constructor Create();
    public procedure Destroy(); override;
    public procedure WriteDeclaration(); overload;
    public procedure WriteDeclaration(const AVersion: string; const AEncoding: string); overload;
    public procedure BeginElement(const AName: string);
    public procedure EndElement();
    public procedure WriteAttribute(const AName: string; const AValue: string);
    public procedure WriteText(const AText: string);
    public procedure WriteElement(const AName: string; const AText: string);
    public procedure WriteCData(const AText: string);
    public procedure WriteComment(const AText: string);
    public procedure WriteProcessingInstruction(const ATarget: string; const AContent: string);
    public procedure WriteRaw(const AFragment: string);
    public function ToString(): string; override;
    public procedure Reset();
    public property Pretty: Boolean read FPretty write FPretty;
    public property Indent: Int read FIndent write FIndent;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Pretty` | `Boolean` | `read / write` |
| `Indent` | `Int` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `procedure NewlineIndent(ALevel: Int);` |
| `private` | `procedure CloseOpenTag();` |
| `private` | `procedure MarkContent(AElementContent: Boolean);` |
| `private` | `procedure RequireElement(const AWhat: string);` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `procedure WriteDeclaration(); overload;` |
| `public` | `procedure WriteDeclaration(const AVersion: string; const AEncoding: string); overload;` |
| `public` | `procedure BeginElement(const AName: string);` |
| `public` | `procedure EndElement();` |
| `public` | `procedure WriteAttribute(const AName: string; const AValue: string);` |
| `public` | `procedure WriteText(const AText: string);` |
| `public` | `procedure WriteElement(const AName: string; const AText: string);` |
| `public` | `procedure WriteCData(const AText: string);` |
| `public` | `procedure WriteComment(const AText: string);` |
| `public` | `procedure WriteProcessingInstruction(const ATarget: string; const AContent: string);` |
| `public` | `procedure WriteRaw(const AFragment: string);` |
| `public` | `function ToString(): string; override;` |
| `public` | `procedure Reset();` |

**Mẫu sử dụng (`TXMLWriter`):**
```pascal
uses Xml.Writer;
var
  Obj: TXMLWriter;
begin
  Obj := TXMLWriter.Create();
  try
    Obj.Pretty := True;
    Obj.WriteDeclaration();
  finally
    Obj.Free();
  end;
end.
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function XMLEscapeText(const S: string): string;` | `Res := XMLEscapeText('...');` |
| `function XMLEscapeAttr(const S: string): string;` | `Res := XMLEscapeAttr('...');` |

