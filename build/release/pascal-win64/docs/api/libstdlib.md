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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `async.deque.pas`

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

#### record `TDequeBuf` *(line 50)*

```pascal
  TDequeBuf = record
    public Cap: Int64;
    public Mask: Int64;
    public Slots: Pointer;
    public OldBuf: PDequeBuf;
  end;
```

#### class `TWorkStealDeque` *(line 59)*

> Single-owner, multi-thief Chase-Lev deque of Pointer.  One worker owns the bottom end (PushBottom/PopBottom); any thread may Steal from the top.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Grow();` | *(L64)* |
| `public` | `constructor Create(AInitCap: Int64 = <default>);` | *(L66)* |
| `public` | `procedure Destroy(); override;` | *(L67)* |
| `public` | `procedure PushBottom(AItem: Pointer);` | Owner-only.  Append AItem at the bottom.  Never fails (grows the buffer). *(L70)* |
| `public` | `function PopBottom(): Pointer;` | Owner-only.  Remove and return the bottom item, or nil if empty. Resolves the last-element race with a thief via CAS on top. *(L74)* |
| `public` | `function Steal(): Pointer;` | Any thread.  Remove and return the top item, or nil if empty or if a concurrent operation won the race (caller should retry / move on). *(L78)* |
| `public` | `function ApproxCount(): Int64;` | Approximate number of queued items (owner's view; racy for thieves). *(L81)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 2 | **Vars**: 0 | **Routines**: 9 | **Source**: `async.fibers.context.pas`

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `FiberDefaultStackSize` | `65536` | usable bytes; one guard page extra *(L95)* |
| `FiberPageSize` | `4096` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  PFiberContext = ^TFiberContext;
  TFiberProc = procedure(AArg: Pointer);
  PFiber = ^TFiber;
```

#### record `TFiberContext` *(line 65)*

```pascal
  TFiberContext = record
    public SP: Pointer;
    public ExcTop: Pointer;
    public ExcCurrent: Pointer;
  end;
```

#### record `TFiber` *(line 76)*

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function FiberCreateMain(): PFiber;` | `Res := FiberCreateMain();` | Wrap the calling context (usually the program's main thread) in a control block so it can be a FiberSwitch source/target.  Sets the current fiber. *(L105)* |
| `function FiberSpawn(AProc: TFiberProc; AArg: Pointer; AStackSize: Int64): PFiber;` | `Res := FiberSpawn(AAProc, AAArg, 0);` | Create a fiber that will run AProc(AArg) when first switched to. AStackSize is the usable stack size in bytes (0 = FiberDefaultStackSize); it is rounded up to page granularity, and one guard page is added below. Returns nil if the stack cannot be mapped. *(L111)* |
| `procedure FiberSwitch(AFrom: PFiber; ATo: PFiber);` | `FiberSwitch(AAFrom, AATo);` | Save the current context into AFrom, resume ATo.  When something later switches back to AFrom, FiberSwitch returns normally.  Also maintains CurrentFiber and ATo's ReturnTo (= AFrom). *(L117)* |
| `function CurrentFiber(): PFiber;` | `Res := CurrentFiber();` | The fiber currently executing on this thread (nil before FiberCreateMain). *(L120)* |
| `function FiberIsDone(AFib: PFiber): Boolean;` | `Res := FiberIsDone(AAFib);` | True once the fiber's entry procedure has returned. *(L123)* |
| `procedure FiberFree(AFib: PFiber);` | `FiberFree(AAFib);` | Release a fiber's stack (to the pool) and its control block.  Never free a fiber that has not finished (its stack still holds live frames). *(L127)* |
| `function FiberStackAcquire(AUsable: Int64; out ATotal: Int64): Pointer;` | `Res := FiberStackAcquire(0, OutATotal);` | Map a stack of AUsable bytes (page-rounded) plus one PROT_NONE guard page at the low end.  Returns the mmap base (= guard page) and the total mapped size in ATotal, or nil on failure.  Serves from the per-thread pool when a stack of the same total size is available. *(L135)* |
| `procedure FiberStackReturn(ABase: Pointer; ATotal: Int64);` | `FiberStackReturn(AABase, 0);` | Return a stack to the per-thread pool (or unmap it when the pool is full). *(L138)* |
| `function FiberStackPoolCount(): Int;` | `Res := FiberStackPoolCount();` | Number of stacks currently parked in this thread's pool. *(L141)* |

---

## Unit `async.fibers`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 23 | **Source**: `async.fibers.pas`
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

#### class `EFiberCancelled` *(line 47)*

> Raised at a suspension point inside a fiber that has been cancelled via FiberCancel, so cleanup runs through normal try/finally on the fiber's own stack (design [#scheduler-cancellation]).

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

#### class `TFiberTask` *(line 76)*

> Control block of one scheduled fiber.  Returned by SpawnFiber as the fiber's handle; remains valid (queryable) after the fiber completes, until ResetScheduler.  NextReady and HeapIndex are the intrusive run- queue link and timer-heap slot.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L103)* |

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

#### class `TRunQueue` *(line 110)*

> Intrusive FIFO run queue: the single worker pushes woken/spawned tasks at the tail and pops at the head.  The multicore step replaces this with a Chase-Lev deque per worker; the interface (Push/Pop) is the part the scheduler loop depends on.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Push(ATask: TFiberTask);` | *(L119)* |
| `public` | `function Pop(): TFiberTask;` | *(L120)* |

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

#### class `TTimerHeap` *(line 128)*

> 4-ary min-heap over TFiberTask.Deadline (absolute monotonic ns).  Serves FiberSleep now, I/O deadlines and scope timeouts later.  Remove supports cancellation of a sleeping fiber in O(depth) via the intrusive HeapIndex.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure SiftUp(AIdx: Int);` | *(L131)* |
| `private` | `procedure SiftDown(AIdx: Int);` | *(L132)* |
| `private` | `function GetCount(): Int;` | *(L133)* |
| `public` | `constructor Create();` | *(L135)* |
| `public` | `procedure Push(ATask: TFiberTask);` | *(L136)* |
| `public` | `function PeekMin(): TFiberTask;` | *(L137)* |
| `public` | `function PopMin(): TFiberTask;` | *(L138)* |
| `public` | `procedure Remove(ATask: TFiberTask);` | *(L139)* |
| `public` | `function HeapItem(AIdx: Int): TFiberTask;` | Raw heap-array access (unordered) — used by the multicore worker loop to scan for cancelled sleepers.  0 <= AIdx < Count. *(L142)* |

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

#### class `TWorker` *(line 150)*

> Per-worker scheduler state.  L1 has exactly one worker, driven by RunScheduler on the calling thread; the multicore step adds N of these (each on its own OS thread, with a stealing deque and a shared injector queue) without changing the fields the loop depends on.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L165)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function SpawnFiber(AProc: TFiberProc; AArg: Pointer; AStackSize: Int64 = <default>): TFiberTask;` | `Res := SpawnFiber(AAProc, AAArg, 0);` | Spawn AProc(AArg) as a scheduled fiber on the current worker.  The fiber runs when RunScheduler drives the run queue (spawning never switches). AStackSize is the usable stack in bytes (0 = FiberDefaultStackSize).  The returned handle stays valid after completion — State/FailMessage remain queryable until ResetScheduler. *(L173)* |
| `function SpawnFiber(AProc: TFiberClosure; AStackSize: Int64 = <default>): TFiberTask;` | `Res := SpawnFiber(AAProc, 0);` | Spawn the closure AProc as a scheduled fiber, as above.  The task keeps the closure (and what it captured) alive until the fiber finishes. *(L178)* |
| `procedure RunScheduler();` | `RunScheduler();` | Run the scheduler loop on the calling thread until every spawned fiber has finished (fsDone/fsFailed/fsCancelled).  When no fiber is ready the worker sleeps until the nearest timer deadline — it never busy-waits. *(L183)* |
| `procedure FiberYield();` | `FiberYield();` | Cooperatively give up the worker: requeue the current fiber at the tail of the run queue and switch to the scheduler.  Off-scheduler (not inside a spawned fiber) it is a no-op. *(L188)* |
| `procedure FiberSleep(AMillis: Int64);` | `FiberSleep(0);` | Park the current fiber in the timer heap for AMillis milliseconds; the scheduler runs other fibers meanwhile and requeues this one when the deadline fires.  Off-scheduler it degrades to a plain blocking OS sleep (the same blocking-fallback posture the design gives L3 fiber I/O). *(L194)* |
| `procedure FiberCancel(ATask: TFiberTask);` | `FiberCancel(AATask);` | Request cancellation of a fiber (design [#scheduler-cancellation]).  Sets the task's Cancelled flag; if the fiber is parked in the timer heap it is woken immediately.  The fiber observes cancellation at its next (or current) suspension point, where EFiberCancelled is raised so cleanup runs through normal try/finally on its own stack.  A fiber that never suspends again simply runs to completion.  Cancelling a finished fiber is a no-op. *(L202)* |
| `function SchedulerLiveCount(): Int;` | `Res := SchedulerLiveCount();` | Number of spawned fibers that have not yet finished. *(L205)* |
| `procedure ResetScheduler();` | `ResetScheduler();` | Drop all task handles and the worker state so a fresh scheduling round starts clean.  Only legal when the scheduler is not running and no fiber is still live. *(L210)* |
| `function MonotonicNowNs(): Int64;` | `Res := MonotonicNowNs();` | Current CLOCK_MONOTONIC time in nanoseconds (the timer-heap key space). *(L213)* |
| `function FiberRunReady(): Int;` | `Res := FiberRunReady();` | Run, on the calling thread, every fiber ready now: due sleepers and fibers whose I/O is ready included, each to its next suspension.  Never blocks; a fiber made ready meanwhile (one that yields, one spawned) waits for the next call.  Returns the number run.  Inside a fiber, or while RunScheduler runs, it does nothing and returns 0.  Finished fibers are dropped from the scheduler; a handle the program kept stays valid. *(L239)* |
| `function FiberReadyCount(): Int;` | `Res := FiberReadyCount();` | The number of fibers ready to run. *(L242)* |
| `function FiberNextDeadline(): Int64;` | `Res := FiberNextDeadline();` | When the nearest sleeping fiber is due (MonotonicNowNs time), or -1 when none sleeps. *(L246)* |
| `procedure SetFiberReadyHook(AHook: TFiberReadyHook);` | `SetFiberReadyHook(AAHook);` | AHook is called, on the thread that made it ready, when a fiber becomes ready while no run is under way (spawned, or resumed by an event, mutex or channel), so a host loop can schedule a FiberRunReady.  nil removes it. *(L252)* |
| `procedure SetFiberFailedHook(AHook: TFiberFailedHook);` | `SetFiberFailedHook(AAHook);` | AHook is called by FiberRunReady, on its thread and off the fiber's stack, for each fiber that ended by an exception (State fsFailed, the message in FailMessage; a cancelled fiber has not failed), so a host can report it as it reports an exception escaping its own event handlers. An exception AHook raises leaves FiberRunReady; the fibers it had not run yet stay ready.  nil removes it. *(L260)* |
| `procedure RunSchedulerMC(ANumWorkers: Int = <default>);` | `RunSchedulerMC(0);` | Run the scheduler across ANumWorkers OS threads until every spawned fiber has finished.  ANumWorkers <= 0 defaults to GetCPUCount.  Worker 0 runs on the calling thread; workers 1..N-1 each get their own pthread. Scheduling per worker follows the design: LIFO hand-off slot -> local Chase-Lev deque (PopBottom) -> steal from a random peer -> global injector queue.  Idle workers PARK on a futex (never busy-wait) and are woken when a task is handed to them or spawned into the injector. Fibers spawned with SpawnFiber from inside a worker land on that worker's local deque; spawns from outside any worker go to the global injector. The leak tracker is a lockless global table and is SUSPENDED for the whole run (N>1), then restored — running it under concurrent create/release would corrupt it (design <<rtl-prerequisites>>).  Existing single-worker RunScheduler is unchanged and does not touch the tracker. *(L282)* |
| `function SchedulerIsMulticore(): Boolean;` | `Res := SchedulerIsMulticore();` | True while a multicore run is active (RunSchedulerMC is on the stack). *(L285)* |
| `procedure FiberPoolStart(ANumWorkers: Int = <default>);` | `FiberPoolStart(0);` | Create the pool once.  ANumWorkers <= 0 defaults to GetCPUCount.  Worker 0 drives on the calling thread during each FiberPoolRun; workers 1..N-1 live on their own pthreads, parked until the first batch.  Raises if a pool or a per-call RunSchedulerMC is already active. *(L313)* |
| `procedure FiberPoolRun();` | `FiberPoolRun();` | Drive the currently-spawned fibers to completion on the pool.  Returns when every fiber of THIS batch has finished; the peer threads then park, ready for the next FiberPoolRun.  Legal to call repeatedly on the same pool. *(L318)* |
| `procedure FiberPoolShutdown();` | `FiberPoolShutdown();` | Signal shutdown, wake and join the peer threads, destroy the workers and tear the pool down.  The leak tracker is restored here. *(L322)* |
| `function FiberPoolIsActive(): Boolean;` | `Res := FiberPoolIsActive();` | True while a pool is active (between FiberPoolStart and FiberPoolShutdown). *(L325)* |
| `function CurrentFiberTask(): TFiberTask;` | `Res := CurrentFiberTask();` | The task currently running on this worker (nil off any scheduler).  A fiber-aware sync primitive records this before parking so a waker can resume it. *(L334)* |
| `procedure FiberParkCurrent();` | `FiberParkCurrent();` | Park the CURRENT fiber: mark it fsBlocked and switch to the scheduler WITHOUT enqueuing it anywhere.  It stays off every run queue until a matching FiberResume.  The caller (a sync primitive) must have already recorded the current task (CurrentFiberTask) on its wait list under its own lock, so a concurrent FiberResume can find it.  Off-scheduler it is a no-op (returns immediately) — callers must handle the non-fiber path themselves (e.g. a blocking OS wait).  Observes cancellation on resume: raises EFiberCancelled if the task was cancelled while parked. *(L344)* |
| `procedure FiberResume(ATask: TFiberTask);` | `FiberResume(AATask);` | Make a parked (fsBlocked) fiber runnable again: push it to a run queue and wake a worker.  Safe to call from any worker thread or the main thread.  A task that is not fsBlocked is ignored (idempotent against double-resume). *(L349)* |

---

## Unit `async.io`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 1 | **Vars**: 1 | **Routines**: 10 | **Source**: `async.io.pas`
- **Uses**: `Net.Sockets`
- **External Libs**: `pthread`

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `IO_ETIMEDOUT` | `-2` | Negative sentinels the primitives return in addition to the raw kernel error (which is also negative in the static profile).  ETIMEDOUT is the deadline result; the raw signed count is returned otherwise. *(L39)* |

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `GResolveFunc` | `TResolveFunc` | The lookup ResolveHostFiber runs.  Defaults to Net.Sockets.ResolveHost (getaddrinfo).  A replacement must be thread-safe, because under a scheduler it runs on a helper thread.  This is the seam for a pure-Pascal resolver (the planned Net.Dns) and for tests. *(L77)* |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TResolveFunc = function(const AHost: string; APort: UInt16): TResolvedAddrs;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function FiberRecv(AFd: Int; ABuf: Pointer; ALen: Int64): Int64;` | `Res := FiberRecv(0, AABuf, 0);` | Receive up to ALen bytes from AFd into ABuf.  Returns the byte count (>0), 0 on peer close (EOF), a negative kernel error, or IO_ETIMEDOUT.  Parks the fiber on readability while the socket would block. *(L44)* |
| `function FiberRecvT(AFd: Int; ABuf: Pointer; ALen: Int64; ADeadlineMs: Int64): Int64;` | `Res := FiberRecvT(0, AABuf, 0, 0);` | *(L45)* |
| `function FiberSend(AFd: Int; ABuf: Pointer; ALen: Int64): Int64;` | `Res := FiberSend(0, AABuf, 0);` | Send up to ALen bytes from ABuf to AFd.  Returns the byte count written (>0), a negative kernel error, or IO_ETIMEDOUT.  Parks on writability for a short write. *(L50)* |
| `function FiberSendT(AFd: Int; ABuf: Pointer; ALen: Int64; ADeadlineMs: Int64): Int64;` | `Res := FiberSendT(0, AABuf, 0, 0);` | *(L51)* |
| `function FiberAccept(AListenFd: Int): Int;` | `Res := FiberAccept(0);` | Accept the next connection on a listening socket.  Returns the connected fd (>=0, set non-blocking), a negative kernel error, or IO_ETIMEDOUT.  Parks on readability. *(L56)* |
| `function FiberAcceptT(AListenFd: Int; ADeadlineMs: Int64): Int;` | `Res := FiberAcceptT(0, 0);` | *(L57)* |
| `function FiberConnect(AFd: Int; AAddr: Pointer; AAddrLen: Int): Int;` | `Res := FiberConnect(0, AAAddr, 0);` | Connect AFd (must be non-blocking) to AAddr (a struct sockaddr pointer -- sockaddr_in or sockaddr_in6 -- AAddrLen bytes).  Returns 0 on success, a negative kernel error, or IO_ETIMEDOUT.  Waits for writability (parking the fiber, or in poll(2) with no scheduler) then checks SO_ERROR. *(L63)* |
| `function FiberConnectT(AFd: Int; AAddr: Pointer; AAddrLen: Int; ADeadlineMs: Int64): Int;` | `Res := FiberConnectT(0, AAAddr, 0, 0);` | *(L64)* |
| `procedure SetNonBlocking(AFd: Int);` | `SetNonBlocking(0);` | Flip AFd to non-blocking (the fiber I/O primitives require it). *(L67)* |
| `function ResolveHostFiber(const AHost: string; APort: UInt16): TResolvedAddrs;` | `Res := ResolveHostFiber('...', 0);` | Resolve AHost like Net.Sockets.ResolveHost, without stalling the scheduler. Under a fiber scheduler the lookup runs on a short-lived helper thread (one per call) while the calling fiber parks, so the worker keeps running every other fiber for as long as DNS takes.  With no scheduler it is a plain call to GResolveFunc on the calling thread. A lookup cannot be interrupted: getaddrinfo has no cancellation.  If the fiber is cancelled during one, the call waits (blocking its worker) for the lookup to finish before raising, so the helper never outlives its request.  Connect timeouts do not cover the lookup itself. *(L90)* |

---

## Unit `async.reactor`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 0 | **Vars**: 2 | **Routines**: 2 | **Source**: `async.reactor.pas`
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
TObject
  `-- TReactor
```

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `GReactor` | `TReactor` |  |
| `GReactorFactory` | `TReactorFactory` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TIoInterest = (ioRead, ioWrite);
  TIoInterests = set of TIoInterest;
  TReadyList = array of async.reactor.TReadyEntry;
  TReactorFactory = function(): TReactor;
```

#### record `TReadyEntry` *(line 40)*

> One ready fd delivered by Wait: the token registered for it and which of read/write became ready.

```pascal
  TReadyEntry = record
    public Token: Pointer;
    public Events: TIoInterests;
  end;
```

#### class `TReactor` *(line 50)*

> The readiness reactor.  Abstract so per-OS adapters (epoll/kqueue/IOCP) share one interface that the scheduler and L3 fiber I/O depend on.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Add(AFd: Int; AInterest: TIoInterests; AToken: Pointer); virtual;` | Register interest in AFd; when AFd is ready, Wait delivers AToken. *(L53)* |
| `public` | `procedure Modify(AFd: Int; AInterest: TIoInterests; AToken: Pointer); virtual;` | Change the interest (and token) for an already-registered AFd. *(L55)* |
| `public` | `procedure Remove(AFd: Int); virtual;` | Stop tracking AFd. *(L57)* |
| `public` | `function Wait(ATimeoutMs: Int; var AReady: TReadyList): Int; virtual;` | Block up to ATimeoutMs (negative = indefinite, 0 = poll) or until a Wake, then fill AReady with (token, events) pairs.  Returns the count. *(L60)* |
| `public` | `procedure Wake(); virtual;` | Interrupt a Wait blocked on another thread (or arm a pending wake so the next Wait returns promptly). *(L63)* |
| `public` | `function WaitPending(ATimeoutMs: Int): Boolean; virtual;` | Block up to ATimeoutMs (negative = indefinite, 0 = poll) until Wait has something to deliver or a Wake arrives, without taking it: True when the next Wait would return at once.  For a host event loop's helper thread, which tells the loop when to call Wait itself. *(L68)* |
| `public` | `function FdCount(): Int; virtual;` | Number of caller fds currently registered (0 => scheduler may skip the reactor and use its plain idle-park). *(L71)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GetReactor(): TReactor;` | `Res := GetReactor();` | The process-wide reactor, lazily created on first use (GetReactor).  Selected at scheduler startup, like GRtlPlatform. *(L76)* |
| `function ReactorFdCount(): Int;` | `Res := ReactorFdCount();` | Number of fds currently registered with the global reactor.  0 when the reactor was never created, so a purely CPU-bound workload never pays for it. *(L80)* |

---

## Unit `async.reactor.poll`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `async.reactor.poll.pas`
- **Uses**: `SysUtils,Classes,async.reactor`

### Cây kế thừa Class
```text
TReactor
  `-- TPollReactor
```

#### record `TPollEntry` *(line 37)*

```pascal
  TPollEntry = record
    public Fd: Int;
    public Interest: TIoInterests;
    public Token: Pointer;
    public Armed: Boolean;
    public Serial: Int64;
  end;
```

#### class `TPollReactor` *(line 48)*

> poll(2) adapter (level-triggered poll, delivered entries disarmed; pipe wake).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function IndexOf(AFd: Int): Int;` | *(L58)* |
| `public` | `constructor Create();` | *(L60)* |
| `public` | `procedure Destroy(); override;` | *(L61)* |
| `public` | `procedure Add(AFd: Int; AInterest: TIoInterests; AToken: Pointer); override;` | *(L62)* |
| `public` | `procedure Modify(AFd: Int; AInterest: TIoInterests; AToken: Pointer); override;` | *(L63)* |
| `public` | `procedure Remove(AFd: Int); override;` | *(L64)* |
| `public` | `function Wait(ATimeoutMs: Int; var AReady: TReadyList): Int; override;` | *(L65)* |
| `public` | `procedure Wake(); override;` | *(L66)* |
| `public` | `function WaitPending(ATimeoutMs: Int): Boolean; override;` | *(L67)* |
| `public` | `function FdCount(): Int; override;` | *(L68)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function CreateOsReactor(): TReactor;` | `Res := CreateOsReactor();` | The factory registered in async.reactor.GReactorFactory by this unit's initialization -- the same shape as the epoll and kqueue siblings. *(L73)* |

---

## Unit `async.sync`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 8 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `async.sync.pas`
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

#### class `TWaiterQueue` *(line 43)*

> A FIFO of parked fibers, guarded by the owning object's lock.  Backed by TQueue so Push/Pop are O(1) — a TList with Delete(0) is O(n) per pop and turns a channel with thousands of parked senders into O(n^2).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L47)* |
| `public` | `procedure Destroy(); override;` | *(L48)* |
| `public` | `procedure Push(ATask: TFiberTask);` | *(L49)* |
| `public` | `function Pop(): TFiberTask;` | nil when empty *(L50)* |
| `public` | `function Count(): Int;` | *(L51)* |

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

#### class `TFiberMutex` *(line 56)*

> Fiber-aware mutual exclusion.  Lock parks the fiber when the mutex is held; Unlock resumes the next waiter.  NOT recursive.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L62)* |
| `public` | `procedure Destroy(); override;` | *(L63)* |
| `public` | `procedure Lock();` | *(L64)* |
| `public` | `procedure Unlock();` | *(L65)* |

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

#### class `TFiberEvent` *(line 72)*

> Fiber-aware event.  Wait parks until Signal.  With auto-reset, Signal wakes exactly one waiter and the event stays unset; otherwise Signal wakes all current waiters and latches set (Wait then returns immediately until Reset).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AAutoReset: Boolean = <default>);` | *(L79)* |
| `public` | `procedure Destroy(); override;` | *(L80)* |
| `public` | `procedure Wait();` | *(L81)* |
| `public` | `procedure Signal();` | *(L82)* |
| `public` | `procedure Reset();` | *(L83)* |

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

#### class `TFiberWaitGroup` *(line 88)*

> Fiber-aware wait group (Go sync.WaitGroup / a latch).  Add raises the counter, Done lowers it, Wait parks until it reaches zero.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L94)* |
| `public` | `procedure Destroy(); override;` | *(L95)* |
| `public` | `procedure Add(ADelta: Int);` | *(L96)* |
| `public` | `procedure Done();` | *(L97)* |
| `public` | `procedure Wait();` | *(L98)* |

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

#### class `TSpawnBox` *(line 133)*

> Heap box holding a closure child's fat value: the ARC-managed field keeps the closure's environment alive from Spawn until the group frees its box list (the group always outlives its children by construction).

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

#### class `TTaskGroup` *(line 139)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Failed` | `Boolean` | `read` | True once a child failed (message in FailMessage) or the deadline fired. *(L168)* |
| `FailMessage` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure ChildFinished(AFailed: Boolean; const AMsg: string);` | *(L151)* |
| `private` | `procedure CancelAll();` | *(L152)* |
| `public` | `constructor Create(ADeadlineMs: Int64 = <default>);` | *(L154)* |
| `public` | `procedure Destroy(); override;` | *(L155)* |
| `public` | `function Spawn(AProc: TFiberProc; AArg: Pointer): TFiberTask; overload;` | Spawn a child fiber running AProc(AArg) under this group. *(L157)* |
| `public` | `function Spawn(AProc: TSpawnProc): TFiberTask; overload;` | Spawn a child fiber running the closure AProc under this group.  The closure (and its captured environment) is kept alive by the group until the group is freed. *(L161)* |
| `public` | `function Wait(): Boolean;` | Park until every child has finished, or cancel all children on the first failure or when the deadline elapses, then return.  Returns True if all children completed successfully, False if any failed or the deadline fired. *(L166)* |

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

#### class `TChannel<T>` *(line 175)*

> Go-style channel of T.  Capacity 0 or more: Send parks when the buffer is full (bounded backpressure), Recv parks when it is empty.  A capacity of -1 means unbounded (Send never parks).  Fiber-to-fiber hand-off.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(ACapacity: Int = <default>);` | *(L184)* |
| `public` | `procedure Destroy(); override;` | *(L185)* |
| `public` | `function Send(const AValue: T): Boolean;` | Send AValue, parking while the channel is full.  Returns False if the channel is closed. *(L188)* |
| `public` | `function Recv(out AValue: T): Boolean;` | Receive into AValue, parking while empty.  Returns False if the channel is closed AND drained. *(L191)* |
| `public` | `procedure Close();` | Close the channel: wakes all parked senders/receivers.  Further Sends fail; Recv drains the buffer then fails. *(L194)* |
| `public` | `function Count(): Int;` | *(L195)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 16 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4 | **Source**: `blaise.testing.pas`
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

#### record `TTestOutcome` *(line 74)*

> One test's outcome: 'ok', 'fail', 'error' or 'ignored', with the failure or error message.

```pascal
  TTestOutcome = record
    public Suite: string;
    public Test: string;
    public Outcome: string;
    public Message: string;
  end;
```

#### class `TTestResult` *(line 83)*

> TTestResult is declared first so TTest.Run can name it without the forward-class-declaration form that Blaise does not yet support.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `NumberOfTests` | `Int` | `read` |  |
| `NumberOfFailures` | `Int` | `read` |  |
| `NumberOfErrors` | `Int` | `read` |  |
| `NumberOfIgnored` | `Int` | `read` |  |
| `Failures` | `TList<String>` | `read` |  |
| `Errors` | `TList<String>` | `read` |  |
| `Verbose` | `Boolean` | `read / write` |  |
| `LastOutcome` | `TTestOutcome` | `read` | The outcome of the test that ended last. *(L117)* |
| `JsonOutput` | `Boolean` | `read / write` | Print each outcome as JSON (TestOutcomeJson) as the test ends, instead of the verbose text. *(L120)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L98)* |
| `public` | `procedure StartTest(AClassName: string; ATestName: string);` | *(L100)* |
| `public` | `procedure EndTest(AOutcome: string);` | *(L101)* |
| `public` | `procedure AddFailure(AName: string; AMessage: string);` | *(L102)* |
| `public` | `procedure AddError(AName: string; AMessage: string);` | *(L103)* |
| `public` | `procedure AddIgnored(AName: string; AMessage: string);` | *(L104)* |
| `public` | `procedure MergeFrom(ASource: TTestResult);` | *(L105)* |
| `public` | `function Summary(): string;` | *(L107)* |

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

#### class `TTest` *(line 125)*

> TTest — abstract root of the test hierarchy.  Concrete subclasses override Run and CountTestCases.

- **Kế thừa**: `TObject`

```pascal
  TTest = class(TObject)
    public procedure Run(AResult: TTestResult); virtual;
    public function CountTestCases(): Int; virtual;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Run(AResult: TTestResult); virtual;` | *(L127)* |
| `public` | `function CountTestCases(): Int; virtual;` | *(L128)* |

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

#### class `TAssert` *(line 136)*

> TAssert — assertion helpers.  Implemented as instance methods rather than 'class procedure ... static' (Blaise does not yet parse 'class procedure').  Inside a published test method 'TFoo.TestX', a bare 'AssertEquals(...)' call resolves through the inheritance chain to Self.AssertEquals, which is functionally equivalent.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure AssertTrue(AMsg: string; ACondition: Boolean); overload;` | *(L138)* |
| `public` | `procedure AssertTrue(ACondition: Boolean); overload;` | *(L139)* |
| `public` | `procedure AssertFalse(AMsg: string; ACondition: Boolean); overload;` | *(L140)* |
| `public` | `procedure AssertFalse(ACondition: Boolean); overload;` | *(L141)* |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Int32; AActual: Int32); overload;` | *(L143)* |
| `public` | `procedure AssertEquals(AExpected: Int32; AActual: Int32); overload;` | *(L144)* |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Int64; AActual: Int64); overload;` | *(L145)* |
| `public` | `procedure AssertEquals(AExpected: Int64; AActual: Int64); overload;` | *(L146)* |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: string; AActual: string); overload;` | *(L147)* |
| `public` | `procedure AssertEquals(AExpected: string; AActual: string); overload;` | *(L148)* |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Pointer; AActual: Pointer); overload;` | *(L149)* |
| `public` | `procedure AssertEquals(AExpected: Pointer; AActual: Pointer); overload;` | *(L150)* |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Boolean; AActual: Boolean); overload;` | *(L151)* |
| `public` | `procedure AssertEquals(AExpected: Boolean; AActual: Boolean); overload;` | *(L152)* |
| `public` | `procedure AssertEquals(AMsg: string; AExpected: Float64; AActual: Float64; ADelta: Float64); overload;` | Floats compare within a tolerance, as FPCUnit's AssertEquals(Expected, Actual, Delta): the assertion holds when the two are equal or differ by at most ADelta.  A NaN on either side fails (a plain Abs(E - A) > Delta test lets it through), and an infinity matches only itself.  Single arguments widen to Double. *(L158)* |
| `public` | `procedure AssertEquals(AExpected: Float64; AActual: Float64; ADelta: Float64); overload;` | *(L159)* |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Int32; AActual: Int32); overload;` | *(L161)* |
| `public` | `procedure AssertNotEquals(AExpected: Int32; AActual: Int32); overload;` | *(L162)* |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Int64; AActual: Int64); overload;` | *(L163)* |
| `public` | `procedure AssertNotEquals(AExpected: Int64; AActual: Int64); overload;` | *(L164)* |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: string; AActual: string); overload;` | *(L165)* |
| `public` | `procedure AssertNotEquals(AExpected: string; AActual: string); overload;` | *(L166)* |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Boolean; AActual: Boolean); overload;` | *(L167)* |
| `public` | `procedure AssertNotEquals(AExpected: Boolean; AActual: Boolean); overload;` | *(L168)* |
| `public` | `procedure AssertNotEquals(AMsg: string; AExpected: Pointer; AActual: Pointer); overload;` | *(L169)* |
| `public` | `procedure AssertNotEquals(AExpected: Pointer; AActual: Pointer); overload;` | *(L170)* |
| `public` | `procedure AssertNotNull(AMsg: string; AObject: TObject); overload;` | *(L172)* |
| `public` | `procedure AssertNotNull(AObject: TObject); overload;` | *(L173)* |
| `public` | `procedure AssertNull(AMsg: string; AObject: TObject); overload;` | *(L174)* |
| `public` | `procedure AssertNull(AObject: TObject); overload;` | *(L175)* |
| `public` | `procedure AssertNotNil(AMsg: string; APtr: Pointer); overload;` | AssertNotNil — verifies that a Pointer value is not nil. Use for type descriptors, raw pointers, and other non-TObject values. *(L178)* |
| `public` | `procedure AssertNotNil(APtr: Pointer); overload;` | *(L179)* |
| `public` | `procedure AssertSame(AMsg: string; AExpected: TObject; AActual: TObject); overload;` | *(L180)* |
| `public` | `procedure AssertSame(AExpected: TObject; AActual: TObject); overload;` | *(L181)* |
| `public` | `procedure AssertContains(AMsg: string; const ASubstring: string; const AHaystack: string); overload;` | AssertContains — verifies that AHaystack contains ASubstring. Failure message quotes both the needle and haystack, which is far more useful than 'AssertTrue failed' when a Pos() check fails. *(L186)* |
| `public` | `procedure AssertContains(const ASubstring: string; const AHaystack: string); overload;` | *(L187)* |
| `public` | `procedure AssertRaises(AMsg: string; AExpectedClassName: string; AProc: TAssertProc); overload;` | AssertRaises — runs AProc and verifies it raises an exception whose ClassName is AExpectedClassName (see the unit header for why this is a name string, not a TClass).  Fails if no exception is raised, or if a DIFFERENT exception class is raised (the failure message reports what was actually thrown, rather than swallowing it silently). *(L194)* |
| `public` | `procedure AssertRaises(AExpectedClassName: string; AProc: TAssertProc); overload;` | *(L195)* |
| `public` | `procedure AssertNotRaises(AMsg: string; AProc: TAssertProc); overload;` | AssertNotRaises — runs AProc and fails if it raises ANY exception (the failure message reports the class and message of whatever was thrown). The complement of AssertRaises: useful for regression tests pinning down "this used to throw, assert it no longer does". *(L201)* |
| `public` | `procedure AssertNotRaises(AProc: TAssertProc); overload;` | *(L202)* |
| `public` | `procedure Fail(AMsg: string);` | *(L204)* |
| `public` | `procedure Ignore(AMsg: string);` | *(L205)* |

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

#### class `TTestCase` *(line 212)*

> TTestCase — base class for fixtures.  Each fixture class declares its test methods inside a 'published' visibility section; the hot path in RunTest looks them up via MethodAddress and dispatches via a procedure-of-object cast.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `TestName` | `string` | `read` |  |
| `ClassName` | `string` | `read` |  |
| `CaseName` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure SetUp(); virtual;` | *(L221)* |
| `protected` | `procedure TearDown(); virtual;` | *(L222)* |
| `public` | `constructor Create(AName: string);` | *(L224)* |
| `public` | `procedure SetClassName(AClassName: string);` | *(L225)* |
| `public` | `procedure SetCase(ACaseName: string; ACaseArgs: string; ACaseSig: string);` | Attach one [TestCase]'s data before Run: the case label, its raw argument list, and the method's param-kind signature. *(L228)* |
| `public` | `function DisplayName(): string;` | 'TestAdd[simple]' for a parameterised run, else the method name. *(L230)* |
| `public` | `procedure RunTest(); virtual;` | *(L231)* |
| `public` | `procedure Run(AResult: TTestResult); override;` | *(L232)* |
| `public` | `function CountTestCases(): Int; override;` | *(L233)* |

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

#### class `ThreadedAttribute` *(line 245)*

> ThreadedAttribute — apply [Threaded] to a TTestCase subclass to signal the test runner to execute that suite in a dedicated subprocess, enabling parallel execution of independent test suites.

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

#### class `TestCaseAttribute` *(line 260)*

> TestCaseAttribute — one parameterised run of a published test method: [TestCase('simple',   '2,2,4')] [TestCase('negative', '-1,1,0')] procedure TestAdd(A, B, Expected: Integer); Args is a comma-separated value list converted to the method's declared parameter types by the runner (via the published-method param-sig RTTI) and passed as real arguments.  Supported parameter types: Integer-family ordinals, Int64, Boolean, string (no commas inside string values). Each case runs as its own test, reported as 'TestAdd[simple]'.  On a parameterless method the attribute is a pure labelled run.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Name` | `string` | `read` |  |
| `Args` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AName: string); overload;` | *(L265)* |
| `public` | `constructor Create(AName: string; AArgs: string); overload;` | *(L266)* |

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

#### class `IgnoreAttribute` *(line 273)*

> IgnoreAttribute — [Ignore('reason')] skips the method entirely; the runner records it as ignored with the reason, without executing it.

- **Kế thừa**: `TCustomAttribute`

```pascal
  IgnoreAttribute = class(TCustomAttribute)
    private FReason: string;
    public constructor Create(AReason: string);
    public property Reason: string read FReason;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Reason` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AReason: string);` | *(L277)* |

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

#### class `CategoryAttribute` *(line 283)*

> CategoryAttribute — [Category('slow')] on a method or a suite class. The runner's --exclude-category flag skips matching tests.

- **Kế thừa**: `TCustomAttribute`

```pascal
  CategoryAttribute = class(TCustomAttribute)
    private FName: string;
    public constructor Create(AName: string);
    public property Name: string read FName;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Name` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AName: string);` | *(L287)* |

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

#### class `RetryAttribute` *(line 294)*

> RetryAttribute — [Retry(3)] runs the method (or each of its [TestCase]s) N times; useful for flushing out flaky tests. (Named Retry rather than Repeat: 'repeat' is a reserved word.)

- **Kế thừa**: `TCustomAttribute`

```pascal
  RetryAttribute = class(TCustomAttribute)
    private FCount: Int;
    public constructor Create(ACount: Int);
    public property Count: Int read FCount;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(ACount: Int);` | *(L298)* |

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

#### class `EAssertionFailed` *(line 304)*

> EAssertionFailed — raised by Fail / Assert* on failure.  Descends from TObject (not Exception) to keep this unit standalone.

- **Kế thừa**: `TObject`

```pascal
  EAssertionFailed = class(TObject)
    private FMessage: string;
    public constructor Create(AMessage: string);
    public function ToString(): string; override;
    public property Message: string read FMessage;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Message` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AMessage: string);` | *(L308)* |
| `public` | `function ToString(): string; override;` | *(L309)* |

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

