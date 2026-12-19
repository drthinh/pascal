# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 8

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libnet_mail.a` | [Net.Ftp](#unit-net-ftp) | 2 | 0 | 0 | 0 |
| `libnet_mail.a` | [Net.Ftp.Server](#unit-net-ftp-server) | 2 | 0 | 0 | 0 |
| `libnet_mail.a` | [Net.Imap](#unit-net-imap) | 3 | 0 | 0 | 0 |
| `libnet_mail.a` | [Net.Mail.Reply](#unit-net-mail-reply) | 0 | 1 | 0 | 3 |
| `libnet_mail.a` | [Net.Nntp](#unit-net-nntp) | 2 | 0 | 0 | 0 |
| `libnet_mail.a` | [Net.Nntp.Server](#unit-net-nntp-server) | 2 | 0 | 0 | 0 |
| `libnet_mail.a` | [Net.Pop3](#unit-net-pop3) | 2 | 0 | 0 | 0 |
| `libnet_mail.a` | [Net.Smtp](#unit-net-smtp) | 4 | 0 | 0 | 0 |

---

## Unit `Net.Ftp`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Ftp.pas`
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply`

### Cây kế thừa Class
```text
Exception
  `-- EFtpError
TObject
  `-- TFtpClient
```

#### class `EFtpError` *(line 39)*

- **Kế thừa**: `Exception`

```pascal
  EFtpError = class(Exception)
  end;
```

**Mẫu sử dụng (`EFtpError`):**
```pascal
uses Net.Ftp;
var
  Obj: EFtpError;
begin
  Obj := EFtpError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TFtpClient` *(line 41)*

- **Kế thừa**: `TObject`

```pascal
  TFtpClient = class
    private FCtrl: TTcpConn;
    private FLastCode: Int;
    private FLastText: string;
    private function SendCmd(const ALine: string): Boolean;
    private function ReadReply(): Boolean;
    private function Command(const ALine: string; AExpectFirst: Int): Boolean;
    private function OpenPassiveData(): TTcpConn;
    private function DownloadTransfer(const ACmd: string; out AData: string): Boolean;
    public constructor Create();
    public procedure Destroy(); override;
    public function Connect(const AHostIp: string; APort: UInt16): Boolean;
    public function Login(const AUser: string; const APass: string): Boolean;
    public function BinaryMode(): Boolean;
    public function Cwd(const ADir: string): Boolean;
    public function Pwd(out APath: string): Boolean;
    public function List(const ADir: string; out AListing: string): Boolean;
    public function ListDetailed(const ADir: string; out AListing: string): Boolean;
    public function Retrieve(const ARemotePath: string; out AData: string): Boolean;
    public function Store(const ARemotePath: string; const AData: string): Boolean;
    public function Delete(const ARemotePath: string): Boolean;
    public function Quit(): Boolean;
    public procedure Attach(AConn: TTcpConn);
    public property LastCode: Int read FLastCode;
    public property LastText: string read FLastText;
    public property Ctrl: TTcpConn read FCtrl;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `LastCode` | `Int` | `read` |  |
