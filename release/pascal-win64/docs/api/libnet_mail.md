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

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply`

### Cây kế thừa Class
```text
Exception
  `-- EFtpError
TObject
  `-- TFtpClient
```

#### class `EFtpError`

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

#### class `TFtpClient`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `LastCode` | `Int` | `read` |
| `LastText` | `string` | `read` |
| `Ctrl` | `TTcpConn` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function SendCmd(const ALine: string): Boolean;` |
| `private` | `function ReadReply(): Boolean;` |
| `private` | `function Command(const ALine: string; AExpectFirst: Int): Boolean;` |
| `private` | `function OpenPassiveData(): TTcpConn;` |
| `private` | `function DownloadTransfer(const ACmd: string; out AData: string): Boolean;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` |
| `public` | `function Login(const AUser: string; const APass: string): Boolean;` |
| `public` | `function BinaryMode(): Boolean;` |
| `public` | `function Cwd(const ADir: string): Boolean;` |
| `public` | `function Pwd(out APath: string): Boolean;` |
| `public` | `function List(const ADir: string; out AListing: string): Boolean;` |
| `public` | `function ListDetailed(const ADir: string; out AListing: string): Boolean;` |
| `public` | `function Retrieve(const ARemotePath: string; out AData: string): Boolean;` |
| `public` | `function Store(const ARemotePath: string; const AData: string): Boolean;` |
| `public` | `function Delete(const ARemotePath: string): Boolean;` |
| `public` | `function Quit(): Boolean;` |
| `public` | `procedure Attach(AConn: TTcpConn);` |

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

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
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

#### class `TFtpServer`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Port` | `UInt16` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(APort: UInt16);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Start(): Boolean;` |
| `public` | `procedure Serve(AStore: IFtpFileStore);` |
| `public` | `procedure Stop();` |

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

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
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

#### class `EImapError`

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

#### class `TImapClient`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Exists` | `Int` | `read` |
| `Recent` | `Int` | `read` |
| `LastStatus` | `TImapStatus` | `read` |
| `LastText` | `string` | `read` |
| `Untagged` | `TList<String>` | `read` |
| `Conn` | `TTcpConn` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function NextTag(): string;` |
| `private` | `function ReadResponseLine(out ALine: string): Boolean;` |
| `private` | `function RunCommand(const ACmd: string): TImapStatus;` |
| `private` | `function ParseStatusWord(const AWord: string): TImapStatus;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` |
| `public` | `procedure Attach(AConn: TTcpConn);` |
| `public` | `function Login(const AUser: string; const APass: string): Boolean;` |
| `public` | `function Select(const AMailbox: string): Boolean;` |
| `public` | `function List(const ARef: string; const APattern: string): Boolean;` |
| `public` | `function Fetch(AMsg: Int; const AItem: string; out ABody: string): Boolean;` |
| `public` | `function Search(const ACriteria: string; AIds: TList<Int64>): Boolean;` |
| `public` | `function Logout(): Boolean;` |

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

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 1 | **Vars**: 0 | **Routines**: 3
- **Uses**: `SysUtils,Net.Tcp`

### Hằng số (`const`)
| Tên | Giá trị |
|---|---|
| `CRLF` | `'  '` |

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh |
|---|---|
| `function ReadSmtpReply(AConn: TTcpConn; out ACode: Int; out AText: string): Boolean;` | `Res := ReadSmtpReply(AAConn, OutACode, OutAText);` |
| `function DotStuffBody(const ABody: string): string;` | `Res := DotStuffBody('...');` |
| `function UnDotStuff(const ALine: string): string;` | `Res := UnDotStuff('...');` |

---

## Unit `Net.Nntp`

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply,Generics.Collections`

### Cây kế thừa Class
```text
Exception
  `-- ENntpError
TObject
  `-- TNntpClient
```

#### class `ENntpError`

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