#### class `EIgnoredTest` *(line 315)*

> EIgnoredTest — raised by Ignore() to signal the runner to skip the test and record it as ignored rather than failed or errored.

- **Kế thừa**: `TObject`

```pascal
  EIgnoredTest = class(TObject)
    private FMessage: string;
    public constructor Create(AMessage: string);
    public property Message: string read FMessage;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Message` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AMessage: string);` | *(L319)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function TestOutcomeJson(const AOutcome: TTestOutcome): string;` | `Res := TestOutcomeJson(AAOutcome);` | Global test registry.  RegisterTest stores classes; the runner (Step 11e) iterates over them, walks each class's published-method table to build per-method TTestCase instances, and runs each one. An outcome as one line of JSON: {"suite":..,"test":..,"outcome":..,"message":..} *(L328)* |
| `procedure RegisterTest(ATestClass: TTestCaseClass);` | `RegisterTest(AATestClass);` | *(L329)* |
| `function GetRegisteredTestCount(): Int;` | `Res := GetRegisteredTestCount();` | *(L330)* |
| `function GetRegisteredTest(AIndex: Int): TTestCaseClass;` | `Res := GetRegisteredTest(0);` | *(L331)* |

---

## Unit `blaise.testing.runner.text`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 11 | **Source**: `blaise.testing.runner.text.pas`
- **Uses**: `blaise.testing,Classes,Generics.Collections,SysUtils,Process`

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRunnerArgsResult = (raRun, raHelp, raError);
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function RunRegisteredTests(): TTestResult;` | `Res := RunRegisteredTests();` | Run every test method of every TTestCase class registered via RegisterTest.  Returns the result so the caller can compute an exit code or feed it to subsequent reporters. *(L53)* |
| `procedure PrintSummary(AResult: TTestResult);` | `PrintSummary(AAResult);` | Print a one-line summary plus per-failure detail to standard output. Suitable for direct call after RunRegisteredTests. *(L57)* |
| `function RunAll(): Int;` | `Res := RunAll();` | Convenience: run, print, return 0 on all-green and 1 otherwise. Respects --suite / --suite Class.Method command-line filtering.  --help or -h prints the usage and returns 0 without running anything; a bad command line prints an error and the usage to stderr and returns 2. Programs can do 'Halt(RunAll)' as the last statement. *(L64)* |
| `procedure SplitSuiteSpec(const ASpec: string; out ASuite: string; out AMethod: string);` | `SplitSuiteSpec('...', OutASuite, OutAMethod);` | Split a single user-supplied filter spec into class and method parts. Comma is not handled here (callers split first). *(L72)* |
| `procedure AppendSuiteFilter(AFilters: TList<String>; const ASpec: string);` | `AppendSuiteFilter(AAFilters, '...');` | Append ASpec to AFilters.  If ASpec contains commas, each comma-delimited entry is appended individually after trimming. *(L77)* |
| `function MatchesFilters(AFilters: TList<String>; const ASuite: string; const AMethod: string): Boolean;` | `Res := MatchesFilters(AAFilters, '...', '...');` | True if the (ASuite, AMethod) pair matches at least one filter in AFilters.  An empty filter list always matches. *(L81)* |
| `procedure ParseSubprocessOutput(const AOutput: string; AResult: TTestResult);` | `ParseSubprocessOutput('...', AAResult);` | Parse a [Threaded] suite subprocess's --verbose output into AResult. Exposed for unit testing. *(L86)* |
| `function ParseRunnerArgs(AArgs: TList<String>; AFilters: TList<String>; out AVerbose: Boolean; out AExclCategory: string; out AError: string): TRunnerArgsResult;` | `Res := ParseRunnerArgs(AAArgs, AAFilters, OutAVerbose, OutAExclCategory, OutAError);` | Parse the runner's command-line arguments (AArgs excludes the program name).  AFilters receives one entry per --suite filter; --suite may appear multiple times and each value may be comma-delimited.  Returns raHelp for --help or -h, raError (with AError set) for an unknown option, a stray argument or an option missing its value, and raRun otherwise.  Exposed for unit testing. *(L98)* |
| `function ParseRunnerArgs(AArgs: TList<String>; AFilters: TList<String>; out AVerbose: Boolean; out AExclCategory: string; out AJson: Boolean; out AError: string): TRunnerArgsResult;` | `Res := ParseRunnerArgs(AAArgs, AAFilters, OutAVerbose, OutAExclCategory, OutAJson, OutAError);` | As above; AJson is True for --format=json. *(L102)* |
| `procedure ParseSubprocessJson(const AOutput: string; AResult: TTestResult);` | `ParseSubprocessJson('...', AAResult);` | Merge a [Threaded] suite subprocess's --format=json output into AResult, writing each outcome line on. *(L107)* |
| `function RunnerUsage(const AProgName: string): string;` | `Res := RunnerUsage('...');` | The usage text, naming the program as AProgName. *(L110)* |

---

## Unit `Classes`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 1 | **Vars**: 0 | **Routines**: 2 | **Source**: `Classes.pas`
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
| Tên | Giá trị | Mô tả |
|---|---|---|
| `INFINITE` | `4294967295` | TEvent.WaitFor without a time limit *(L43)* |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDuplicates = (dupAccept, dupIgnore, dupError);
  TStringListSortCompare = function(const A: string; const B: string): Int32;
  TWaitResult = (wrSignaled, wrTimeout, wrAbandoned, wrError);
  TThreadProc = procedure(Arg: Pointer);
```

#### class `TComponent` *(line 54)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Name` | `string` | `read / write` |  |
| `Owner` | `TComponent` | `read` |  |
| `ComponentCount` | `Int` | `read` |  |
| `Components` | `TComponent` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure GrowChildren();` | *(L66)* |
| `private` | `procedure AddComponent(AComp: TComponent);` | *(L67)* |
| `private` | `procedure RemoveComponent(AComp: TComponent);` | *(L68)* |
| `private` | `function GetComponent(AIndex: Int): TComponent;` | *(L69)* |
| `public` | `constructor Create(AOwner: TComponent);` | *(L71)* |
| `public` | `procedure Destroy(); override;` | *(L72)* |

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

#### class `TCriticalSection` *(line 83)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L87)* |
| `public` | `procedure Destroy(); override;` | *(L88)* |
| `public` | `procedure Enter();` | *(L89)* |
| `public` | `procedure Leave();` | *(L90)* |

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

#### class `TEvent` *(line 107)*

> An event threads wait on until another thread sets it, as SyncObjs' TEvent in Delphi and FPC, without the Windows-only security attributes and name.  A manual-reset event stays set, releasing every waiter, until ResetEvent; an auto-reset event releases one wait and clears itself. The lock guards the state; the waiter parks on Generation, which every SetEvent advances, so a set that lands between the waiter's check and its park is not lost: the park returns at once when the word has moved.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AManualReset: Boolean; AInitialState: Boolean);` | *(L114)* |
| `public` | `procedure SetEvent();` | *(L115)* |
| `public` | `procedure ResetEvent();` | *(L116)* |
| `public` | `function WaitFor(ATimeout: UInt32): TWaitResult;` | Waits until the event is set or ATimeout milliseconds pass; INFINITE waits without a limit.  wrSignaled, or wrTimeout. *(L119)* |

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

#### class `TThread` *(line 163)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Finished` | `Boolean` | `read` |  |
| `Terminated` | `Boolean` | `read` |  |
| `FreeOnTerminate` | `Boolean` | `read / write` | When True, the running thread holds a reference to its own instance until Execute returns.  Read when the thread starts -- for Create(False), after construction, so a subclass constructor may set it after inherited Create(False); setting it once started raises. *(L210)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Run();` | The OS thread's start routine (see Start). *(L172)* |
| `private` | `procedure SetFreeOnTerminate(AValue: Boolean);` | *(L173)* |
| `protected` | `procedure Execute(); virtual;` | Override this method with the thread's workload. Check Terminated periodically in long-running loops to support cooperative shutdown. *(L177)* |
| `public` | `constructor Create(ACreateSuspended: Boolean);` | Pass False to start the thread once the instance is constructed, or True to defer execution until Start is called.  With False the thread starts in AfterConstruction -- after the outermost constructor has returned, as in Delphi and FPC -- so a subclass constructor that sets fields after inherited Create(False) has finished before Execute runs. *(L185)* |
| `public` | `procedure AfterConstruction(); override;` | Starts the thread when it was created with Create(False).  An override must call inherited AfterConstruction(). *(L188)* |
| `public` | `procedure Destroy(); override;` | Sets Terminated and joins the OS thread (if still running), then frees the object.  Called automatically by ARC when the last reference is released. *(L192)* |
| `public` | `procedure Start();` | Spawns the OS thread. Called automatically after Create(False). Has no effect if the thread is already running. *(L195)* |
| `public` | `procedure Terminate();` | Sets the Terminated flag. Does not forcibly stop the thread — Execute must poll Terminated and exit cooperatively. *(L198)* |
| `public` | `procedure WaitFor();` | Blocks until the thread has finished. Called automatically by Destroy; call it explicitly when you need the result before releasing the reference.  Raises when called from the thread itself, which would wait for ever. *(L203)* |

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

#### class `TStringListEnumerator` *(line 217)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Current` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AList: TStringList);` | *(L220)* |
| `public` | `function MoveNext(): Boolean;` | *(L221)* |
| `public` | `function GetCurrent(): string;` | *(L222)* |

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

#### class `TStringList` *(line 230)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |
| `CaseSensitive` | `Boolean` | `read / write` |  |
| `Sorted` | `Boolean` | `read / write` |  |
| `Duplicates` | `TDuplicates` | `read / write` |  |
| `Text` | `string` | `read / write` |  |
| `CommaText` | `string` | `read / write` |  |
| `Strings` | `string` | `read / write` |  |
| `Objects` | `Pointer` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L248)* |
| `public` | `function Compare(const S1: string; const S2: string): Int32;` | *(L249)* |
| `public` | `function FindSorted(const S: string; var Idx: Int): Boolean;` | *(L250)* |
| `public` | `function HashOf(const S: string): Int32;` | *(L251)* |
| `public` | `function KeyEquals(const S1: string; const S2: string): Boolean;` | *(L252)* |
| `public` | `procedure HashInvalidate();` | *(L253)* |
| `public` | `procedure HashInsertIdx(AIdx: Int);` | *(L254)* |
| `public` | `procedure HashRebuild();` | *(L255)* |
| `public` | `procedure SetSorted(AValue: Boolean);` | *(L256)* |
| `public` | `procedure SetCaseSensitive(AValue: Boolean);` | *(L257)* |
| `public` | `constructor Create();` | *(L258)* |
| `public` | `procedure Destroy(); override;` | *(L259)* |
| `public` | `function Add(S: string): Int;` | *(L260)* |
| `public` | `procedure AddObject(S: string; AObject: Pointer);` | Objects[] is NON-OWNING by design: slots hold raw, untyped pointers with no ARC retain/release.  Callers commonly store integer payloads cast to pointers (TObject(PtrUInt(N))), which makes blind retention impossible.  When storing real objects, the caller must keep a strong reference alive for the lifetime of the entry (e.g. an owning TObjectList keep-alive) — see docs/language-rationale.adoc, "Collection Ownership". *(L268)* |
| `public` | `function Find(const S: string; var Index: Int): Boolean;` | *(L269)* |
| `public` | `function IndexOf(const S: string): Int;` | *(L270)* |
| `public` | `function Get(AIndex: Int): string;` | *(L271)* |
| `public` | `procedure Put(AIndex: Int; S: string);` | *(L272)* |
| `public` | `function GetObject(AIndex: Int): Pointer;` | *(L273)* |
| `public` | `procedure SetObject(AIndex: Int; AObject: Pointer);` | *(L274)* |
| `public` | `procedure Delete(AIndex: Int);` | *(L275)* |
| `public` | `procedure Clear();` | *(L276)* |
| `public` | `procedure Insert(AIndex: Int; S: string);` | *(L277)* |
| `public` | `procedure AddStrings(ASource: TStringList);` | *(L278)* |
| `public` | `function GetText(): string;` | *(L279)* |
| `public` | `procedure SetText(AText: string);` | *(L280)* |
| `public` | `procedure LoadFromFile(APath: string);` | *(L281)* |
| `public` | `procedure SaveToFile(APath: string);` | *(L282)* |
| `public` | `function GetEnumerator(): TStringListEnumerator;` | *(L283)* |
| `public` | `procedure CustomSort(ACompare: TStringListSortCompare);` | *(L284)* |
| `public` | `procedure Sort();` | Sort by the list's own comparison (CaseSensitive).  Setting Sorted to True sorts the entries already there, as does changing CaseSensitive on a sorted list -- the FPC / Delphi behaviour. *(L288)* |
| `public` | `function GetCommaText(): string;` | *(L289)* |
| `public` | `procedure SetCommaText(const S: string);` | *(L290)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure SplitIntoList(const S: string; ASep: Int; AList: TStringList);` | `SplitIntoList('...', 0, AAList);` | AList given the ASep-separated parts of S (ASep is a byte value). *(L302)* |
| `procedure SplitLinesIntoList(const S: string; AList: TStringList);` | `SplitLinesIntoList('...', AAList);` | AList given the lines of S; a line ends at LF, CR LF or a lone CR. *(L304)* |

---

## Unit `ClassicPascalTypes`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 34 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `ClassicPascalTypes.pas`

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `CLI.Args.pas`
- **Uses**: `Classes`

> CLI.Args - Structured command-line argument parser supporting flags, key=val, short options, subcommands, and usage formatting.

### Cây kế thừa Class
```text
TObject
  `-- TArgParser
```

#### record `TArgSpec` *(line 12)*

```pascal
  TArgSpec = record
    public LongName: string;
    public ShortName: string;
    public ExpectsValue: Boolean;
    public HelpText: string;
    public DefaultValue: string;
  end;
```

#### class `TArgParser` *(line 20)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `HelpRequested` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function FindSpecByLong(const ALong: string): Int;` | *(L30)* |
| `private` | `function FindSpecByShort(const AShort: string): Int;` | *(L31)* |
| `private` | `procedure SetOpt(const AName: string; const AVal: string);` | *(L32)* |
| `private` | `procedure SetFlag(const AName: string);` | *(L33)* |
| `public` | `constructor Create(const AProgramName: string = <default>; const ADesc: string = <default>);` | *(L35)* |
| `public` | `procedure Destroy(); override;` | *(L36)* |
| `public` | `procedure AddFlag(const ALongName: string; const AShortName: string; const AHelpText: string);` | *(L37)* |
| `public` | `procedure AddOption(const ALongName: string; const AShortName: string; const AHelpText: string; const ADefaultValue: string = <default>);` | *(L38)* |
| `public` | `procedure ParseStrings(AArgs: TStringList);` | *(L40)* |
| `public` | `procedure ParseProcessArgs();` | *(L41)* |
| `public` | `function HasFlag(const AName: string): Boolean;` | *(L42)* |
| `public` | `function GetOption(const AName: string; const ADefault: string = <default>): string;` | *(L43)* |
| `public` | `function GetIntOption(const AName: string; ADefault: Int64 = <default>): Int64;` | *(L44)* |
| `public` | `function PositionalCount(): Int;` | *(L45)* |
| `public` | `function Positional(AIndex: Int): string;` | *(L46)* |
| `public` | `function Subcommand(): string;` | *(L47)* |
| `public` | `function FormatHelp(): string;` | *(L48)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6 | **Source**: `Compression.Checksums.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Crc32(const AData: string): UInt32;` | `Res := Crc32('...');` | CRC-32 (ISO-HDLC, reflected polynomial $EDB88320) of AData. *(L29)* |
| `function Crc32Update(ACrc: UInt32; const AData: string): UInt32;` | `Res := Crc32Update(0, '...');` | Continues the CRC-32 ACrc (0 to start) over AData. *(L32)* |
| `function Crc32UpdateBuf(ACrc: UInt32; ABuf: Pointer; ACount: Int): UInt32;` | `Res := Crc32UpdateBuf(0, AABuf, 0);` | Continues the CRC-32 ACrc over ACount bytes at ABuf. *(L35)* |
| `function Adler32(const AData: string): UInt32;` | `Res := Adler32('...');` | Adler-32 (RFC 1950) of AData. *(L38)* |
| `function Adler32Update(AAdler: UInt32; const AData: string): UInt32;` | `Res := Adler32Update(0, '...');` | Continues the Adler-32 AAdler (1 to start) over AData. *(L41)* |
| `function Adler32UpdateBuf(AAdler: UInt32; ABuf: Pointer; ACount: Int): UInt32;` | `Res := Adler32UpdateBuf(0, AABuf, 0);` | Continues the Adler-32 AAdler over ACount bytes at ABuf. *(L44)* |

---

## Unit `Compression.Deflate`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `Compression.Deflate.pas`
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- ECompressionError
```

#### class `ECompressionError` *(line 46)*

> Raised for malformed or unsupported compressed data.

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Deflate(const AData: string; ALevel: Int = <default>): string;` | `Res := Deflate('...', 0);` | Compresses AData as a raw DEFLATE stream.  ALevel is 0 (store) to 9 (smallest); values outside that range are clamped. *(L51)* |
| `function Inflate(const AData: string): string;` | `Res := Inflate('...');` | Decompresses the raw DEFLATE stream AData.  Bytes after the final block are ignored. *(L55)* |
| `function InflateAt(const AData: string; AStart: Int; out AEnd: Int): string;` | `Res := InflateAt('...', 0, OutAEnd);` | Decompresses the raw DEFLATE stream that starts at byte offset AStart of AData (0-based).  AEnd receives the offset of the first byte after the stream's final block, where any following data (a gzip trailer, the next member) begins. *(L61)* |
| `function ZlibCompress(const AData: string; ALevel: Int = <default>): string;` | `Res := ZlibCompress('...', 0);` | Compresses AData as a zlib stream: a two-byte header, raw DEFLATE data and the Adler-32 of AData. *(L65)* |
| `function ZlibDecompress(const AData: string): string;` | `Res := ZlibDecompress('...');` | Decompresses the zlib stream AData, verifying its header and Adler-32. A stream that needs a preset dictionary raises ECompressionError. *(L69)* |

---

## Unit `Compression.Gzip`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4 | **Source**: `Compression.Gzip.pas`
- **Uses**: `Compression.Deflate`

#### record `TGzipHeader` *(line 35)*

> The header fields of a gzip member.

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GzipCompress(const AData: string; ALevel: Int = <default>; const AFileName: string = <default>; AModTime: Int64 = <default>): string;` | `Res := GzipCompress('...', 0, '...', 0);` | A gzip member holding AData, compressed at ALevel (0-9).  AFileName and AModTime (Unix seconds), when given, are recorded in the header. *(L45)* |
| `function GzipDecompress(const AData: string): string;` | `Res := GzipDecompress('...');` | The contents of every member of the gzip data AData, joined. *(L49)* |
| `function GzipDecompress(const AData: string; out AHeader: TGzipHeader): string;` | `Res := GzipDecompress('...', OutAHeader);` | As above; AHeader receives the header of the first member. *(L52)* |
| `function IsGzip(const AData: string): Boolean;` | `Res := IsGzip('...');` | True when AData starts with the gzip magic bytes $1F $8B. *(L55)* |

---

## Unit `Compression.Zip`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 2 | **Vars**: 0 | **Routines**: 1 | **Source**: `Compression.Zip.pas`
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
| Tên | Giá trị | Mô tả |
|---|---|---|
| `ZIP_STORED` | `0` |  |
| `ZIP_DEFLATED` | `8` |  |

#### class `EZipError` *(line 70)*

> A malformed archive, a failed CRC or size check, a missing entry or an unsafe entry name.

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

#### class `EZipUnsupported` *(line 74)*

> A valid archive that uses a feature this unit does not support.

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

#### class `TZipEntry` *(line 78)*

> One entry of an archive, as its central directory describes it.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Name` | `string` | `read` | The entry's path in the archive, '/'-separated; a directory's ends in '/'. *(L94)* |
| `Comment` | `string` | `read` |  |
| `Method` | `Int` | `read` | ZIP_STORED, ZIP_DEFLATED, or another APPNOTE method number. *(L97)* |
| `Flags` | `Int` | `read` | The general-purpose bit flags. *(L99)* |
| `Crc` | `UInt32` | `read` |  |
| `CompressedSize` | `Int64` | `read` |  |
| `UncompressedSize` | `Int64` | `read` |  |
| `ModifiedTime` | `TDateTime` | `read` | Local (MS-DOS) time, to two seconds. *(L104)* |
| `IsDirectory` | `Boolean` | `read` |  |
| `IsEncrypted` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetIsDirectory(): Boolean;` | *(L89)* |
| `private` | `function GetIsEncrypted(): Boolean;` | *(L90)* |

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

#### class `TZipReader` *(line 109)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |
| `Entries` | `TZipEntry` | `read` |  |
| `Comment` | `string` | `read` | The archive comment. *(L145)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function ReadAt(AOffset: Int64; ACount: Int): string;` | *(L117)* |
| `private` | `procedure ReadDirectory();` | *(L118)* |
| `private` | `function GetEntry(AIndex: Int): TZipEntry;` | *(L119)* |
| `private` | `function GetCount(): Int;` | *(L120)* |
| `public` | `constructor Create(const APath: string);` | Opens the archive at APath.  Raises EStreamError when it cannot be opened and EZipError when it is not a zip archive. *(L124)* |
| `public` | `constructor CreateFromBytes(const AData: string);` | Reads an archive held in memory. *(L126)* |
| `public` | `procedure Destroy(); override;` | *(L127)* |
| `public` | `procedure Close();` | Closes the archive file; the entries stay listed but cannot be read. *(L129)* |
| `public` | `function Find(const AName: string): TZipEntry;` | The entry named AName (case-sensitive), or nil. *(L131)* |
| `public` | `function ReadBytes(AEntry: TZipEntry): string; overload;` | The uncompressed contents of AEntry ('' for a directory). *(L133)* |
| `public` | `function ReadBytes(const AName: string): string; overload;` | The contents of the entry named AName; EZipError when there is none. *(L135)* |
| `public` | `procedure ExtractTo(AEntry: TZipEntry; const ATargetDir: string);` | Writes AEntry under ATargetDir at ZipSafePath(ATargetDir, Name), creating folders as needed. *(L138)* |
| `public` | `procedure ExtractAll(const ATargetDir: string);` | Extracts every entry.  Every name is checked before anything is written, so an archive with an unsafe name writes nothing. *(L141)* |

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

#### class `TZipWriter` *(line 148)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ModifiedTime` | `TDateTime` | `read / write` | The time recorded for entries added from now on; the local time when the writer was created. *(L181)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Emit(const ABytes: string);` | *(L157)* |
| `private` | `procedure AddRaw(const AName: string; const AData: string; AMethod: Int; ALevel: Int);` | *(L158)* |
| `public` | `constructor Create(const APath: string);` | Creates (or replaces) the archive file APath. *(L161)* |
| `public` | `constructor CreateInMemory();` | Builds the archive in memory; Bytes returns it after Close. *(L163)* |
| `public` | `procedure Destroy(); override;` | *(L164)* |
| `public` | `procedure AddEntry(const AName: string; const AData: string; AMethod: Int = <default>; ALevel: Int = <default>);` | Adds a file entry holding AData.  AMethod is ZIP_DEFLATED (the default) or ZIP_STORED; ALevel is the deflate level, 1-9. *(L167)* |
| `public` | `procedure AddFile(const AName: string; const ASourcePath: string; AMethod: Int = <default>; ALevel: Int = <default>);` | Adds a file entry holding the contents of the file ASourcePath. *(L170)* |
| `public` | `procedure AddDirectory(const AName: string);` | Adds a directory entry; a trailing '/' is added when missing. *(L173)* |
| `public` | `procedure Close();` | Writes the central directory and closes the output.  Must be called: without it the archive is incomplete. *(L176)* |
| `public` | `function Bytes(): string;` | The finished archive, for one made with CreateInMemory. *(L178)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ZipSafePath(const ATargetDir: string; const AEntryName: string): string;` | `Res := ZipSafePath('...', '...');` | The path under ATargetDir that the entry name AEntryName extracts to. Raises EZipError for a name that could reach outside ATargetDir or is unusable: empty, absolute ('/x', 'C:x'), containing a '..' segment or a NUL byte.  '\' is treated as a separator, as archives made on Windows sometimes use it; '.' and empty segments are dropped. *(L189)* |

---

## Unit `Config.Env`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `Config.Env.pas`
- **Uses**: `Classes`
- **External Libs**: `kernel32`

> Config.Env - Process environment variables (Win32 UTF-16) and .env file loader/writer.

### Cây kế thừa Class
```text
TObject
  `-- TEnvConfig
```

#### class `TEnvConfig` *(line 12)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function IndexOfKey(const AKey: string): Int;` | *(L16)* |
| `public` | `constructor Create();` | *(L18)* |
| `public` | `procedure Destroy(); override;` | *(L19)* |
| `public` | `procedure Clear();` | *(L20)* |
| `public` | `function LoadFromText(const AText: string): Int;` | *(L21)* |
| `public` | `function LoadFromFile(const APath: string): Boolean;` | *(L22)* |
| `public` | `function SaveToFile(const APath: string): Boolean;` | *(L23)* |
| `public` | `function HasKey(const AKey: string): Boolean;` | *(L24)* |
| `public` | `function Get(const AKey: string; const ADefault: string = <default>): string;` | *(L25)* |
| `public` | `procedure SetValue(const AKey: string; const AValue: string);` | *(L26)* |
| `public` | `procedure Remove(const AKey: string);` | *(L27)* |
| `public` | `function Count(): Int;` | *(L28)* |
| `public` | `function KeyAt(AIndex: Int): string;` | *(L29)* |
| `public` | `function ValueAt(AIndex: Int): string;` | *(L30)* |
| `public` | `procedure ApplyToProcess(AOverwrite: Boolean = <default>);` | *(L31)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GetEnvVar(const AName: string; const ADefault: string = <default>): string;` | `Res := GetEnvVar('...', '...');` | *(L34)* |
| `function SetEnvVar(const AName: string; const AValue: string): Boolean;` | `Res := SetEnvVar('...', '...');` | *(L35)* |

---

## Unit `Config.Ini`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Config.Ini.pas`
- **Uses**: `Classes`

> Config.Ini - Section-aware INI file parser and writer preserving spaces after '='.

### Cây kế thừa Class
```text
TObject
  `-- TIniSection
TObject
  `-- TIniFile
```

#### class `TIniSection` *(line 12)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const AName: string);` | *(L17)* |
| `public` | `procedure Destroy(); override;` | *(L18)* |
| `public` | `function IndexOfKey(const AKey: string): Int;` | *(L19)* |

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

#### class `TIniFile` *(line 22)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `FilePath` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function FindSection(const ASection: string): TIniSection;` | *(L26)* |
| `private` | `function EnsureSection(const ASection: string): TIniSection;` | *(L27)* |
| `public` | `constructor Create(const AFilePath: string = <default>);` | *(L29)* |
| `public` | `procedure Destroy(); override;` | *(L30)* |
| `public` | `procedure Clear();` | *(L31)* |
| `public` | `procedure LoadFromText(const AText: string);` | *(L32)* |
| `public` | `function LoadFromFile(const APath: string = <default>): Boolean;` | *(L33)* |
| `public` | `function ToText(): string;` | *(L34)* |
| `public` | `function SaveToFile(const APath: string = <default>): Boolean;` | *(L35)* |
| `public` | `function SectionExists(const ASection: string): Boolean;` | *(L37)* |
| `public` | `function ValueExists(const ASection: string; const AKey: string): Boolean;` | *(L38)* |
| `public` | `function ReadString(const ASection: string; const AKey: string; const ADefault: string = <default>): string;` | *(L39)* |
| `public` | `procedure WriteString(const ASection: string; const AKey: string; const AValue: string);` | *(L41)* |
| `public` | `function ReadInt(const ASection: string; const AKey: string; ADefault: Int64 = <default>): Int64;` | *(L42)* |
| `public` | `procedure WriteInt(const ASection: string; const AKey: string; AValue: Int64);` | *(L43)* |
| `public` | `function ReadBool(const ASection: string; const AKey: string; ADefault: Boolean = <default>): Boolean;` | *(L44)* |
| `public` | `procedure WriteBool(const ASection: string; const AKey: string; AValue: Boolean);` | *(L46)* |
| `public` | `procedure ReadSection(const ASection: string; ADest: TStringList);` | *(L47)* |
| `public` | `procedure ReadSectionValues(const ASection: string; ADest: TStringList);` | *(L48)* |
| `public` | `procedure ReadSections(ADest: TStringList);` | *(L49)* |
| `public` | `procedure DeleteKey(const ASection: string; const AKey: string);` | *(L50)* |
| `public` | `procedure EraseSection(const ASection: string);` | *(L51)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Contnrs.pas`
- **Uses**: `runtime.arc`

### Cây kế thừa Class
```text
TObject
  `-- TObjectListEnumerator
TObject
  `-- TObjectList
```

#### class `TObjectListEnumerator` *(line 26)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Current` | `Pointer` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AList: TObjectList);` | *(L29)* |
| `public` | `function MoveNext(): Boolean;` | *(L30)* |
| `public` | `function GetCurrent(): Pointer;` | *(L31)* |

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

#### class `TObjectList` *(line 39)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |
| `Items` | `Pointer` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L44)* |
| `public` | `constructor Create(AOwnsObjects: Boolean);` | *(L45)* |
| `public` | `procedure Destroy(); override;` | *(L46)* |
| `public` | `function Add(AObject: Pointer): Int;` | *(L47)* |
| `public` | `procedure Insert(AIndex: Int; AObject: Pointer);` | Insert AObject at AIndex (0..Count), moving the objects from AIndex up by one; AIndex = Count appends *(L50)* |
| `public` | `function Get(AIndex: Int): Pointer;` | *(L51)* |
| `public` | `procedure Put(AIndex: Int; AObject: Pointer);` | *(L52)* |
| `public` | `function IndexOf(AObject: Pointer): Int;` | *(L53)* |
| `public` | `procedure Delete(AIndex: Int);` | *(L54)* |
| `public` | `function Remove(AObject: Pointer): Int;` | *(L55)* |
| `public` | `function Extract(AObject: Pointer): Pointer;` | *(L56)* |
| `public` | `procedure Clear();` | *(L57)* |
| `public` | `function GetEnumerator(): TObjectListEnumerator;` | *(L58)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Data.Binary.pas`
- **Uses**: `SysUtils`

> Data.Binary - Endian-aware binary buffer writer and reader (little/big endian, varint, strings).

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

#### class `EBinaryReadError` *(line 14)*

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

#### class `TBinaryWriter` *(line 16)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Size` | `Int` | `read` |  |
| `Endian` | `TEndianness` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure EnsureCap(AExtra: Int);` | *(L22)* |
| `private` | `procedure SetEndian(AValue: TEndianness);` | *(L23)* |
| `public` | `constructor Create(AEndian: TEndianness = <default>; AInitialCap: Int = <default>);` | *(L25)* |
| `public` | `procedure Destroy(); override;` | *(L26)* |
| `public` | `procedure Clear();` | *(L27)* |
| `public` | `procedure WriteUInt8(AValue: UInt8);` | *(L28)* |
| `public` | `procedure WriteUInt16(AValue: UInt16);` | *(L29)* |
| `public` | `procedure WriteInt16(AValue: Int16);` | *(L30)* |
| `public` | `procedure WriteUInt32(AValue: UInt32);` | *(L31)* |
| `public` | `procedure WriteInt32(AValue: Int32);` | *(L32)* |
| `public` | `procedure WriteUInt64(AValue: UInt64);` | *(L33)* |
| `public` | `procedure WriteInt64(AValue: Int64);` | *(L34)* |
| `public` | `procedure WriteFloat32(AValue: Float32);` | *(L35)* |
| `public` | `procedure WriteFloat64(AValue: Float64);` | *(L36)* |
| `public` | `procedure WriteVarUInt(AValue: UInt64);` | *(L37)* |
| `public` | `procedure WriteBytes(const ABytes: array of UInt8);` | *(L38)* |
| `public` | `procedure WriteRawString(const S: string);` | *(L39)* |
| `public` | `procedure WriteLengthString(const S: string);` | *(L40)* |
| `public` | `function ToBytes(): TBinaryBytes;` | *(L41)* |
| `public` | `function ToString(): string;` | *(L42)* |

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

#### class `TBinaryReader` *(line 48)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Position` | `Int` | `read` |  |
| `Remaining` | `Int` | `read` |  |
| `Endian` | `TEndianness` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function Remain(): Int;` | *(L53)* |
| `private` | `procedure Require(ANeed: Int);` | *(L54)* |
| `public` | `constructor Create(const ABytes: array of UInt8; AEndian: TEndianness = <default>);` | *(L56)* |
| `public` | `constructor CreateFromString(const AData: string; AEndian: TEndianness = <default>);` | *(L57)* |
| `public` | `procedure Destroy(); override;` | *(L58)* |
| `public` | `procedure Reset();` | *(L59)* |
| `public` | `procedure Seek(APos: Int);` | *(L60)* |
| `public` | `function Eof(): Boolean;` | *(L61)* |
| `public` | `function ReadUInt8(): UInt8;` | *(L62)* |
| `public` | `function ReadUInt16(): UInt16;` | *(L63)* |
| `public` | `function ReadInt16(): Int16;` | *(L64)* |
| `public` | `function ReadUInt32(): UInt32;` | *(L65)* |
| `public` | `function ReadInt32(): Int32;` | *(L66)* |
| `public` | `function ReadUInt64(): UInt64;` | *(L67)* |
| `public` | `function ReadInt64(): Int64;` | *(L68)* |
| `public` | `function ReadFloat32(): Float32;` | *(L69)* |
| `public` | `function ReadFloat64(): Float64;` | *(L70)* |
| `public` | `function ReadVarUInt(): UInt64;` | *(L71)* |
| `public` | `function ReadBytes(ACount: Int): TBinaryBytes;` | *(L72)* |
| `public` | `function ReadLengthString(): string;` | *(L73)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4 | **Source**: `Data.Csv.pas`
- **Uses**: `SysUtils,StrUtils,Streams`

> Blaise - An Object Pascal Compiler (Windows x86-64 SDK) Data.Csv: RFC 4180 CSV parser & writer supporting UTF-8 BOM, custom delimiters, quoted fields with embedded newlines, and doubled "" quotes.

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TCsvRow = array of string;
  TCsvTable = array of array of string;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ParseCsv(const AText: string; const ADelimiter: string = <default>): TCsvTable;` | `Res := ParseCsv('...', '...');` | *(L17)* |
| `function ParseCsvFile(const APath: string; const ADelimiter: string = <default>): TCsvTable;` | `Res := ParseCsvFile('...', '...');` | *(L18)* |
| `function FormatCsv(const ATable: TCsvTable; const ADelimiter: string = <default>; AIncludeBom: Boolean = <default>): string;` | `Res := FormatCsv(AATable, '...', True);` | *(L19)* |
| `procedure WriteCsvFile(const APath: string; const ATable: TCsvTable; const ADelimiter: string = <default>; AIncludeBom: Boolean = <default>);` | `WriteCsvFile('...', AATable, '...', True);` | *(L21)* |

---

## Unit `Data.Sqlite`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 4 | **Vars**: 0 | **Routines**: 2 | **Source**: `Data.Sqlite.pas`
- **Uses**: `SysUtils`
- **External Libs**: `kernel32`

> Blaise - An Object Pascal Compiler (Windows x86-64 SDK) Data.Sqlite: Lightweight SQLite3 wrapper lazy-loading sqlite3.dll with zero static link dependency when sqlite3.dll is unused.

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
| Tên | Giá trị | Mô tả |
|---|---|---|
| `SQLITE_OK` | `0` |  |
| `SQLITE_ROW` | `100` |  |
| `SQLITE_DONE` | `101` |  |
| `SQLITE_NULL` | `5` |  |

#### class `ESqliteError` *(line 20)*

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

#### class `TSqliteStmt` *(line 22)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(ADb: Pointer; AStmt: Pointer);` | *(L27)* |
| `public` | `procedure Destroy(); override;` | *(L28)* |
| `public` | `procedure FinalizeStmt();` | *(L29)* |
| `public` | `procedure Reset();` | *(L30)* |
| `public` | `procedure BindInt64(AParam1Based: Int32; AVal: Int64);` | *(L31)* |
| `public` | `procedure BindDouble(AParam1Based: Int32; AVal: Float64);` | *(L32)* |
| `public` | `procedure BindText(AParam1Based: Int32; const AVal: string);` | *(L33)* |
| `public` | `procedure BindNull(AParam1Based: Int32);` | *(L34)* |
| `public` | `function Step(): Boolean;` | Returns True when a row is ready (SQLITE_ROW), False on SQLITE_DONE. *(L36)* |
| `public` | `function ColumnCount(): Int32;` | *(L37)* |
| `public` | `function ColumnName(ACol0: Int32): string;` | *(L38)* |
| `public` | `function ColumnIsNull(ACol0: Int32): Boolean;` | *(L39)* |
| `public` | `function ColumnInt64(ACol0: Int32): Int64;` | *(L40)* |
| `public` | `function ColumnDouble(ACol0: Int32): Float64;` | *(L41)* |
| `public` | `function ColumnText(ACol0: Int32): string;` | *(L42)* |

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

#### class `TSqliteDb` *(line 45)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L49)* |
| `public` | `procedure Destroy(); override;` | *(L50)* |
| `public` | `procedure Open(const APath: string);` | *(L51)* |
| `public` | `procedure Close();` | *(L52)* |
| `public` | `procedure Exec(const ASql: string);` | *(L53)* |
| `public` | `function Prepare(const ASql: string): TSqliteStmt;` | *(L54)* |
| `public` | `procedure BeginTransaction();` | *(L55)* |
| `public` | `procedure Commit();` | *(L56)* |
| `public` | `procedure Rollback();` | *(L57)* |
| `public` | `function LastInsertRowId(): Int64;` | *(L58)* |
| `public` | `function Changes(): Int32;` | *(L59)* |
| `public` | `function IsOpen(): Boolean;` | *(L60)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function IsSqliteAvailable(): Boolean;` | `Res := IsSqliteAvailable();` | *(L63)* |
| `function SqliteVersion(): string;` | `Res := SqliteVersion();` | *(L64)* |

---

## Unit `DateUtils`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 7 | **Consts**: 0 | **Vars**: 0 | **Routines**: 40 | **Source**: `DateUtils.pas`
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- EDateTimeError
```

#### class `EDateTimeError` *(line 32)*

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

#### record `TTimeZoneOffset` *(line 38)*