| `LastText` | `string` | `read` |  |
| `Ctrl` | `TTcpConn` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function SendCmd(const ALine: string): Boolean;` | Send a command line (CRLF-terminated) on the control connection. *(L47)* |
| `private` | `function ReadReply(): Boolean;` | Read one (possibly multi-line) control reply into FLastCode / FLastText. *(L49)* |
| `private` | `function Command(const ALine: string; AExpectFirst: Int): Boolean;` | Send a command then read its reply.  True when the reply's first digit matches AExpectFirst (e.g. 2 for a 2xx success). *(L52)* |
| `private` | `function OpenPassiveData(): TTcpConn;` | Issue PASV, parse the 227 tuple, dial the data connection.  Returns the connected data conn (caller owns it) or nil on failure. *(L55)* |
| `private` | `function DownloadTransfer(const ACmd: string; out AData: string): Boolean;` | Core of a download-style transfer (RETR / LIST / NLST): open PASV data, send ACmd on control, read 1xx on control, drain the data conn to EOF, read the completion 2xx on control.  Returns the received bytes. *(L59)* |
| `public` | `constructor Create();` | *(L61)* |
| `public` | `procedure Destroy(); override;` | *(L62)* |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` | Dial a numeric host on APort (21 by default) and read the 220 greeting. True on success. *(L66)* |
| `public` | `function Login(const AUser: string; const APass: string): Boolean;` | USER + PASS.  Handles the 331 (need password) then 230 (logged in) flow; also accepts a direct 230 to USER (no password required). *(L70)* |
| `public` | `function BinaryMode(): Boolean;` | TYPE I - switch to binary (image) transfer mode.  True on 200. *(L73)* |
| `public` | `function Cwd(const ADir: string): Boolean;` | CWD - change working directory.  True on 250. *(L76)* |
| `public` | `function Pwd(out APath: string): Boolean;` | PWD - print working directory.  Returns the path (from the 257 reply's quoted string) in APath.  True on 257. *(L80)* |
| `public` | `function List(const ADir: string; out AListing: string): Boolean;` | NLST (bare names) over a PASV data conn.  Returns the raw listing. *(L83)* |
| `public` | `function ListDetailed(const ADir: string; out AListing: string): Boolean;` | LIST (full ls-style listing) over a PASV data conn. *(L86)* |
| `public` | `function Retrieve(const ARemotePath: string; out AData: string): Boolean;` | RETR - download ARemotePath into AData (exact bytes). *(L89)* |
| `public` | `function Store(const ARemotePath: string; const AData: string): Boolean;` | STOR - upload AData to ARemotePath (exact bytes).  True when the server confirms with 226. *(L93)* |
| `public` | `function Delete(const ARemotePath: string): Boolean;` | DELE - delete a remote file.  True on 250. *(L96)* |
| `public` | `function Quit(): Boolean;` | QUIT - polite disconnect (221), then close the control connection. *(L99)* |
| `public` | `procedure Attach(AConn: TTcpConn);` | Attach to an already-connected control conn (used by tests / TLS). *(L102)* |

**Mẫu sử dụng (`TFtpClient`):**
```pascal
uses Net.Ftp;
var
  Obj: TFtpClient;
begin
  Obj := TFtpClient.Create();
  try
    { Doc thuoc tinh: Obj.LastCode (: Int) }
    Res := Obj.Connect('...', 0);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Ftp.Server`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Ftp.Server.pas`
- **Uses**: `SysUtils,Net.Tcp,async.fibers`

### Cây kế thừa Class
```text
TObject
  `-- TFtpServer
```

#### interface `IFtpFileStore`
```pascal
  IFtpFileStore = interface
    function Authenticate(const AUser: string; const APass: string): Boolean;
    function GetFile(const ARemotePath: string; out AData: string): Boolean;
    function PutFile(const ARemotePath: string; const AData: string): Boolean;
    function DeleteFile(const ARemotePath: string): Boolean;
    function List(const ADir: string): string;
  end;
```

#### class `TFtpServer` *(line 60)*

> A fiber-per-control-connection FTP server.  Start binds+listens; Serve runs the accept loop until Stop.  Drive Serve from inside a fiber.

- **Kế thừa**: `TObject`

```pascal
  TFtpServer = class
    private FPort: UInt16;
    private FServer: TTcpServer;
    private FStore: IFtpFileStore;
    public constructor Create(APort: UInt16);
    public procedure Destroy(); override;
    public function Start(): Boolean;
    public procedure Serve(AStore: IFtpFileStore);
    public procedure Stop();
    public property Port: UInt16 read FPort;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Port` | `UInt16` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(APort: UInt16);` | *(L66)* |
| `public` | `procedure Destroy(); override;` | *(L67)* |
| `public` | `function Start(): Boolean;` | Bind + listen on 127.0.0.1:Port.  Returns False on failure. *(L70)* |
| `public` | `procedure Serve(AStore: IFtpFileStore);` | Run the accept loop, spawning a session handler fiber per control connection, each backed by AStore.  Returns when Stop is called. *(L74)* |
| `public` | `procedure Stop();` | Stop the accept loop and close the listen socket. *(L77)* |

**Mẫu sử dụng (`TFtpServer`):**
```pascal
uses Net.Ftp.Server;
var
  Obj: TFtpServer;
begin
  Obj := TFtpServer.Create(0);
  try
    { Doc thuoc tinh: Obj.Port (: UInt16) }
    Res := Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Imap`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Imap.pas`
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply,Generics.Collections`

### Cây kế thừa Class
```text
Exception
  `-- EImapError
TObject
  `-- TImapClient
```

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TImapStatus = (isOk, isNo, isBad, isNone);
```

#### class `EImapError` *(line 45)*

- **Kế thừa**: `Exception`

```pascal
  EImapError = class(Exception)
  end;
```

**Mẫu sử dụng (`EImapError`):**
```pascal
uses Net.Imap;
var
  Obj: EImapError;
begin
  Obj := EImapError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TImapClient` *(line 50)*

- **Kế thừa**: `TObject`

```pascal
  TImapClient = class
    private FConn: TTcpConn;
    private FTagSeq: Int;
    private FLastTag: string;
    private FLastStatus: TImapStatus;
    private FLastText: string;
    private FUntagged: TList<String>;
    private FExists: Int;
    private FRecent: Int;
    private function NextTag(): string;
    private function ReadResponseLine(out ALine: string): Boolean;
    private function RunCommand(const ACmd: string): TImapStatus;
    private function ParseStatusWord(const AWord: string): TImapStatus;
    public constructor Create();
    public procedure Destroy(); override;
    public function Connect(const AHostIp: string; APort: UInt16): Boolean;
    public procedure Attach(AConn: TTcpConn);
    public function Login(const AUser: string; const APass: string): Boolean;
    public function Select(const AMailbox: string): Boolean;
    public function List(const ARef: string; const APattern: string): Boolean;
    public function Fetch(AMsg: Int; const AItem: string; out ABody: string): Boolean;
    public function Search(const ACriteria: string; AIds: TList<Int64>): Boolean;
    public function Logout(): Boolean;
    public property Exists: Int read FExists;
    public property Recent: Int read FRecent;
    public property LastStatus: TImapStatus read FLastStatus;
    public property LastText: string read FLastText;
    public property Untagged: TList<String> read FUntagged;
    public property Conn: TTcpConn read FConn write FConn;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Exists` | `Int` | `read` |  |
| `Recent` | `Int` | `read` |  |
| `LastStatus` | `TImapStatus` | `read` |  |
| `LastText` | `string` | `read` |  |
| `Untagged` | `TList<String>` | `read` |  |
| `Conn` | `TTcpConn` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function NextTag(): string;` | *(L60)* |
| `private` | `function ReadResponseLine(out ALine: string): Boolean;` | Read one physical response line, resolving a trailing literal octet-count marker by appending the literal octets + the continuation.  False on EOF. *(L63)* |
| `private` | `function RunCommand(const ACmd: string): TImapStatus;` | Send ACmd under a fresh tag and collect untagged lines until the tagged completion; fills FUntagged, FLastStatus, FLastText.  Returns the status. *(L66)* |
| `private` | `function ParseStatusWord(const AWord: string): TImapStatus;` | *(L67)* |
| `public` | `constructor Create();` | *(L69)* |
| `public` | `procedure Destroy(); override;` | *(L70)* |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` | *(L72)* |
| `public` | `procedure Attach(AConn: TTcpConn);` | *(L73)* |
| `public` | `function Login(const AUser: string; const APass: string): Boolean;` | *(L75)* |
| `public` | `function Select(const AMailbox: string): Boolean;` | SELECT mailbox: on OK, Exists/Recent are populated from the untagged '* n EXISTS' / '* n RECENT' lines. *(L79)* |
| `public` | `function List(const ARef: string; const APattern: string): Boolean;` | LIST reference pattern: untagged LIST lines land in Untagged. *(L82)* |
| `public` | `function Fetch(AMsg: Int; const AItem: string; out ABody: string): Boolean;` | FETCH n item (e.g. 'RFC822', 'BODY[]').  On OK, ABody holds the literal octets of the fetched item (empty if the item was not a literal). *(L86)* |
| `public` | `function Search(const ACriteria: string; AIds: TList<Int64>): Boolean;` | SEARCH criteria: fills AIds with the returned message numbers. *(L89)* |
| `public` | `function Logout(): Boolean;` | *(L91)* |

**Mẫu sử dụng (`TImapClient`):**
```pascal
uses Net.Imap;
var
  Obj: TImapClient;
begin
  Obj := TImapClient.Create();
  try
    { Obj.Conn: TTcpConn }
    Res := Obj.Connect('...', 0);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Mail.Reply`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 1 | **Vars**: 0 | **Routines**: 3 | **Source**: `Net.Mail.Reply.pas`
- **Uses**: `SysUtils,Net.Tcp`

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `CRLF` | `'  '` |  |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ReadSmtpReply(AConn: TTcpConn; out ACode: Int; out AText: string): Boolean;` | `Res := ReadSmtpReply(AAConn, OutACode, OutAText);` | Read one SMTP-style reply (possibly multi-line).  Returns the 3-digit code as an integer (-1 on protocol/connection error), and in AText the concatenated text of every line (each continuation joined with LF).  ARaw, if the caller passes it, receives every raw line joined by LF for diagnostics. *(L37)* |
| `function DotStuffBody(const ABody: string): string;` | `Res := DotStuffBody('...');` | Dot-stuff and frame a message body for SMTP DATA.  Every CRLF-or-LF-delimited line beginning with '.' gets an extra leading '.'; lines are re-joined with CRLF and the terminating CRLF.CRLF is appended.  Bare LF line endings in the input are normalised to CRLF on output. *(L44)* |
| `function UnDotStuff(const ALine: string): string;` | `Res := UnDotStuff('...');` | Undo dot-stuffing on a received multi-line body line: a leading '..' becomes '.'.  (The lone '.' terminator is handled by the caller, not here.) *(L48)* |

---

## Unit `Net.Nntp`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Nntp.pas`
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply,Generics.Collections`

### Cây kế thừa Class
```text
Exception
  `-- ENntpError
TObject
  `-- TNntpClient
```

#### class `ENntpError` *(line 47)*

- **Kế thừa**: `Exception`

```pascal
  ENntpError = class(Exception)
  end;
```

**Mẫu sử dụng (`ENntpError`):**
```pascal
uses Net.Nntp;
var
  Obj: ENntpError;
begin
  Obj := ENntpError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TNntpClient` *(line 49)*

- **Kế thừa**: `TObject`

```pascal
  TNntpClient = class
    private FConn: TTcpConn;
    private FLastLine: string;
    private FLastCode: Int;
    private FCanPost: Boolean;
    private function ReadStatus(): Int;
    private function ReadMultiline(): string;
    private function SendLine(const ALine: string): Boolean;
    private function Command(const ACmd: string): Int;
    public constructor Create();
    public procedure Destroy(); override;
    public function Connect(const AHostIp: string; APort: UInt16): Boolean;
    public procedure Attach(AConn: TTcpConn);
    public function ModeReader(): Boolean;
    public function AuthUser(const AName: string): Boolean;
    public function AuthPass(const APass: string): Boolean;
    public function ListGroups(out AGroups: TList<String>): Boolean;
    public function SelectGroup(const AName: string; out ACount: Int; out AFirst: Int; out ALast: Int): Boolean;
    public function FetchArticle(const AWhich: string; out AArticle: string): Boolean;
    public function FetchHead(const AWhich: string; out AHead: string): Boolean;
    public function FetchBody(const AWhich: string; out ABody: string): Boolean;
    public function Next(): Boolean;
    public function Last(): Boolean;
    public function Post(const AArticle: string): Boolean;
    public function Quit(): Boolean;
    public property CanPost: Boolean read FCanPost;
    public property LastLine: string read FLastLine;
    public property LastCode: Int read FLastCode;
    public property Conn: TTcpConn read FConn write FConn;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `CanPost` | `Boolean` | `read` | True when the greeting was 200 (posting allowed), False for 201. *(L110)* |
| `LastLine` | `string` | `read` | The last status line / code received (for diagnostics). *(L112)* |
| `LastCode` | `Int` | `read` |  |
| `Conn` | `TTcpConn` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function ReadStatus(): Int;` | Read the single status line; sets FLastLine and FLastCode.  Returns the 3-digit status code (or -1 on connection error). *(L57)* |
| `private` | `function ReadMultiline(): string;` | Read a multi-line body (after a positive status) until the lone '.', un-dot-stuffing each line.  Returns the body with LF-joined lines. *(L60)* |
| `private` | `function SendLine(const ALine: string): Boolean;` | *(L61)* |
| `private` | `function Command(const ACmd: string): Int;` | Send ACmd, read one status line, return the code. *(L63)* |
| `public` | `constructor Create();` | *(L65)* |
| `public` | `procedure Destroy(); override;` | *(L66)* |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` | Dial a numeric host and read the 200/201 greeting.  True on 2xx. *(L69)* |
| `public` | `procedure Attach(AConn: TTcpConn);` | Attach to an already-connected conn (used by tests / a TLS unit). *(L72)* |
| `public` | `function ModeReader(): Boolean;` | MODE READER: switch a transit server into reader mode.  True on 2xx. *(L75)* |
| `public` | `function AuthUser(const AName: string): Boolean;` | AUTHINFO USER / PASS.  User returns True on 381 (need password); Pass returns True on 281 (accepted). *(L79)* |
| `public` | `function AuthPass(const APass: string): Boolean;` | *(L80)* |
| `public` | `function ListGroups(out AGroups: TList<String>): Boolean;` | LIST: returns each newsgroup line ('name last first flag') as a list element.  True on success. *(L84)* |
| `public` | `function SelectGroup(const AName: string; out ACount: Int; out AFirst: Int; out ALast: Int): Boolean;` | GROUP <name>: select a group.  On 211 sets ACount/AFirst/ALast and returns True; otherwise False (e.g. 411 no such group). *(L88)* |
| `public` | `function FetchArticle(const AWhich: string; out AArticle: string): Boolean;` | ARTICLE / HEAD / BODY.  AWhich is the article number (as text) or a <message-id>; '' means the current article.  Returns the multi-line payload (dot-unstuffed) on 2xx. *(L94)* |
| `public` | `function FetchHead(const AWhich: string; out AHead: string): Boolean;` | *(L95)* |
| `public` | `function FetchBody(const AWhich: string; out ABody: string): Boolean;` | *(L96)* |
| `public` | `function Next(): Boolean;` | NEXT / LAST: advance / retreat the current-article pointer.  True on 223. *(L99)* |
| `public` | `function Last(): Boolean;` | *(L100)* |
| `public` | `function Post(const AArticle: string): Boolean;` | POST an article (full headers + blank line + body, LF or CRLF delimited). Sends POST, expects 340, sends the dot-stuffed article framed by CRLF.CRLF, expects 240.  True on success. *(L105)* |
| `public` | `function Quit(): Boolean;` | *(L107)* |

**Mẫu sử dụng (`TNntpClient`):**
```pascal
uses Net.Nntp;
var
  Obj: TNntpClient;
begin
  Obj := TNntpClient.Create();
  try
    { Obj.Conn: TTcpConn }
    Res := Obj.Connect('...', 0);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Nntp.Server`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Nntp.Server.pas`
- **Uses**: `SysUtils,Net.Tcp,async.fibers`

### Cây kế thừa Class
```text
TObject
  `-- TNntpServer
```

#### interface `INntpStore`
```pascal
  INntpStore = interface
    function ListGroups(): string;
    function SelectGroup(const AName: string; out ACount: Int; out AFirst: Int; out ALast: Int): Boolean;
    function GetArticle(const AGroup: string; ANumber: Int; out AArticle: string): Boolean;
    function PostArticle(const AArticle: string; out ANumber: Int): Boolean;
  end;
```

#### class `TNntpServer` *(line 59)*

> A fiber-per-connection NNTP server.  Start binds+listens; Serve runs the accept loop until Stop.  Drive Serve from inside a fiber.

- **Kế thừa**: `TObject`

```pascal
  TNntpServer = class
    private FPort: UInt16;
    private FServer: TTcpServer;
    private FStore: INntpStore;
    public constructor Create(APort: UInt16);
    public procedure Destroy(); override;
    public function Start(): Boolean;
    public procedure Serve(AStore: INntpStore);
    public procedure Stop();
    public property Port: UInt16 read FPort;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Port` | `UInt16` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(APort: UInt16);` | *(L65)* |
| `public` | `procedure Destroy(); override;` | *(L66)* |
| `public` | `function Start(): Boolean;` | Bind + listen on 127.0.0.1:Port.  Returns False on failure. *(L69)* |
| `public` | `procedure Serve(AStore: INntpStore);` | Run the accept loop, spawning a session handler fiber per connection, each backed by AStore.  Returns when Stop is called. *(L73)* |
| `public` | `procedure Stop();` | Stop the accept loop and close the listen socket. *(L76)* |

**Mẫu sử dụng (`TNntpServer`):**
```pascal
uses Net.Nntp.Server;
var
  Obj: TNntpServer;
begin
  Obj := TNntpServer.Create(0);
  try
    { Doc thuoc tinh: Obj.Port (: UInt16) }
    Res := Obj.Start();
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Pop3`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Pop3.pas`
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply`

### Cây kế thừa Class
```text
Exception
  `-- EPop3Error
TObject
  `-- TPop3Client
```

#### class `EPop3Error` *(line 39)*

- **Kế thừa**: `Exception`

```pascal
  EPop3Error = class(Exception)
  end;
```

**Mẫu sử dụng (`EPop3Error`):**
```pascal
uses Net.Pop3;
var
  Obj: EPop3Error;
begin
  Obj := EPop3Error.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### class `TPop3Client` *(line 41)*

- **Kế thừa**: `TObject`

```pascal
  TPop3Client = class
    private FConn: TTcpConn;
    private FLastLine: string;
    private function ReadStatus(): Boolean;
    private function ReadMultiline(): string;
    private function SendLine(const ALine: string): Boolean;
    public constructor Create();
    public procedure Destroy(); override;
    public function Connect(const AHostIp: string; APort: UInt16): Boolean;
    public procedure Attach(AConn: TTcpConn);
    public function User(const AName: string): Boolean;
    public function Pass(const APass: string): Boolean;
    public function Stat(out ACount: Int; out ASize: Int): Boolean;
    public function List(out AListing: string): Boolean;
    public function Retr(AMsg: Int; out AMessage: string): Boolean;
    public function Dele(AMsg: Int): Boolean;
    public function Quit(): Boolean;
    public property LastLine: string read FLastLine;
    public property Conn: TTcpConn read FConn write FConn;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `LastLine` | `string` | `read` | The last status line received (for diagnostics). *(L77)* |
| `Conn` | `TTcpConn` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function ReadStatus(): Boolean;` | Read the single status line; sets FLastLine.  Returns True on '+OK'. *(L46)* |
| `private` | `function ReadMultiline(): string;` | Read a multi-line body (after a positive status) until the lone '.', un-dot-stuffing each line.  Returns the body with LF-joined lines. *(L49)* |
| `private` | `function SendLine(const ALine: string): Boolean;` | *(L50)* |
| `public` | `constructor Create();` | *(L52)* |
| `public` | `procedure Destroy(); override;` | *(L53)* |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` | Dial a numeric host and read the '+OK' greeting.  True on success. *(L56)* |
| `public` | `procedure Attach(AConn: TTcpConn);` | Attach to an already-connected conn (used by the TLS unit / tests). *(L59)* |
| `public` | `function User(const AName: string): Boolean;` | *(L61)* |
| `public` | `function Pass(const APass: string): Boolean;` | *(L62)* |
| `public` | `function Stat(out ACount: Int; out ASize: Int): Boolean;` | STAT: sets ACount and ASize from the '+OK n size' status line. *(L65)* |
| `public` | `function List(out AListing: string): Boolean;` | LIST: returns the raw multi-line listing ('n size' per line). *(L68)* |
| `public` | `function Retr(AMsg: Int; out AMessage: string): Boolean;` | RETR n: returns the message (headers + body), dot-unstuffed. *(L71)* |
| `public` | `function Dele(AMsg: Int): Boolean;` | *(L73)* |
| `public` | `function Quit(): Boolean;` | *(L74)* |

**Mẫu sử dụng (`TPop3Client`):**
```pascal
uses Net.Pop3;
var
  Obj: TPop3Client;
begin
  Obj := TPop3Client.Create();
  try
    { Obj.Conn: TTcpConn }
    Res := Obj.Connect('...', 0);
  finally
    Obj.Free();
  end;
end.
```

---

## Unit `Net.Smtp`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Net.Smtp.pas`
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply,encoding.base64,Generics.Collections`

### Cây kế thừa Class
```text
Exception
  `-- ESmtpError
TObject
  `-- TTcpMailStream
TObject
  `-- TSmtpClient
```

#### class `ESmtpError` *(line 37)*

- **Kế thừa**: `Exception`

```pascal
  ESmtpError = class(Exception)
  end;
```

**Mẫu sử dụng (`ESmtpError`):**
```pascal
uses Net.Smtp;
var
  Obj: ESmtpError;
begin
  Obj := ESmtpError.Create();
  try
  finally
    Obj.Free();
  end;
end.
```

#### interface `IMailStream`
```pascal
  IMailStream = interface
    function WriteData(const AData: string): Boolean;
    function ReadLine(out ALine: string): Boolean;
    procedure CloseStream();
  end;
```

#### class `TTcpMailStream` *(line 49)*

> Adapter making a plaintext TTcpConn satisfy IMailStream.

- **Kế thừa**: `TObject`

```pascal
  TTcpMailStream = class
    private FConn: TTcpConn;
    private FOwns: Boolean;
    public constructor Create(AConn: TTcpConn; AOwns: Boolean);
    public procedure Destroy(); override;
    public function WriteData(const AData: string): Boolean;
    public function ReadLine(out ALine: string): Boolean;
    public procedure CloseStream();
    public property Conn: TTcpConn read FConn;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `Conn` | `TTcpConn` | `read` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `public` | `constructor Create(AConn: TTcpConn; AOwns: Boolean);` | *(L54)* |
| `public` | `procedure Destroy(); override;` | *(L55)* |
| `public` | `function WriteData(const AData: string): Boolean;` | *(L56)* |
| `public` | `function ReadLine(out ALine: string): Boolean;` | *(L57)* |
| `public` | `procedure CloseStream();` | *(L58)* |

**Mẫu sử dụng (`TTcpMailStream`):**
```pascal
uses Net.Smtp;
var
  Obj: TTcpMailStream;
begin
  Obj := TTcpMailStream.Create(AAConn, True);
  try
    { Doc thuoc tinh: Obj.Conn (: TTcpConn) }
    Res := Obj.WriteData('...');
  finally
    Obj.Free();
  end;
end.
```

#### class `TSmtpClient` *(line 64)*

> The SMTP client.  Holds the stream + the last reply code/text so callers can inspect failures.  Not thread-safe (one fiber per client).

- **Kế thừa**: `TObject`

```pascal
  TSmtpClient = class
    private FStream: IMailStream;
    private FConn: TTcpConn;
    private FLastCode: Int;
    private FLastText: string;
    private FCaps: TList<String>;
    private function ReadReply(): Boolean;
    private function Command(const ALine: string): Boolean;
    public constructor Create();
    public procedure Destroy(); override;
    public function Connect(const AHostIp: string; APort: UInt16): Boolean;
    public procedure Attach(AStream: IMailStream);
    public function Ehlo(const ADomain: string): Boolean;
    public function Helo(const ADomain: string): Boolean;
    public function AuthLogin(const AUser: string; const APass: string): Boolean;
    public function AuthPlain(const AUser: string; const APass: string): Boolean;
    public function MailFrom(const AAddr: string): Boolean;
    public function RcptTo(const AAddr: string): Boolean;
    public function Data(const AMessage: string): Boolean;
    public function Quit(): Boolean;
    public function HasCapability(const ACap: string): Boolean;
    public function SendMail(const AHostIp: string; APort: UInt16; const AFrom: string; const ATo: string; const ASubject: string; const ABody: string): Boolean;
    public property LastCode: Int read FLastCode;
    public property LastText: string read FLastText;
    public property Capabilities: TList<String> read FCaps;
    public property Conn: TTcpConn read FConn;
    public property Stream: IMailStream read FStream write FStream;
  end;
```

| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |
|---|---|---|---|
| `LastCode` | `Int` | `read` |  |
| `LastText` | `string` | `read` |  |
| `Capabilities` | `TList<String>` | `read` |  |
| `Conn` | `TTcpConn` | `read` |  |
| `Stream` | `IMailStream` | `read / write` |  |

| Phạm vi | Phương thức | Mô tả |
|---|---|---|
| `private` | `function ReadReply(): Boolean;` | *(L71)* |
| `private` | `function Command(const ALine: string): Boolean;` | *(L72)* |
| `public` | `constructor Create();` | *(L74)* |
| `public` | `procedure Destroy(); override;` | *(L75)* |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` | Dial a numeric host and read the 220 greeting.  Returns True on 220. *(L78)* |
| `public` | `procedure Attach(AStream: IMailStream);` | Attach to an already-connected stream (used by the TLS unit after the handshake).  Does not read a greeting. *(L82)* |
| `public` | `function Ehlo(const ADomain: string): Boolean;` | EHLO; captures the multi-line capabilities into Capabilities.  Falls back to nothing on failure (caller may then try Helo). *(L86)* |
| `public` | `function Helo(const ADomain: string): Boolean;` | HELO (no capabilities). *(L89)* |
| `public` | `function AuthLogin(const AUser: string; const APass: string): Boolean;` | AUTH LOGIN: base64(username) then base64(password). *(L92)* |
| `public` | `function AuthPlain(const AUser: string; const APass: string): Boolean;` | AUTH PLAIN: a single base64(\0 user \0 pass) token. *(L95)* |
| `public` | `function MailFrom(const AAddr: string): Boolean;` | *(L97)* |
| `public` | `function RcptTo(const AAddr: string): Boolean;` | *(L98)* |
| `public` | `function Data(const AMessage: string): Boolean;` | DATA: sends the DATA command, then the dot-stuffed body + CRLF.CRLF. AMessage is the full RFC 5322 message (headers + blank line + body). *(L102)* |
| `public` | `function Quit(): Boolean;` | *(L104)* |
| `public` | `function HasCapability(const ACap: string): Boolean;` | True if EHLO advertised ACap (case-insensitive, e.g. 'STARTTLS'). *(L107)* |
| `public` | `function SendMail(const AHostIp: string; APort: UInt16; const AFrom: string; const ATo: string; const ASubject: string; const ABody: string): Boolean;` | One-shot: connect, EHLO, envelope, build message, DATA, QUIT.  No auth / no TLS — the plaintext convenience path.  Returns True if the server accepted the message (final DATA reply 250). *(L112)* |

**Mẫu sử dụng (`TSmtpClient`):**
```pascal
uses Net.Smtp;
var
  Obj: TSmtpClient;
begin
  Obj := TSmtpClient.Create();
  try
    { Obj.Stream: IMailStream }
    Res := Obj.Connect('...', 0);
  finally
    Obj.Free();
  end;
end.
```