#### class `TNntpClient`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `CanPost` | `Boolean` | `read` |
| `LastLine` | `string` | `read` |
| `LastCode` | `Int` | `read` |
| `Conn` | `TTcpConn` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function ReadStatus(): Int;` |
| `private` | `function ReadMultiline(): string;` |
| `private` | `function SendLine(const ALine: string): Boolean;` |
| `private` | `function Command(const ACmd: string): Int;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` |
| `public` | `procedure Attach(AConn: TTcpConn);` |
| `public` | `function ModeReader(): Boolean;` |
| `public` | `function AuthUser(const AName: string): Boolean;` |
| `public` | `function AuthPass(const APass: string): Boolean;` |
| `public` | `function ListGroups(out AGroups: TList<String>): Boolean;` |
| `public` | `function SelectGroup(const AName: string; out ACount: Int; out AFirst: Int; out ALast: Int): Boolean;` |
| `public` | `function FetchArticle(const AWhich: string; out AArticle: string): Boolean;` |
| `public` | `function FetchHead(const AWhich: string; out AHead: string): Boolean;` |
| `public` | `function FetchBody(const AWhich: string; out ABody: string): Boolean;` |
| `public` | `function Next(): Boolean;` |
| `public` | `function Last(): Boolean;` |
| `public` | `function Post(const AArticle: string): Boolean;` |
| `public` | `function Quit(): Boolean;` |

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

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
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

#### class `TNntpServer`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Port` | `UInt16` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(APort: UInt16);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Start(): Boolean;` |
| `public` | `procedure Serve(AStore: INntpStore);` |
| `public` | `procedure Stop();` |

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

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
- **Uses**: `SysUtils,Net.Tcp,Net.Mail.Reply`

### Cây kế thừa Class
```text
Exception
  `-- EPop3Error
TObject
  `-- TPop3Client
```

#### class `EPop3Error`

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

#### class `TPop3Client`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `LastLine` | `string` | `read` |
| `Conn` | `TTcpConn` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function ReadStatus(): Boolean;` |
| `private` | `function ReadMultiline(): string;` |
| `private` | `function SendLine(const ALine: string): Boolean;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` |
| `public` | `procedure Attach(AConn: TTcpConn);` |
| `public` | `function User(const AName: string): Boolean;` |
| `public` | `function Pass(const APass: string): Boolean;` |
| `public` | `function Stat(out ACount: Int; out ASize: Int): Boolean;` |
| `public` | `function List(out AListing: string): Boolean;` |
| `public` | `function Retr(AMsg: Int; out AMessage: string): Boolean;` |
| `public` | `function Dele(AMsg: Int): Boolean;` |
| `public` | `function Quit(): Boolean;` |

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

- **Archive / Object**: `libnet_mail.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0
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

#### class `ESmtpError`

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

#### class `TTcpMailStream`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `Conn` | `TTcpConn` | `read` |

| Phạm vi | Phương thức |
|---|---|
| `public` | `constructor Create(AConn: TTcpConn; AOwns: Boolean);` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function WriteData(const AData: string): Boolean;` |
| `public` | `function ReadLine(out ALine: string): Boolean;` |
| `public` | `procedure CloseStream();` |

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

#### class `TSmtpClient`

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

| Thuộc tính | Kiểu | Quyền (Read / Write) |
|---|---|---|
| `LastCode` | `Int` | `read` |
| `LastText` | `string` | `read` |
| `Capabilities` | `TList<String>` | `read` |
| `Conn` | `TTcpConn` | `read` |
| `Stream` | `IMailStream` | `read / write` |

| Phạm vi | Phương thức |
|---|---|
| `private` | `function ReadReply(): Boolean;` |
| `private` | `function Command(const ALine: string): Boolean;` |
| `public` | `constructor Create();` |
| `public` | `procedure Destroy(); override;` |
| `public` | `function Connect(const AHostIp: string; APort: UInt16): Boolean;` |
| `public` | `procedure Attach(AStream: IMailStream);` |
| `public` | `function Ehlo(const ADomain: string): Boolean;` |
| `public` | `function Helo(const ADomain: string): Boolean;` |
| `public` | `function AuthLogin(const AUser: string; const APass: string): Boolean;` |
| `public` | `function AuthPlain(const AUser: string; const APass: string): Boolean;` |
| `public` | `function MailFrom(const AAddr: string): Boolean;` |
| `public` | `function RcptTo(const AAddr: string): Boolean;` |
| `public` | `function Data(const AMessage: string): Boolean;` |
| `public` | `function Quit(): Boolean;` |
| `public` | `function HasCapability(const ACap: string): Boolean;` |
| `public` | `function SendMail(const AHostIp: string; APort: UInt16; const AFrom: string; const ATo: string; const ASubject: string; const ABody: string): Boolean;` |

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