```pascal
  TTimeZoneOffset = record
    public TotalSeconds: Int;
    public function Hours(): Int;
    public function Minutes(): Int;
    public function ToString(): string;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Hours(): Int;` | *(L40)* |
| `public` | `function Minutes(): Int;` | *(L41)* |
| `public` | `function ToString(): string;` | '+05:30', '-08:00', 'Z' *(L42)* |

#### record `TDate` *(line 49)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function DayOfWeek(): Int;` | 1=Monday .. 7=Sunday (ISO 8601) *(L53)* |
| `public` | `function IsLeapYear(): Boolean;` | *(L54)* |
| `public` | `function DaysInMonth(): Int;` | *(L55)* |
| `public` | `function ToString(): string;` | 'YYYY-MM-DD' *(L56)* |

#### record `TTime` *(line 63)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function ToString(): string;` | 'HH:MM:SS' *(L68)* |
| `public` | `function ToStringNano(): string;` | 'HH:MM:SS.nnnnnnnnn' *(L69)* |

#### record `TDateTime` *(line 76)*

```pascal
  TDateTime = record
    public Date: TDate;
    public Time: TTime;
    public function ToString(): string;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function ToString(): string;` | 'YYYY-MM-DDTHH:MM:SS' *(L79)* |

#### record `TDuration` *(line 86)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function TotalSeconds(): Int64;` | *(L88)* |
| `public` | `function TotalMilliseconds(): Int64;` | *(L89)* |
| `public` | `function TotalMinutes(): Int64;` | *(L90)* |
| `public` | `function TotalHours(): Int64;` | *(L91)* |
| `public` | `function TotalDays(): Int64;` | *(L92)* |
| `public` | `function IsNegative(): Boolean;` | *(L93)* |
| `public` | `function Abs(): TDuration;` | *(L94)* |
| `public` | `function ToString(): string;` | ISO 8601: 'PT3H25M10S' *(L95)* |

#### record `TInstant` *(line 102)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function ToUtcDateTime(): TDateTime;` | *(L104)* |
| `public` | `function ToLocalDateTime(Offset: TTimeZoneOffset): TDateTime;` | *(L105)* |
| `public` | `function ToUnixSeconds(): Int64;` | *(L106)* |
| `public` | `function ToUnixMillis(): Int64;` | *(L107)* |
| `public` | `function ToString(): string;` | *(L108)* |
| `public` | `function ToStringOffset(Offset: TTimeZoneOffset): string;` | *(L109)* |
| `public` | `function Subtract(Other: TInstant): TDuration;` | *(L110)* |
| `public` | `function AddDuration(D: TDuration): TInstant;` | *(L111)* |
| `public` | `function SubtractDuration(D: TDuration): TInstant;` | *(L112)* |
| `public` | `function IsAfter(Other: TInstant): Boolean;` | *(L113)* |
| `public` | `function IsBefore(Other: TInstant): Boolean;` | *(L114)* |
| `public` | `function Equals(Other: TInstant): Boolean;` | *(L115)* |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _TimeNow(): Int64; external name '_TimeNow';` | `Res := _TimeNow();` | *(L122)* |
| `function _TimeLocalOffsetSecs(): Int32; external name '_TimeLocalOffsetSecs';` | `Res := _TimeLocalOffsetSecs();` | *(L124)* |
| `procedure _TimeSplit(Nanos: Int64; out Year: Int32; out Month: Int32; out Day: Int32; out Hour: Int32; out Min: Int32; out Sec: Int32; out NSec: Int32); external name '_TimeSplit';` | `_TimeSplit(0, OutYear, OutMonth, OutDay, OutHour, OutMin, OutSec, OutNSec);` | *(L126)* |
| `function _TimeJoin(Year: Int32; Month: Int32; Day: Int32; Hour: Int32; Min: Int32; Sec: Int32; NSec: Int32): Int64; external name '_TimeJoin';` | `Res := _TimeJoin(0, 0, 0, 0, 0, 0, 0);` | *(L130)* |
| `function _TimeIsLeapYear(Year: Int32): Int32; external name '_TimeIsLeapYear';` | `Res := _TimeIsLeapYear(0);` | *(L133)* |
| `function _TimeDaysInMonth(Year: Int32; Month: Int32): Int32; external name '_TimeDaysInMonth';` | `Res := _TimeDaysInMonth(0, 0);` | *(L135)* |
| `function MakeDate(Year: Int; Month: Int; Day: Int): TDate;` | `Res := MakeDate(0, 0, 0);` | *(L142)* |
| `function MakeTime(Hour: Int; Minute: Int; Second: Int): TTime;` | `Res := MakeTime(0, 0, 0);` | *(L143)* |
| `function MakeTimeNano(Hour: Int; Minute: Int; Second: Int; Nanosecond: Int): TTime;` | `Res := MakeTimeNano(0, 0, 0, 0);` | *(L144)* |
| `function MakeDateTime(ADate: TDate; ATime: TTime): TDateTime;` | `Res := MakeDateTime(AADate, AATime);` | *(L145)* |
| `function MakeDurationSeconds(Seconds: Int64): TDuration;` | `Res := MakeDurationSeconds(0);` | *(L146)* |
| `function MakeDurationMillis(Millis: Int64): TDuration;` | `Res := MakeDurationMillis(0);` | *(L147)* |
| `function MakeDurationNanos(Nanos: Int64): TDuration;` | `Res := MakeDurationNanos(0);` | *(L148)* |
| `function MakeInstantUnix(Seconds: Int64): TInstant;` | `Res := MakeInstantUnix(0);` | *(L149)* |
| `function MakeInstantUnixMillis(Millis: Int64): TInstant;` | `Res := MakeInstantUnixMillis(0);` | *(L150)* |
| `function MakeInstantUtc(ADate: TDate; ATime: TTime): TInstant;` | `Res := MakeInstantUtc(AADate, AATime);` | *(L151)* |
| `function MakeInstantLocal(ADate: TDate; ATime: TTime; Offset: TTimeZoneOffset): TInstant;` | `Res := MakeInstantLocal(AADate, AATime, AOffset);` | *(L152)* |
| `function MakeOffset(Hours: Int; Minutes: Int): TTimeZoneOffset;` | `Res := MakeOffset(0, 0);` | *(L154)* |
| `function InstantNow(): TInstant;` | `Res := InstantNow();` | *(L160)* |
| `function LocalNow(Offset: TTimeZoneOffset): TDateTime;` | `Res := LocalNow(AOffset);` | *(L161)* |
| `function SystemOffset(): TTimeZoneOffset;` | `Res := SystemOffset();` | *(L162)* |
| `function ParseDate(const S: string): TDate;` | `Res := ParseDate('...');` | *(L168)* |
| `function ParseTime(const S: string): TTime;` | `Res := ParseTime('...');` | *(L169)* |
| `function ParseDateTime(const S: string): TDateTime;` | `Res := ParseDateTime('...');` | *(L170)* |
| `function ParseInstant(const S: string): TInstant;` | `Res := ParseInstant('...');` | *(L171)* |
| `function ParseDuration(const S: string): TDuration;` | `Res := ParseDuration('...');` | *(L172)* |
| `function ParseOffset(const S: string): TTimeZoneOffset;` | `Res := ParseOffset('...');` | *(L173)* |
| `function DateAddDays(D: TDate; Days: Int): TDate;` | `Res := DateAddDays(AD, 0);` | *(L179)* |
| `function DateAddMonths(D: TDate; Months: Int): TDate;` | `Res := DateAddMonths(AD, 0);` | *(L180)* |
| `function DateAddYears(D: TDate; Years: Int): TDate;` | `Res := DateAddYears(AD, 0);` | *(L181)* |
| `function DateDiffDays(A: TDate; B: TDate): Int;` | `Res := DateDiffDays(AA, AB);` | *(L182)* |
| `function DateEquals(A: TDate; B: TDate): Boolean;` | `Res := DateEquals(AA, AB);` | *(L188)* |
| `function DateBefore(A: TDate; B: TDate): Boolean;` | `Res := DateBefore(AA, AB);` | *(L189)* |
| `function DateAfter(A: TDate; B: TDate): Boolean;` | `Res := DateAfter(AA, AB);` | *(L190)* |
| `function DurationAdd(A: TDuration; B: TDuration): TDuration;` | `Res := DurationAdd(AA, AB);` | *(L191)* |
| `function DurationSubtract(A: TDuration; B: TDuration): TDuration;` | `Res := DurationSubtract(AA, AB);` | *(L192)* |
| `function DurationNegate(D: TDuration): TDuration;` | `Res := DurationNegate(AD);` | *(L193)* |
| `function IsLeapYear(Year: Int): Boolean;` | `Res := IsLeapYear(0);` | *(L199)* |
| `function DaysInMonth(Year: Int; Month: Int): Int;` | `Res := DaysInMonth(0, 0);` | *(L200)* |
| `function DayOfWeek(D: TDate): Int;` | `Res := DayOfWeek(AD);` | *(L201)* |

---

## Unit `Encoding.Base64`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `Encoding.Base64.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Base64Encode(const S: string): string;` | `Res := Base64Encode('...');` | Encode the raw bytes of S as standard Base64 (with '=' padding). *(L24)* |
| `function Base64Decode(const S: string): string;` | `Res := Base64Decode('...');` | Decode standard Base64 back to raw bytes.  Whitespace in the input is ignored; '=' padding is honoured.  Returns the decoded bytes; on a malformed character the function stops and returns what it decoded so far. *(L29)* |

---

## Unit `Encoding.Hex`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `Encoding.Hex.pas`

> Encoding.Hex - Fast hexadecimal encoding and decoding for bytes and UTF-8 strings.

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  THexBytes = array of Byte;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function BytesToHex(const ABytes: array of UInt8; AUpperCase: Boolean = <default>): string;` | `Res := BytesToHex(0, True);` | Encode byte buffer or raw bytes of a string into lowercase (or uppercase) hex. *(L12)* |
| `function HexToBytes(const AHex: string; out ABytes: THexBytes): Boolean;` | `Res := HexToBytes('...', OutABytes);` | *(L13)* |
| `function HexEncode(const AData: string; AUpperCase: Boolean = <default>): string;` | `Res := HexEncode('...', True);` | *(L14)* |
| `function HexDecode(const AHex: string): string;` | `Res := HexDecode('...');` | *(L15)* |
| `function IsValidHex(const AHex: string): Boolean;` | `Res := IsValidHex('...');` | *(L16)* |

---

## Unit `Encoding.Url`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 4 | **Source**: `Encoding.Url.pas`
- **Uses**: `Classes`

> Encoding.Url - RFC 3986 percent-encoding, form-encoding, and query string helpers.

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function UrlEncode(const AValue: string; AFormPlus: Boolean = <default>): string;` | `Res := UrlEncode('...', True);` | Percent-encode a string (space as %20 unless AFormPlus = True which uses '+'). *(L12)* |
| `function UrlDecode(const AValue: string; AFormPlus: Boolean = <default>): string;` | `Res := UrlDecode('...', True);` | *(L13)* |
| `procedure ParseQueryString(const AQuery: string; ADest: TStringList; AFormPlus: Boolean = <default>);` | `ParseQueryString('...', AADest, True);` | Parse 'a=1&b=hello%20world' into TStringList entries in 'key=value' form. *(L16)* |
| `function BuildQueryString(APairs: TStringList; AFormPlus: Boolean = <default>): string;` | `Res := BuildQueryString(AAPairs, True);` | *(L18)* |

---

## Unit `Encoding.Utf16`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `Encoding.Utf16.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Utf16Decode(AData: Pointer; AUnitCount: Int): string;` | `Res := Utf16Decode(AAData, 0);` | Decode AUnitCount little-endian UTF-16 code units at AData to a UTF-8 string.  Surrogate pairs combine into one code point. *(L29)* |
| `function Utf16Encode(const S: string): string;` | `Res := Utf16Encode('...');` | Encode the UTF-8 string S as little-endian UTF-16; the result holds two bytes per code unit. *(L33)* |

---

## Unit `Functional`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Functional.pas`
- **Uses**: `Generics.Defaults`

### Cây kế thừa Class
```text
IComparer<T>
  `-- TDelegatedComparer<T>
```

#### class `TDelegatedComparer<T>` *(line 53)*

> Adapter: present a TComparison<T> closure as an IComparer<T>.  The comparer holds a strong reference to the closure (and thus its captured environment) for its own lifetime.

- **Kế thừa**: `IComparer<T>`

```pascal
  TDelegatedComparer<T> = class(IComparer<T>)
    private FComparison: TComparison<T>;
    public constructor Create(AComparison: TComparison<T>);
    public function Compare(A: T; B: T): Int32;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AComparison: TComparison<T>);` | *(L57)* |
| `public` | `function Compare(A: T; B: T): Int32;` | *(L58)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 10 | **Consts**: 1 | **Vars**: 0 | **Routines**: 6 | **Source**: `Generics.Collections.pas`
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
| Tên | Giá trị | Mô tả |
|---|---|---|
| `GCHashThreshold` | `16` | Below this size a linear scan beats building a hash table.  Interface visibility because generic bodies are analysed at their instantiation site. *(L369)* |

#### class `TListEnumerator<T>` *(line 26)*

> Generic forward enumerator for TList<T>.  Holds a pointer to the list's backing buffer and the count at the time GetEnumerator was called. MoveNext advances the cursor; Current returns the element at the cursor.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Current` | `T` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AData: ^T; ACount: Int);` | *(L30)* |
| `public` | `function MoveNext(): Boolean;` | *(L31)* |
| `public` | `function GetCurrent(): T;` | *(L32)* |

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

#### class `TList<T>` *(line 36)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |
| `Items` | `T` | `read / write` | Default array property — enables List[i] for read and write. *(L83)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L40)* |
| `public` | `class function From(const AItems: array of T): TList<T>;` | Build a list from a literal, so a fixed sequence reads as one expression instead of a Create plus a run of Add calls: L := TList<string>.From(['alpha', 'beta', 'gamma']); Named From rather than Of because `of` is a reserved word.  Order is preserved and duplicates are kept — a list, unlike TSet.From, holds every occurrence.  The result is an ordinary mutable list. *(L49)* |
| `public` | `procedure Add(Value: T);` | *(L50)* |
| `public` | `function Get(AIndex: Int): T;` | *(L51)* |
| `public` | `procedure SetItem(AIndex: Int; Value: T);` | *(L52)* |
| `public` | `function IndexOf(const Value: T): Int;` | *(L53)* |
| `public` | `procedure Insert(AIndex: Int; Value: T);` | Insert Value before AIndex (0..Count; Count appends). *(L55)* |
| `public` | `procedure AddRange(AItems: TList<T>);` | Append every item of AItems, in order. *(L57)* |
| `public` | `procedure Delete(AIndex: Int);` | *(L58)* |
| `public` | `procedure Clear();` | *(L59)* |
| `public` | `procedure Destroy(); override;` | *(L60)* |
| `public` | `function GetEnumerator(): TListEnumerator<T>;` | *(L61)* |
| `public` | `function Map<R>(F: TFunc<T,R>): TList<R>;` | Eager LINQ-lite operators (docs/anonymous-methods-design.adoc, Phase 10).  Map/Where allocate and return NEW lists the caller owns; the source list is never modified except by Sort. *(L65)* |
| `public` | `function Where(P: TPredicate<T>): TList<T>;` | *(L66)* |
| `public` | `function Reduce<R>(AInit: R; F: TFunc2<R,T,R>): R;` | *(L67)* |
| `public` | `procedure ForEach(A: TAction<T>);` | *(L68)* |
| `public` | `function Any(P: TPredicate<T>): Boolean;` | *(L69)* |
| `public` | `function All(P: TPredicate<T>): Boolean;` | *(L70)* |
| `public` | `function Find(P: TPredicate<T>; out AValue: T): Boolean;` | *(L71)* |
| `public` | `procedure Sort(C: TComparison<T>);` | In-place STABLE sort (straight insertion) ordered by the three-way comparison closure; BinarySearch requires the list already sorted by the same comparison. *(L75)* |
| `public` | `function BinarySearch(AItem: T; C: TComparison<T>; out AIndex: Int): Boolean;` | *(L76)* |
| `public` | `function IsEmpty(): Boolean;` | True when the container holds nothing.  Clearer at a call site than `Count = 0`, and the guard the raising accessors expect you to use. *(L80)* |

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

#### class `TStack<T>` *(line 88)*

> Generic LIFO stack backed by a dynamic array.  Push/Pop/Peek operate on the top of the stack; Count reflects the number of items currently held.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L92)* |
| `public` | `procedure Push(Value: T);` | *(L93)* |
| `public` | `function Pop(): T;` | *(L94)* |
| `public` | `function Peek(): T;` | *(L95)* |
| `public` | `procedure Clear();` | *(L96)* |
| `public` | `procedure Destroy(); override;` | *(L97)* |
| `public` | `function IsEmpty(): Boolean;` | True when the container holds nothing.  Clearer at a call site than `Count = 0`, and the guard the raising accessors expect you to use. *(L100)* |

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

#### class `TQueue<T>` *(line 107)*

> Generic FIFO queue backed by a dynamic circular-buffer array. Enqueue appends to the tail; Dequeue removes from the head. The buffer doubles when full, preserving insertion order.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L113)* |
| `public` | `procedure ReleaseElements();` | *(L114)* |
| `public` | `procedure Enqueue(Value: T);` | *(L115)* |
| `public` | `function Dequeue(): T;` | *(L116)* |
| `public` | `function Peek(): T;` | *(L117)* |
| `public` | `procedure Clear();` | *(L118)* |
| `public` | `procedure Destroy(); override;` | *(L119)* |
| `public` | `function IsEmpty(): Boolean;` | True when the container holds nothing.  Clearer at a call site than `Count = 0`, and the guard the raising accessors expect you to use. *(L122)* |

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

#### class `TSet<T>` *(line 130)*

> Generic unordered set backed by a dynamic array.  Membership tests use a hash index once the set is large enough (see GCHashOf); small sets keep the linear scan.  Include adds an element only if not already present; Exclude removes it.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L136)* |
| `public` | `procedure HashInvalidate();` | *(L137)* |
| `public` | `procedure HashInsertIdx(AIdx: Int);` | *(L138)* |
| `public` | `procedure HashRebuild();` | *(L139)* |
| `public` | `function IndexOf(const Value: T): Int;` | *(L140)* |
| `public` | `procedure Include(Value: T);` | *(L141)* |
| `public` | `procedure Exclude(Value: T);` | *(L142)* |
| `public` | `function Contains(const Value: T): Boolean;` | *(L143)* |
| `public` | `procedure Clear();` | *(L144)* |
| `public` | `procedure Destroy(); override;` | *(L145)* |
| `public` | `class function From(const AItems: array of T): TSet<T>;` | Build a set from a literal list, so a fixed membership test reads as one expression instead of a Create plus a run of Include calls: if TSet<string>.From(['LINUX', 'FREEBSD']).Contains(U) then ... Named From rather than Of because `of` is a reserved word.  Unlike Java's Set.of() the result is an ordinary mutable set, not a frozen view; it is ARC-managed like any other object, so a temporary in an expression is released at scope exit. Repeats in the literal are folded, per set semantics.  Building the set costs one pass over the literal, so hoist it into a constant-like variable if the same membership test runs in a loop. *(L159)* |
| `public` | `function IsEmpty(): Boolean;` | True when the container holds nothing.  Clearer at a call site than `Count = 0`, and the guard the raising accessors expect you to use. *(L162)* |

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

#### class `TDictionary<K,V>` *(line 193)*

> Generic dictionary backed by two parallel arrays (insertion-ordered storage).  Key lookup uses an open-addressing hash index once the dictionary is large enough; small dictionaries keep the linear scan. Key equality uses the '=' operator on the monomorphized type (content equality for string keys); hashing dispatches through the GCHashOf overloads, so a key type needs a matching GCHashOf to instantiate. The writers maintain the index, so a lookup never writes: any number of threads may read one concurrently while none writes to it (as TOrderedDictionary and TSet).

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |
| `Items` | `V` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L206)* |
| `public` | `procedure Compact();` | *(L207)* |
| `public` | `function IsDead(AIdx: Int): Boolean;` | *(L208)* |
| `public` | `procedure HashInvalidate();` | *(L209)* |
| `public` | `procedure HashInsertIdx(AIdx: Int);` | *(L210)* |
| `public` | `procedure HashRemoveIdx(AIdx: Int);` | *(L211)* |
| `public` | `procedure HashRebuild();` | *(L212)* |
| `public` | `function FindKey(const Key: K): Int;` | *(L213)* |
| `public` | `procedure ReleaseEntries();` | *(L214)* |
| `public` | `class function From(const AKeys: array of K; const AValues: array of V): TDictionary<K,V>;` | Build a map from two PARALLEL literals -- keys and values positionally paired: D := TDictionary<string, Integer>.From(['one', 'two'], [1, 2]); Two arrays rather than one list of pairs because Blaise has no tuple literal; this keeps both sides fully typed (K and V checked independently) with no boxing. A repeated key is an overwrite, so the LAST value wins -- SetItem semantics, not two entries under one key.  If the arrays differ in length, pairing stops at the shorter one rather than raising: a ragged literal is a plausible thing to write deliberately, unlike indexing off the end of a container, so it is treated as "pair what lines up". Named From rather than Of because `of` is a reserved word. *(L230)* |
| `public` | `procedure Add(Key: K; Value: V);` | *(L232)* |
| `public` | `function GetItem(const Key: K): V;` | *(L233)* |
| `public` | `procedure SetItem(Key: K; Value: V);` | *(L234)* |
| `public` | `function TryGetValue(const Key: K; var Value: V): Boolean;` | *(L235)* |
| `public` | `function ContainsKey(const Key: K): Boolean;` | *(L236)* |
| `public` | `procedure Remove(const Key: K);` | *(L237)* |
| `public` | `procedure Clear();` | Drop all entries; keeps the allocated capacity for reuse. *(L239)* |
| `public` | `function GetCount(): Int;` | *(L240)* |
| `public` | `function Keys(): TList<K>;` | The keys, and the values in the same order, as new lists in insertion order (Remove keeps the order of the rest).  The caller owns them. *(L243)* |
| `public` | `function Values(): TList<V>;` | *(L244)* |
| `public` | `procedure Destroy(); override;` | *(L245)* |
| `public` | `function IsEmpty(): Boolean;` | True when the container holds nothing.  Clearer at a call site than `Count = 0`, and the guard the raising accessors expect you to use. *(L248)* |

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

#### class `TOrderedDictionary<K,V>` *(line 258)*

> Generic insertion-ordered map.  Entries are stored in the order they were first added; iteration and indexed access preserve that order.  Like TDictionary it uses linear-scan equality, so it is suitable for small maps where insertion order matters (e.g. preserving configuration file order, deterministic output).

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |
| `Items` | `V` | `read / write` |  |
| `Keys` | `K` | `read` |  |
| `Values` | `V` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L265)* |
| `public` | `procedure HashInvalidate();` | *(L266)* |
| `public` | `procedure HashInsertIdx(AIdx: Int);` | *(L267)* |
| `public` | `procedure HashRebuild();` | *(L268)* |
| `public` | `function FindKey(const Key: K): Int;` | *(L269)* |
| `public` | `procedure ReleaseEntries();` | *(L270)* |
| `public` | `class function From(const AKeys: array of K; const AValues: array of V): TOrderedDictionary<K,V>;` | Build a map from two PARALLEL literals -- keys and values positionally paired: D := TOrderedDictionary<string, Integer>.From(['one', 'two'], [1, 2]); Two arrays rather than one list of pairs because Blaise has no tuple literal; this keeps both sides fully typed (K and V checked independently) with no boxing. A repeated key is an overwrite, so the LAST value wins -- SetItem semantics, not two entries under one key.  If the arrays differ in length, pairing stops at the shorter one rather than raising: a ragged literal is a plausible thing to write deliberately, unlike indexing off the end of a container, so it is treated as "pair what lines up". Insertion order is preserved (that is this type's whole point), so the resulting iteration order is the literal's order. Named From rather than Of because `of` is a reserved word. *(L288)* |
| `public` | `procedure Add(Key: K; Value: V);` | *(L290)* |
| `public` | `function GetItem(const Key: K): V;` | *(L291)* |
| `public` | `procedure SetItem(Key: K; Value: V);` | *(L292)* |
| `public` | `function TryGetValue(const Key: K; var Value: V): Boolean;` | *(L293)* |
| `public` | `function ContainsKey(const Key: K): Boolean;` | *(L294)* |
| `public` | `procedure Remove(const Key: K);` | *(L295)* |
| `public` | `function GetKey(AIndex: Int): K;` | *(L296)* |
| `public` | `function GetValue(AIndex: Int): V;` | *(L297)* |
| `public` | `function GetCount(): Int;` | *(L298)* |
| `public` | `procedure Destroy(); override;` | *(L299)* |
| `public` | `function IsEmpty(): Boolean;` | True when the container holds nothing.  Clearer at a call site than `Count = 0`, and the guard the raising accessors expect you to use. *(L302)* |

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

#### class `THashSet<T>` *(line 310)*

> Hash set backed by TDictionary<T, Byte> with O(1) lookup above threshold.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure EnsureMap();` | *(L312)* |
| `public` | `constructor Create();` | *(L313)* |
| `public` | `procedure Destroy(); override;` | *(L314)* |
| `public` | `function Add(Value: T): Boolean;` | *(L315)* |
| `public` | `function Remove(const Value: T): Boolean;` | *(L316)* |
| `public` | `function Contains(const Value: T): Boolean;` | *(L317)* |
| `public` | `procedure Clear();` | *(L318)* |
| `public` | `function GetCount(): Int;` | *(L319)* |
| `public` | `function IsEmpty(): Boolean;` | *(L320)* |
| `public` | `function ToList(): TList<T>;` | *(L321)* |
| `public` | `procedure UnionWith(AOther: THashSet<T>);` | *(L322)* |
| `public` | `procedure IntersectWith(AOther: THashSet<T>);` | *(L323)* |
| `public` | `procedure ExceptWith(AOther: THashSet<T>);` | *(L324)* |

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

#### class `TPriorityQueue<T>` *(line 329)*

> Binary min-heap priority queue ordered by TComparison<T>.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Count` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `procedure Grow();` | *(L334)* |
| `public` | `procedure SiftUp(AIdx: Int);` | *(L335)* |
| `public` | `procedure SiftDown(AIdx: Int);` | *(L336)* |
| `public` | `constructor Create(ACompare: TComparison<T>);` | *(L337)* |
| `public` | `procedure Destroy(); override;` | *(L338)* |
| `public` | `procedure Push(Value: T);` | *(L339)* |
| `public` | `function Pop(): T;` | *(L340)* |
| `public` | `function Peek(): T;` | *(L341)* |
| `public` | `procedure Clear();` | *(L342)* |
| `public` | `function IsEmpty(): Boolean;` | *(L343)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GCHashOf(const AValue: string): Int32;` | `Res := GCHashOf('...');` | Key hashing for the generic containers.  Monomorphisation resolves GCHashOf(Key) against these overloads per instantiation, so each key type gets a content-appropriate hash: strings hash their bytes (matching the content semantics of '=' on strings), integers and pointers mix their value.  Instantiating a keyed container with a type that has no matching overload is a compile-time error — add an overload here for new key types. `const`: a hash only READS its key.  By value, the callee retains on entry and releases at exit — on a refcount-0 transient key (a fresh concat handed straight to a lookup) that pair is AddRef(0->1)/Release(1->0) = FREE, and the caller's still-owned string dies under it.  The value-typed overloads carry no ARC and need no `const`. *(L358)* |
| `function GCHashOf(AValue: Int32): Int32;` | `Res := GCHashOf(0);` | *(L359)* |
| `function GCHashOf(AValue: Int64): Int32;` | `Res := GCHashOf(0);` | *(L360)* |
| `function GCHashOf(AValue: Pointer): Int32;` | `Res := GCHashOf(AAValue);` | *(L361)* |
| `function GCHashOf(AValue: Boolean): Int32;` | `Res := GCHashOf(True);` | *(L362)* |
| `function GCHashOf(AValue: Float64): Int32;` | `Res := GCHashOf(1.0);` | *(L363)* |

---

## Unit `Generics.Defaults`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Generics.Defaults.pas`

### Cây kế thừa Class
```text
TObject
  `-- TIntegerEqualityComparer
TObject
  `-- TIntegerComparer
```

#### interface `IEqualityComparer<T>`

#### interface `IComparer<T>`

#### class `TIntegerEqualityComparer` *(line 34)*

> Concrete equality comparer for Integer

- **Kế thừa**: `TObject`

```pascal
  TIntegerEqualityComparer = class
    public function Equals(A: Int32; B: Int32): Boolean;
    public function GetHashCode(Value: Int32): Int32;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Equals(A: Int32; B: Int32): Boolean;` | *(L35)* |
| `public` | `function GetHashCode(Value: Int32): Int32;` | *(L36)* |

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

#### class `TIntegerComparer` *(line 40)*

> Concrete ordering comparer for Integer

- **Kế thừa**: `TObject`

```pascal
  TIntegerComparer = class
    public function Compare(A: Int32; B: Int32): Int32;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Compare(A: Int32; B: Int32): Int32;` | *(L41)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 26 | **Source**: `IO.Files.pas`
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

#### class `EDirectoryNotFound` *(line 83)*

> Raised by FindFiles when its root is not an existing directory.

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

#### class `EFileSystemError` *(line 92)*

> Raised when a file-system operation fails.  OsError is the errno value (2 ENOENT, 13 EACCES, 17 EEXIST, 18 EXDEV, ...); Path is the path the failing call was given.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Path` | `string` | `read` |  |
| `OsError` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const AOperation: string; const APath: string; AOsError: Int);` | *(L97)* |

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

#### record `TDirEntry` *(line 107)*

> One entry of a ListDirectory result.  Kind, Size, ModifiedMillis and Permissions describe the entry ITSELF: a symbolic link reports fkSymlink and the link's own size and time (call GetFileKind(Path, True) for what it points at).  Size is the byte count of a file and the file system's figure for anything else.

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function FindFiles(const ARoot: string; const APattern: string): TList<String>;` | `Res := FindFiles('...', '...');` | The regular files under ARoot whose name matches the glob APattern (see MatchGlob).  Caller owns the list. *(L117)* |
| `function FindFiles(const ARoot: string; AMatch: TPredicate<String>): TList<String>;` | `Res := FindFiles('...', AAMatch);` | The regular files under ARoot whose path satisfies AMatch.  Caller owns the list. *(L121)* |
| `function MatchGlob(const AName: string; const APattern: string): Boolean;` | `Res := MatchGlob('...', '...');` | True when AName matches the glob APattern: '*' matches any run of characters (including none), '?' exactly one, anything else itself. Case-sensitive, as Unix file names are.  No '[...]' classes and no '**': FindFiles is already recursive, and a predicate covers the rest. *(L127)* |
| `function GetFileKind(const APath: string; AFollowLinks: Boolean = <default>): TFileKind;` | `Res := GetFileKind('...', True);` | What APath names.  AFollowLinks = True (the default) describes the target of a symbolic link, and fkNone for a dangling link; False describes the link itself (fkSymlink). *(L134)* |
| `function FileSize(const APath: string): Int64;` | `Res := FileSize('...');` | The size in bytes of the regular file APath (following links), from its metadata, without reading it.  -1 when APath is missing or not a regular file. *(L139)* |
| `function GetModifiedMillis(const APath: string): Int64;` | `Res := GetModifiedMillis('...');` | The modification time of APath (following links) in milliseconds since the Unix epoch, or -1 when it is missing. *(L143)* |
| `function GetModified(const APath: string): TInstant;` | `Res := GetModified('...');` | The modification time of APath (following links) at full precision. Raises EFileSystemError when it is missing. *(L147)* |
| `procedure SetModifiedMillis(const APath: string; AMillis: Int64);` | `SetModifiedMillis('...', 0);` | Set the modification time of the file or directory APath (following links), leaving its access time alone.  Raises EFileSystemError. *(L151)* |
| `procedure SetModified(const APath: string; const AWhen: TInstant);` | `SetModified('...', AAWhen);` | *(L152)* |
| `function GetPermissions(const APath: string): Int32;` | `Res := GetPermissions('...');` | The permission bits of APath (following links): the 12 low bits of st_mode, e.g. $1ED = octal 755.  -1 when it is missing. *(L156)* |
| `procedure SetPermissions(const APath: string; AMode: Int32);` | `SetPermissions('...', 0);` | chmod: set the permission bits of APath (following links).  Raises EFileSystemError. *(L160)* |
| `function IsReadable(const APath: string): Boolean;` | `Res := IsReadable('...');` | access(2) checks for the calling process.  False when APath is missing. IsExecutable is True for a searchable directory too. *(L164)* |
| `function IsWritable(const APath: string): Boolean;` | `Res := IsWritable('...');` | *(L165)* |
| `function IsExecutable(const APath: string): Boolean;` | `Res := IsExecutable('...');` | *(L166)* |
| `function IsHidden(const APath: string): Boolean;` | `Res := IsHidden('...');` | True when the last name in APath starts with '.' (and is not '.' or '..'), the Unix convention, or, on Windows, when APath exists and has the hidden attribute.  The name test needs no file; APath need not exist. *(L171)* |
| `procedure CreateSymlink(const ATarget: string; const ALinkPath: string);` | `CreateSymlink('...', '...');` | Create a symbolic link at ALinkPath whose content is ATarget, stored as written (a relative ATarget is resolved against the link's directory when followed).  ATarget need not exist.  Raises EFileSystemError, for example when ALinkPath already exists. *(L179)* |
| `function ReadSymlink(const ALinkPath: string): string;` | `Res := ReadSymlink('...');` | The content of the symbolic link ALinkPath, as written.  Raises EFileSystemError when it is not a link. *(L183)* |
| `procedure DeleteDirectory(const APath: string);` | `DeleteDirectory('...');` | Remove the EMPTY directory APath.  Raises EFileSystemError when it is missing, not empty or not a directory. *(L189)* |
| `procedure DeleteTree(const APath: string);` | `DeleteTree('...');` | Remove APath and, if it is a directory, everything below it.  A symbolic link anywhere in the tree, APath included, is removed as a link; what it points at is never touched.  Stops at the first entry that cannot be removed and raises EFileSystemError naming it (the entries already removed stay removed).  A missing APath raises too. *(L196)* |
| `procedure CopyFile(const ASource: string; const ATarget: string; AReplace: Boolean = <default>; AKeepModified: Boolean = <default>);` | `CopyFile('...', '...', True, True);` | Copy the regular file ASource (following links) to ATarget, streaming through a fixed buffer so a file of any size copies in constant memory. The copy gets ASource's permission bits.  ATarget must not exist unless AReplace; a replaced symbolic link is replaced, not written through. AKeepModified gives the copy ASource's modification time.  Raises EFileSystemError (a missing or unreadable source, an existing or unwritable target, a directory on either side); a half-written target is removed. *(L208)* |
| `procedure CopyTree(const ASource: string; const ATarget: string; AKeepModified: Boolean = <default>);` | `CopyTree('...', '...', True);` | Copy the directory tree ASource to ATarget, which must not exist.  Files are copied as CopyFile does, directories get their source's permission bits, and symbolic links are recreated as links with the same content (never followed, so a link out of the tree stays a link).  ASource itself is followed if it is a link.  AKeepModified keeps the modification time of every file and directory.  Raises EFileSystemError; a partial copy is left in place for the caller to inspect or DeleteTree. *(L218)* |
| `procedure MovePath(const ASource: string; const ATarget: string; AReplace: Boolean = <default>);` | `MovePath('...', '...', True);` | Move (rename) the file, directory or link ASource to ATarget.  When the rename fails because the two are on different devices (EXDEV), falls back to MoveByCopy.  ATarget must not exist unless AReplace; a replaced directory is replaced as a whole, and is only deleted once the move has succeeded.  Raises EFileSystemError. *(L225)* |
| `procedure MoveByCopy(const ASource: string; const ATarget: string);` | `MoveByCopy('...', '...');` | The cross-device half of MovePath: copy ASource to ATarget (which must not exist) keeping modification times, links as links, then DeleteTree ASource.  If the copy fails, the partial target is removed and ASource is left as it was.  Raises EFileSystemError. *(L231)* |
| `function ListDirectory(const APath: string): TList<IO.Files.TDirEntry>;` | `Res := ListDirectory('...');` | The entries of the directory APath (following a link to it), sorted by name in byte order, each with its kind, size, time and permissions from one lstat.  '.' and '..' are not included.  Raises EDirectoryNotFound when APath is not a directory.  Caller owns the list. *(L239)* |
| `function MoveToTrash(const APath: string): Boolean;` | `Res := MoveToTrash('...');` | Move APath to the user's trash, where the desktop can restore it.  On Linux and FreeBSD that is the freedesktop.org home trash, $XDG_DATA_HOME/Trash (default ~/.local/share/Trash), through TrashTo.  On macOS it is ~/.Trash, by rename: Finder shows the item but cannot "Put Back", which needs NSFileManager's trashItemAtURL, out of reach of a plain-C stdlib (and on recent macOS a process without Full Disk Access may be refused).  On Windows it is the Recycle Bin, through the shell, for a file on a fixed local drive; a removable or network drive has none.  Returns False, leaving APath alone, when there is no usable trash -- APath on another device than the trash, no home directory, no Recycle Bin on its drive, permission refused -- so the caller can delete instead. *(L255)* |
| `function TrashTo(const APath: string; const ATrashDir: string): Boolean;` | `Res := TrashTo('...', '...');` | Move APath into the freedesktop.org trash directory ATrashDir (the Trash Specification 1.0): the item goes to ATrashDir/files/NAME and its original absolute path and deletion time to ATrashDir/info/NAME.trashinfo. NAME is APath's own name, or NAME.2, NAME.3, ... when that is taken. Returns False when APath is missing or the move fails (different device). *(L263)* |

---

## Unit `IO.Process`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `IO.Process.pas`
- **Uses**: `SysUtils,StrUtils,Generics.Collections`

### Cây kế thừa Class
```text
Exception
  `-- EProcessStartError
TObject
  `-- TSubprocess
```

#### class `EProcessStartError` *(line 62)*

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

#### class `TSubprocess` *(line 64)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Executable` | `string` | `read` |  |
| `Args` | `TList<String>` | `read` |  |
| `WorkingDirectory` | `string` | `read / write` |  |
| `Environment` | `TDictionary<string,string>` | `read` | The child's environment.  Untouched, the child inherits the parent's; the first use copies the parent's start-up environment in, and from then on the child gets exactly this (see the unit comment). *(L108)* |
| `ExitCode` | `Int32` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetEnvironment(): TDictionary<string,string>;` | *(L77)* |
| `public` | `constructor Create(const AExecutable: string);` | *(L79)* |
| `public` | `procedure Destroy(); override;` | *(L80)* |
| `public` | `procedure Start();` | Start the child.  Raises EProcessStartError when it cannot run. *(L82)* |
| `public` | `function WriteInput(const AData: string): Boolean;` | Write AData to the child's stdin; False once the child has closed it (or CloseInput was called). *(L85)* |
| `public` | `procedure CloseInput();` | Close the child's stdin (it then reads end-of-file). *(L87)* |
| `public` | `function Read(ATimeoutMs: Int32; out AOutput: string; out AError: string): Boolean;` | Wait up to ATimeoutMs (-1: no limit) for output on either pipe and return what one read of each ready pipe gives.  False once both pipes have reached end-of-file. *(L91)* |
| `public` | `procedure ReadToEnd(out AOutput: string; out AError: string);` | Read both pipes to end-of-file. *(L93)* |
| `public` | `function Running(): Boolean;` | *(L94)* |
| `public` | `function WaitForExit(): Int32;` | Wait for the child to exit and return its exit code. *(L96)* |
| `public` | `procedure Terminate();` | Send SIGTERM (Terminate) or SIGKILL (Kill); on Windows, end the child with exit code 143 or 137. *(L99)* |
| `public` | `procedure Kill();` | *(L100)* |
| `public` | `function Pid(): Int32;` | *(L101)* |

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

#### record `TProcessOutput` *(line 112)*

```pascal
  TProcessOutput = record
    public Output: string;
    public Error: string;
    public ExitCode: Int32;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function RunProcess(const AExecutable: string; const AArgs: array of string; const AWorkingDirectory: string): TProcessOutput;` | `Res := RunProcess('...', '...', '...');` | Run AExecutable with AArgs in AWorkingDirectory ('' = the current one) to completion, with no input.  Raises EProcessStartError. *(L119)* |

---

## Unit `IO.Watch`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `IO.Watch.pas`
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

#### record `TFileChange` *(line 49)*

```pascal
  TFileChange = record
    public Path: string;
    public Kind: TFileChangeKind;
  end;
```

#### class `TFileWatcher` *(line 54)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Drop(AId: Int64);` | *(L62)* |
| `private` | `procedure Note(AChanges: TList<IO.Watch.TFileChange>; const APath: string; AKind: TFileChangeKind);` | *(L63)* |
| `public` | `constructor Create();` | *(L65)* |
| `public` | `procedure Destroy(); override;` | *(L66)* |
| `public` | `function Watch(const APath: string): Boolean;` | *(L67)* |
| `public` | `procedure Unwatch(const APath: string);` | *(L68)* |
| `public` | `function Watching(const APath: string): Boolean;` | *(L69)* |
| `public` | `function Wait(ATimeoutMs: Int32): TList<IO.Watch.TFileChange>;` | *(L70)* |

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

#### class `EFileWatchError` *(line 73)*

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Json.Parser.pas`
- **Uses**: `SysUtils,StrUtils,Json.Types`

### Cây kế thừa Class
```text
Exception
  `-- EJSONParseError
TObject
  `-- TJSONParser
```

#### class `EJSONParseError` *(line 29)*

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

#### class `TJSONParser` *(line 32)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Fail(const AMsg: string);` | *(L37)* |
| `private` | `procedure SkipWhitespace();` | *(L38)* |
| `private` | `function Peek(): Int;` | current byte, or -1 at end *(L39)* |
| `private` | `function ParseValue(): TJSONData;` | *(L40)* |
| `private` | `function ParseObject(): TJSONObject;` | *(L41)* |
| `private` | `function ParseArray(): TJSONArray;` | *(L42)* |
| `private` | `function ParseStringRaw(): string;` | consumes a "..." token *(L43)* |
| `private` | `function ParseHex4(): Int;` | reads 4 hex digits after \u *(L44)* |
| `private` | `function ParseNumber(): TJSONData;` | *(L45)* |
| `private` | `function ParseLiteral(): TJSONData;` | true / false / null *(L46)* |
| `public` | `constructor Create(const AText: string);` | *(L48)* |
| `public` | `function Parse(): TJSONData;` | Parse the whole document; raises EJSONParseError on malformed input. *(L50)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Json.Reader.pas`
- **Uses**: `Json.Types,Json.Parser`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GetJSON(const AText: string): TJSONData;` | `Res := GetJSON('...');` | Parse AText into a JSON tree.  Raises EJSONParseError on malformed input. *(L24)* |

---

## Unit `Json.Types`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3 | **Source**: `Json.Types.pas`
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

#### class `EJSONTypeError` *(line 54)*

> Raised by the typed accessors (Strings[], Objects[], ...) when the member is missing or holds another type.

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

#### class `TJSONData` *(line 61)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `JSONType` | `TJSONType` | `read` |  |
| `Count` | `Int` | `read` |  |
| `AsString` | `string` | `read` |  |
| `AsInt64` | `Int64` | `read` |  |
| `AsFloat` | `Float64` | `read` |  |
| `AsBoolean` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetJSONType(): TJSONType; virtual;` | *(L63)* |
| `protected` | `function GetCount(): Int; virtual;` | 0 for scalars *(L64)* |
| `protected` | `function GetAsString(): string; virtual;` | *(L65)* |
| `protected` | `function GetAsInt64(): Int64; virtual;` | *(L66)* |
| `protected` | `function GetAsFloat(): Float64; virtual;` | *(L67)* |
| `protected` | `function GetAsBoolean(): Boolean; virtual;` | *(L68)* |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); virtual;` | Drive AWriter to emit this node and its descendants. *(L70)* |
| `public` | `function IsNull(): Boolean;` | *(L72)* |
| `public` | `function AsJSON(): string;` | compact, no whitespace *(L73)* |
| `public` | `function FormatJSON(): string; overload;` | pretty, 2-space indent *(L74)* |
| `public` | `function FormatJSON(AIndent: Int): string; overload;` | *(L75)* |
| `public` | `function FindPath(const APath: string): TJSONData;` | The node at APath below this one, or nil: member names separated by '.' and array indices in brackets ('compiler.flags[0]').  An empty path is this node. *(L87)* |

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

#### class `TJSONNull` *(line 90)*

- **Kế thừa**: `TJSONData`

```pascal
  TJSONNull = class(TJSONData)
    protected function GetJSONType(): TJSONType; override;
    protected function GetAsString(): string; override;
    protected procedure WriteTo(AWriter: TJSONWriter); override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` | *(L92)* |
| `protected` | `function GetAsString(): string; override;` | *(L93)* |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` | *(L94)* |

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

#### class `TJSONBoolean` *(line 97)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` | *(L100)* |
| `protected` | `function GetAsString(): string; override;` | *(L101)* |
| `protected` | `function GetAsBoolean(): Boolean; override;` | *(L102)* |
| `protected` | `function GetAsInt64(): Int64; override;` | *(L103)* |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` | *(L104)* |
| `public` | `constructor Create(AValue: Boolean);` | *(L106)* |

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

#### class `TJSONString` *(line 110)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` | *(L113)* |
| `protected` | `function GetAsString(): string; override;` | *(L114)* |
| `protected` | `function GetAsInt64(): Int64; override;` | *(L115)* |
| `protected` | `function GetAsFloat(): Float64; override;` | *(L116)* |
| `protected` | `function GetAsBoolean(): Boolean; override;` | *(L117)* |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` | *(L118)* |
| `public` | `constructor Create(const AValue: string);` | *(L120)* |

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

#### class `TJSONNumber` *(line 127)*

> One number node with an int/float discriminator.  FText keeps the original lexeme so parsed numbers round-trip exactly; programmatically-built numbers synthesise it.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `IsInteger` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` | *(L133)* |
| `protected` | `function GetAsString(): string; override;` | *(L134)* |
| `protected` | `function GetAsInt64(): Int64; override;` | *(L135)* |
| `protected` | `function GetAsFloat(): Float64; override;` | *(L136)* |
| `protected` | `function GetAsBoolean(): Boolean; override;` | *(L137)* |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` | *(L138)* |
| `public` | `constructor CreateInt(AValue: Int64);` | *(L140)* |
| `public` | `constructor CreateFloat(AValue: Float64);` | *(L141)* |
| `public` | `constructor CreateText(const AText: string; AIsInt: Boolean);` | Construct from a raw, already-validated JSON number lexeme (reader path). *(L143)* |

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

#### class `TJSONArray` *(line 147)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Items` | `TJSONData` | `read` |  |
| `Strings` | `string` | `read` |  |
| `Integers` | `Int64` | `read` |  |
| `Booleans` | `Boolean` | `read` |  |
| `Objects` | `TJSONObject` | `read` |  |
| `Arrays` | `TJSONArray` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetJSONType(): TJSONType; override;` | *(L151)* |
| `protected` | `function GetCount(): Int; override;` | *(L152)* |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` | *(L153)* |
| `public` | `function Add(AValue: TJSONData): Int; overload;` | TAKES OWNERSHIP *(L155)* |
| `public` | `function Add(const AValue: string): Int; overload;` | wraps TJSONString *(L156)* |
| `public` | `function Add(AValue: Int64): Int; overload;` | *(L157)* |
| `public` | `function Add(AValue: Boolean): Int; overload;` | *(L158)* |
| `public` | `function Add(AValue: Float64): Int; overload;` | *(L159)* |
| `public` | `function AddNull(): Int;` | *(L160)* |
| `public` | `function Extract(AIndex: Int): TJSONData;` | Detach the element at AIndex and return it; the caller then owns it. *(L162)* |
| `public` | `procedure Delete(AIndex: Int);` | Detach and discard the element at AIndex (ARC frees it). *(L164)* |
| `public` | `procedure Clear();` | *(L165)* |
| `public` | `function GetItem(AIndex: Int): TJSONData;` | *(L166)* |
| `public` | `function GetStrings(AIndex: Int): string;` | Typed element access; EJSONTypeError when the element holds another type. *(L170)* |
| `public` | `function GetIntegers(AIndex: Int): Int64;` | *(L171)* |
| `public` | `function GetBooleans(AIndex: Int): Boolean;` | *(L172)* |
| `public` | `function GetObjects(AIndex: Int): TJSONObject;` | *(L173)* |
| `public` | `function GetArrays(AIndex: Int): TJSONArray;` | *(L174)* |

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

#### class `TJSONObject` *(line 182)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Values` | `TJSONData` | `read` |  |
| `Names` | `string` | `read` |  |
| `ItemsByIndex` | `TJSONData` | `read` |  |
| `Strings` | `string` | `read` |  |
| `Integers` | `Int64` | `read` |  |
| `Booleans` | `Boolean` | `read` |  |
| `Objects` | `TJSONObject` | `read` |  |
| `Arrays` | `TJSONArray` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure RemoveIndex(AIndex: Int);` | *(L186)* |
| `private` | `function Member(const AName: string; AType: TJSONType): TJSONData;` | *(L187)* |
| `protected` | `function GetJSONType(): TJSONType; override;` | *(L189)* |
| `protected` | `function GetCount(): Int; override;` | *(L190)* |
| `protected` | `procedure WriteTo(AWriter: TJSONWriter); override;` | *(L191)* |
| `public` | `function Add(const AName: string; AValue: TJSONData): Int; overload;` | OWNS *(L193)* |
| `public` | `function Add(const AName: string; const AValue: string): Int; overload;` | *(L194)* |
| `public` | `function Add(const AName: string; AValue: Int64): Int; overload;` | *(L195)* |
| `public` | `function Add(const AName: string; AValue: Boolean): Int; overload;` | *(L196)* |
| `public` | `function Add(const AName: string; AValue: Float64): Int; overload;` | *(L197)* |
| `public` | `function AddNull(const AName: string): Int;` | *(L198)* |
| `public` | `function Find(const AName: string): TJSONData;` | nil if absent *(L199)* |
| `public` | `function Contains(const AName: string): Boolean;` | *(L200)* |
| `public` | `function Extract(const AName: string): TJSONData;` | Detach a member and return it (nil if absent).  Use to move a node. *(L202)* |
| `public` | `function Remove(const AName: string): Boolean;` | Detach and discard a member (ARC frees it).  True if it existed. *(L204)* |
| `public` | `procedure Delete(AIndex: Int);` | *(L205)* |
| `public` | `procedure Clear();` | *(L206)* |
| `public` | `function GetByName(const AName: string): TJSONData;` | *(L207)* |
| `public` | `function GetName(AIndex: Int): string;` | *(L208)* |
| `public` | `function GetItem(AIndex: Int): TJSONData;` | *(L209)* |
| `public` | `function IndexOfName(const AName: string): Int;` | The index of the member AName; -1 when there is none. *(L214)* |
| `public` | `function GetStrings(const AName: string): string;` | Typed member access; EJSONTypeError when AName is missing or holds another type. *(L217)* |
| `public` | `function GetIntegers(const AName: string): Int64;` | *(L218)* |
| `public` | `function GetBooleans(const AName: string): Boolean;` | *(L219)* |
| `public` | `function GetObjects(const AName: string): TJSONObject;` | *(L220)* |
| `public` | `function GetArrays(const AName: string): TJSONArray;` | *(L221)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function AsJSON(AData: TJSONData): string;` | `Res := AsJSON(AAData);` | Serialise a tree.  Equivalent to AData.AsJSON / AData.FormatJSON, offered as free functions for callers that prefer them. *(L231)* |
| `function FormatJSON(AData: TJSONData): string;` | `Res := FormatJSON(AAData);` | *(L232)* |
| `function FormatJSON(AData: TJSONData; AIndent: Int): string;` | `Res := FormatJSON(AAData, 0);` | *(L233)* |

---

## Unit `Json.Writer`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Json.Writer.pas`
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

#### class `EJSONWriterError` *(line 53)*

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

#### record `TJSONFrame` *(line 58)*

```pascal
  TJSONFrame = record
    public Kind: TJSONContainerKind;
    public Count: Int;
  end;
```

#### class `TJSONWriter` *(line 63)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Pretty` | `Boolean` | `read / write` |  |
| `Indent` | `Int` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure NewlineIndent(ALevel: Int);` | *(L70)* |
| `private` | `procedure PreValue();` | emit element separator / newline as needed *(L71)* |
| `private` | `procedure WriteEscaped(const S: string);` | *(L72)* |
| `public` | `constructor Create();` | *(L74)* |
| `public` | `procedure Destroy(); override;` | *(L75)* |
| `public` | `procedure BeginObject();` | ---- containers ---- *(L78)* |
| `public` | `procedure EndObject();` | *(L79)* |
| `public` | `procedure BeginArray();` | *(L80)* |
| `public` | `procedure EndArray();` | *(L81)* |
| `public` | `procedure WriteString(const AName: string; const AValue: string); overload;` | ---- object fields: name + value in one call (the common case) ---- *(L84)* |
| `public` | `procedure WriteInt(const AName: string; AValue: Int64); overload;` | *(L85)* |
| `public` | `procedure WriteBool(const AName: string; AValue: Boolean); overload;` | *(L86)* |
| `public` | `procedure WriteFloat(const AName: string; AValue: Float64); overload;` | *(L87)* |
| `public` | `procedure WriteNull(const AName: string);` | *(L88)* |
| `public` | `procedure WriteStringValue(const AValue: string);` | ---- array elements: value only, no name ---- *(L91)* |
| `public` | `procedure WriteIntValue(AValue: Int64);` | *(L92)* |
| `public` | `procedure WriteBoolValue(AValue: Boolean);` | *(L93)* |
| `public` | `procedure WriteFloatValue(AValue: Float64);` | *(L94)* |
| `public` | `procedure WriteNullValue();` | *(L95)* |
| `public` | `procedure WriteKey(const AName: string);` | ---- structure / escape hatch ---- Write an object member key whose value follows.  Use this when the value is itself a nested object or array (BeginObject / BeginArray next). *(L100)* |
| `public` | `procedure WriteRaw(const AJSONFragment: string);` | Emit a verbatim, already-formatted JSON fragment as the next value. *(L102)* |
| `public` | `function ToString(): string; override;` | The accumulated document so far. *(L105)* |
| `public` | `procedure Reset();` | Discard all output and reset to an empty document. *(L107)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function JSONEscape(const S: string): string;` | `Res := JSONEscape('...');` | Escape a string's contents per RFC 8259 (no surrounding quotes added). *(L114)* |

---

## Unit `Log.Logger`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Log.Logger.pas`
- **External Libs**: `kernel32`

> Log.Logger - Structured logger supporting levels, console output, and size-based log file rotation.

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

#### class `TLogger` *(line 11)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Name` | `string` | `read / write` |  |
| `MinLevel` | `TLogLevel` | `read / write` |  |
| `ConsoleEnabled` | `Boolean` | `read / write` |  |
| `LogFilePath` | `string` | `read / write` |  |
| `MaxFileBytes` | `Int64` | `read / write` |  |
| `MaxBackups` | `Int32` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure RotateIfNeeded(AIncomingBytes: Int);` | *(L20)* |
| `private` | `procedure WriteFileLine(const ALine: string);` | *(L21)* |
| `public` | `constructor Create(const AName: string = <default>);` | *(L23)* |
| `public` | `procedure Log(ALevel: TLogLevel; const AMsg: string);` | *(L24)* |
| `public` | `procedure Debug(const AMsg: string);` | *(L25)* |
| `public` | `procedure Info(const AMsg: string);` | *(L26)* |
| `public` | `procedure Warn(const AMsg: string);` | *(L27)* |
| `public` | `procedure Error(const AMsg: string);` | *(L28)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 1 | **Vars**: 0 | **Routines**: 53 | **Source**: `Math.pas`
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- ERandomError
```

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `Pi` | `3.14159265358979323846` |  |

#### class `ERandomError` *(line 175)*

> Raised for an empty range (Next(0), Next(5, 4)), or when the operating system cannot supply a seed.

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

#### record `TRandom` *(line 196)*

> A pseudo-random number generator with its own state. R := TRandom.Create(LevelSeed);   // the same level every time X := R.Next(1, 6);                 // a die roll: 1..6 inclusive TRandom.Create(Seed) repeats its sequence exactly: the same seed gives the same numbers on every platform and in every Blaise version (the algorithm is part of the contract).  TRandom.Create() seeds itself from the operating system and records the seed it chose in Seed, so a run can be logged and replayed. TRandom is a record: copying it snapshots the stream, and the copy continues with the same numbers.  It is not thread-safe; give each thread its own.  It is NOT cryptographically secure: use SysUtils's SecureRandomBytes for keys, tokens and nonces. The generator is xoshiro256** (Blackman and Vigna), seeded through SplitMix64; Next draws without modulo bias; NextFloat uses the top 53 bits; Gaussian is Box-Muller, one pair of draws per value.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Seed` | `UInt64` | `read` | the seed this generator started from *(L217)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function Bounded(ABound: UInt64): UInt64;` | *(L200)* |
| `public` | `class function Create(ASeed: UInt64): TRandom; overload;` | a generator that repeats the same sequence for the same seed *(L203)* |
| `public` | `class function Create(): TRandom; overload;` | a generator seeded from the operating system; Seed reports it *(L205)* |
| `public` | `function NextUInt64(): UInt64;` | the next 64 random bits *(L207)* |
| `public` | `function Next(N: Int): Int; overload;` | an integer in 0..N-1; N must be positive *(L209)* |
| `public` | `function Next(Lo: Int; Hi: Int): Int; overload;` | an integer in Lo..Hi, both inclusive; Lo must not exceed Hi *(L211)* |
| `public` | `function NextFloat(): Float64;` | a Float64 in [0, 1) *(L213)* |
| `public` | `function Gaussian(Mean: Float64; StdDev: Float64): Float64;` | a normally distributed Float64 *(L215)* |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Exp(X: Float64): Float64; external name '_BlaiseExp';` | `Res := Exp(1.0);` | e^X.  Overflows to +Inf, underflows to +0; NaN gives NaN. *(L53)* |
| `function Exp(X: Float32): Float32;` | `Res := Exp(1.0);` | *(L54)* |
| `function Expm1(X: Float64): Float64; external name '_BlaiseExpm1';` | `Res := Expm1(1.0);` | e^X - 1, accurate for X near zero where Exp(X) - 1 cancels *(L56)* |
| `function Expm1(X: Float32): Float32;` | `Res := Expm1(1.0);` | *(L57)* |
| `function Ln(X: Float64): Float64; external name '_BlaiseLn';` | `Res := Ln(1.0);` | The logarithms and Power always return Float64. natural logarithm; Ln(0) = -Inf, a negative X gives NaN *(L61)* |
| `function Log2(X: Float64): Float64; external name '_BlaiseLog2';` | `Res := Log2(1.0);` | *(L62)* |
| `function Log10(X: Float64): Float64; external name '_BlaiseLog10';` | `Res := Log10(1.0);` | *(L63)* |
| `function Power(Base: Float64; Exponent: Float64): Float64; external name '_BlaisePow';` | `Res := Power(1.0, 1.0);` | Base raised to Exponent *(L65)* |
| `function Sin(X: Float64): Float64; external name '_BlaiseSin';` | `Res := Sin(1.0);` | *(L71)* |
| `function Sin(X: Float32): Float32;` | `Res := Sin(1.0);` | *(L72)* |
| `function Cos(X: Float64): Float64; external name '_BlaiseCos';` | `Res := Cos(1.0);` | *(L73)* |
| `function Cos(X: Float32): Float32;` | `Res := Cos(1.0);` | *(L74)* |
| `function Tan(X: Float64): Float64; external name '_BlaiseTan';` | `Res := Tan(1.0);` | *(L75)* |
| `function Tan(X: Float32): Float32;` | `Res := Tan(1.0);` | *(L76)* |
| `function ArcSin(X: Float64): Float64; external name '_BlaiseArcSin';` | `Res := ArcSin(1.0);` | *(L77)* |
| `function ArcSin(X: Float32): Float32;` | `Res := ArcSin(1.0);` | *(L78)* |
| `function ArcCos(X: Float64): Float64; external name '_BlaiseArcCos';` | `Res := ArcCos(1.0);` | *(L79)* |
| `function ArcCos(X: Float32): Float32;` | `Res := ArcCos(1.0);` | *(L80)* |
| `function ArcTan(X: Float64): Float64; external name '_BlaiseArcTan';` | `Res := ArcTan(1.0);` | *(L81)* |
| `function ArcTan(X: Float32): Float32;` | `Res := ArcTan(1.0);` | *(L82)* |
| `function ArcTan2(Y: Float64; X: Float64): Float64; external name '_BlaiseArcTan2';` | `Res := ArcTan2(1.0, 1.0);` | the angle of the point (X, Y), in -Pi..Pi *(L84)* |
| `function ArcTan2(Y: Float32; X: Float32): Float32;` | `Res := ArcTan2(1.0, 1.0);` | *(L85)* |
| `function Sinh(X: Float64): Float64; external name '_BlaiseSinh';` | `Res := Sinh(1.0);` | *(L86)* |
| `function Sinh(X: Float32): Float32;` | `Res := Sinh(1.0);` | *(L87)* |
| `function Cosh(X: Float64): Float64; external name '_BlaiseCosh';` | `Res := Cosh(1.0);` | *(L88)* |
| `function Cosh(X: Float32): Float32;` | `Res := Cosh(1.0);` | *(L89)* |
| `function Tanh(X: Float64): Float64; external name '_BlaiseTanh';` | `Res := Tanh(1.0);` | *(L90)* |
| `function Tanh(X: Float32): Float32;` | `Res := Tanh(1.0);` | *(L91)* |
| `function IsNaN(X: Float64): Boolean;` | `Res := IsNaN(1.0);` | A Float32 argument widens exactly, keeping NaN and infinity. *(L98)* |
| `function IsInfinite(X: Float64): Boolean;` | `Res := IsInfinite(1.0);` | *(L99)* |
| `function Min(A: Int32; B: Int32): Int32;` | `Res := Min(0, 0);` | *(L105)* |
| `function Max(A: Int32; B: Int32): Int32;` | `Res := Max(0, 0);` | *(L106)* |
| `function Min(A: Int64; B: Int64): Int64;` | `Res := Min(0, 0);` | *(L108)* |
| `function Max(A: Int64; B: Int64): Int64;` | `Res := Max(0, 0);` | *(L109)* |
| `function Min(A: Float64; B: Float64): Float64;` | `Res := Min(1.0, 1.0);` | *(L111)* |
| `function Max(A: Float64; B: Float64): Float64;` | `Res := Max(1.0, 1.0);` | *(L112)* |
| `function Sign(X: Int32): Int32;` | `Res := Sign(0);` | Returns -1, 0, or 1 depending on the sign of the argument. *(L119)* |
| `function Sign(X: Int64): Int32;` | `Res := Sign(0);` | *(L120)* |
| `function Sign(X: Float64): Int;` | `Res := Sign(1.0);` | *(L121)* |
| `procedure DivMod(Dividend: Int; Divisor: Int; out Quotient: Int; out Remainder: Int);` | `DivMod(0, 0, OutQuotient, OutRemainder);` | Computes quotient and remainder of integer division in one call. *(L128)* |
| `function InRange(Value: Int; Low: Int; High: Int): Boolean;` | `Res := InRange(0, 0, 0);` | Returns True when Value lies within [Low..High] (both inclusive). *(L135)* |
| `function InRange(Value: Float64; Low: Float64; High: Float64): Boolean;` | `Res := InRange(1.0, 1.0, 1.0);` | *(L136)* |
| `function EnsureRange(Value: Int; Low: Int; High: Int): Int;` | `Res := EnsureRange(0, 0, 0);` | Returns Value clamped to [Low..High] (both inclusive). *(L143)* |
| `function EnsureRange(Value: Float64; Low: Float64; High: Float64): Float64;` | `Res := EnsureRange(1.0, 1.0, 1.0);` | *(L144)* |
| `function Frac(X: Float64): Float64;` | `Res := Frac(1.0);` | Returns the fractional part of X, with the sign of X: Frac(2.75) = 0.75, Frac(-2.75) = -0.75.  X = Trunc(X) + Frac(X) for every finite X, and the result is exact.  Frac of an infinity or a NaN is NaN.  There is deliberately no float-returning Int(X): Trunc says what it does, and the integral part is X - Frac(X). *(L155)* |
| `function Frac(X: Float32): Float32;` | `Res := Frac(1.0);` | *(L156)* |
| `function DegToRad(Degrees: Float64): Float64;` | `Res := DegToRad(1.0);` | Converts an angle from degrees to radians, and back. *(L163)* |
| `function DegToRad(Degrees: Float32): Float32;` | `Res := DegToRad(1.0);` | *(L164)* |
| `function RadToDeg(Radians: Float64): Float64;` | `Res := RadToDeg(1.0);` | *(L165)* |
| `function RadToDeg(Radians: Float32): Float32;` | `Res := RadToDeg(1.0);` | *(L166)* |
| `function Random(): Float64;` | `Res := Random();` | a Float64 in [0, 1) *(L225)* |
| `function Random(N: Int): Int;` | `Res := Random(0);` | an integer in 0..N-1; N must be positive *(L227)* |
| `function Random(Lo: Int; Hi: Int): Int;` | `Res := Random(0, 0);` | an integer in Lo..Hi, both inclusive; Lo must not exceed Hi *(L229)* |

---

## Unit `Net.Http.Client`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 1 | **Vars**: 0 | **Routines**: 3 | **Source**: `Net.Http.Client.pas`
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
| Tên | Giá trị | Mô tả |
|---|---|---|
| `DEFAULT_MAX_REDIRECTS` | `5` | Default cap on redirect chasing before Request gives up. *(L69)* |

#### interface `IHttpTlsStream`
```pascal
  IHttpTlsStream = interface
    function Read(AMaxBytes: Int): string;
    function Write(const AData: string): Boolean;
    procedure Close();
    function IsClosed(): Boolean;
  end;
```

#### class `THttpTlsDialer` *(line 92)*

> Installable TLS dialer.  Dial AHost:APort, completing a client TLS handshake (SNI = AHost).  AVerify enables peer verification (True by default); ACaFile, when non-empty, pins extra trusted CA cert(s).  AConnectTimeoutMs bounds each TCP connection attempt and AIoTimeoutMs each wait on the socket, the handshake included (milliseconds; 0 waits indefinitely).  Returns a connected stream or nil on failure.  Net.Http.Client.Tls installs a concrete subclass backed by TTlsClient.  (A dialer OBJECT rather than a proc-var: the native backend supports method-call-returning-interface into a local, but not a proc-var-call-returning-interface — see the workaround note in TakeConn.)

- **Kế thừa**: `TObject`

```pascal
  THttpTlsDialer = class
    public function Dial(const AHost: string; APort: UInt16; AVerify: Boolean; const ACaFile: string; AConnectTimeoutMs: Int64; AIoTimeoutMs: Int64): IHttpTlsStream; virtual;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Dial(const AHost: string; APort: UInt16; AVerify: Boolean; const ACaFile: string; AConnectTimeoutMs: Int64; AIoTimeoutMs: Int64): IHttpTlsStream; virtual;` | *(L94)* |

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

#### class `THttpConn` *(line 104)*

> Transport abstraction for the client's read/write path.  A THttpConn owns EITHER a plaintext TTcpConn OR an IHttpTlsStream (exactly one is set) and presents a single buffered read/write surface used by the response readers and request writer.  A small pushback buffer (FBuf) supports Unread and lets ReadLine / ReadFull sit over the raw transport Read regardless of scheme.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function RawRead(AMaxBytes: Int): string;` | Pull up to AMaxBytes straight from the underlying transport. *(L111)* |
| `public` | `constructor CreateTcp(ATcp: TTcpConn);` | Wrap a plaintext connection (takes ownership). *(L114)* |
| `public` | `constructor CreateTls(ATls: IHttpTlsStream);` | Wrap a TLS stream. *(L116)* |
| `public` | `procedure Destroy(); override;` | *(L117)* |
| `public` | `function Read(AMaxBytes: Int): string;` | Read up to AMaxBytes ('' on EOF/close).  Serves the pushback buffer first. *(L120)* |
| `public` | `function ReadFull(ACount: Int): string;` | Read exactly ACount bytes (fewer only on premature EOF). *(L122)* |
| `public` | `function ReadLine(out ALine: string): Boolean;` | Read one CRLF/LF-terminated line (terminator stripped) into ALine; False on EOF with no data. *(L125)* |
| `public` | `procedure Unread(const AData: string);` | Push AData back so the next Read/ReadLine/ReadFull sees it first. *(L127)* |
| `public` | `function Write(const AData: string): Boolean;` | Write all of AData. *(L129)* |
| `public` | `procedure Close();` | Close the underlying transport.  Idempotent. *(L131)* |
| `public` | `function IsClosed(): Boolean;` | True once closed or the transport reports closed. *(L133)* |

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

#### class `THttpClientResponse` *(line 139)*

> A parsed HTTP response.  Owns its header map; Body holds the fully decoded entity body (chunked responses are reassembled).  Header names are stored lower-cased for case-insensitive lookup via Header().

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Status` | `Int` | `read / write` |  |
| `StatusText` | `string` | `read / write` |  |
| `Body` | `string` | `read / write` |  |
| `Headers` | `TOrderedDictionary<string,string>` | `read` |  |
| `KeepAlive` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L147)* |
| `public` | `procedure Destroy(); override;` | *(L148)* |
| `public` | `function Header(const AName: string): string;` | Value of header AName (any case), or '' if absent. *(L150)* |
| `public` | `function HasHeader(const AName: string): Boolean;` | *(L151)* |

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

#### class `THttpClient` *(line 166)*

> An HTTP/1.1 client.  A single THttpClient owns a per-origin keep-alive pool; reuse one client for repeated requests to the same host to benefit from connection reuse.  Requests may be made from several threads or fibers at once: each takes an idle connection out of the pool (or opens one) for itself and puts it back when done, under a lock held only for that.  The settings (MaxRedirects, timeouts, TLS options) are read by every request, so set them before sharing the client.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `MaxRedirects` | `Int` | `read / write` |  |
| `InsecureSkipVerify` | `Boolean` | `read / write` | When True, https requests skip peer certificate verification (dev/self- signed use).  Default False — verification is ON, the security default. A loud, explicit opt-out. *(L201)* |
| `TrustCaFile` | `string` | `read / write` | PEM file of extra trusted CA certificate(s) for https verification.  When set, verify=True can succeed against a private/self-signed CA without disabling verification. *(L206)* |
| `ConnectTimeoutMs` | `Int64` | `read / write` | The longest one TCP connection attempt may take, in milliseconds; 0 (the default) leaves it to the operating system, which gives up after a minute or more.  A host name that resolves to several addresses is tried address by address, each with this limit. *(L212)* |
| `ReadTimeoutMs` | `Int64` | `read / write` | The longest the client waits on the connection at any one time once it is open, in milliseconds: for the next bytes of the response, for room to send the request, and for each step of a TLS handshake.  It bounds each wait, not the whole request, so a slow but steady download is not cut off.  0 (the default) waits indefinitely.  When it passes, the request returns nil. *(L220)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function PoolKey(AUri: TUri): string;` | *(L175)* |
| `private` | `function TakeConn(AUri: TUri): THttpConn;` | *(L176)* |
| `private` | `procedure ReturnConn(const AKey: string; AConn: THttpConn);` | *(L177)* |
| `private` | `function DoRequest(const AMethod: string; AUri: TUri; AHeaders: TList<String>; const ABody: string): THttpClientResponse;` | *(L178)* |
| `public` | `constructor Create();` | *(L181)* |
| `public` | `procedure Destroy(); override;` | *(L182)* |
| `public` | `function Get(const AUrl: string): THttpClientResponse;` | GET AUrl, following redirects. *(L185)* |
| `public` | `function Post(const AUrl: string; const ABody: string; const AContentType: string): THttpClientResponse;` | POST ABody (with AContentType) to AUrl, following redirects. *(L188)* |
| `public` | `function Request(const AMethod: string; const AUrl: string; AHeaders: TList<String>; const ABody: string): THttpClientResponse;` | General request.  AMethod is the verb; AHeaders may be nil (extra request headers as 'Name: Value' lines); ABody is the request entity ('' for none).  Follows redirects up to MaxRedirects. *(L193)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ParseResponse(const ARaw: string): THttpClientResponse;` | `Res := ParseResponse('...');` | Parse a raw HTTP response (status line + headers + a Content-Length or read-to-EOF body already present) into a THttpClientResponse.  Chunked bodies are NOT decoded here (DoRequest handles transfer framing).  Exposed for testing. *(L227)* |
| `procedure SetHttpTlsDialer(ADialer: THttpTlsDialer);` | `SetHttpTlsDialer(AADialer);` | Install/replace the process-wide TLS dialer.  Net.Http.Client.Tls calls this from its initialisation.  A setter (rather than a directly-assignable global) because the native backend duplicates the definition of a cross-unit global written from another unit; writing it inside its declaring unit avoids that. *(L233)* |
| `function HttpTlsDialer(): THttpTlsDialer;` | `Res := HttpTlsDialer();` | The currently installed TLS dialer, or nil if none (https then fails cleanly). *(L236)* |

---

## Unit `Net.Http.Server`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `Net.Http.Server.pas`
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

#### class `THttpRequest` *(line 35)*

> A parsed HTTP request.  Query parameters are decoded into a name->value map; the first value wins on a repeated key.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L42)* |
| `public` | `procedure Destroy(); override;` | *(L43)* |
| `public` | `function QueryParam(const AName: string): string;` | *(L44)* |
| `public` | `function IsWebSocketUpgrade(): Boolean;` | *(L45)* |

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

#### class `THttpResponse` *(line 49)*

> A response to send.  Body may be binary (treated as raw bytes).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L58)* |
| `public` | `procedure SetText(AStatus: Int; const AContentType: string; const ABody: string);` | *(L59)* |
| `public` | `procedure AddHeader(const AName: string; const AValue: string);` | Append a response header, e.g. AddHeader('Cache-Control', 'no-cache'). Content-Type, Content-Length and Connection are managed by the server — set the first through ContentType.  A name or value containing CR or LF is dropped, so a caller cannot inject headers or split the response. *(L64)* |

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

#### class `THttpServer` *(line 72)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Port` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function ReadRequest(AConnFd: Int): string;` | *(L79)* |
| `private` | `procedure SendResponse(AConnFd: Int; AResp: THttpResponse);` | *(L80)* |
| `private` | `procedure DoWebSocketHandshake(AConnFd: Int; const AKey: string);` | *(L81)* |
| `private` | `procedure ServeConn(AConnFd: Int; AHandler: IRequestHandler);` | *(L82)* |
| `public` | `constructor Create(APort: Int);` | *(L84)* |
| `public` | `procedure Destroy(); override;` | *(L85)* |
| `public` | `function Start(): Boolean;` | Bind + listen on 127.0.0.1:Port.  Returns False on failure. *(L87)* |
| `public` | `function StartAny(): Boolean;` | Bind + listen on all interfaces (INADDR_ANY):Port. Separately named rather than a default or an optional argument to Create: binding 0.0.0.0 makes the server reachable from other machines, so a caller has to ask for that exposure by name.  Start stays loopback-only. *(L93)* |
| `public` | `function StartOn(AAddr: UInt32): Boolean;` | Bind + listen on AAddr:Port — the shared path Start and StartAny use. Public so a caller that already has a specific interface address can bind it directly, as TTcpServer.StartOn allows. *(L97)* |
| `public` | `procedure SetNonBlocking();` | Put the listen socket into non-blocking mode so PollOnce never blocks. *(L99)* |
| `public` | `procedure ServeOnce(AHandler: IRequestHandler);` | Accept and service the next connection, dispatching to AHandler. Blocks until a connection arrives. *(L102)* |
| `public` | `function PollOnce(AHandler: IRequestHandler): Boolean;` | Non-blocking variant: if a connection is pending, service it and return True; otherwise return False immediately. *(L105)* |
| `public` | `procedure Broadcast(const APayload: string);` | Push a WebSocket text frame to every connected upgrade socket.  Dead sockets are dropped.  Use this for live-reload / push channels. *(L108)* |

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

#### class `THttpFiberServer` *(line 127)*

> A fiber-per-connection HTTP/1.1 server (design [#components], the rewritten Net.Http.Server that supersedes the one-at-a-time THttpServer above).  The accept loop runs on the fiber scheduler (via Net.Tcp.TTcpServer) spawning ONE handler fiber per connection; each connection fiber loops reading requests and honours HTTP/1.1 keep-alive until the client closes or a request asks to close.  It REUSES ParseRequest / THttpRequest / THttpResponse / IRequestHandler, so the SAME application handler works on both this server and the baseline THttpServer. Drive it from inside a fiber under a scheduler: create it, then spawn a fiber that calls Serve(handler); stop it with Stop from another fiber.  For the multicore per-worker-listener path, pass AReusePort=True and run one server per worker on the same port. NATIVE BACKEND ONLY (pulls in Net.Tcp -> async.io -> async.fibers).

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Port` | `Int` | `read` |  |
| `MaxKeepAlive` | `Int` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(APort: Int; AReusePort: Boolean = <default>);` | *(L134)* |
| `public` | `procedure Destroy(); override;` | *(L135)* |
| `public` | `function Start(): Boolean;` | Bind + listen on 127.0.0.1:Port.  Returns False on failure. *(L137)* |
| `public` | `function StartAny(): Boolean;` | Bind + listen on all interfaces (INADDR_ANY):Port. *(L139)* |
| `public` | `procedure Serve(AHandler: IRequestHandler);` | Run the accept loop, spawning a keep-alive handler fiber per connection. Returns when Stop is called.  Drive from inside a fiber. *(L142)* |
| `public` | `procedure Stop();` | Stop the accept loop and close the listen socket. *(L144)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ParseRequest(const ARaw: string): THttpRequest;` | `Res := ParseRequest('...');` | Parse a raw request head into a THttpRequest (caller owns the result). *(L150)* |
| `function UrlDecode(const S: string): string;` | `Res := UrlDecode('...');` | Percent-decode a URL component. *(L153)* |

---

## Unit `Net.Sockets`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 7 | **Vars**: 0 | **Routines**: 39 | **Source**: `Net.Sockets.pas`

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `AF_INET` | `2` | address families / socket types (identical on Linux and the BSDs) *(L80)* |
| `SOCK_STREAM` | `1` |  |
| `SHUT_RD` | `0` | shutdown(2) how *(L84)* |
| `SHUT_WR` | `1` |  |
| `SHUT_RDWR` | `2` |  |
| `INADDR_ANY` | `0` | special IPv4 addresses, in network byte order *(L89)* |
| `INADDR_LOOPBACK` | `16777343` | 127.0.0.1 = htonl($7F000001) *(L90)* |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TResolvedAddrs = array of Net.Sockets.TResolvedAddr;
```

#### record `TSockAddrIn` *(line 115)*

> struct sockaddr_in — exactly 16 bytes on Linux and FreeBSD.  The first two bytes differ per OS (Linux: u16 sin_family; BSD: u8 sin_len + u8 sin_family), so build it with FillSockAddr below rather than assigning sin_family directly.  sin_port and sin_addr are in network byte order.

```pascal
  TSockAddrIn = record
    public sin_family: UInt16;
    public sin_port: UInt16;
    public sin_addr: UInt32;
    public sin_zero: array[0..7] of Byte;
  end;
```

#### record `TResolvedAddr` *(line 250)*

> One address a host name resolved to, ready for socket(2) + connect(2): Family/SockType/Protocol are the socket() arguments and Addr holds the raw struct sockaddr bytes (sockaddr_in or sockaddr_in6) with the port set.

```pascal
  TResolvedAddr = record
    public Family: Int32;
    public SockType: Int32;
    public Protocol: Int32;
    public Addr: string;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function SOL_SOCKET(): Int32; external name '_SolSocket';` | `Res := SOL_SOCKET();` | OS-divergent socket constants, resolved by the linked rtl.platform.layout.<os> seam (e.g. SOL_SOCKET is 1 on Linux but $FFFF on FreeBSD).  Functions rather than consts so ONE compiled unit serves every target. *(L96)* |
| `function SO_REUSEADDR(): Int32; external name '_SoReuseAddr';` | `Res := SO_REUSEADDR();` | *(L97)* |
| `function SO_REUSEPORT(): Int32; external name '_SoReusePort';` | `Res := SO_REUSEPORT();` | SO_REUSEPORT lets several sockets bind the SAME address:port; the kernel load-balances incoming connections across them.  This is how NGINX/Envoy — and the fiber server's per-worker-listener path (design [#listener-scaling]) — eliminate the single-acceptor bottleneck. *(L102)* |
| `function MSG_NOSIGNAL(): Int32; external name '_MsgNoSignal';` | `Res := MSG_NOSIGNAL();` | send(2) flag: a write to a peer-closed socket returns EPIPE instead of raising SIGPIPE (whose default action terminates the process). *(L105)* |
| `function SO_NOSIGPIPE(): Int32; external name '_SoNoSigPipe';` | `Res := SO_NOSIGPIPE();` | Socket option with the same purpose, for the OS that has no MSG_NOSIGNAL: SO_NOSIGPIPE on macOS, 0 where MSG_NOSIGNAL already does the job. *(L108)* |
| `function Socket(ADomain: Int32; AType: Int32; AProtocol: Int32): Int32; external name 'socket';` | `Res := Socket(0, 0, 0);` | *(L124)* |
| `function Bind(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32; external name 'bind';` | `Res := Bind(0, AAAddr, 0);` | *(L126)* |
| `function Listen(AFd: Int32; ABacklog: Int32): Int32; external name 'listen';` | `Res := Listen(0, 0);` | *(L128)* |
| `function Accept(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32; external name 'accept';` | `Res := Accept(0, AAAddr, AAAddrLen);` | *(L130)* |
| `function Connect(AFd: Int32; AAddr: Pointer; AAddrLen: Int32): Int32; external name 'connect';` | `Res := Connect(0, AAAddr, 0);` | *(L132)* |
| `function SetSockOpt(AFd: Int32; ALevel: Int32; AOptName: Int32; AOptVal: Pointer; AOptLen: Int32): Int32; external name 'setsockopt';` | `Res := SetSockOpt(0, 0, 0, AAOptVal, 0);` | *(L134)* |
| `function Recv(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64; external name 'recv';` | `Res := Recv(0, AABuf, 0, 0);` | *(L136)* |
| `function Send(AFd: Int32; ABuf: Pointer; ALen: Int64; AFlags: Int32): Int64; external name 'send';` | `Res := Send(0, AABuf, 0, 0);` | *(L138)* |
| `function CloseSocket(AFd: Int32): Int32; external name 'close';` | `Res := CloseSocket(0);` | *(L140)* |
| `function Shutdown(AFd: Int32; AHow: Int32): Int32; external name 'shutdown';` | `Res := Shutdown(0, 0);` | *(L142)* |
| `function Htons(AHostShort: UInt16): UInt16; external name 'htons';` | `Res := Htons(0);` | *(L144)* |
| `function Ntohs(ANetShort: UInt16): UInt16; external name 'ntohs';` | `Res := Ntohs(0);` | *(L146)* |
| `function GetSockName(AFd: Int32; AAddr: Pointer; AAddrLen: Pointer): Int32; external name 'getsockname';` | `Res := GetSockName(0, AAAddr, AAAddrLen);` | *(L148)* |
| `function IPv4(A: Byte; B: Byte; C: Byte; D: Byte): UInt32;` | `Res := IPv4(0, 0, 0, 0);` | Build a network-order IPv4 address from its four octets, e.g. IPv4(192,168,0,1).  Suitable for the AAddr argument below. *(L155)* |
| `function ParseIPv4(const AText: string; out AAddr: UInt32): Boolean;` | `Res := ParseIPv4('...', OutAAddr);` | Parse a dotted-quad string ("127.0.0.1") into a network-order IPv4 address. Returns True on success.  Does not resolve host names; ResolveHost below does, for IPv4 and IPv6. *(L160)* |
| `procedure FillSockAddr(var AAddr: TSockAddrIn; AIp: UInt32; APort: UInt16);` | `FillSockAddr(OutAAddr, 0, 0);` | Fill AAddr for AF_INET with AIp (network order) and APort (HOST order) via the per-OS layout seam — the only correct way to build a TSockAddrIn (see the type's note on the OS-divergent first two bytes). *(L165)* |
| `function TcpListen(AAddr: UInt32; APort: UInt16; ABacklog: Int): Int;` | `Res := TcpListen(0, 0, 0);` | Open a listening TCP server socket on AAddr (network-order IPv4, e.g. INADDR_LOOPBACK, INADDR_ANY, or IPv4(...)) and APort.  Sets SO_REUSEADDR. Returns the listening fd, or -1 on failure. *(L172)* |
| `function TcpListenLocal(APort: UInt16; ABacklog: Int): Int;` | `Res := TcpListenLocal(0, 0);` | Convenience: TcpListen bound to 127.0.0.1 only (no external exposure). *(L175)* |
| `function TcpListenReusePort(AAddr: UInt32; APort: UInt16; ABacklog: Int): Int;` | `Res := TcpListenReusePort(0, 0, 0);` | Like TcpListen but ALSO sets SO_REUSEPORT, so several workers may each open their own listening socket on the same AAddr:APort and let the kernel load-balance accepts across them (design [#listener-scaling]).  Returns the listening fd, or -1 on failure. *(L181)* |
| `function TcpListenEphemeral(AAddr: UInt32; ABacklog: Int; out APort: UInt16): Int;` | `Res := TcpListenEphemeral(0, 0, OutAPort);` | Open a listening socket on AAddr with an OS-chosen ephemeral port (bind to port 0), then report the actual port the kernel assigned in APort (host byte order).  Used by the FTP server's PASV path: the server needs a fresh data port per transfer and must tell the client which one.  Returns the listening fd, or -1 on failure (APort then 0). *(L188)* |
| `function TcpConnect(AAddr: UInt32; APort: UInt16): Int;` | `Res := TcpConnect(0, 0);` | Connect to AAddr:APort (AAddr is a network-order IPv4).  Returns the connected fd, or -1 on failure. *(L192)* |
| `function TcpConnectLocal(APort: UInt16): Int;` | `Res := TcpConnectLocal(0);` | Convenience: connect to 127.0.0.1:APort. *(L195)* |
| `function AcceptConn(AListenFd: Int): Int;` | `Res := AcceptConn(0);` | Accept the next pending connection on a listening socket.  Returns the connected fd, or -1 (e.g. on a non-blocking socket with nothing waiting). The connection is always BLOCKING, whatever the listener's mode: macOS and the BSDs copy O_NONBLOCK from the listener to the accepted socket and Linux does not, so without this a server that polls a non-blocking listener would get blocking connections on one OS and non-blocking ones on another.  Call MakeNonBlocking on the result if that is what you want. *(L204)* |
| `function RecvString(AFd: Int; AMaxBytes: Int): string;` | `Res := RecvString(0, 0);` | Receive up to AMaxBytes from AFd and return them as a string (raw bytes). Returns '' on EOF or error.  A short read is normal for a stream socket; callers needing a fixed amount must loop. *(L209)* |
| `procedure Close(AFd: Int);` | `Close(0);` | Close a socket fd. *(L212)* |
| `procedure MakeNonBlocking(AFd: Int);` | `MakeNonBlocking(0);` | Make AFd non-blocking (accept/recv return immediately when nothing waits). *(L215)* |
| `procedure MakeBlocking(AFd: Int);` | `MakeBlocking(0);` | Make AFd blocking again (the inverse of MakeNonBlocking). *(L218)* |
| `function IsNonBlocking(AFd: Int): Boolean;` | `Res := IsNonBlocking(0);` | True if AFd is in non-blocking mode. *(L221)* |
| `function SendAll(AFd: Int; const S: string): Boolean;` | `Res := SendAll(0, '...');` | Send the whole string, looping until every byte is written.  Uses MSG_NOSIGNAL so a dead peer yields a False result rather than SIGPIPE. Works on a non-blocking socket too: when the send buffer is full it waits for room rather than failing, and leaves the socket's mode as it found it. Returns True on success. *(L228)* |
| `function BytesToString(ABuf: Pointer; ACount: Int): string;` | `Res := BytesToString(AABuf, 0);` | Convert ACount bytes at ABuf into a Blaise string (raw bytes). *(L231)* |
| `procedure SuppressSigPipe(AFd: Int);` | `SuppressSigPipe(0);` | Make a write to AFd after the peer has gone fail with EPIPE rather than raise SIGPIPE.  Every socket this unit creates or accepts already has it; call it on a socket made with the raw Socket binding.  A no-op where MSG_NOSIGNAL covers each send (Linux, FreeBSD); sets SO_NOSIGPIPE on macOS, which has no MSG_NOSIGNAL. *(L238)* |
| `procedure IgnoreSigPipe();` | `IgnoreSigPipe();` | Ignore SIGPIPE process-wide so a write to a closed socket cannot terminate the process.  Call once at startup. *(L242)* |
| `function ResolveHost(const AHost: string; APort: UInt16): TResolvedAddrs;` | `Res := ResolveHost('...', 0);` | Resolve AHost (a DNS name, 'localhost', or a numeric IPv4/IPv6 literal; an IPv6 literal may keep its URL brackets, '[::1]') to the TCP addresses to try for APort, in the system's preferred order (RFC 6724: getaddrinfo sorts them).  IPv6 addresses are returned only when the host has IPv6 configured (AI_ADDRCONFIG).  Returns an empty array when the name does not resolve. Uses the C library's getaddrinfo, so /etc/hosts, the system resolver and (on macOS) per-domain resolver settings such as a VPN's all apply.  It is a BLOCKING call: run directly under a fiber scheduler it would hold the worker thread for the duration of the lookup, stalling the other fibers on it (the DNS pinning hazard of docs/async-networking-design.adoc).  Fiber code should call async.io.ResolveHostFiber, which does the lookup on a helper thread; TTcpClient.Connect already does.  Lookups are normally served from a cache in milliseconds; a cold lookup against a slow resolver can take seconds. *(L272)* |
| `function WaitFd(AFd: Int; AForWrite: Boolean; ATimeoutMs: Int64): Int;` | `Res := WaitFd(0, True, 0);` | Wait until AFd is readable (AForWrite = False) or writable (True), for at most ATimeoutMs milliseconds (<= 0 waits indefinitely).  Uses poll(2) and blocks the calling thread -- the scheduler-free counterpart of parking a fiber.  Returns 1 when ready (a hang-up or error condition also counts: the next call on AFd then reports it), 0 on timeout, negative on error. *(L279)* |

---

## Unit `Net.Tcp`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Tcp.pas`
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

#### class `TTcpConn` *(line 40)*

> A connected TCP stream.  Owns the fd: Close (or Free) shuts it down. Read/Write are the fiber-parking equivalents of recv/send; ReadLine accumulates until an LF (the trailing CR, if any, is stripped).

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Fd` | `Int` | `read` |  |
| `Closed` | `Boolean` | `read` |  |
| `ReadTimeoutMs` | `Int64` | `read / write` | The longest one Read (or one wait for more bytes inside ReadFull / ReadLine) may wait for data, in milliseconds; 0 (the default) waits indefinitely.  When it passes, the read returns what it has ('' from Read) and the connection counts as closed. *(L88)* |
| `WriteTimeoutMs` | `Int64` | `read / write` | The longest Write may wait for room in the send buffer, in milliseconds; 0 (the default) waits indefinitely.  When it passes, Write returns False and the connection counts as closed. *(L92)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AFd: Int);` | Take ownership of an already-connected fd (set non-blocking here). *(L49)* |
| `public` | `procedure Destroy(); override;` | *(L50)* |
| `public` | `function Read(AMaxBytes: Int): string;` | Read up to AMaxBytes into a fresh string.  Returns the bytes read; '' means the peer closed (EOF) or an error occurred (see Closed).  A short read is normal for a stream — callers wanting a fixed amount must loop (or use ReadFull). *(L56)* |
| `public` | `function ReadFull(ACount: Int): string;` | Read exactly ACount bytes (looping over short reads).  Returns fewer than ACount only on EOF/error.  Returns '' for ACount <= 0. *(L60)* |
| `public` | `function Write(const AData: string): Boolean;` | Write the whole string, looping over short writes.  Returns True when every byte was accepted, False on peer close / error. *(L64)* |
| `public` | `function ReadLine(out ALine: string): Boolean;` | Read one line terminated by LF (CRLF and bare LF both work; the line returned excludes the terminator).  Returns True and the line in ALine; False on EOF before any terminator (ALine then holds whatever partial bytes arrived).  Buffers over-read bytes for the next call. *(L70)* |
| `public` | `procedure Unread(const AData: string);` | Push AData back to the front of the read buffer so the next Read/ReadFull/ ReadLine sees it first.  Used by higher layers (e.g. Net.Http.Client) that over-read past a framing boundary and must return the surplus bytes to the stream. *(L76)* |
| `public` | `procedure Close();` | Close the underlying fd (idempotent). *(L79)* |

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

#### class `TTcpClient` *(line 96)*

> Dials outbound TCP connections.

- **Kế thừa**: `TObject`

```pascal
  TTcpClient = class
    private FConnectTimeoutMs: Int64;
    public function Connect(const AHost: string; APort: UInt16): TTcpConn;
    public property ConnectTimeoutMs: Int64 read FConnectTimeoutMs write FConnectTimeoutMs;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `ConnectTimeoutMs` | `Int64` | `read / write` | The longest one connection attempt may take, in milliseconds; 0 (the default) leaves it to the operating system, which gives up after a minute or more.  The limit applies to each resolved address in turn. *(L113)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Connect(const AHost: string; APort: UInt16): TTcpConn;` | Connect to AHost on APort.  AHost is a DNS name, 'localhost', or a numeric IPv4 or IPv6 address (an IPv6 literal may keep its URL brackets). A name is resolved with Net.Sockets.ResolveHost and every address it yields is tried in order until one connects, so a host that offers both IPv6 and IPv4 still connects when one family is unreachable.  Works with or without a running fiber scheduler.  Returns a connected TTcpConn (caller owns it) or nil when the name does not resolve or no address accepts the connection. *(L108)* |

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

#### class `TTcpServer` *(line 127)*

> A fiber-per-connection TCP server.  Start binds+listens; Serve runs the accept loop (spawning a handler fiber per connection) until Stop is called or the listen socket errors.  Serve MUST be driven from inside a fiber (it uses FiberAccept, which parks the calling fiber).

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Port` | `UInt16` | `read` |  |
| `ListenFd` | `Int` | `read` |  |
| `Running` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(APort: UInt16; AReusePort: Boolean = <default>);` | APort to listen on; AReusePort opens the socket with SO_REUSEPORT so several workers may each run their own TTcpServer on the same port. *(L138)* |
| `public` | `procedure Destroy(); override;` | *(L139)* |
| `public` | `function Start(): Boolean;` | Bind + listen on 127.0.0.1:APort.  Returns False on failure. *(L142)* |
| `public` | `function StartOn(AAddr: UInt32): Boolean;` | Bind + listen on AAddr (network-order IPv4, e.g. INADDR_ANY):APort. *(L145)* |
| `public` | `procedure Serve(AHandler: IConnHandler);` | Accept loop: for each connection spawn a fiber running AHandler.Handle on a fresh TTcpConn.  Returns when Stop is called (or on a fatal accept error).  Drive from inside a fiber under a scheduler. *(L150)* |
| `public` | `procedure Stop();` | Ask Serve to stop and close the listen socket; the next accept unblocks and Serve returns.  Safe to call from another fiber. *(L154)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 1 | **Vars**: 1 | **Routines**: 4 | **Source**: `Net.Tls.Provider.pas`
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
| Tên | Giá trị | Mô tả |
|---|---|---|
| `OpenSSLInstallHint` | `'Install the x64 OpenSSL 3 DLLs (libssl-3-x64.dll and libcrypto-3-x64.dll), for example "Win64 OpenSSL Light" from https://slproweb.com/products/Win32OpenSSL.html, or copy both DLLs next to the program.'` |  |

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `GTlsProvider` | `TTlsProvider` | The active provider.  nil until installed (InstallOpenSSLProvider or an application-supplied provider).  L5 components raise a clear runtime error when TLS is requested and this is nil, rather than failing to link. *(L192)* |

#### class `TTlsConn` *(line 57)*

> A TLS connection: wraps an SSL object + two memory BIOs + a transport fd. Read/Write move PLAINTEXT; the ciphertext pump is internal and fiber-aware. Handshake completes the TLS negotiation.  Close sends close-notify then frees the SSL object.  The transport fd is NOT owned (the caller/TTcpConn owns it), so Close leaves it open for the owner to close.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Fd` | `Int` | `read` |  |
| `Closed` | `Boolean` | `read` |  |
| `IoTimeoutMs` | `Int64` | `read / write` | The longest one wait on the transport may take, in milliseconds, during Handshake, Read and Write; 0 (the default) waits indefinitely.  When it passes, the operation fails as if the peer had closed. *(L106)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function FlushOut(): Boolean;` | Drain wbio to the socket (FiberSend all pending ciphertext). *(L63)* |
| `private` | `function PumpIn(): Int64;` | Read one chunk of ciphertext from the socket into rbio.  Returns >0 on progress, 0 on EOF, <0 on error/timeout. *(L66)* |
| `private` | `function DriveIo(AErr: Int): Boolean;` | Retry loop shared by Handshake/Read/Write: given the SSL_get_error code after an SSL op, pump the BIOs and return True to retry, False to stop (fatal / EOF). *(L70)* |
| `protected` | `constructor CreateBase(AFd: Int; AIsServer: Boolean);` | *(L76)* |
| `public` | `constructor Create(ASsl: Pointer; AFd: Int; AIsServer: Boolean);` | Wrap an SSL object (already created + configured by the context) around the transport fd.  Creates the two memory BIOs and attaches them. *(L80)* |
| `public` | `procedure Destroy(); override;` | *(L81)* |
| `public` | `function Handshake(): Boolean; virtual;` | Complete the TLS handshake (parking the fiber while the network round-trip is in flight).  Returns True on success, False on failure (verification failure, protocol error, or transport EOF). *(L86)* |
| `public` | `function Read(AMaxBytes: Int): string; virtual;` | Read up to AMaxBytes of PLAINTEXT.  Returns the bytes read; '' on clean close-notify / EOF / error (see Closed). *(L90)* |
| `public` | `function Write(const AData: string): Boolean; virtual;` | Write all of ADATA as plaintext (encrypted on the wire).  Returns True when every byte was accepted, False on error / peer close. *(L94)* |
| `public` | `procedure Close(); virtual;` | Send TLS close-notify (best effort) and free the SSL object.  Idempotent. Does NOT close the transport fd. *(L98)* |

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

#### class `TTlsContext` *(line 112)*

> A TLS context (wraps an SSL_CTX).  A client context verifies+SNIs by default; a server context is loaded with a certificate + private key. NewConn wraps a transport fd in a fresh TTlsConn ready to Handshake.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Ctx` | `Pointer` | `read` |  |
| `IsServer` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `constructor CreateBase(AIsServer: Boolean);` | *(L117)* |
| `public` | `constructor Create(ACtx: Pointer; AIsServer: Boolean);` | *(L119)* |
| `public` | `procedure Destroy(); override;` | *(L120)* |
| `public` | `function NewConn(AFd: Int; const AHostName: string): TTlsConn; virtual;` | Create a TTlsConn over AFd.  For a client, AHostName drives SNI and the hostname-verification check (pass '' to skip SNI/host-match — only sensible when the context was created with verification off).  For a server, AHostName is ignored. *(L126)* |
| `public` | `function TrustCertFile(const APemPath: string): Boolean; virtual;` | Trust the CA certificate(s) in APemPath for peer verification (client contexts).  Use to pin a private/self-signed CA in addition to (or instead of) the OS trust store.  Returns True on success. *(L131)* |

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

#### class `TTlsProvider` *(line 140)*

> The pluggable TLS port.  A component asks GTlsProvider for a context; it never references OpenSSL symbols directly, so a pure-Pascal provider can be substituted by swapping GTlsProvider with zero change to any component.

- **Kế thừa**: `TObject`

```pascal
  TTlsProvider = class
    public function CreateClientContext(const AVerify: Boolean): TTlsContext; virtual;
    public function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; virtual;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function CreateClientContext(const AVerify: Boolean): TTlsContext; virtual;` | A client context.  AVerify = True (the default posture) turns on peer certificate verification against the OS trust store; AVerify = False disables it (explicit, loud opt-out for self-signed / dev use). *(L145)* |
| `public` | `function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; virtual;` | A server context loaded with a certificate chain + private key. ACertPemPath / AKeyPemPath are PEM file paths. *(L149)* |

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

#### class `TOpenSSLProvider` *(line 153)*

> The OpenSSL-backed provider (libssl.so.3 / libcrypto.so.3 on Linux).

- **Kế thừa**: `TTlsProvider`

```pascal
  TOpenSSLProvider = class(TTlsProvider)
    public constructor Create();
    public function CreateClientContext(const AVerify: Boolean): TTlsContext; override;
    public function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L155)* |
| `public` | `function CreateClientContext(const AVerify: Boolean): TTlsContext; override;` | *(L156)* |
| `public` | `function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;` | *(L157)* |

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

#### class `ETlsUnavailable` *(line 161)*

> Raised when a TLS context is made and OpenSSL cannot be loaded.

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure InstallOpenSSLProvider();` | `InstallOpenSSLProvider();` | Install a TOpenSSLProvider as GTlsProvider (idempotent).  It loads nothing: OpenSSL is loaded when the first context is made.  Call once at startup in a TLS-using program. *(L197)* |
| `function TryLoadOpenSSL(out AReason: string): Boolean;` | `Res := TryLoadOpenSSL(OutAReason);` | Load OpenSSL now, if it is not loaded yet, from the platform's usual library names.  False when it cannot be, with AReason naming the libraries tried and why each failed. *(L202)* |
| `function TryLoadOpenSSLFrom(const ASslNames: array of string; const ACryptoNames: array of string; out AReason: string): Boolean;` | `Res := TryLoadOpenSSLFrom('...', '...', OutAReason);` | As TryLoadOpenSSL, from the given libssl and libcrypto names, tried in pairs (ASslNames[I] with ACryptoNames[I]).  Leaves a loaded OpenSSL in place on failure. *(L207)* |
| `function OpenSSLLoaded(): Boolean;` | `Res := OpenSSLLoaded();` | Whether OpenSSL has been loaded. *(L211)* |

---

## Unit `Net.Tls.SChannel`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Net.Tls.SChannel.pas`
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

#### class `TSChannelConn` *(line 22)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function SendAllRaw(P: Pointer; Len: Int64): Boolean;` | *(L42)* |
| `private` | `function RecvChunk(): Int64;` | *(L43)* |
| `private` | `procedure AppendIn(P: Pointer; Len: Int64);` | *(L44)* |
| `private` | `procedure ConsumeIn(N: Int64);` | *(L45)* |
| `private` | `procedure SetDecrypted(P: Pointer; Len: Int64);` | *(L46)* |
| `public` | `constructor CreateSChannel(AFd: Int; const AHostName: string; AVerify: Boolean);` | *(L48)* |
| `public` | `procedure Destroy(); override;` | *(L49)* |
| `public` | `function Handshake(): Boolean; override;` | *(L50)* |
| `public` | `function Read(AMaxBytes: Int): string; override;` | *(L51)* |
| `public` | `function Write(const AData: string): Boolean; override;` | *(L52)* |
| `public` | `procedure Close(); override;` | *(L53)* |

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

#### class `TSChannelContext` *(line 56)*

- **Kế thừa**: `TTlsContext`

```pascal
  TSChannelContext = class(TTlsContext)
    private FVerify: Boolean;
    public constructor CreateSChannel(AVerify: Boolean);
    public function NewConn(AFd: Int; const AHostName: string): TTlsConn; override;
    public function TrustCertFile(const APemPath: string): Boolean; override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor CreateSChannel(AVerify: Boolean);` | *(L60)* |
| `public` | `function NewConn(AFd: Int; const AHostName: string): TTlsConn; override;` | *(L61)* |
| `public` | `function TrustCertFile(const APemPath: string): Boolean; override;` | *(L62)* |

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

#### class `TSChannelProvider` *(line 65)*

- **Kế thừa**: `TTlsProvider`

```pascal
  TSChannelProvider = class(TTlsProvider)
    public constructor Create();
    public function CreateClientContext(const AVerify: Boolean): TTlsContext; override;
    public function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L67)* |
| `public` | `function CreateClientContext(const AVerify: Boolean): TTlsContext; override;` | *(L68)* |
| `public` | `function CreateServerContext(const ACertPemPath: string; const AKeyPemPath: string): TTlsContext; override;` | *(L69)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure InstallSChannelProvider(AForce: Boolean = <default>);` | `InstallSChannelProvider(True);` | Install TSChannelProvider as GTlsProvider (when nil, or always if AForce=True). *(L73)* |

---

## Unit `Net.Tls`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 5 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Tls.pas`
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

#### class `ETlsError` *(line 35)*

> Raised when TLS is requested but no provider is installed.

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

#### class `TTlsStream` *(line 40)*

> A TLS-secured stream, layered over a plaintext TTcpConn.  Owns both the TTlsConn (the SSL session) and the underlying TTcpConn (the transport). Read/Write move plaintext; Close tears down TLS then the socket.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Closed` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(ATcp: TTcpConn; ACtx: TTlsContext; ATls: TTlsConn);` | Take ownership of a connected TTcpConn, a TTlsContext, and a TTlsConn already created over the TCP fd.  The handshake must already have run (the client/server helpers do this before constructing the stream). *(L50)* |
| `public` | `procedure Destroy(); override;` | *(L51)* |
| `public` | `function Read(AMaxBytes: Int): string;` | Read up to AMaxBytes of plaintext ('' on close/EOF/error). *(L54)* |
| `public` | `function Write(const AData: string): Boolean;` | Write all of ADATA as plaintext (encrypted on the wire). *(L56)* |
| `public` | `procedure Close();` | Close TLS (close-notify) then the transport socket.  Idempotent. *(L58)* |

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

#### class `TTlsClient` *(line 64)*

> Dials outbound TLS connections.

- **Kế thừa**: `TObject`

```pascal
  TTlsClient = class
    public function Connect(const AHost: string; APort: UInt16; const ASniHost: string; AVerify: Boolean = <default>; const ACaFile: string = <default>; AConnectTimeoutMs: Int64 = <default>; AIoTimeoutMs: Int64 = <default>): TTlsStream;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Connect(const AHost: string; APort: UInt16; const ASniHost: string; AVerify: Boolean = <default>; const ACaFile: string = <default>; AConnectTimeoutMs: Int64 = <default>; AIoTimeoutMs: Int64 = <default>): TTlsStream;` | Connect to AHost:APort over TCP, then complete a client-side TLS handshake.  ASniHost is the name sent via SNI and matched against the certificate (typically the DNS name; for a numeric-IP dial pass the name you expect the cert to carry).  AVerify controls peer verification (the security default is True).  ACaFile, when non-empty, is a PEM file of extra trusted CA certificate(s) added to the trust store before the handshake — this lets verify=True succeed against a private/self-signed CA without disabling verification.  AConnectTimeoutMs bounds each TCP connection attempt and AIoTimeoutMs each wait on the socket during the handshake and later reads and writes (both in milliseconds; 0 waits indefinitely). Returns a connected TTlsStream (caller owns it) or nil on TCP/handshake failure.  Raises ETlsError if no provider.  AHost may be a DNS name or a numeric IPv4/IPv6 address (see TTcpClient.Connect). *(L79)* |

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

#### class `TTlsServer` *(line 95)*

> A fiber-per-connection TLS server: a TTcpServer underneath whose per-conn handler wraps each socket in a server-side TTlsConn handshake, then invokes the application's ITlsConnHandler on the secured stream.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Port` | `UInt16` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(APort: UInt16; const ACertPemPath: string; const AKeyPemPath: string);` | APort to listen on; ACertPemPath/AKeyPemPath are the server certificate chain + private key PEM file paths.  Raises ETlsError if no provider. *(L104)* |
| `public` | `procedure Destroy(); override;` | *(L105)* |
| `public` | `function Start(): Boolean;` | Bind + listen on 127.0.0.1:APort.  Returns False on bind failure or if the certificate/key could not be loaded. *(L109)* |
| `public` | `procedure Serve(AHandler: ITlsConnHandler);` | Accept loop: per connection, handshake TLS then call AHandler.Handle on the secured stream.  Drive from inside a fiber under a scheduler. *(L113)* |
| `public` | `procedure Stop();` | Stop the accept loop and close the listen socket. *(L116)* |
| `private` | `function GetPort(): UInt16;` | *(L120)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Net.Http.Client.Tls.pas`
- **Uses**: `SysUtils,Net.Http.Client,Net.Tls`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure InstallHttpTlsDialer();` | `InstallHttpTlsDialer();` | Install the OpenSSL-backed TLS dialer as GHttpTlsDialer (idempotent).  Called automatically by this unit's initialisation; exposed for explicit re-install. *(L36)* |

---

## Unit `Net.Uri`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3 | **Source**: `Net.Uri.pas`
- **Uses**: `SysUtils,Generics.Collections,StrUtils`

### Cây kế thừa Class
```text
TObject
  `-- TUri
```

#### class `TUri` *(line 44)*

> A parsed URI.  Fields are populated by Parse; ToString reconstructs a URL from them.  The query string is additionally decoded into FParams on demand (QueryParam), keyed by the percent-decoded parameter name.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Scheme` | `string` | `read / write` |  |
| `UserInfo` | `string` | `read / write` |  |
| `Host` | `string` | `read / write` |  |
| `Port` | `Int` | `read / write` |  |
| `Path` | `string` | `read / write` |  |
| `Query` | `string` | `read / write` |  |
| `Fragment` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure EnsureParams();` | *(L55)* |
| `public` | `constructor Create();` | *(L57)* |
| `public` | `procedure Destroy(); override;` | *(L58)* |
| `public` | `class function Parse(const AUrl: string): TUri;` | Parse AUrl into a fresh TUri (caller owns the result).  A malformed URL is parsed best-effort: missing components come back empty (or defaulted). *(L62)* |
| `public` | `function ToString(): string; override;` | Rebuild a canonical URL string from the components. *(L65)* |
| `public` | `function QueryParam(const AName: string): string;` | Decoded value of query parameter AName, or '' if absent.  A key present with no '=' yields ''. *(L69)* |
| `public` | `function HasQueryParam(const AName: string): Boolean;` | True if AName appears in the query string (even valueless). *(L72)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function DefaultPortForScheme(const AScheme: string): Int;` | `Res := DefaultPortForScheme('...');` | Default TCP port for a scheme (lower-cased): http=80, https=443, ws=80, wss=443.  Returns 0 for an unknown scheme. *(L85)* |
| `function EncodeComponent(const S: string): string;` | `Res := EncodeComponent('...');` | RFC-3986 percent-encode a single URI component.  Unreserved characters (A-Z a-z 0-9 - _ . ~) pass through; every other byte becomes %XX (uppercase hex). *(L90)* |
| `function DecodeComponent(const S: string): string;` | `Res := DecodeComponent('...');` | Reverse percent-encoding: %XX (either hex case) -> byte.  '+' is left as a literal '+' (see the unit header). *(L94)* |

---

## Unit `Net.WebSocket.Client`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.WebSocket.Client.pas`
- **Uses**: `SysUtils,Net.Tcp,Net.WebSockets`

### Cây kế thừa Class
```text
TObject
  `-- TWebSocketClient
```

#### class `TWebSocketClient` *(line 40)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Connected` | `Boolean` | `read` |  |
| `Closed` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function NextFrame(): TWsFrame;` | Pull one complete frame off the socket, buffering partial reads. *(L47)* |
| `public` | `constructor Create();` | *(L49)* |
| `public` | `procedure Destroy(); override;` | *(L50)* |
| `public` | `function Connect(const AUrl: string): Boolean;` | Parse AUrl (ws://host:port/path), dial, and perform the upgrade handshake. Returns True on a validated 101 response.  wss:// is rejected (see unit header).  The host must be a numeric IPv4 address. *(L55)* |
| `public` | `function SendText(const AData: string): Boolean;` | Send a text/binary message as a single MASKED frame. *(L58)* |
| `public` | `function SendBinary(const AData: string): Boolean;` | *(L59)* |
| `public` | `function SendPing(const AData: string): Boolean;` | Send a masked PING with an optional payload. *(L61)* |
| `public` | `function ReadMessage(out AData: string; out AIsBinary: Boolean): Boolean;` | Read the next complete application message, answering PING with PONG and honouring a CLOSE (returns False).  Reassembles continuation frames. Returns True with the payload in AData (AIsBinary for binary); False on a clean close or EOF/error. *(L67)* |
| `public` | `procedure Close();` | Send a CLOSE frame and mark the connection closed. *(L70)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Net.WebSocket.Server.pas`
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

#### class `TWebSocketConn` *(line 56)*

> A live server-side WebSocket connection.  Wraps a TTcpConn (owned by the connection fiber) and offers message-level send plus a blocking ReadMessage. Server frames are unmasked.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Closed` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function NextFrame(): TWsFrame;` | Pull one complete frame off the socket, buffering partial reads.  Returns a Valid=False frame on EOF/error. *(L63)* |
| `public` | `constructor Create(AConn: TTcpConn);` | Take an already-upgraded TTcpConn (the caller keeps ownership; the conn fiber frees it after the handler returns). *(L67)* |
| `public` | `function SendText(const AData: string): Boolean;` | Send a text message (single unmasked frame). *(L70)* |
| `public` | `function SendBinary(const AData: string): Boolean;` | Send a binary message (single unmasked frame). *(L72)* |
| `public` | `function SendPing(const AData: string): Boolean;` | Send a PING with an optional payload. *(L74)* |
| `public` | `function SendFrame(AOpcode: Int; const AData: string): Boolean;` | Send a raw frame with an explicit opcode (unmasked). *(L76)* |
| `public` | `function ReadMessage(out AData: string; out AIsBinary: Boolean): Boolean;` | Read the next complete application message, transparently answering PING with PONG and honouring a CLOSE (which returns False after echoing the close).  Reassembles continuation frames into one message.  Returns True and the payload in AData (AIsBinary set for binary messages); False on a clean close or EOF/error. *(L83)* |
| `public` | `procedure Close();` | Send a CLOSE frame and mark the connection closed. *(L86)* |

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

#### class `TWebSocketServer` *(line 91)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Port` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(APort: Int; AReusePort: Boolean = <default>);` | *(L96)* |
| `public` | `procedure Destroy(); override;` | *(L97)* |
| `public` | `function Start(): Boolean;` | Bind + listen on 127.0.0.1:Port.  Returns False on failure. *(L99)* |
| `public` | `procedure Serve(AHandler: IWebSocketHandler);` | Run the accept loop, spawning a WebSocket handler fiber per connection. Returns when Stop is called.  Drive from inside a fiber under a scheduler. *(L102)* |
| `public` | `procedure Stop();` | Stop the accept loop and close the listen socket. *(L104)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function WebSocketAcceptHandshake(AConn: TTcpConn): Boolean;` | `Res := WebSocketAcceptHandshake(AAConn);` | Perform the server side of the RFC 6455 handshake on an already-connected TTcpConn: read the HTTP upgrade head, and if it is a valid WebSocket upgrade respond 101 and return True (AConn is now a WebSocket).  Returns False (and sends a 400) if the request is not a valid upgrade. *(L112)* |

---

## Unit `Net.WebSockets`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 6 | **Vars**: 0 | **Routines**: 6 | **Source**: `Net.WebSockets.pas`

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `WS_OP_CONTINUATION` | `0` | RFC 6455 opcodes *(L32)* |
| `WS_OP_TEXT` | `1` |  |
| `WS_OP_BINARY` | `2` |  |
| `WS_OP_CLOSE` | `8` |  |
| `WS_OP_PING` | `9` |  |
| `WS_OP_PONG` | `10` |  |

#### record `TWsFrame` *(line 41)*

> One decoded frame.  Payload holds the unmasked bytes (as a string).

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function WebSocketAccept(const AKey: string): string;` | `Res := WebSocketAccept('...');` | Compute Sec-WebSocket-Accept for a client's Sec-WebSocket-Key (the value echoed back in the 101 handshake response). *(L53)* |
| `function EncodeTextFrame(const APayload: string): string;` | `Res := EncodeTextFrame('...');` | Build an unmasked text frame carrying APayload (server->client). *(L56)* |
| `function EncodeFrame(AOpcode: Int; const APayload: string): string;` | `Res := EncodeFrame(0, '...');` | Build an unmasked frame with an explicit opcode (e.g. WS_OP_BINARY, WS_OP_PING, WS_OP_CLOSE).  Server frames are never masked. *(L60)* |
| `function EncodeMaskedFrame(AOpcode: Int; const APayload: string): string;` | `Res := EncodeMaskedFrame(0, '...');` | Build a MASKED frame with an explicit opcode (client->server).  RFC 6455 5.3 requires every client frame to be masked: the MASK bit is set, a fresh 4-byte masking key is prepended, and the payload is XORed with it.  The key comes from the system CSPRNG (SecureRandomBytes) so it varies per frame; the value is only used for framing, not confidentiality.  DecodeFrame reverses it. *(L67)* |
| `function EncodeMaskedTextFrame(const APayload: string): string;` | `Res := EncodeMaskedTextFrame('...');` | Build a MASKED text frame (client->server) carrying APayload. *(L70)* |
| `function DecodeFrame(const ABuffer: string): TWsFrame;` | `Res := DecodeFrame('...');` | Parse the first frame in ABuffer.  Returns Valid=False (Consumed=0) if the buffer does not yet hold a complete frame — read more bytes and retry. *(L74)* |

---

## Unit `Numerics.Decimal`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 6 | **Source**: `Numerics.Decimal.pas`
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

#### class `EDecimalError` *(line 70)*

> Base class for all errors raised by this unit.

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

#### class `EDecimalParse` *(line 73)*

> Raised by DecFromStr when the input is not a valid decimal literal.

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

#### class `EDecimalOverflow` *(line 76)*

> Raised when a value would exceed an internal bound (reserved).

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

#### class `EDecimalRounding` *(line 81)*

> Raised when rmUnnecessary rounding is requested but rounding is actually needed (i.e. the operation could not be performed exactly at the target scale).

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

#### class `TStandardRounding` *(line 126)*

> Concrete IRoundingStrategy for the eight standard TRoundingMode behaviours; obtained via StandardRounding(Mode).  Exposed so it can be subclassed or referenced, though most users go through the enum overloads.

- **Kế thừa**: `TObject`

```pascal
  TStandardRounding = class(TObject)
    public FMode: TRoundingMode;
    public constructor Create(AMode: TRoundingMode);
    public function RoundIncrement(Negative: Boolean; LastKeptDigit: Int; DiscardedCompareHalf: Int; AnyDiscarded: Boolean): Boolean;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AMode: TRoundingMode);` | *(L128)* |
| `public` | `function RoundIncrement(Negative: Boolean; LastKeptDigit: Int; DiscardedCompareHalf: Int; AnyDiscarded: Boolean): Boolean;` | *(L129)* |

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

#### record `TDecimal` *(line 143)*

> An exact base-10 number.  See the unit header for the design rationale. Phase 0 surface (this file currently implements construction, formatting and queries on the inline/compact path only).  Arithmetic, value equality, inflation to the limb array and rounding land in later phases.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Scale(): Int;` | Number of fraction digits (the stored scale).  May be negative. @returns the signed scale. *(L159)* |
| `public` | `function IsZero(): Boolean;` | Tests whether this value is exactly zero (any scale). @returns True iff the numeric value is zero. *(L163)* |
| `public` | `function Sign(): Int;` | Sign of the value. @returns -1 if negative, 0 if zero, +1 if positive. *(L167)* |
| `public` | `function Add(const B: TDecimal): TDecimal;` | Sum of Self and B.  The result scale is max(Self.Scale, B.Scale) — the exact-arithmetic rule (no rounding, no precision loss).  Addends are aligned to the common scale first. @param B the value to add. @returns Self + B. @raises EDecimalOverflow if the exact result exceeds the compact range (limb-array support lands in a later phase). *(L176)* |
| `public` | `function Subtract(const B: TDecimal): TDecimal;` | Difference Self - B.  Result scale is max(Self.Scale, B.Scale). @param B the value to subtract. @returns Self - B. @raises EDecimalOverflow if the exact result exceeds the compact range. *(L182)* |
| `public` | `function Multiply(const B: TDecimal): TDecimal;` | Exact product Self * B.  The result scale is Self.Scale + B.Scale (the exact-arithmetic rule for multiplication — scales add).  No rounding is applied; use RoundTo afterwards to pin a fixed result scale. @param B the multiplicand. @returns the exact product. *(L189)* |
| `public` | `function Negate(): TDecimal;` | Arithmetic negation (-Self).  The scale is preserved. @returns the value with opposite sign. *(L193)* |
| `public` | `function Abs(): TDecimal;` | Absolute value (\|Self\|).  The scale is preserved. @returns the non-negative magnitude. *(L197)* |
| `public` | `function Divide(const B: TDecimal; TargetScale: Int; Mode: TRoundingMode): TDecimal; overload;` | Divides Self by B, producing a result with exactly TargetScale fraction digits, rounded according to Mode. Unlike Java's BigDecimal.divide there is no overload that throws on a non-terminating quotient (e.g. 1/3) or silently truncates — division always carries an explicit target scale and rounding mode/strategy. @param B           the divisor; dividing by zero raises EDivByZero. @param TargetScale fraction digits in the result (signed). @param Mode        rounding mode for the dropped remainder.  rmHalfEven (banker's) is the recommended money default. @returns           the quotient at TargetScale. @raises EDivByZero       if B is zero. @raises EDecimalRounding if Mode is rmUnnecessary and rounding was needed. *(L213)* |
| `public` | `function Divide(const B: TDecimal; TargetScale: Int; const Strategy: IRoundingStrategy): TDecimal; overload;` | As above, but rounding is delegated to a custom strategy (the extension point for cash rounding and currency-specific rules). @param B           the divisor; zero raises EDivByZero. @param TargetScale fraction digits in the result. @param Strategy    the rounding strategy to apply. @returns           the quotient at TargetScale. *(L222)* |
| `public` | `function RoundTo(NewScale: Int; Mode: TRoundingMode): TDecimal; overload;` | Returns Self rounded to NewScale fraction digits using Mode.  Increasing the scale pads with zeros (exact); decreasing it rounds. @param NewScale the target fraction-digit count. @param Mode     the rounding mode. @returns        Self at NewScale. @raises EDecimalRounding if Mode is rmUnnecessary and rounding was needed. *(L231)* |
| `public` | `function RoundTo(NewScale: Int; const Strategy: IRoundingStrategy): TDecimal; overload;` | As above, with a custom rounding strategy. @param NewScale the target fraction-digit count. @param Strategy the rounding strategy. @returns        Self at NewScale. *(L237)* |
| `public` | `function SetScale(NewScale: Int; Mode: TRoundingMode): TDecimal;` | Alias of RoundTo(NewScale, Mode), named for parity with .NET/Java setScale. @param NewScale the target fraction-digit count. @param Mode     the rounding mode. @returns        Self at NewScale. *(L244)* |
| `public` | `function Compare(const B: TDecimal): Int32;` | Three-way VALUE comparison.  The two operands are aligned to a common scale before comparing, so 2.0 and 2.00 compare equal — the scale does NOT participate in ordering (this is the deliberate fix for Java BigDecimal's scale-sensitive equals/compareTo split). @param B the value to compare against. @returns -1 if Self < B, 0 if Self = B, +1 if Self > B. *(L252)* |
| `public` | `function Equals(const B: TDecimal): Boolean;` | Value equality.  2.0 equals 2.00 (contrast Java, where they are unequal). @param B the value to compare against. @returns True iff Self and B have the same numeric value. *(L257)* |
| `public` | `function GetHashCode(): Int32;` | Hash code consistent with Equals: two value-equal decimals (e.g. 2.0 and 2.00) hash the same, because the hash is computed over the value with trailing zeros removed.  This makes TDecimal safe as a dictionary key, unlike Java's BigDecimal whose hashCode folds in the scale. @returns a hash of the numeric value. *(L264)* |
| `public` | `function ToString(): string;` | Canonical decimal text, scale-preserving, NEVER in scientific notation. A value with scale 4 always renders with four fraction digits (e.g. '4.0000'); a negative scale renders the trailing zeros as integer digits (e.g. unscaled 6 scale -2 renders '600'). @returns the plain decimal string. *(L271)* |
| `public` | `function ToPlainString(): string;` | Identical to ToString.  Named for parity with Java's toPlainString and to document the guarantee that no exponent form is ever produced. @returns the plain decimal string. *(L276)* |
| `public` | `function StripTrailingZeros(): TDecimal;` | Returns a value EQUAL to Self with trailing fraction zeros removed (the minimal scale that still represents the value exactly).  E.g. 4.0000 -> 4 (scale 0), 1.2300 -> 1.23.  Never produces scientific notation, unlike Java's stripTrailingZeros (which can yield 6E+2 for 600). @returns the value with minimal scale. *(L283)* |
| `public` | `function ToDouble(): Float64;` | Converts to the nearest Double.  Lossy: a Double cannot represent most decimals exactly, so use this only at the boundary with floating-point APIs, never for further exact arithmetic. @returns the closest Double. *(L289)* |
| `public` | `function ToInt64(): Int64;` | Truncates toward zero to a 64-bit integer (drops any fraction). @returns the integer part. @raises EDecimalOverflow if the integer part does not fit in Int64. *(L294)* |
| `public` | `class operator Add(const A: TDecimal; const B: TDecimal): TDecimal; overload;` | Operators.  Each delegates to the method of the same meaning, so the two forms always agree: A + B is A.Add(B), A < B is A.Compare(B) < 0. Comparison is by value (2.0 = 2.00), as Compare and Equals are. There is deliberately no `/`: a division needs an explicit target scale and rounding mode, so it stays the Divide method. *(L301)* |
| `public` | `class operator Subtract(const A: TDecimal; const B: TDecimal): TDecimal; overload;` | *(L302)* |
| `public` | `class operator Multiply(const A: TDecimal; const B: TDecimal): TDecimal; overload;` | *(L303)* |
| `public` | `class operator Multiply(const A: TDecimal; B: Int): TDecimal; overload;` | *(L304)* |
| `public` | `class operator Multiply(A: Int; const B: TDecimal): TDecimal; overload;` | *(L305)* |
| `public` | `class operator Negative(const A: TDecimal): TDecimal; overload;` | *(L306)* |
| `public` | `class operator Equal(const A: TDecimal; const B: TDecimal): Boolean; overload;` | *(L307)* |
| `public` | `class operator NotEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;` | *(L308)* |
| `public` | `class operator LessThan(const A: TDecimal; const B: TDecimal): Boolean; overload;` | *(L309)* |
| `public` | `class operator GreaterThan(const A: TDecimal; const B: TDecimal): Boolean; overload;` | *(L310)* |
| `public` | `class operator LessThanOrEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;` | *(L311)* |
| `public` | `class operator GreaterThanOrEqual(const A: TDecimal; const B: TDecimal): Boolean; overload;` | *(L312)* |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function DecFromInt(V: Int): TDecimal;` | `Res := DecFromInt(0);` | Builds a TDecimal from a 32-bit signed integer (scale 0). @param V the integer value. @returns the exact decimal V. *(L322)* |
| `function DecFromInt64(V: Int64): TDecimal;` | `Res := DecFromInt64(0);` | Builds a TDecimal from a 64-bit signed integer (scale 0). @param V the integer value. @returns the exact decimal V. *(L327)* |
| `function DecFromStr(const S: string): TDecimal;` | `Res := DecFromStr('...');` | Parses an exact decimal from its textual form.  This is the recommended way to introduce a decimal literal because it is exact — there is no binary-float rounding on the path (contrast DecFromFloat). Accepts an optional leading '+' or '-', a run of digits, and an optional single '.' followed by more digits (e.g. '-19.99', '0.0001', '600', '+5'). The scale of the result is the number of digits after the point.  Values too large for the Int64 compact path automatically inflate — there is no size limit beyond available memory. @param S the decimal literal. @returns the exact decimal value. @raises EDecimalParse if S is empty or malformed. *(L342)* |
| `function DecFromFloat(V: Float64): TDecimal;` | `Res := DecFromFloat(1.0);` | Builds a TDecimal from a Double using its SHORTEST decimal representation — the value you would see printed (DecFromFloat(0.1) is exactly 0.1, NOT the 0.1000000000000000055... that the raw binary holds).  This is the safe, almost always intended conversion, and the deliberate fix for Java BigDecimal's double-constructor trap. @param V the Double value. @returns the shortest exact decimal equal to V's printed form. *(L351)* |
| `function DecFromFloatExact(V: Float64): TDecimal;` | `Res := DecFromFloatExact(1.0);` | Builds a TDecimal from the Double's binary value to high precision, exposing the representation error (DecFromFloatExact(0.1) carries the 0.100000...005... tail).  This is almost never what you want — it is provided, explicitly named, so the dangerous path is opt-in rather than the default. @param V the Double value. @returns the high-precision decimal of V's actual binary value. *(L359)* |
| `function StandardRounding(Mode: TRoundingMode): IRoundingStrategy;` | `Res := StandardRounding(AMode);` | Returns a ready-made IRoundingStrategy implementing one of the eight standard TRoundingMode behaviours.  This is how the enum overloads of Divide/RoundTo delegate to the single strategy-based code path. @param Mode the standard rounding mode. @returns a strategy object implementing that mode. *(L370)* |

---

## Unit `Numerics.Money`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9 | **Source**: `Numerics.Money.pas`
- **Uses**: `SysUtils,Numerics.Decimal`

### Cây kế thừa Class
```text
Exception
  `-- EMoneyError
      `-- EMoneyMismatch
```

#### class `EMoneyError` *(line 61)*

> Base class for all errors raised by this unit.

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

#### class `EMoneyMismatch` *(line 65)*

> Raised when an operation combines two TMoney values of different currencies (e.g. USD + JPY).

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

#### record `TMoney` *(line 74)*

> A monetary amount in a single currency.  See the unit header for the design rationale.  The amount is always held at the currency's default scale (banker's-rounded on every operation).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Amount(): TDecimal;` | The amount as an exact TDecimal (at the currency scale). @returns the monetary amount. *(L82)* |
| `public` | `function CurrencyCode(): string;` | The ISO-4217 currency code (upper-case). @returns the currency code string. *(L86)* |
| `public` | `function IsZero(): Boolean;` | Tests whether the amount is exactly zero. @returns True iff the amount is zero. *(L90)* |
| `public` | `function Sign(): Int;` | Sign of the amount. @returns -1 if negative, 0 if zero, +1 if positive. *(L94)* |
| `public` | `function Add(const B: TMoney): TMoney; overload;` | Sum of Self and B.  Both must be the same currency; the result is in that currency, normalised to its scale.  The no-mode form uses banker's rounding (rmHalfEven); the others let the caller pick the rounding mode or a custom strategy for the (rare) case where the addends' common scale exceeds the currency scale. @param B the amount to add. @returns Self + B. @raises EMoneyMismatch if the currencies differ. *(L104)* |
| `public` | `function Add(const B: TMoney; Mode: TRoundingMode): TMoney; overload;` | *(L105)* |
| `public` | `function Add(const B: TMoney; const Strategy: IRoundingStrategy): TMoney; overload;` | *(L106)* |
| `public` | `function Subtract(const B: TMoney): TMoney; overload;` | Difference Self - B.  Both must be the same currency.  Rounding control as for Add. @param B the amount to subtract. @returns Self - B. @raises EMoneyMismatch if the currencies differ. *(L113)* |
| `public` | `function Subtract(const B: TMoney; Mode: TRoundingMode): TMoney; overload;` | *(L114)* |
| `public` | `function Subtract(const B: TMoney; const Strategy: IRoundingStrategy): TMoney; overload;` | *(L115)* |
| `public` | `function Negate(): TMoney;` | Arithmetic negation (-Self), same currency and scale.  Exact — no rounding. @returns the amount with opposite sign. *(L119)* |
| `public` | `function Multiply(const Factor: TDecimal): TMoney; overload;` | Scales the amount by a dimensionless TDecimal factor (e.g. unit price * quantity, or amount * tax-rate), re-normalising to the currency scale. The no-mode form uses banker's rounding (rmHalfEven); the others take an explicit rounding mode or custom strategy.  The currency is preserved. @param Factor the multiplier. @returns Self * Factor at the currency scale. *(L127)* |
| `public` | `function Multiply(const Factor: TDecimal; Mode: TRoundingMode): TMoney; overload;` | *(L128)* |
| `public` | `function Multiply(const Factor: TDecimal; const Strategy: IRoundingStrategy): TMoney; overload;` | *(L129)* |
| `public` | `function MultiplyInt(Quantity: Int): TMoney;` | Scales the amount by an integer quantity.  Exact at the currency scale (an integer multiply introduces no new fraction digits), so no rounding mode is needed.  The currency is preserved. @param Quantity the integer multiplier. @returns Self * Quantity. *(L136)* |
| `public` | `function Compare(const B: TMoney): Int32;` | Three-way comparison by amount.  Both must be the same currency. @param B the amount to compare against. @returns -1 if Self < B, 0 if equal, +1 if Self > B. @raises EMoneyMismatch if the currencies differ. *(L142)* |
| `public` | `function Equals(const B: TMoney): Boolean;` | Value equality: same currency AND equal amount.  Unlike Compare, this does NOT raise on a currency mismatch — two amounts in different currencies are simply not equal. @param B the amount to compare against. @returns True iff same currency and equal amount. *(L149)* |
| `public` | `function AmountString(): string;` | The bare amount as a plain decimal string at the currency scale, with no currency code (e.g. '19.99').  Never scientific notation. @returns the amount string. *(L154)* |
| `public` | `function ToString(): string;` | Amount followed by a space and the currency code (e.g. '19.99 USD'). @returns the formatted monetary string. *(L158)* |
| `public` | `class operator Add(const A: TMoney; const B: TMoney): TMoney; overload;` | Operators.  Each delegates to the method of the same meaning, with banker's rounding where the method takes a rounding mode; use the methods for any other mode or strategy. + -              same currency, else EMoneyMismatch (as Add/Subtract) unary -          Negate *                by a TDecimal factor or an Integer quantity, either order (as Multiply / MultiplyInt) < > <= >=        same currency, else EMoneyMismatch (as Compare) = <>             currency AND amount; never raise (as Equals) There is no `/`: splitting an amount needs an explicit rounding policy, and adding a bare number to an amount has no currency. *(L171)* |
| `public` | `class operator Subtract(const A: TMoney; const B: TMoney): TMoney; overload;` | *(L172)* |
| `public` | `class operator Negative(const A: TMoney): TMoney; overload;` | *(L173)* |
| `public` | `class operator Multiply(const A: TMoney; const B: TDecimal): TMoney; overload;` | *(L174)* |
| `public` | `class operator Multiply(const A: TDecimal; const B: TMoney): TMoney; overload;` | *(L175)* |
| `public` | `class operator Multiply(const A: TMoney; B: Int): TMoney; overload;` | *(L176)* |
| `public` | `class operator Multiply(A: Int; const B: TMoney): TMoney; overload;` | *(L177)* |
| `public` | `class operator Equal(const A: TMoney; const B: TMoney): Boolean; overload;` | *(L178)* |
| `public` | `class operator NotEqual(const A: TMoney; const B: TMoney): Boolean; overload;` | *(L179)* |
| `public` | `class operator LessThan(const A: TMoney; const B: TMoney): Boolean; overload;` | *(L180)* |
| `public` | `class operator GreaterThan(const A: TMoney; const B: TMoney): Boolean; overload;` | *(L181)* |
| `public` | `class operator LessThanOrEqual(const A: TMoney; const B: TMoney): Boolean; overload;` | *(L182)* |
| `public` | `class operator GreaterThanOrEqual(const A: TMoney; const B: TMoney): Boolean; overload;` | *(L183)* |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function MoneyFromStr(const AAmount: string; const ACurrency: string): TMoney;` | `Res := MoneyFromStr('...', '...');` | Builds a TMoney from a decimal literal string and a currency code.  The amount is parsed exactly (see DecFromStr) then normalised to the currency's default scale.  The no-mode form uses banker's rounding (rmHalfEven); the others take an explicit rounding mode or a custom strategy. @param AAmount  the decimal literal (e.g. '19.99', '-0.005'). @param ACurrency the ISO-4217 code (case-insensitive; stored upper-case). @param Mode      the rounding mode (mode overload). @param Strategy  the rounding strategy (strategy overload). @returns the money value. @raises EDecimalParse if AAmount is malformed. *(L200)* |
| `function MoneyFromStr(const AAmount: string; const ACurrency: string; Mode: TRoundingMode): TMoney;` | `Res := MoneyFromStr('...', '...', AMode);` | *(L201)* |
| `function MoneyFromStr(const AAmount: string; const ACurrency: string; const Strategy: IRoundingStrategy): TMoney;` | `Res := MoneyFromStr('...', '...', AStrategy);` | *(L203)* |
| `function MoneyFromDecimal(const AAmount: TDecimal; const ACurrency: string): TMoney;` | `Res := MoneyFromDecimal(AAAmount, '...');` | Builds a TMoney from an existing TDecimal amount and a currency code, normalised to the currency's default scale (banker's rounding by default; the mode/strategy overloads override it). @param AAmount  the decimal amount. @param ACurrency the ISO-4217 code (case-insensitive; stored upper-case). @param Mode      the rounding mode (mode overload). @param Strategy  the rounding strategy (strategy overload). @returns the money value. *(L214)* |
| `function MoneyFromDecimal(const AAmount: TDecimal; const ACurrency: string; Mode: TRoundingMode): TMoney;` | `Res := MoneyFromDecimal(AAAmount, '...', AMode);` | *(L215)* |
| `function MoneyFromDecimal(const AAmount: TDecimal; const ACurrency: string; const Strategy: IRoundingStrategy): TMoney;` | `Res := MoneyFromDecimal(AAAmount, '...', AStrategy);` | *(L217)* |
| `function MoneyFromInt(AAmount: Int; const ACurrency: string): TMoney;` | `Res := MoneyFromInt(0, '...');` | Builds a TMoney from a whole-unit integer amount and a currency code (e.g. MoneyFromInt(5, 'USD') = 5.00 USD).  An integer is exact at any currency scale, so no rounding mode is needed. @param AAmount  the whole-unit integer amount. @param ACurrency the ISO-4217 code (case-insensitive; stored upper-case). @returns the money value. *(L226)* |
| `function MoneyZero(const ACurrency: string): TMoney;` | `Res := MoneyZero('...');` | A zero amount in the given currency, at the currency scale. @param ACurrency the ISO-4217 code (case-insensitive; stored upper-case). @returns zero money in that currency. *(L231)* |
| `function CurrencyScale(const ACurrency: string): Int;` | `Res := CurrencyScale('...');` | The default minor-unit scale (number of fraction digits) for a currency code. Known: JPY 0, USD/EUR/GBP/AUD/CAD/CHF/CNY 2, KWD/BHD/OMR 3.  Unknown codes return the fallback scale 2.  The lookup is case-insensitive. @param ACurrency the ISO-4217 code. @returns the default fraction-digit count for that currency. *(L242)* |

---

## Unit `Platform.Info`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `Platform.Info.pas`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function OSDisplayName(const AOS: string): string;` | `Res := OSDisplayName('...');` | The display name for an OS token as spelled by TargetOS: 'macos' gives 'macOS', 'freebsd' gives 'FreeBSD'.  Matching ignores case; an unknown token is returned unchanged. *(L29)* |
| `function TargetOSDisplayName(): string;` | `Res := TargetOSDisplayName();` | OSDisplayName(TargetOS): the build target's OS, ready to show. *(L32)* |

---

## Unit `Process`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Process.pas`
- **Uses**: `Generics.Collections`

### Cây kế thừa Class
```text
TObject
  `-- TProcess
```

#### class `TProcess` *(line 38)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Executable` | `string` | `read / write` |  |
| `Parameters` | `TList<string>` | `read` |  |
| `Running` | `Boolean` | `read` |  |
| `ExitCode` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function GetRunning(): Boolean;` | *(L42)* |
| `public` | `function GetExitCode(): Int;` | *(L43)* |
| `public` | `constructor Create(AOwner: TObject);` | *(L44)* |
| `public` | `procedure Destroy(); override;` | *(L45)* |
| `public` | `procedure Execute();` | *(L46)* |
| `public` | `function ReadOutput(): string;` | *(L47)* |
| `public` | `procedure WaitOnExit();` | *(L48)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 26 | **Source**: `Security.Crypto.pas`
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

#### class `THashDigest` *(line 49)*

> THashDigest - an incremental message digest (Java's MessageDigest, Go's hash.Hash).  Feed the message with any number of Update calls, then Finish returns the raw digest and resets the object for a new message: D := TSha256Digest.Create(); D.UpdateFile('big.jar');        // read in pieces, never held whole Hex := D.FinishHex(); D.Free(); The one-shot functions below (Sha1, Sha256, Sha512 and their Hex forms) are thin wrappers over these classes.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure Compress(); virtual;` | *(L56)* |
| `protected` | `procedure InitState(); virtual;` | *(L57)* |
| `protected` | `function StateBytes(): string; virtual;` | *(L58)* |
| `public` | `constructor Create();` | *(L60)* |
| `public` | `procedure Update(const AData: string);` | Appends AData (treated as raw bytes) to the message. *(L62)* |
| `public` | `procedure UpdateBuf(ABuf: Pointer; ACount: Int);` | Appends ACount bytes starting at ABuf to the message. *(L64)* |
| `public` | `procedure UpdateStream(AStream: TInputStream);` | Appends everything readable from AStream; does not close it. *(L66)* |
| `public` | `procedure UpdateFile(const APath: string);` | Appends the contents of the file at APath, read in pieces.  Raises EStreamError when the file cannot be opened. *(L69)* |
| `public` | `function Finish(): string;` | The raw digest of the message so far, then Reset. *(L71)* |
| `public` | `function FinishHex(): string;` | Finish as a lower-case hex string. *(L73)* |
| `public` | `procedure Reset();` | Discards the message so far. *(L75)* |
| `public` | `function DigestSize(): Int; virtual;` | Length in bytes of the raw digest. *(L77)* |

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

#### class `TSha1Digest` *(line 81)*

> SHA-1 (FIPS 180-4).  See the unit header: interop only.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure Compress(); override;` | *(L85)* |
| `protected` | `procedure InitState(); override;` | *(L86)* |
| `protected` | `function StateBytes(): string; override;` | *(L87)* |
| `public` | `function DigestSize(): Int; override;` | *(L89)* |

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

#### class `TSha256Digest` *(line 93)*

> SHA-256 (FIPS 180-4).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure Compress(); override;` | *(L97)* |
| `protected` | `procedure InitState(); override;` | *(L98)* |
| `protected` | `function StateBytes(): string; override;` | *(L99)* |
| `public` | `function DigestSize(): Int; override;` | *(L101)* |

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

#### class `TSha512Digest` *(line 105)*

> SHA-512 (FIPS 180-4).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure Compress(); override;` | *(L109)* |
| `protected` | `procedure InitState(); override;` | *(L110)* |
| `protected` | `function StateBytes(): string; override;` | *(L111)* |
| `public` | `function DigestSize(): Int; override;` | *(L113)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Sha1(const AData: string): string;` | `Res := Sha1('...');` | Raw 20-byte SHA-1 digest of S (S treated as raw bytes), returned as a string of 20 bytes. *(L118)* |
| `function Sha1Hex(const AData: string): string;` | `Res := Sha1Hex('...');` | SHA-1 digest as a 40-character lower-case hex string. *(L121)* |
| `function Sha256(const AData: string): string;` | `Res := Sha256('...');` | Raw 32-byte SHA-256 digest of AData (treated as raw bytes). *(L124)* |
| `function Sha256Hex(const AData: string): string;` | `Res := Sha256Hex('...');` | SHA-256 digest as a 64-character lower-case hex string. *(L127)* |
| `function Sha512(const AData: string): string;` | `Res := Sha512('...');` | Raw 64-byte SHA-512 digest of AData (treated as raw bytes). *(L130)* |
| `function Sha512Hex(const AData: string): string;` | `Res := Sha512Hex('...');` | SHA-512 digest as a 128-character lower-case hex string. *(L133)* |
| `function Sha1FileHex(const APath: string): string;` | `Res := Sha1FileHex('...');` | Hex digests of the file at APath, read in pieces rather than loaded whole. Raise EStreamError when the file cannot be opened. *(L137)* |
| `function Sha256FileHex(const APath: string): string;` | `Res := Sha256FileHex('...');` | *(L138)* |
| `function Sha512FileHex(const APath: string): string;` | `Res := Sha512FileHex('...');` | *(L139)* |
| `function Md5(const AData: string): string;` | `Res := Md5('...');` | Raw 16-byte MD5 digest of AData (treated as raw bytes). *(L142)* |
| `function Md5Hex(const AData: string): string;` | `Res := Md5Hex('...');` | MD5 digest as a 32-character lower-case hex string. *(L145)* |
| `function HmacSha256(const AKey: string; const AData: string): string;` | `Res := HmacSha256('...', '...');` | HMAC-SHA256 (RFC 2104 / RFC 4231).  Returns raw 32-byte MAC. Keys longer than 64 bytes (SHA-256 block size) are hashed first. *(L149)* |
| `function HmacSha256Hex(const AKey: string; const AData: string): string;` | `Res := HmacSha256Hex('...', '...');` | HMAC-SHA256 as a 64-character lower-case hex string. *(L152)* |
| `function ConstantTimeEqual(const A: string; const B: string): Boolean;` | `Res := ConstantTimeEqual('...', '...');` | Timing-safe comparison.  XOR-accumulates all bytes up to the shorter length, then ORs in a length-mismatch flag.  Never short-circuits. *(L156)* |
| `function RandomBytes(ACount: Int): string;` | `Res := RandomBytes(0);` | Cryptographic random bytes via lazy-loaded Windows BCryptGenRandom. *(L159)* |
| `function RandomHex(AByteCount: Int): string;` | `Res := RandomHex(0);` | *(L160)* |
| `function HmacSha512(const AKey: string; const AData: string): string;` | `Res := HmacSha512('...', '...');` | HMAC-SHA512 (RFC 2104 / RFC 4231).  Returns raw 64-byte MAC / 128-char hex. *(L163)* |
| `function HmacSha512Hex(const AKey: string; const AData: string): string;` | `Res := HmacSha512Hex('...', '...');` | *(L164)* |
| `function Pbkdf2HmacSha256(const APassword: string; const ASalt: string; AIterations: Int; AKeyLen: Int): string;` | `Res := Pbkdf2HmacSha256('...', '...', 0, 0);` | PBKDF2-HMAC-SHA256 key derivation (RFC 2898). *(L167)* |
| `function HkdfExtractSha256(const ASalt: string; const AIkm: string): string;` | `Res := HkdfExtractSha256('...', '...');` | HKDF-SHA256 Extract & Expand (RFC 5869). *(L170)* |
| `function HkdfExpandSha256(const APrk: string; const AInfo: string; ALen: Int): string;` | `Res := HkdfExpandSha256('...', '...', 0);` | *(L171)* |
| `function HkdfSha256(const ASalt: string; const AIkm: string; const AInfo: string; ALen: Int): string;` | `Res := HkdfSha256('...', '...', '...', 0);` | *(L172)* |
| `function ChaCha20Xor(const AKey32: string; const ANonce12: string; ACounter: UInt32; const AData: string): string;` | `Res := ChaCha20Xor('...', '...', 0, '...');` | ChaCha20 stream cipher (RFC 8439, 32-byte key, 12-byte nonce). *(L175)* |
| `function Poly1305Tag(const AKey32: string; const AData: string): string;` | `Res := Poly1305Tag('...', '...');` | Poly1305 one-time MAC (RFC 8439, 32-byte key -> 16-byte tag). *(L178)* |
| `procedure ChaCha20Poly1305Encrypt(const AKey32: string; const ANonce12: string; const AAad: string; const APlain: string; out ACipher: string; out ATag16: string);` | `ChaCha20Poly1305Encrypt('...', '...', '...', '...', OutACipher, OutATag16);` | Authenticated encryption AEAD_ChaCha20_Poly1305 (RFC 8439 Section 2.8). *(L181)* |
| `function ChaCha20Poly1305Decrypt(const AKey32: string; const ANonce12: string; const AAad: string; const ACipher: string; const ATag16: string; out APlain: string): Boolean;` | `Res := ChaCha20Poly1305Decrypt('...', '...', '...', '...', '...', OutAPlain);` | *(L183)* |

---

## Unit `Streams`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 21 | **Consts**: 0 | **Vars**: 0 | **Routines**: 13 | **Source**: `Streams.pas`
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

#### class `EStreamError` *(line 53)*

> Exception raised by stream operations on I/O failure. Surfaces the underlying problem so the caller can act on it instead of silently losing data (this is the lesson from Rust's BufWriter drop-eats-errors footgun).  Errors raised: * Open failure — TFileInputStream / TFileOutputStream constructors raise when the OS rejects the open call. * Read failure — Read raises when the underlying read returns < 0. * Write failure — Write / Flush raise when the underlying write returns < 0 or writes fewer bytes than requested. * Buffered Close — when buffered data cannot be flushed. ARC-driven Destroy is still allowed to swallow the error (the finaliser cannot raise meaningfully); callers who care about correctness must call Close explicitly inside a try-finally.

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

#### class `TInputStream` *(line 112)*

> TInputStream — abstract base class for byte sources. Subclasses override Read and Close.  The class exists so common stream implementations get an inheritance target with shared infrastructure; consumers that want maximum flexibility should accept IInputStream instead. Concrete subclasses (TFileInputStream etc.) declare the interfaces. The abstract bases cannot, because the interface vtable needs concrete method implementations and the base's are `virtual; abstract`.

- **Kế thừa**: `TObject`

```pascal
  TInputStream = class
    public function Read(Buf: Pointer; Count: Int): Int; virtual;
    public procedure Close(); virtual;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Read(Buf: Pointer; Count: Int): Int; virtual;` | *(L113)* |
| `public` | `procedure Close(); virtual;` | *(L114)* |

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

#### class `TOutputStream` *(line 118)*

> TOutputStream — abstract base class for byte sinks.

- **Kế thừa**: `TObject`

```pascal
  TOutputStream = class
    public function Write(Buf: Pointer; Count: Int): Int; virtual;
    public procedure Flush(); virtual;
    public procedure Close(); virtual;
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function Write(Buf: Pointer; Count: Int): Int; virtual;` | *(L119)* |
| `public` | `procedure Flush(); virtual;` | *(L120)* |
| `public` | `procedure Close(); virtual;` | *(L121)* |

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

#### class `TFileInputStream` *(line 126)*

> TFileInputStream — reads bytes from a file on disk, or from a handle the program already holds (FromHandle).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const APath: string);` | *(L131)* |
| `public` | `constructor FromHandle(AHandle: Int32);` | Reads from AHandle, an open file descriptor (a HANDLE on Windows), as FPC's THandleStream: the stream borrows the handle, and Close and Destroy leave it open. *(L135)* |
| `public` | `procedure Destroy(); override;` | *(L136)* |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` | *(L137)* |
| `public` | `procedure Close(); override;` | *(L138)* |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` | *(L139)* |
| `public` | `function Size(): Int64;` | *(L140)* |
| `public` | `function Position(): Int64;` | *(L141)* |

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

#### class `TFileOutputStream` *(line 146)*

> TFileOutputStream — writes bytes to a file on disk, or to a handle the program already holds (FromHandle).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const APath: string); overload;` | *(L150)* |
| `public` | `constructor Create(const APath: string; AMode: TFileMode); overload;` | *(L151)* |
| `public` | `constructor FromHandle(AHandle: Int32);` | Writes to AHandle, which the stream borrows: Close and Destroy leave it open (see TFileInputStream.FromHandle). *(L154)* |
| `public` | `procedure Destroy(); override;` | *(L155)* |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` | *(L156)* |
| `public` | `procedure Flush(); override;` | *(L157)* |
| `public` | `procedure Close(); override;` | *(L158)* |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` | *(L159)* |
| `public` | `function Size(): Int64;` | *(L160)* |
| `public` | `function Position(): Int64;` | *(L161)* |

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

#### class `TMemoryInputStream` *(line 165)*

> TMemoryInputStream — reads bytes from a Blaise string treated as bytes.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const AData: string);` | *(L168)* |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` | *(L169)* |
| `public` | `procedure Close(); override;` | *(L170)* |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` | *(L171)* |
| `public` | `function Size(): Int64;` | *(L172)* |
| `public` | `function Position(): Int64;` | *(L173)* |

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

#### class `TMemoryOutputStream` *(line 179)*

> TMemoryOutputStream — accumulates bytes into an in-memory buffer. Use ToString to snapshot the accumulated bytes as a Blaise string.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L184)* |
| `public` | `procedure Destroy(); override;` | *(L185)* |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` | *(L186)* |
| `public` | `procedure Flush(); override;` | *(L187)* |
| `public` | `procedure Close(); override;` | *(L188)* |
| `public` | `function ToString(): string; override;` | *(L189)* |
| `public` | `function Seek(Offset: Int64; Origin: TSeekOrigin): Int64;` | *(L190)* |
| `public` | `function Size(): Int64;` | *(L191)* |
| `public` | `function Position(): Int64;` | *(L192)* |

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

#### class `TBufferedInputStream` *(line 202)*

> TBufferedInputStream — decorator that pulls from Inner in chunks. Reduces syscalls / per-call overhead when the consumer reads tiny amounts (e.g. line-by-line text parsing).  Owns Inner by default — closing the buffered stream also closes the inner stream.  Pass OwnsInner=False when the caller wants to keep the inner alive past the wrapper's lifetime (e.g. when the wrapper is a helper return).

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AInner: TInputStream); overload;` | *(L210)* |
| `public` | `constructor Create(AInner: TInputStream; ABufSize: Int); overload;` | *(L211)* |
| `public` | `constructor Create(AInner: TInputStream; ABufSize: Int; AOwnsInner: Boolean); overload;` | *(L212)* |
| `public` | `procedure Destroy(); override;` | *(L214)* |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` | *(L215)* |
| `public` | `procedure Close(); override;` | *(L216)* |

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

#### class `TStreamReader` *(line 235)*

> TStreamReader — text decorator that reads lines from any TInputStream. UTF-8 only in v1 (matches Blaise's string encoding); the Encoding parameter is reserved for future expansion.  Line terminators on read are tolerant: LF, CRLF, and lone CR are all recognised.  The returned line does not include the terminator. For efficient line reading wrap a TBufferedInputStream around the real source — TStreamReader makes per-byte Read calls and a raw TFileInputStream would be one syscall per byte.  Example: var R := TStreamReader.Create( TBufferedInputStream.Create( TFileInputStream.Create('config.txt'))); OwnsInner=True (the default) tears the whole chain down on Close.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AInner: TInputStream); overload;` | *(L242)* |
| `public` | `constructor Create(AInner: TInputStream; AOwnsInner: Boolean); overload;` | *(L243)* |
| `public` | `procedure Destroy(); override;` | *(L244)* |
| `public` | `function Read(Buf: Pointer; Count: Int): Int; override;` | *(L245)* |
| `public` | `procedure Close(); override;` | *(L246)* |
| `public` | `function ReadLine(): string;` | *(L247)* |
| `public` | `function ReadAll(): string;` | *(L248)* |
| `public` | `function EndOfStream(): Boolean;` | *(L249)* |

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

#### class `TStreamWriter` *(line 259)*

> TStreamWriter — text decorator that writes lines to any TOutputStream. UTF-8 only in v1.  WriteLine appends LF (a future property could switch to CRLF for Windows-style output).  Write writes the string bytes verbatim. OwnsInner=True closes the inner on Close.  Flush forwards to inner.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AInner: TOutputStream); overload;` | *(L263)* |
| `public` | `constructor Create(AInner: TOutputStream; AOwnsInner: Boolean); overload;` | *(L264)* |
| `public` | `procedure Destroy(); override;` | *(L265)* |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` | *(L266)* |
| `public` | `procedure Flush(); override;` | *(L267)* |
| `public` | `procedure Close(); override;` | *(L268)* |
| `public` | `procedure WriteString(const S: string);` | *(L269)* |
| `public` | `procedure WriteLine(const S: string);` | *(L270)* |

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

#### class `TBufferSegment` *(line 317)*

> TBuffer — segmented in-memory buffer that is both source and sink. Internal representation is a singly-linked list of fixed-size segments (kSegmentSize = 8192 bytes) drawn from a module-level freelist.  Each segment carries Pos (next byte to read) and Limit (one past the last written byte) so writes append and reads consume from the same list without copying. The defining operation is TransferTo(Dst, Count): instead of memcpy'ing bytes from this buffer to Dst, the segments themselves are unlinked and re-linked onto Dst.  For multi-layer pipelines (decode → buffer → forward) this turns N memcpys per byte into 1, matching Okio's performance characteristics. TBuffer implements both IInputStream and IOutputStream directly rather than extending the abstract bases — this is the case the capability-interface split (over a single-class hierarchy) was designed for. TODO(threads): The segment pool is currently single-threaded.  When Blaise gains thread support, the pool must be guarded (per-thread freelist or a lock).  Audit AcquireSegment / ReleaseSegment at that time.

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

#### class `TBuffer` *(line 324)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L329)* |
| `public` | `procedure Destroy(); override;` | *(L330)* |
| `public` | `function Read(Buf: Pointer; Count: Int): Int;` | *(L331)* |
| `public` | `function Write(Buf: Pointer; Count: Int): Int;` | *(L332)* |
| `public` | `procedure Flush();` | *(L333)* |
| `public` | `procedure Close();` | *(L334)* |
| `public` | `function Size(): Int64;` | *(L335)* |
| `public` | `procedure Clear();` | *(L336)* |
| `public` | `procedure TransferTo(Dst: TBuffer; Count: Int64);` | TransferTo — move up to Count bytes from this buffer into Dst by re-linking segments rather than copying bytes.  When a segment's remaining bytes exceed the requested Count, only the prefix is moved (via memcpy into Dst's tail segment); whole segments in the middle are re-linked. *(L342)* |
| `public` | `function IndexOf(B: Byte): Int64;` | IndexOf — return the offset (from the read position) of the first occurrence of B, or -1 if not present.  Useful for line scanning without consuming bytes. *(L346)* |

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

#### class `TBufferedOutputStream` *(line 354)*

> TBufferedOutputStream — decorator that accumulates writes. Buffers up to FBufSize bytes; on overflow (or explicit Flush) the buffer is forwarded to Inner.  Owns Inner by default — Close flushes, then closes the inner if OwnsInner is True.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AInner: TOutputStream); overload;` | *(L361)* |
| `public` | `constructor Create(AInner: TOutputStream; ABufSize: Int); overload;` | *(L362)* |
| `public` | `constructor Create(AInner: TOutputStream; ABufSize: Int; AOwnsInner: Boolean); overload;` | *(L363)* |
| `public` | `procedure Destroy(); override;` | *(L365)* |
| `public` | `function Write(Buf: Pointer; Count: Int): Int; override;` | *(L366)* |
| `public` | `procedure Flush(); override;` | *(L367)* |
| `public` | `procedure Close(); override;` | *(L368)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function _FdOpenRead(Path: Pointer): Int32; external name '_FdOpenRead';` | `Res := _FdOpenRead(APath);` | External C primitives — file descriptor I/O. Declared in the interface section per Blaise convention (declaring externals in implementation crashes the codegen for unit consumers). *(L375)* |
| `function _FdOpenWrite(Path: Pointer): Int32; external name '_FdOpenWrite';` | `Res := _FdOpenWrite(APath);` | *(L376)* |
| `function _FdOpenAppend(Path: Pointer): Int32; external name '_FdOpenAppend';` | `Res := _FdOpenAppend(APath);` | *(L377)* |
| `function _FdRead(Fd: Int32; Buf: Pointer; Count: Int): Int; external name '_FdRead';` | `Res := _FdRead(0, ABuf, 0);` | *(L378)* |
| `function _FdWrite(Fd: Int32; Buf: Pointer; Count: Int): Int; external name '_FdWrite';` | `Res := _FdWrite(0, ABuf, 0);` | *(L380)* |
| `function _FdSeek(Fd: Int32; Offset: Int64; Origin: Int32): Int64; external name '_FdSeek';` | `Res := _FdSeek(0, 0, 0);` | *(L382)* |
| `function _FdSize(Fd: Int32): Int64; external name '_FdSize';` | `Res := _FdSize(0);` | *(L384)* |
| `procedure _FdClose(Fd: Int32); external name '_FdClose';` | `_FdClose(0);` | *(L385)* |
| `function memcpy(Dst: Pointer; Src: Pointer; Count: Int64): Pointer; external name 'memcpy';` | `Res := memcpy(ADst, ASrc, 0);` | Raw memory helpers used by the memory streams.  memcpy is the C name (libc, or runtime.cstub under --static).  malloc/free/realloc bind to the RTL's own mmap-backed allocator (_BlaiseGetMem/_BlaiseFreeMem/_BlaiseReallocMem) rather than libc, so the memory streams carry no libc dependency and link into a --static (libc-free) build. *(L392)* |
| `function malloc(Count: Int64): Pointer; external name '_BlaiseGetMem';` | `Res := malloc(0);` | *(L394)* |
| `procedure free(P: Pointer); external name '_BlaiseFreeMem';` | `free(AP);` | *(L395)* |
| `function realloc(P: Pointer; Count: Int64): Pointer; external name '_BlaiseReallocMem';` | `Res := realloc(AP, 0);` | *(L396)* |
| `function CopyStream(Src: TInputStream; Dst: TOutputStream): Int64;` | `Res := CopyStream(ASrc, ADst);` | CopyStream — transfer all readable bytes from Src to Dst. Returns the total byte count copied.  The implementation discovers capability at runtime in this preference order: 1. Dst implements IReaderFrom   → dispatch to Dst.ReadFrom(Src). 2. Src implements IWriterTo     → dispatch to Src.WriteTo(Dst). 3. Fallback: an 8 KiB byte-loop copy through a stack buffer. v1 ships no concrete fast-path implementations — every stream uses the fallback.  Adding IReaderFrom to TFileOutputStream (with sendfile(2) on Linux), or IWriterTo to TBuffer (with TransferTo), is a future, non-breaking change: existing callers automatically pick up the speedup. This is Go's io.Copy idiom: callers write CopyStream(src, dst) once, and the framework upgrades to zero-copy when both sides cooperate. *(L416)* |

---

## Unit `StrUtils`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 36 | **Source**: `StrUtils.pas`
- **Uses**: `Generics.Collections`

### Cây kế thừa Class
```text
TObject
  `-- TStringBuilder
```

#### class `TStringBuilder` *(line 214)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Length` | `Int` | `read` | Current byte length. *(L246)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Grow(ANeed: Int);` | *(L219)* |
| `public` | `constructor Create();` | *(L221)* |
| `public` | `procedure Destroy(); override;` | *(L222)* |
| `public` | `procedure Append(const S: string); overload;` | Append a string value. *(L224)* |
| `public` | `procedure AppendByte(B: Byte); overload;` | Append a single byte as a character. *(L226)* |
| `public` | `procedure AppendLine(); overload;` | Append a newline (#10). *(L228)* |
| `public` | `procedure AppendLine(const S: string); overload;` | Append a string followed by a newline. *(L230)* |
| `public` | `procedure Clear();` | Remove all content without releasing the buffer. *(L232)* |
| `public` | `procedure Truncate(ALen: Int);` | Truncate the content to ALen bytes (no-op when ALen >= Length or negative).  Used for roll-back-and-redo emission patterns: mark Length, append, then Truncate back to the mark to discard. *(L236)* |
| `public` | `function ContainsFrom(AFrom: Int; const ANeedle: string): Boolean;` | True when ANeedle occurs in the content at or after byte AFrom. Byte-wise scan; empty needle returns False. *(L239)* |
| `public` | `function CountFrom(AFrom: Int; const ANeedle: string): Int;` | Number of (non-overlapping) occurrences of ANeedle at or after byte AFrom; 0 for an empty needle. *(L242)* |
| `public` | `function ToString(): string;` | Return the accumulated content as a managed string. *(L244)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ContainsStr(const S: string; const Sub: string): Boolean;` | `Res := ContainsStr('...', '...');` | Returns True if Sub appears anywhere in S (case-sensitive). *(L36)* |
| `function ContainsText(const S: string; const Sub: string): Boolean;` | `Res := ContainsText('...', '...');` | Returns True if Sub appears anywhere in S (case-insensitive). *(L39)* |
| `function StartsStr(const Prefix: string; const S: string): Boolean;` | `Res := StartsStr('...', '...');` | Returns True if S begins with Prefix (case-sensitive). *(L46)* |
| `function StartsText(const Prefix: string; const S: string): Boolean;` | `Res := StartsText('...', '...');` | Returns True if S begins with Prefix (case-insensitive). *(L49)* |
| `function EndsStr(const Suffix: string; const S: string): Boolean;` | `Res := EndsStr('...', '...');` | Returns True if S ends with Suffix (case-sensitive). *(L52)* |
| `function EndsText(const Suffix: string; const S: string): Boolean;` | `Res := EndsText('...', '...');` | Returns True if S ends with Suffix (case-insensitive). *(L55)* |
| `function LeftStr(const S: string; Count: Int): string;` | `Res := LeftStr('...', 0);` | Returns the first Count bytes of S. *(L62)* |
| `function RightStr(const S: string; Count: Int): string;` | `Res := RightStr('...', 0);` | Returns the last Count bytes of S. *(L65)* |
| `function MidStr(const S: string; Start: Int; Count: Int): string;` | `Res := MidStr('...', 0, 0);` | Returns Count bytes of S starting at 0-based position Start. *(L68)* |
| `function IndexStr(const Str: string; const Arr: array of string): Int;` | `Res := IndexStr('...', '...');` | Returns the 0-based index of Str in Arr (case-sensitive), or -1. *(L77)* |
| `function IndexText(const Str: string; const Arr: array of string): Int;` | `Res := IndexText('...', '...');` | Returns the 0-based index of Str in Arr (case-insensitive), or -1. *(L80)* |
| `function Replace(const S: string; const OldPattern: string; const NewPattern: string): string;` | `Res := Replace('...', '...', '...');` | Replaces the FIRST occurrence of OldPattern with NewPattern.  Returns S unchanged if OldPattern is empty or not found.  Matching is case-sensitive; for a case-insensitive replace, lower-case the inputs as you pass them in. *(L89)* |
| `function ReplaceAll(const S: string; const OldPattern: string; const NewPattern: string): string;` | `Res := ReplaceAll('...', '...', '...');` | Replaces ALL occurrences of OldPattern with NewPattern.  Matching is case-sensitive; for a case-insensitive replace, lower-case the inputs as you pass them in. *(L94)* |
| `function DupeString(const S: string; Count: Int): string;` | `Res := DupeString('...', 0);` | Returns S repeated Count times. *(L101)* |
| `function ReverseString(const S: string): string;` | `Res := ReverseString('...');` | Returns S with its bytes in reverse order. *(L104)* |
| `function StuffString(const S: string; Start: Int; Len: Int; const Replacement: string): string;` | `Res := StuffString('...', 0, 0, '...');` | Deletes Len bytes at 0-based position Start and inserts Replacement. *(L107)* |
| `function TrimLeft(const S: string): string;` | `Res := TrimLeft('...');` | Returns S with leading whitespace (bytes <= 32) removed. *(L111)* |
| `function TrimRight(const S: string): string;` | `Res := TrimRight('...');` | Returns S with trailing whitespace (bytes <= 32) removed. *(L114)* |
| `function PadLeft(const S: string; Width: Int; PadByte: Byte = <default>): string;` | `Res := PadLeft('...', 0, 0);` | Returns S left-padded with PadByte to at least Width bytes. *(L117)* |
| `function PadRight(const S: string; Width: Int; PadByte: Byte = <default>): string;` | `Res := PadRight('...', 0, 0);` | Returns S right-padded with PadByte to at least Width bytes. *(L120)* |
| `function CountOccurrences(const Sub: string; const S: string): Int;` | `Res := CountOccurrences('...', '...');` | Returns the number of non-overlapping occurrences of Sub in S. *(L123)* |
| `function RemovePrefix(const S: string; const Prefix: string): string;` | `Res := RemovePrefix('...', '...');` | Returns S with a leading Prefix removed (if present). *(L126)* |
| `function RemoveSuffix(const S: string; const Suffix: string): string;` | `Res := RemoveSuffix('...', '...');` | Returns S with a trailing Suffix removed (if present). *(L129)* |
| `function IsEmptyOrWhitespace(const S: string): Boolean;` | `Res := IsEmptyOrWhitespace('...');` | Returns True when S contains only whitespace (or is empty). *(L132)* |
| `function JoinStr(const Sep: string; const Parts: array of string): string;` | `Res := JoinStr('...', '...');` | Joins Parts with Sep between each element. *(L135)* |
| `function SplitChar(const S: string; ADelim: Byte): TList<String>;` | `Res := SplitChar('...', 0);` | Split S on a single delimiter byte, returning the pieces (one more piece than there are delimiters; empty pieces are kept).  Caller owns the list. *(L139)* |
| `function SplitLines(const S: string): TList<String>;` | `Res := SplitLines('...');` | Split S into lines on LF, tolerating CRLF (a trailing CR is stripped from each line).  Caller owns the list. *(L143)* |
| `function JoinList(AList: TList<String>; const ASep: string): string;` | `Res := JoinList(AAList, '...');` | Join the items of AList with ASep between them (the list-valued inverse of SplitChar; cf. JoinStr for an open array).  nil yields ''. *(L147)* |
| `function CodePointSize(LeadByte: Byte): Int;` | `Res := CodePointSize(0);` | Returns the byte width (1-4) of a UTF-8 sequence given its lead byte. For ASCII bytes (0..127) the result is always 1.  For multi-byte sequences the lead byte encodes the total length: 110xxxxx = 2, 1110xxxx = 3, 11110xxx = 4. *(L157)* |
| `function CodePointLength(const S: string): Int;` | `Res := CodePointLength('...');` | Returns the number of Unicode codepoints in S.  This is an O(n) scan over the raw UTF-8 bytes — each non-continuation byte (a byte that does NOT match the 10xxxxxx pattern) starts a new codepoint. *(L162)* |
| `function CodePointCopy(const S: string; Index: Int; Count: Int): string;` | `Res := CodePointCopy('...', 0, 0);` | Extracts Count codepoints starting at codepoint position Index (0-based). Returns the corresponding UTF-8 substring.  Both Index and Count are in codepoint units, not bytes.  Returns an empty string if Index is beyond the end of the string. *(L168)* |
| `function CodePointAt(const S: string; Index: Int): Int;` | `Res := CodePointAt('...', 0);` | Returns the Unicode codepoint value (0..U+10FFFF) at codepoint position Index (0-based).  This is an O(n) operation because it must scan from the beginning of the string to find the Nth codepoint.  Returns -1 if Index is out of range. *(L174)* |
| `function CodePointPos(const Sub: string; const S: string): Int;` | `Res := CodePointPos('...', '...');` | Like Pos() but returns the result as a codepoint index rather than a byte index.  Returns -1 if Sub is not found.  Internally calls Pos() then counts codepoints up to the byte position. *(L179)* |
| `function CodePointByteIndex(const S: string; CPIndex: Int): Int;` | `Res := CodePointByteIndex('...', 0);` | Converts a codepoint index to a byte index.  Walks the string counting codepoints until CPIndex is reached, then returns the corresponding byte offset.  Returns -1 if CPIndex is beyond the end of the string. *(L184)* |
| `function CodePointFromByteIndex(const S: string; ByteIndex: Int): Int;` | `Res := CodePointFromByteIndex('...', 0);` | Decodes the UTF-8 codepoint starting at byte position ByteIndex and returns its Unicode value (0..U+10FFFF).  This is an O(1) operation — it reads 1 to 4 bytes starting at ByteIndex.  No bounds checking is performed; the caller must ensure ByteIndex is within range. *(L190)* |
| `function CodePointToString(CP: Int): string;` | `Res := CodePointToString(0);` | Encodes a single Unicode codepoint (0..U+10FFFF) as its UTF-8 byte sequence and returns it as a 1..4 byte string.  This is the inverse of CodePointAt / CodePointFromByteIndex.  It is the codepoint-aware replacement for the Char(n) cast found in other Pascal dialects: Chr(n) only writes a single raw byte, which is invalid for codepoints above 127, whereas CodePointToString emits the correct multi-byte form.  Out-of-range values (negative or above U+10FFFF) yield an empty string. *(L199)* |

---

## Unit `Sync.ThreadPool`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 8 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Sync.ThreadPool.pas`
- **Uses**: `SysUtils,Classes`
- **External Libs**: `kernel32`

> Blaise - An Object Pascal Compiler (Windows x86-64 SDK) Sync.ThreadPool: Lightweight multi-core worker pool + ParallelFor using Win32 SRWLock + ConditionVariable and Blaise ARC-safe TThread lifecycle. Shared queue state lives in an unmanaged TPoolState record so worker threads never hold ARC references back to TThreadPool: both Pool.Free() and scope-exit ARC teardown automatically stop and join all workers with 0 leaks.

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

#### record `TWorkItem` *(line 21)*

```pascal
  TWorkItem = record
    public IsFor: Boolean;
    public Proc: TWorkProc;
    public ForProc: TParallelForProc;
    public Arg: Pointer;
    public ForIndex: Int;
  end;
```

#### record `TPoolState` *(line 30)*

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

#### class `TPoolWorker` *(line 44)*

- **Kế thừa**: `TThread`

```pascal
  TPoolWorker = class(TThread)
    private FState: PPoolState;
    protected procedure Execute(); override;
    public constructor Create(AState: PPoolState);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `procedure Execute(); override;` | *(L48)* |
| `public` | `constructor Create(AState: PPoolState);` | *(L50)* |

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

#### class `TThreadPool` *(line 53)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `WorkerCount` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure PushItem(const AItem: TWorkItem);` | *(L58)* |
| `public` | `constructor Create(AWorkerCount: Int = <default>);` | *(L60)* |
| `public` | `procedure Destroy(); override;` | *(L61)* |
| `public` | `procedure Submit(AProc: TWorkProc; AArg: Pointer = <default>);` | *(L62)* |
| `public` | `procedure WaitIdle();` | *(L63)* |
| `public` | `procedure ParallelFor(AFrom: Int; ATo: Int; ABody: TParallelForProc; AContext: Pointer = <default>);` | *(L64)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 0 | **Vars**: 0 | **Routines**: 27 | **Source**: `SysUtils.pas`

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

#### class `Exception` *(line 29)*

- **Kế thừa**: `TObject`

```pascal
  Exception = class
    public FMessage: string;
    public constructor Create(AMessage: string);
    public property Message: string read FMessage;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Message` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AMessage: string);` | *(L31)* |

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

#### class `EInOutError` *(line 38)*

> A file operation failed.  ErrorCode is the OS error code (errno, or the Win32 error on Windows), as FPC's EInOutError carries one; WriteFile and AppendFile raise it for a file they cannot write.

- **Kế thừa**: `Exception`

```pascal
  EInOutError = class(Exception)
    public ErrorCode: Int32;
    public constructor CreateCode(const AMessage: string; ACode: Int32);
  end;
```

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor CreateCode(const AMessage: string; ACode: Int32);` | *(L41)* |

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

#### class `EConvertError` *(line 44)*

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

#### class `EListError` *(line 57)*

> Raised by the collection types for a programming error the container cannot paper over: removing or inspecting an element that is not there (TStack.Pop/Peek and TQueue.Dequeue/Peek on an empty container, TDictionary.GetItem for a key that is absent).  Matches Delphi, where EListError lives in System.Classes and covers the same ground. Pascal has no checked/unchecked split, so this is "unchecked" in Java's sense automatically — nothing is declared and no caller is forced to handle it.  Guard with IsEmpty / ContainsKey, or use the Try* variants, if you would rather branch than catch.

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

#### class `EDivByZero` *(line 65)*

> Raised by integer `div`/`mod` when the divisor is zero.  The compiler emits a divisor==0 guard before each integer division that calls _RaiseDivByZero (below) when SysUtils is in scope; without SysUtils the division traps in hardware (SIGFPE) as before.  Matches Delphi, where EDivByZero lives in System.SysUtils.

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

#### class `EInvalidCast` *(line 73)*

> Raised by `Obj as TSomeClass` (and `as` to an interface) when the object is not an instance of the target.  The compiler routes a failed cast to _RaiseInvalidCast (below) when SysUtils is in scope; without SysUtils it is a fatal runtime error as before.  Matches Delphi, where EInvalidCast lives in System.SysUtils.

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

#### class `ERangeError` *(line 81)*

> Raised when a dynamic-array index lies outside 0..High.  Every element access checks its index, in every build; the RTL routes a failed check to RaiseRangeError (below) when SysUtils is in scope, and without SysUtils it is a fatal runtime error (exit code 201).  Matches Delphi, where ERangeError lives in System.SysUtils.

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

#### class `TFdLineReader` *(line 232)*

> Lines read from a file descriptor through a buffer: what ReadLn reads standard input with.  A line ends at LF, and a CR just before it is dropped too (a Windows console or file); a last line with no break is still a line.  Bytes pass through as they are, so UTF-8 stays intact.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function Fill(): Boolean;` | *(L238)* |
| `public` | `constructor Create(AFd: Int32);` | *(L240)* |
| `public` | `function ReadLine(out ALine: string): Boolean;` | The next line in ALine, True; False (ALine '') at the end of input. *(L242)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure _RaiseDivByZero();` | `_RaiseDivByZero();` | _RaiseDivByZero — raises EDivByZero('Division by zero').  The RTL's division-by-zero hook, installed by this unit's initialization; not intended for direct use.  It stays in the interface because code compiled by a compiler before the RTL hooks calls SysUtils__RaiseDivByZero directly. *(L89)* |
| `procedure _RaiseInvalidCast();` | `_RaiseInvalidCast();` | _RaiseInvalidCast — raises EInvalidCast('Invalid class typecast').  The RTL's failed-`as` hook, installed by this unit's initialization; not intended for direct use.  In the interface for the same reason as _RaiseDivByZero. *(L95)* |
| `function StrToIntDef(const S: string; ADefault: Int): Int;` | `Res := StrToIntDef('...', 0);` | StrToIntDef — convert a string to Integer; return ADefault on failure. *(L98)* |
| `function StrToInt64Def(const S: string; ADefault: Int64): Int64;` | `Res := StrToInt64Def('...', 0);` | StrToInt64Def — convert a string to Int64; return ADefault on failure. *(L101)* |
| `function TryStrToInt(const S: string; out AValue: Int32): Boolean;` | `Res := TryStrToInt('...', OutAValue);` | TryStrToInt, TryStrToInt64, TryStrToUInt64 -- S as an integer of the type: an optional sign, then decimal digits, or '$' or '0x' and hexadecimal digits, and nothing else (no whitespace).  A decimal value must be in the type's range; a hexadecimal one may use every bit, so '$FFFFFFFF' is -1 as an Int32.  TryStrToUInt64 takes no '-'.  False, with AValue 0, when S is not such a number. *(L109)* |
| `function TryStrToInt64(const S: string; out AValue: Int64): Boolean;` | `Res := TryStrToInt64('...', OutAValue);` | *(L110)* |
| `function TryStrToUInt64(const S: string; out AValue: UInt64): Boolean;` | `Res := TryStrToUInt64('...', OutAValue);` | *(L111)* |
| `function TryStrToFloat(const S: string; out AValue: Float64): Boolean;` | `Res := TryStrToFloat('...', OutAValue);` | TryStrToFloat -- S as a decimal number: an optional sign, digits with an optional '.' and fraction (at least one digit in all), and an optional exponent, 'e' or 'E' with an optional sign and digits.  The point is '.'. False, with AValue 0, when S is not such a number. *(L117)* |
| `function _StrToIntChecked(const S: string): Int;` | `Res := _StrToIntChecked('...');` | _StrToIntChecked / _StrToInt64Checked — validating variants of the StrToInt / StrToInt64 built-ins.  They raise EConvertError('...') when S is empty or contains trailing non-digit characters, matching Delphi/FPC semantics.  The compiler now calls the RTL's validating _StrToIntChecked, which raises through the convert-error hook this unit installs; these two remain for code compiled by a compiler before the RTL hooks, which calls them when SysUtils is in scope.  Not intended for direct use. *(L126)* |
| `function _StrToInt64Checked(const S: string): Int64;` | `Res := _StrToInt64Checked('...');` | *(L127)* |
| `function BoolToStr(B: Boolean; AUseBoolStrs: Boolean = <default>): string;` | `Res := BoolToStr(True, True);` | BoolToStr — not a compiler built-in; pure Pascal implementation *(L130)* |
| `function BoolToStr(B: Boolean; const ATrueS: string; const AFalseS: string): string;` | `Res := BoolToStr(True, '...', '...');` | ATrueS when B, else AFalseS *(L132)* |
| `function IntToHex(AValue: Int64; ADigits: Int): string;` | `Res := IntToHex(0, 0);` | AValue in upper-case hexadecimal, zero-padded to at least ADigits digits. A negative Int64 gives its 64-bit two's complement (16 digits), as in FPC. *(L136)* |
| `function IntToHex(AValue: UInt64; ADigits: Int): string;` | `Res := IntToHex(0, 0);` | *(L137)* |
| `function FloatToStrF(AValue: Float64; AFormat: TFloatFormat; APrecision: Int; ADigits: Int): string;` | `Res := FloatToStrF(1.0, 1.0, 0, 0);` | AValue as text, in AFormat.  APrecision is the number of significant digits, 1 to 15 (a double holds 15 reliably; a value outside is clamped).  ADigits means, for ffGeneral and ffExponent, the least number of exponent digits (0 to 4), and for ffFixed and ffNumber the number of decimal places (0 to 18).  Rounding is to nearest, ties away from zero. ffGeneral   the shorter of fixed and scientific notation, without trailing zeros; scientific when the exponent is at least APrecision or below -5: 1.25E-6, 1E20 ffExponent  d.ddd with APrecision digits and a signed exponent: 3.142E+00 ffFixed     ADigits decimal places, or ffExponent form when the integer part has more than APrecision digits ffNumber    ffFixed with a ',' between groups of three integer digits A NaN is 'Nan', and the infinities 'Inf' and '-Inf'.  The decimal point is '.'. *(L158)* |
| `function FloatToStr(AValue: Float64): string;` | `Res := FloatToStr(1.0);` | AValue in the shortest general form: FloatToStrF(AValue, ffGeneral, 15, 0) *(L162)* |
| `function ExtractFileDrive(const APath: string): string;` | `Res := ExtractFileDrive('...');` | ExtractFileDrive — the drive part of APath: 'C:' for 'C:\dir' or 'C:dir', '\\server\share' for a UNC path, '' otherwise.  Only where the target's DirectorySeparator is '\' (Windows): elsewhere 'C:' is an ordinary file name and the result is always ''. *(L168)* |
| `function ExpandFileName(const APath: string): string;` | `Res := ExpandFileName('...');` | ExpandFileName — resolve a relative path to an absolute path. If APath is already absolute (starts with a separator, or a drive and a separator on Windows) it is returned unchanged after normalising redundant separators and '.' components, and with the target's DirectorySeparator between components.  Otherwise it is resolved relative to GetCurrentDir(). Note: '..' segments are removed by simple text processing; symlinks are not resolved (unlike POSIX realpath).  This matches Delphi/FPC behaviour on paths that do not traverse symlinks. *(L178)* |
| `function SameFileName(const S1: string; const S2: string): Boolean;` | `Res := SameFileName('...', '...');` | SameFileName — compare two file names for equality. PARTIAL STUB: an exact, case-sensitive string comparison.  This is correct only on case-sensitive file systems (Unix); case-insensitive platforms (Windows) would need the names folded before comparing.  Blaise has no platform-variance facility yet — system.pas hardcodes DirectorySeparator, PathSeparator and LineEnding to their Unix values — so there is nothing to key the case-folding on.  When a FileNameCaseSensitive constant lands alongside the other platform constants, add the case-insensitive branch here under that guard. *(L190)* |
| `function GetEnvironmentVariableCount(): Int;` | `Res := GetEnvironmentVariableCount();` | The environment the program was started with, one 'NAME=VALUE' string per variable: GetEnvironmentString(0) .. GetEnvironmentString(Count - 1), and '' for an index out of range.  FPC's names, 0-based as everything in Blaise.  GetEnvironmentVariable reads one variable by name.  Blaise has no setenv, so the start-up environment is the program's environment; a change made through a C binding shows in GetEnvironmentVariable, not here. *(L199)* |
| `function GetEnvironmentString(AIndex: Int): string;` | `Res := GetEnvironmentString(0);` | *(L200)* |
| `function SecureRandomBytes(ABuf: Pointer; ACount: Int): Boolean;` | `Res := SecureRandomBytes(AABuf, 0);` | Fills ACount bytes at ABuf from the operating system's cryptographically secure random number generator (getentropy on POSIX, BCryptGenRandom on Windows) and returns True, or returns False if the generator failed. Use it for keys, tokens, nonces and UUIDs.  For simulations, games and procedural content use the Math unit's Random and TRandom instead: they are much faster, and TRandom can be seeded to repeat a sequence. *(L208)* |
| `function IsTerminal(AHandle: Int): Boolean;` | `Res := IsTerminal(0);` | Whether output written to AHandle reaches a terminal (a console) rather than a pipe or a file: 1 for standard output, StdErr for standard error. A command-line program uses it to write colours (ANSI escape sequences) only where a person reads them; on Windows the console is also set to interpret those sequences. *(L215)* |
| `function SysErrorMessage(AErrorCode: Int32): string;` | `Res := SysErrorMessage(0);` | The standard text of an OS error code (errno, or GetLastError on Windows), as the platform's C library words it, for the codes POSIX shares and the common Windows ones; 'Unknown error N' for any other. A table rather than strerror, which needs libc. *(L221)* |
| `function GetUserDir(): string;` | `Res := GetUserDir();` | The current user's home directory with a trailing separator: $HOME, or %USERPROFILE% on Windows; '' when it is not set. *(L225)* |
| `function ReadLn(out ALine: string): Boolean;` | `Res := ReadLn(OutALine);` | Reads a line from standard input into ALine, without its line break. False, with ALine '', at the end of input (a closed pipe, Ctrl+D, or Ctrl+Z then Enter on a Windows console), so a filter can loop: `while ReadLn(Line) do ...`.  Input is buffered: it is read from standard input in blocks, as FPC's ReadLn reads its text buffer. *(L250)* |
| `function ReadLn(): Boolean;` | `Res := ReadLn();` | Reads and discards a line (waiting for Enter, say); False at the end of input. *(L253)* |

---

## Unit `Text.Html`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 3 | **Source**: `Text.Html.pas`

> Text.Html - Safe HTML entity escaping, unescaping, and lightweight tag stripping.

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function HtmlEscape(const AText: string): string;` | `Res := HtmlEscape('...');` | *(L8)* |
| `function HtmlUnescape(const AHtml: string): string;` | `Res := HtmlUnescape('...');` | *(L9)* |
| `function StripHtmlTags(const AHtml: string): string;` | `Res := StripHtmlTags('...');` | *(L10)* |

---

## Unit `Text.Regex`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 3 | **Vars**: 0 | **Routines**: 1 | **Source**: `Text.Regex.pas`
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
| Tên | Giá trị | Mô tả |
|---|---|---|
| `DEFAULT_STEP_LIMIT` | `10000000` | See the STEP BUDGET discussion in the unit header for why this value. *(L185)* |
| `MAX_REPEAT_BOUND` | `1000` | Upper bound on a braced repetition count.  Bounded repetition is compiled by expansion, so an unbounded m would let a short pattern produce an enormous program; a pattern needing more than this wants '+' or '*'. *(L189)* |
| `MAX_BACKREF` | `9` | Highest backreference number the syntax accepts (\1 .. \9). *(L191)* |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRegexOption = (roIgnoreCase, roMultiLine, roDotMatchesNewLine);
  TRegexOptions = set of TRegexOption;
  TCharClass = set of Byte;
  TRegexOp = (opChar, opAny, opClass, opConcat, opAlt, opRepeat, opGroup, opBackref, opBOL, opEOL, opWordB, opNotWordB, opLookahead, opLookbehind, opCapStart, opCapEnd, opEmpty);
```

#### class `ERegexSyntaxError` *(line 199)*

> Raised for a malformed pattern.  Position is a 0-based byte offset into the pattern text, pointing at (or just past) the offending construct.

- **Kế thừa**: `Exception`

```pascal
  ERegexSyntaxError = class(Exception)
    private FPosition: Int;
    public constructor Create(const AMessage: string; APosition: Int);
    public property Position: Int read FPosition;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Position` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(const AMessage: string; APosition: Int);` | *(L203)* |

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

#### class `ERegexComplexity` *(line 210)*

> Raised when a match exceeds the TRegex's StepLimit.  See the unit header: this reports "could not be computed within the allowance", NOT "does not match".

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

#### record `TGroup` *(line 215)*

> One capture group's result.  Index is a 0-based BYTE offset, or -1 when the group did not participate in the match.

```pascal
  TGroup = record
    public Index: Int;
    public Length: Int;
    public Value: string;
  end;
```

#### record `TMatch` *(line 224)*

> The result of a match attempt.  A plain value record: copying it copies the result, and it holds no reference back to the TRegex that produced it.  Group 0 is the whole match.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `function GroupCount(): Int;` | Number of groups including group 0, so a pattern with two capturing groups reports 3. *(L234)* |
| `public` | `function Group(AIndex: Int): TGroup;` | Group AIndex, or a group with Index = -1 when out of range or when the group did not participate.  Never raises. *(L237)* |
| `public` | `function GroupValue(AIndex: Int): string;` | Shorthand for Group(AIndex).Value; '' when absent. *(L239)* |

#### record `TEscape` *(line 254)*

> Result of decoding one backslash escape.  Returned BY VALUE rather than through out-parameters — the escape is a small value with no identity, so a return reads more directly than an out-parameter pair.

```pascal
  TEscape = record
    public IsClass: Boolean;
    public Cls: TCharClass;
    public Value: Int;
  end;
```

#### class `TRegexNode` *(line 280)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AOp: TRegexOp);` | *(L294)* |
| `public` | `procedure Destroy(); override;` | *(L295)* |
| `public` | `procedure AddKid(ANode: TRegexNode);` | *(L296)* |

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

#### class `TRegex` *(line 299)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Pattern` | `string` | `read` |  |
| `Options` | `TRegexOptions` | `read` |  |
| `GroupCount` | `Int` | `read` | Number of CAPTURING groups, not counting group 0. *(L371)* |
| `StepLimit` | `Int` | `read / write` | Backtracking-step allowance for a single match call.  See the unit header.  Read once per match, so changing it mid-flight is safe. *(L374)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Fail(const AMsg: string);` | *(L310)* |
| `private` | `procedure FailAt(const AMsg: string; APos: Int);` | *(L311)* |
| `private` | `function PeekByte(): Int;` | *(L312)* |
| `private` | `function ParseAlternation(): TRegexNode;` | *(L313)* |
| `private` | `function ParseConcat(): TRegexNode;` | *(L314)* |
| `private` | `function ParseQuantified(): TRegexNode;` | *(L315)* |
| `private` | `function ParseAtom(): TRegexNode;` | *(L316)* |
| `private` | `function ParseGroup(): TRegexNode;` | *(L317)* |
| `private` | `function ParseClass(): TRegexNode;` | *(L318)* |
| `private` | `function ParseEscape(AInClass: Boolean): TEscape;` | *(L319)* |
| `private` | `procedure ApplyQuantifier(var ANode: TRegexNode);` | *(L320)* |
| `private` | `function ParseBound(out AMin: Int; out AMax: Int): Boolean;` | *(L321)* |
| `private` | `function FoldClass(const ACls: TCharClass): TCharClass;` | *(L322)* |
| `private` | `function GetStepLimit(): Int;` | *(L323)* |
| `private` | `procedure SetStepLimit(AValue: Int);` | *(L324)* |
| `public` | `constructor Create(const APattern: string); overload;` | Compile APattern.  Raises ERegexSyntaxError if it is malformed. NOTE for callers in OTHER units: pass the options as a variable or via the NoOptions helper, not as a bare set literal.  A set literal fails OVERLOAD resolution against a set parameter imported from a cached unit interface (BUG-20260720-set-literal-overload-cached-bif), so 'TRegex.Create(P, [roIgnoreCase])' compiles from source but fails on an incremental rebuild.  'Opts := [roIgnoreCase]; TRegex.Create(P, Opts)' is safe. *(L335)* |
| `public` | `constructor Create(const APattern: string; AOptions: TRegexOptions); overload;` | *(L336)* |
| `public` | `procedure Destroy(); override;` | *(L337)* |
| `public` | `function IsMatch(const AInput: string): Boolean; overload;` | True when the pattern matches anywhere in AInput. *(L340)* |
| `public` | `function IsMatch(const AInput: string; AStartAt: Int): Boolean; overload;` | True when the pattern matches at or after byte offset AStartAt. *(L342)* |
| `public` | `function Match(const AInput: string): TMatch; overload;` | Leftmost match, or Success = False / Index = -1 when there is none. *(L344)* |
| `public` | `function Match(const AInput: string; AStartAt: Int): TMatch; overload;` | *(L345)* |
| `public` | `function Matches(const AInput: string): TList<Text.Regex.TMatch>;` | All non-overlapping matches, left to right.  Never nil; the caller owns the returned list.  An empty match still advances one codepoint, so this always terminates. *(L349)* |
| `public` | `function Replace(const AInput: string; const AReplacement: string): string; overload;` | Replace every match with AReplacement, in which '$1'..'$9' expand to the corresponding group, '$&' to the whole match, and '$$' to a literal '$'.  Any other '$x' is left verbatim. *(L353)* |
| `public` | `function Split(const AInput: string): TList<String>; overload;` | Split AInput around every match.  The caller owns the returned list. *(L355)* |
| `public` | `class function IsMatch(const AInput: string; const APattern: string): Boolean; overload;` | --- static convenience: compile, use once, discard --- *(L358)* |
| `public` | `class function IsMatch(const AInput: string; const APattern: string; AOptions: TRegexOptions): Boolean; overload;` | *(L359)* |
| `public` | `class function Match(const AInput: string; const APattern: string): TMatch; overload;` | *(L361)* |
| `public` | `class function Match(const AInput: string; const APattern: string; AOptions: TRegexOptions): TMatch; overload;` | *(L362)* |
| `public` | `class function Replace(const AInput: string; const APattern: string; const AReplacement: string): string; overload;` | *(L364)* |
| `public` | `class function Split(const AInput: string; const APattern: string): TList<String>; overload;` | *(L366)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function NoOptions(): TRegexOptions;` | `Res := NoOptions();` | The empty option set, spelled out so call sites can read TRegex.Create(P, NoOptions) rather than the bare TRegex.Create(P, []). A bare '[]' is also fine wherever the parameter type is known. *(L380)* |

---

## Unit `Text.Template`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Text.Template.pas`
- **Uses**: `Classes`

> Text.Template - Lightweight placeholder & conditional block template renderer ({{key}}, {{{raw}}}, {{#if key}}...{{/if}}).

### Cây kế thừa Class
```text
TObject
  `-- TTextTemplate
```

#### class `TTextTemplate` *(line 12)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Template` | `string` | `read / write` |  |
| `EscapeHtml` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function FindVal(const AKey: string; out AVal: string): Boolean;` | *(L18)* |
| `private` | `function IsTruthy(const AKey: string): Boolean;` | *(L19)* |
| `private` | `function RenderSlice(const ASrc: string): string;` | *(L20)* |
| `public` | `constructor Create(const ATemplate: string = <default>; AEscapeHtml: Boolean = <default>);` | *(L22)* |
| `public` | `procedure Destroy(); override;` | *(L23)* |
| `public` | `procedure ClearVars();` | *(L24)* |
| `public` | `procedure SetVar(const AKey: string; const AValue: string);` | *(L25)* |
| `public` | `function Render(): string;` | *(L26)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function RenderTemplate(const ATemplate: string; AVars: TStringList; AEscapeHtml: Boolean = <default>): string;` | `Res := RenderTemplate('...', AAVars, True);` | *(L32)* |

---

## Unit `Time.Stopwatch`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Time.Stopwatch.pas`
- **External Libs**: `kernel32`

> Time.Stopwatch - High-resolution monotonic timer backed by Win32 QueryPerformanceCounter.

### Cây kế thừa Class
```text
TObject
  `-- TStopwatch
```

#### class `TStopwatch` *(line 9)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Running` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function RawTicks(): Int64;` | *(L15)* |
| `private` | `function QueryTick(): Int64;` | *(L16)* |
| `public` | `constructor Create(AAutoStart: Boolean = <default>);` | *(L18)* |
| `public` | `class function StartNew(): TStopwatch;` | *(L19)* |
| `public` | `procedure Start();` | *(L20)* |
| `public` | `procedure Stop();` | *(L21)* |
| `public` | `procedure Reset();` | *(L22)* |
| `public` | `procedure Restart();` | *(L23)* |
| `public` | `function ElapsedNs(): Int64;` | *(L24)* |
| `public` | `function ElapsedUs(): Float64;` | *(L25)* |
| `public` | `function ElapsedMs(): Float64;` | *(L26)* |
| `public` | `function ElapsedSec(): Float64;` | *(L27)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Toml.Parser.pas`
- **Uses**: `SysUtils,StrUtils,Toml.Types`

### Cây kế thừa Class
```text
ETOMLError
  `-- ETOMLParseError
TObject
  `-- TTOMLParser
```

#### class `ETOMLParseError` *(line 42)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Line` | `Int` | `read` |  |
| `Column` | `Int` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor CreateAt(const AMsg: string; ALine: Int; AColumn: Int);` | *(L47)* |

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

#### class `TTOMLParser` *(line 52)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure FailAt(APos: Int; const AMsg: string);` | *(L63)* |
| `private` | `procedure Fail(const AMsg: string);` | *(L64)* |
| `private` | `function Peek(): Int;` | current byte, or -1 at end *(L65)* |
| `private` | `function PeekAt(AOffset: Int): Int;` | *(L66)* |
| `private` | `function IsDigitAt(AOffset: Int): Boolean;` | *(L67)* |
| `private` | `procedure SkipSpaces();` | spaces and tabs *(L68)* |
| `private` | `procedure SkipComment();` | '#' to end of line, not the EOL *(L69)* |
| `private` | `procedure SkipBlankLines();` | Spaces, tabs, newlines and comments (inside arrays). *(L71)* |
| `private` | `procedure ExpectLineEnd();` | *(L72)* |
| `private` | `function AtNewline(): Boolean;` | *(L73)* |
| `private` | `procedure ConsumeNewline();` | *(L74)* |
| `private` | `function InHeaderTables(T: TTOMLTable): Boolean;` | *(L76)* |
| `private` | `function InDottedTables(T: TTOMLTable): Boolean;` | *(L77)* |
| `private` | `function InTableArrays(A: TTOMLArray): Boolean;` | *(L78)* |
| `private` | `function ParseKey(): TTOMLKeyPath;` | *(L80)* |
| `private` | `function ParseBareKey(): string;` | *(L81)* |
| `private` | `procedure ParseHeader();` | *(L82)* |
| `private` | `procedure ParseKeyValue(ATable: TTOMLTable);` | *(L83)* |
| `private` | `procedure InsertKeyValue(ATable: TTOMLTable; const AKeys: TTOMLKeyPath; AValue: TTOMLData; AKeyPos: Int);` | *(L84)* |
| `private` | `function ParseValue(): TTOMLData;` | *(L87)* |
| `private` | `function ParseArray(): TTOMLArray;` | *(L88)* |
| `private` | `function ParseInlineTable(): TTOMLTable;` | *(L89)* |
| `private` | `function ParseBasicString(): string;` | *(L90)* |
| `private` | `function ParseLiteralString(): string;` | *(L91)* |
| `private` | `function ParseMultiLineBasicString(): string;` | *(L92)* |
| `private` | `function ParseMultiLineLiteralString(): string;` | *(L93)* |
| `private` | `procedure ParseEscape(ASB: TStringBuilder);` | *(L94)* |
| `private` | `procedure CheckStringByte(C: Int);` | *(L95)* |
| `private` | `function ParseNumber(): TTOMLData;` | *(L96)* |
| `private` | `function ParseDateTime(): TTOMLData;` | *(L97)* |
| `private` | `function ReadDigits(ACount: Int; const AWhat: string): Int;` | *(L98)* |
| `private` | `procedure ParseTimePart();` | *(L99)* |
| `public` | `constructor Create(const AText: string);` | *(L101)* |
| `public` | `function Parse(): TTOMLTable;` | Parse the whole document; raises ETOMLParseError on malformed input. *(L103)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Toml.Reader.pas`
- **Uses**: `Toml.Types,Toml.Parser`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GetTOML(const AText: string): TTOMLTable;` | `Res := GetTOML('...');` | Parse AText into a TOML tree.  Raises ETOMLParseError on malformed input. *(L24)* |

---

## Unit `Toml.Types`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Toml.Types.pas`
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

#### class `ETOMLError` *(line 63)*

> Raised on misuse of the document model (a duplicate Add, say).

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

#### class `TTOMLData` *(line 69)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `TOMLType` | `TTOMLType` | `read` |  |
| `Count` | `Int` | `read` |  |
| `AsString` | `string` | `read` |  |
| `AsInt64` | `Int64` | `read` |  |
| `AsFloat` | `Float64` | `read` |  |
| `AsBoolean` | `Boolean` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; virtual;` | *(L71)* |
| `protected` | `function GetCount(): Int; virtual;` | 0 for scalars *(L72)* |
| `protected` | `function GetAsString(): string; virtual;` | *(L73)* |
| `protected` | `function GetAsInt64(): Int64; virtual;` | *(L74)* |
| `protected` | `function GetAsFloat(): Float64; virtual;` | *(L75)* |
| `protected` | `function GetAsBoolean(): Boolean; virtual;` | *(L76)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); virtual;` | Drive AWriter to emit this node as an inline value. *(L79)* |
| `public` | `function IsString(): Boolean;` | *(L80)* |
| `public` | `function IsInteger(): Boolean;` | *(L81)* |
| `public` | `function IsFloat(): Boolean;` | *(L82)* |
| `public` | `function IsBoolean(): Boolean;` | *(L83)* |
| `public` | `function IsDateTime(): Boolean;` | Any of the four date/time kinds. *(L85)* |
| `public` | `function IsArray(): Boolean;` | *(L86)* |
| `public` | `function IsTable(): Boolean;` | *(L87)* |
| `public` | `function AsTOML(): string; virtual;` | A scalar or array: its value text.  A table: a whole document. *(L89)* |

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

#### class `TTOMLString` *(line 99)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` | *(L102)* |
| `protected` | `function GetAsString(): string; override;` | *(L103)* |
| `public` | `constructor Create(const AValue: string);` | *(L105)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` | *(L106)* |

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

#### class `TTOMLInteger` *(line 112)*

> An integer.  FText keeps the source lexeme (0xFF, 1_000) so parsed values write back as they were read; setting Value resynthesises it.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `Int64` | `read / write` |  |
| `Text` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` | *(L116)* |
| `protected` | `function GetAsString(): string; override;` | *(L117)* |
| `protected` | `function GetAsInt64(): Int64; override;` | *(L118)* |
| `protected` | `function GetAsFloat(): Float64; override;` | *(L119)* |
| `protected` | `function GetAsBoolean(): Boolean; override;` | *(L120)* |
| `protected` | `procedure SetValue(AValue: Int64);` | *(L121)* |
| `public` | `constructor Create(AValue: Int64);` | *(L123)* |
| `public` | `constructor CreateText(const AText: string; AValue: Int64);` | From an already-validated TOML integer lexeme and its value. *(L125)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` | *(L126)* |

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

#### class `TTOMLFloat` *(line 131)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `Float64` | `read / write` |  |
| `Text` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` | *(L135)* |
| `protected` | `function GetAsString(): string; override;` | *(L136)* |
| `protected` | `function GetAsInt64(): Int64; override;` | *(L137)* |
| `protected` | `function GetAsFloat(): Float64; override;` | *(L138)* |
| `protected` | `function GetAsBoolean(): Boolean; override;` | *(L139)* |
| `protected` | `procedure SetValue(AValue: Float64);` | *(L140)* |
| `public` | `constructor Create(AValue: Float64);` | *(L142)* |
| `public` | `constructor CreateText(const AText: string; AValue: Float64);` | *(L143)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` | *(L144)* |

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

#### class `TTOMLBoolean` *(line 149)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `Boolean` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` | *(L152)* |
| `protected` | `function GetAsString(): string; override;` | *(L153)* |
| `protected` | `function GetAsInt64(): Int64; override;` | *(L154)* |
| `protected` | `function GetAsBoolean(): Boolean; override;` | *(L155)* |
| `public` | `constructor Create(AValue: Boolean);` | *(L157)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` | *(L158)* |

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

#### class `TTOMLDateTime` *(line 164)*

> An offset date-time, local date-time, local date or local time, kept as its (validated) RFC 3339 text, e.g. '1979-05-27T07:32:00Z'.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Text` | `string` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` | *(L168)* |
| `protected` | `function GetAsString(): string; override;` | *(L169)* |
| `public` | `constructor Create(AKind: TTOMLType; const AText: string);` | AKind is ttOffsetDateTime, ttLocalDateTime, ttLocalDate or ttLocalTime. AText is not validated here; Toml.Parser validates what it reads. *(L173)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` | *(L174)* |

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

#### class `TTOMLArray` *(line 178)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Items` | `TTOMLData` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetTOMLType(): TTOMLType; override;` | *(L182)* |
| `protected` | `function GetCount(): Int; override;` | *(L183)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` | *(L185)* |
| `public` | `function Add(AValue: TTOMLData): Int; overload;` | TAKES OWNERSHIP *(L186)* |
| `public` | `function Add(const AValue: string): Int; overload;` | *(L187)* |
| `public` | `function Add(AValue: Int64): Int; overload;` | *(L188)* |
| `public` | `function Add(AValue: Boolean): Int; overload;` | *(L189)* |
| `public` | `function Add(AValue: Float64): Int; overload;` | *(L190)* |
| `public` | `function Extract(AIndex: Int): TTOMLData;` | Detach the element at AIndex and return it; the caller then owns it. *(L192)* |
| `public` | `procedure Delete(AIndex: Int);` | *(L193)* |
| `public` | `procedure Clear();` | *(L194)* |
| `public` | `function IsArrayOfTables(): Boolean;` | True when non-empty and every element is a non-inline table: such an array is written as [[name]] sections. *(L197)* |
| `public` | `function GetItem(AIndex: Int): TTOMLData;` | *(L198)* |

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

#### class `TTOMLTable` *(line 202)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Values` | `TTOMLData` | `read` |  |
| `Names` | `string` | `read` |  |
| `ItemsByIndex` | `TTOMLData` | `read` |  |
| `IsInline` | `Boolean` | `read / write` | Written as an inline table rather than as a [section]. *(L264)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function IndexOfName(const AName: string): Int;` | *(L207)* |
| `private` | `procedure RemoveIndex(AIndex: Int);` | *(L208)* |
| `private` | `function HasPlainEntries(): Boolean;` | *(L209)* |
| `private` | `procedure WriteBody(AWriter: TTOMLWriter; const APath: TTOMLKeyPath);` | *(L210)* |
| `protected` | `function GetTOMLType(): TTOMLType; override;` | *(L212)* |
| `protected` | `function GetCount(): Int; override;` | *(L213)* |
| `public` | `procedure WriteValue(AWriter: TTOMLWriter); override;` | Write this table as an inline table. *(L216)* |
| `public` | `procedure WriteDocument(AWriter: TTOMLWriter);` | Write this table as a document (sections for sub-tables). *(L218)* |
| `public` | `function AsTOML(): string; override;` | *(L219)* |
| `public` | `function Add(const AName: string; AValue: TTOMLData): Int;` | Append a member.  Raises ETOMLError if AName exists.  TAKES OWNERSHIP. *(L222)* |
| `public` | `procedure Put(const AName: string; AValue: TTOMLData); overload;` | Set a member: replace an existing value in place, else append. TAKES OWNERSHIP of a TTOMLData. *(L225)* |
| `public` | `procedure Put(const AName: string; const AValue: string); overload;` | *(L226)* |
| `public` | `procedure Put(const AName: string; AValue: Int64); overload;` | *(L227)* |
| `public` | `procedure Put(const AName: string; AValue: Boolean); overload;` | *(L228)* |
| `public` | `procedure Put(const AName: string; AValue: Float64); overload;` | *(L229)* |
| `public` | `function Find(const AName: string): TTOMLData;` | nil if absent *(L230)* |
| `public` | `function Contains(const AName: string): Boolean;` | *(L231)* |
| `public` | `function Extract(const AName: string): TTOMLData;` | Detach a member and return it (nil if absent). *(L233)* |
| `public` | `function Remove(const AName: string): Boolean;` | Detach and discard a member.  True if it existed. *(L235)* |
| `public` | `procedure Delete(AIndex: Int);` | *(L236)* |
| `public` | `procedure Clear();` | *(L237)* |
| `public` | `function FindTable(const AName: string): TTOMLTable;` | The member as a table / array; nil if absent or of another kind. *(L240)* |
| `public` | `function FindArray(const AName: string): TTOMLArray;` | *(L241)* |
| `public` | `function EnsureTable(const AName: string): TTOMLTable;` | The member table, created (and appended) when absent.  Raises ETOMLError when AName holds a value that is not a table. *(L244)* |
| `public` | `function TryGetString(const AName: string; out AValue: string): Boolean;` | Typed reads: False / ADefault when absent or of another kind. Strings also yield date-time text; floats also accept integers. *(L248)* |
| `public` | `function TryGetInt64(const AName: string; out AValue: Int64): Boolean;` | *(L249)* |
| `public` | `function TryGetFloat(const AName: string; out AValue: Float64): Boolean;` | *(L250)* |
| `public` | `function TryGetBoolean(const AName: string; out AValue: Boolean): Boolean;` | *(L251)* |
| `public` | `function GetString(const AName: string; const ADefault: string): string;` | *(L252)* |
| `public` | `function GetInt64(const AName: string; ADefault: Int64): Int64;` | *(L253)* |
| `public` | `function GetFloat(const AName: string; ADefault: Float64): Float64;` | *(L254)* |
| `public` | `function GetBoolean(const AName: string; ADefault: Boolean): Boolean;` | *(L255)* |
| `public` | `function GetByName(const AName: string): TTOMLData;` | *(L257)* |
| `public` | `function GetName(AIndex: Int): string;` | *(L258)* |
| `public` | `function GetItem(AIndex: Int): TTOMLData;` | *(L259)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function AsTOML(ATable: TTOMLTable): string;` | `Res := AsTOML(AATable);` | Serialise a document.  Equivalent to ATable.AsTOML. *(L268)* |

---

## Unit `Toml.Writer`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `Toml.Writer.pas`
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

#### class `ETOMLWriterError` *(line 52)*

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

#### record `TTOMLFrame` *(line 57)*

```pascal
  TTOMLFrame = record
    public Kind: TTOMLContainerKind;
    public Count: Int;
  end;
```

#### class `TTOMLWriter` *(line 62)*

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure PreValue();` | *(L68)* |
| `private` | `procedure PostValue();` | *(L69)* |
| `private` | `procedure WriteHeader(const AKeys: array of string; const AOpen: string; const AClose: string);` | *(L70)* |
| `public` | `constructor Create();` | *(L73)* |
| `public` | `procedure Destroy(); override;` | *(L74)* |
| `public` | `procedure BeginTable(const AKeys: array of string);` | ---- section headers (top level only) ---- *(L77)* |
| `public` | `procedure BeginArrayTable(const AKeys: array of string);` | *(L78)* |
| `public` | `procedure BeginArray();` | ---- inline containers ---- *(L81)* |
| `public` | `procedure EndArray();` | *(L82)* |
| `public` | `procedure BeginInlineTable();` | *(L83)* |
| `public` | `procedure EndInlineTable();` | *(L84)* |
| `public` | `procedure WriteString(const AName: string; const AValue: string);` | ---- key/value pairs: name + value in one call ---- *(L87)* |
| `public` | `procedure WriteInt(const AName: string; AValue: Int64);` | *(L88)* |
| `public` | `procedure WriteBool(const AName: string; AValue: Boolean);` | *(L89)* |
| `public` | `procedure WriteFloat(const AName: string; AValue: Float64);` | *(L90)* |
| `public` | `procedure WriteStringValue(const AValue: string);` | ---- values only: array elements, or after WriteKey ---- *(L93)* |
| `public` | `procedure WriteIntValue(AValue: Int64);` | *(L94)* |
| `public` | `procedure WriteBoolValue(AValue: Boolean);` | *(L95)* |
| `public` | `procedure WriteFloatValue(AValue: Float64);` | *(L96)* |
| `public` | `procedure WriteKey(const AName: string);` | ---- structure / escape hatch ---- Write a key whose value follows (a container, or WriteRaw). *(L100)* |
| `public` | `procedure WriteRaw(const ATOMLFragment: string);` | Emit a verbatim, already-valid TOML value (a date-time, say). *(L102)* |
| `public` | `function ToString(): string; override;` | The accumulated document so far. *(L105)* |
| `public` | `procedure Reset();` | Discard all output and reset to an empty document. *(L107)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function TOMLEscape(const S: string): string;` | `Res := TOMLEscape('...');` | Escape a string's contents for a TOML basic string (no quotes added). *(L111)* |
| `function TOMLQuoteString(const S: string): string;` | `Res := TOMLQuoteString('...');` | S as a quoted TOML basic string. *(L113)* |
| `function TOMLIsBareKey(const AName: string): Boolean;` | `Res := TOMLIsBareKey('...');` | True when AName can be written as a bare key (A-Z a-z 0-9 _ -). *(L115)* |
| `function TOMLFormatKey(const AName: string): string;` | `Res := TOMLFormatKey('...');` | AName as written in a TOML key: bare when possible, else quoted. *(L117)* |
| `function TOMLFormatFloat(AValue: Float64): string;` | `Res := TOMLFormatFloat(1.0);` | AValue as a TOML float: always has a '.' or exponent; inf / -inf / nan. *(L119)* |

---

## Unit `Uuid`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Uuid.pas`
- **Uses**: `SysUtils`

### Cây kế thừa Class
```text
Exception
  `-- EUuidError
      |-- EUuidParse
      `-- EUuidRandomFailure
```

#### class `EUuidError` *(line 60)*

> Base class for all errors raised by this unit.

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

#### class `EUuidParse` *(line 63)*

> Raised by TUuid.Parse / TUuid.FromBytes when the input is not well-formed.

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

#### class `EUuidRandomFailure` *(line 66)*

> Raised by TUuid.RandomUuid if the kernel CSPRNG could not supply 16 bytes.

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

#### record `TUuid` *(line 73)*

> A 128-bit UUID value.  See the unit header for the design rationale.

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

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `class function RandomUuid(): TUuid;` | A new random (v4) UUID. @returns a fresh random TUuid. @raises EUuidRandomFailure if the kernel CSPRNG could not supply 16 bytes. *(L83)* |
| `public` | `class function Parse(const S: string): TUuid;` | Parses a canonical '8-4-4-4-12' UUID string (case-insensitive). @param S the UUID text. @returns the parsed TUuid. @raises EUuidParse if S is not a well-formed canonical UUID. *(L89)* |
| `public` | `class function TryParse(const S: string; out AUuid: TUuid): Boolean;` | Non-raising validate-and-parse: the way to check "is this a valid UUID". @param S the UUID text. @param AUuid receives the parsed value when the result is True. @returns True iff S is a well-formed canonical UUID. *(L96)* |
| `public` | `class function FromBytes(const ARaw: string): TUuid;` | Builds a TUuid from its 16 raw bytes. @param ARaw the 16 raw bytes, as a string. @returns the TUuid holding those bytes. @raises EUuidParse if ARaw is not exactly 16 bytes long. *(L102)* |
| `public` | `class function Empty(): TUuid;` | The nil UUID: '00000000-0000-0000-0000-000000000000'. @returns a TUuid with every bit zero. *(L106)* |
| `public` | `function ToString(): string;` | Canonical lowercase '8-4-4-4-12' text, e.g. '3f2504e0-4f89-41d3-9a0c-0305e82c3301'. @returns the canonical string form. *(L111)* |
| `public` | `function ToBytes(): string;` | The 16 raw bytes (as a string), for callers that want the binary form. @returns the raw bytes. *(L115)* |
| `public` | `function CompareTo(const AOther: TUuid): Int32;` | Three-way unsigned 128-bit comparison, most-significant byte first (see the unit header for why this is unsigned, unlike Java's). @param AOther the value to compare against. @returns -1 if Self < AOther, 0 if equal, +1 if Self > AOther. *(L121)* |
| `public` | `function Equals(const AOther: TUuid): Boolean;` | Value equality. @param AOther the value to compare against. @returns True iff Self and AOther hold the same 128 bits. *(L126)* |
| `public` | `function GetHashCode(): Int32;` | Hash code consistent with Equals, safe for use as a dictionary key. @returns a hash of the 128-bit value. *(L130)* |
| `public` | `function IsEmpty(): Boolean;` | Tests whether this is the nil UUID (every bit zero), including a never-assigned (default zero-value) TUuid. @returns True iff Self holds the nil UUID. *(L135)* |
| `public` | `function Version(): Int;` | The RFC 4122 version nibble (from byte 6's high nibble). @returns 1-5 for a well-formed UUID, 0 if IsEmpty. *(L139)* |

---

## Unit `Win32.Paths`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 9 | **Source**: `Win32.Paths.pas`
- **External Libs**: `kernel32,shell32`

> Win32.Paths - Standard Windows executable, KnownFolder, Temp, and unique temp path utilities.

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GetExePath(): string;` | `Res := GetExePath();` | *(L8)* |
| `function GetExeDir(): string;` | `Res := GetExeDir();` | *(L9)* |
| `function GetTempDir(): string;` | `Res := GetTempDir();` | *(L10)* |
| `function GetAppDataDir(): string;` | `Res := GetAppDataDir();` | *(L11)* |
| `function GetLocalAppDataDir(): string;` | `Res := GetLocalAppDataDir();` | *(L12)* |
| `function GetUserProfileDir(): string;` | `Res := GetUserProfileDir();` | *(L13)* |
| `function JoinPath(const ABase: string; const AChild: string): string;` | `Res := JoinPath('...', '...');` | *(L14)* |
| `function CreateTempFilePath(const APrefix: string = <default>; const AExt: string = <default>): string;` | `Res := CreateTempFilePath('...', '...');` | *(L15)* |
| `function CreateTempDir(const APrefix: string = <default>): string;` | `Res := CreateTempDir('...');` | *(L17)* |

---

## Unit `Win32.Registry`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 3 | **Vars**: 0 | **Routines**: 0 | **Source**: `Win32.Registry.pas`
- **External Libs**: `advapi32`

> Win32.Registry - Least-privilege UTF-16 Windows Registry wrapper (KEY_READ / KEY_WRITE).

### Cây kế thừa Class
```text
TObject
  `-- TWinRegistry
```

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `HKEY_CLASSES_ROOT` | `2147483648` |  |
| `HKEY_CURRENT_USER` | `2147483649` |  |
| `HKEY_LOCAL_MACHINE` | `2147483650` |  |

#### class `TWinRegistry` *(line 14)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `RootKey` | `UInt64` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(ARootKey: UInt64 = <default>);` | *(L18)* |
| `public` | `function KeyExists(const ASubKey: string): Boolean;` | *(L19)* |
| `public` | `function ValueExists(const ASubKey: string; const AName: string): Boolean;` | *(L20)* |
| `public` | `function ReadString(const ASubKey: string; const AName: string; const ADefault: string = <default>): string;` | *(L21)* |
| `public` | `function WriteString(const ASubKey: string; const AName: string; const AValue: string): Boolean;` | *(L23)* |
| `public` | `function ReadDWord(const ASubKey: string; const AName: string; ADefault: UInt32 = <default>): UInt32;` | *(L24)* |
| `public` | `function WriteDWord(const ASubKey: string; const AName: string; AValue: UInt32): Boolean;` | *(L25)* |
| `public` | `function DeleteValue(const ASubKey: string; const AName: string): Boolean;` | *(L26)* |
| `public` | `function DeleteKey(const ASubKey: string): Boolean;` | *(L27)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Xml.Parser.pas`
- **Uses**: `SysUtils,StrUtils,Xml.Types`

### Cây kế thừa Class
```text
Exception
  `-- EXMLParseError
TObject
  `-- TXMLParser
```

#### class `EXMLParseError` *(line 42)*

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

#### class `TXMLParser` *(line 45)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `PreserveWhitespace` | `Boolean` | `read / write` | Keep whitespace-only text nodes (default False: they are dropped). *(L73)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure Fail(const AMsg: string);` | *(L51)* |
| `private` | `function Peek(): Int;` | current byte, or -1 at end *(L52)* |
| `private` | `function Match(const S: string): Boolean;` | does S start at FPos? *(L53)* |
| `private` | `procedure Expect(const S: string);` | Match + consume, or Fail *(L54)* |
| `private` | `procedure SkipWhitespace();` | *(L55)* |
| `private` | `procedure SkipMisc();` | ws / comments / PIs / DOCTYPE *(L56)* |
| `private` | `procedure SkipDoctype();` | *(L57)* |
| `private` | `function ParseName(): string;` | *(L58)* |
| `private` | `function ParseAttrValue(): string;` | *(L59)* |
| `private` | `function DecodeEntity(): string;` | consumes '&...;' *(L60)* |
| `private` | `function ParseTextRun(): string;` | text up to the next '<' *(L61)* |
| `private` | `function ParseComment(): string;` | after '<!--', up to '-->' *(L62)* |
| `private` | `function ParseCData(): string;` | after '<![CDATA[' *(L63)* |
| `private` | `procedure ParsePI(var ATarget: string; var AContent: string);` | after '<?' *(L64)* |
| `private` | `procedure ParseDeclaration(ADoc: TXMLDocument);` | optional <?xml ...?> *(L65)* |
| `private` | `function ParseElement(): TXMLElement;` | *(L66)* |
| `private` | `procedure ParseContent(AElem: TXMLElement);` | *(L67)* |
| `public` | `constructor Create(const AText: string);` | *(L69)* |
| `public` | `function Parse(): TXMLDocument;` | Parse the whole document; raises EXMLParseError on malformed input. *(L71)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Xml.Reader.pas`
- **Uses**: `Xml.Types,Xml.Parser`

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function GetXML(const AText: string): TXMLDocument;` | `Res := GetXML('...');` | Parse AText into an XML document.  Raises EXMLParseError on malformed input.  Whitespace-only text nodes are dropped; use TXMLParser directly with PreserveWhitespace := True to keep them. *(L30)* |

---

## Unit `Xml.Types`

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 8 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Xml.Types.pas`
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

#### class `TXMLNode` *(line 60)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `NodeType` | `TXMLNodeType` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; virtual;` | *(L62)* |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); virtual;` | Drive AWriter to emit this node and its descendants. *(L65)* |
| `public` | `function AsXML(): string;` | compact *(L66)* |
| `public` | `function FormatXML(): string; overload;` | pretty, 2-space indent *(L67)* |
| `public` | `function FormatXML(AIndent: Int): string; overload;` | *(L68)* |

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

#### class `TXMLText` *(line 72)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` | *(L75)* |
| `public` | `constructor Create(const AValue: string);` | *(L77)* |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` | *(L78)* |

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

#### class `TXMLCData` *(line 82)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` | *(L85)* |
| `public` | `constructor Create(const AValue: string);` | *(L87)* |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` | *(L88)* |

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

#### class `TXMLComment` *(line 92)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Value` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` | *(L95)* |
| `public` | `constructor Create(const AValue: string);` | *(L97)* |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` | *(L98)* |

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

#### class `TXMLProcessingInstruction` *(line 102)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Target` | `string` | `read / write` |  |
| `Content` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `protected` | `function GetNodeType(): TXMLNodeType; override;` | *(L106)* |
| `public` | `constructor Create(const ATarget: string; const AContent: string);` | *(L108)* |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` | *(L109)* |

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

#### class `TXMLElement` *(line 114)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `AttributeCount` | `Int` | `read` |  |
| `Attributes` | `string` | `read / write` |  |
| `Name` | `string` | `read / write` |  |
| `Count` | `Int` | `read` |  |
| `Items` | `TXMLNode` | `read` |  |
| `Text` | `string` | `read / write` | Concatenated text of all descendant text/CDATA nodes (like XLinq's XElement.Value).  Assigning replaces all children with one text node. *(L176)* |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function GetCount(): Int;` | *(L119)* |
| `private` | `function GetItem(AIndex: Int): TXMLNode;` | *(L120)* |
| `private` | `function GetText(): string;` | *(L121)* |
| `private` | `procedure SetText(const AValue: string);` | *(L122)* |
| `private` | `function GetAttributeCount(): Int;` | *(L123)* |
| `protected` | `function GetNodeType(): TXMLNodeType; override;` | *(L125)* |
| `public` | `constructor Create(const AName: string);` | *(L127)* |
| `public` | `procedure WriteTo(AWriter: TXMLWriter); override;` | *(L128)* |
| `public` | `function GetAttribute(const AName: string): string;` | ---- attributes ---- *(L131)* |
| `public` | `procedure SetAttribute(const AName: string; const AValue: string);` | add or replace *(L132)* |
| `public` | `function HasAttribute(const AName: string): Boolean;` | *(L133)* |
| `public` | `function RemoveAttribute(const AName: string): Boolean;` | Remove an attribute; True if it existed. *(L135)* |
| `public` | `function AttributeName(AIndex: Int): string;` | *(L136)* |
| `public` | `function AttributeValue(AIndex: Int): string;` | *(L137)* |
| `public` | `function Add(ANode: TXMLNode): Int;` | ---- children: building ---- Adopt ANode as the last child; returns its index. *(L144)* |
| `public` | `function AddElement(const AName: string): TXMLElement; overload;` | Create a child element, adopt it and return it (chainable). *(L146)* |
| `public` | `function AddElement(const AName: string; const AText: string): TXMLElement; overload;` | Create a child element with text content: <name>text</name>. *(L148)* |
| `public` | `procedure AddText(const AText: string);` | *(L149)* |
| `public` | `procedure AddCData(const AText: string);` | *(L150)* |
| `public` | `procedure AddComment(const AText: string);` | *(L151)* |
| `public` | `function Find(const AName: string): TXMLElement;` | ---- children: navigation ---- First child element with the given name; nil if absent. *(L155)* |
| `public` | `function ChildText(const AName: string): string;` | Text of the first child element with the given name; '' if absent. *(L157)* |
| `public` | `function Elements(): TList<Xml.Types.TXMLElement>; overload;` | All child elements.  Returns a NEW list the caller frees; the elements remain owned by this parent. *(L160)* |
| `public` | `function Elements(const AName: string): TList<Xml.Types.TXMLElement>; overload;` | All child elements with the given name (new list, caller frees). *(L162)* |
| `public` | `function Extract(AIndex: Int): TXMLNode;` | ---- children: mutation ---- Detach the child at AIndex and return it; the caller then owns it. *(L166)* |
| `public` | `procedure Delete(AIndex: Int);` | Detach and discard the child at AIndex (ARC frees it). *(L168)* |
| `public` | `procedure Clear();` | *(L169)* |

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

#### class `TXMLDocument` *(line 180)*

> A document: the root element plus the XML declaration values.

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Root` | `TXMLElement` | `read / write` | Assigning Root adopts the element. *(L191)* |
| `Version` | `string` | `read / write` |  |
| `Encoding` | `string` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create();` | *(L186)* |
| `public` | `function AsXML(): string;` | declaration + root *(L187)* |
| `public` | `function FormatXML(): string; overload;` | *(L188)* |
| `public` | `function FormatXML(AIndent: Int): string; overload;` | *(L189)* |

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

- **Archive / Object**: `libstdlib.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 2 | **Source**: `Xml.Writer.pas`
- **Uses**: `SysUtils,StrUtils`

### Cây kế thừa Class
```text
Exception
  `-- EXMLWriterError
TObject
  `-- TXMLWriter
```

#### class `EXMLWriterError` *(line 57)*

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

#### class `TXMLWriter` *(line 60)*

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

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Pretty` | `Boolean` | `read / write` |  |
| `Indent` | `Int` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `procedure NewlineIndent(ALevel: Int);` | *(L70)* |
| `private` | `procedure CloseOpenTag();` | *(L71)* |
| `private` | `procedure MarkContent(AElementContent: Boolean);` | *(L72)* |
| `private` | `procedure RequireElement(const AWhat: string);` | *(L73)* |
| `public` | `constructor Create();` | *(L75)* |
| `public` | `procedure Destroy(); override;` | *(L76)* |
| `public` | `procedure WriteDeclaration(); overload;` | <?xml version="1.0" encoding="UTF-8"?> followed by a newline. *(L79)* |
| `public` | `procedure WriteDeclaration(const AVersion: string; const AEncoding: string); overload;` | *(L80)* |
| `public` | `procedure BeginElement(const AName: string);` | ---- structure ---- *(L83)* |
| `public` | `procedure EndElement();` | *(L84)* |
| `public` | `procedure WriteAttribute(const AName: string; const AValue: string);` | Attributes are only legal while the start tag is open. *(L86)* |
| `public` | `procedure WriteText(const AText: string);` | ---- content ---- *(L89)* |
| `public` | `procedure WriteElement(const AName: string; const AText: string);` | One-shot <name>text</name>; empty text yields <name/>. *(L91)* |
| `public` | `procedure WriteCData(const AText: string);` | *(L92)* |
| `public` | `procedure WriteComment(const AText: string);` | *(L93)* |
| `public` | `procedure WriteProcessingInstruction(const ATarget: string; const AContent: string);` | *(L94)* |
| `public` | `procedure WriteRaw(const AFragment: string);` | Emit a verbatim, already-formatted XML fragment as content. *(L96)* |
| `public` | `function ToString(): string; override;` | The accumulated document so far. *(L99)* |
| `public` | `procedure Reset();` | Discard all output and reset to an empty document. *(L101)* |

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
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function XMLEscapeText(const S: string): string;` | `Res := XMLEscapeText('...');` | Escape text content: & < > *(L108)* |
| `function XMLEscapeAttr(const S: string): string;` | `Res := XMLEscapeAttr('...');` | Escape an attribute value (emitted in double quotes): & < > " and TAB/LF/CR as character references so they survive a round trip. *(L111)* |

