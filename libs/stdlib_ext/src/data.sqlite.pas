{
  Blaise - An Object Pascal Compiler (Windows x86-64 SDK)
  Data.Sqlite: Lightweight SQLite3 wrapper lazy-loading sqlite3.dll with
  zero static link dependency when sqlite3.dll is unused.
}
unit Data.Sqlite;

interface

uses
  SysUtils;

const
  SQLITE_OK   = 0;
  SQLITE_ROW  = 100;
  SQLITE_DONE = 101;
  SQLITE_NULL = 5;

type
  ESqliteError = class(Exception);

  TSqliteStmt = class
  private
    FDb: Pointer;
    FStmt: Pointer;
  public
    constructor Create(ADb, AStmt: Pointer);
    destructor Destroy; override;
    procedure FinalizeStmt;
    procedure Reset;
    procedure BindInt64(AParam1Based: Int32; AVal: Int64);
    procedure BindDouble(AParam1Based: Int32; AVal: Float64);
    procedure BindText(AParam1Based: Int32; const AVal: string);
    procedure BindNull(AParam1Based: Int32);
    { Returns True when a row is ready (SQLITE_ROW), False on SQLITE_DONE. }
    function Step: Boolean;
    function ColumnCount: Int32;
    function ColumnName(ACol0: Int32): string;
    function ColumnIsNull(ACol0: Int32): Boolean;
    function ColumnInt64(ACol0: Int32): Int64;
    function ColumnDouble(ACol0: Int32): Float64;
    function ColumnText(ACol0: Int32): string;
  end;

  TSqliteDb = class
  private
    FHandle: Pointer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Open(const APath: string);
    procedure Close;
    procedure Exec(const ASql: string);
    function Prepare(const ASql: string): TSqliteStmt;
    procedure BeginTransaction;
    procedure Commit;
    procedure Rollback;
    function LastInsertRowId: Int64;
    function Changes: Int32;
    function IsOpen: Boolean;
  end;

function IsSqliteAvailable: Boolean;
function SqliteVersion: string;

implementation

type
  PPointer = ^Pointer;

  TSqLibVersionFn      = function(): PChar; cdecl;
  TSqOpenV2Fn          = function(AFilename: PChar; AOutDb: PPointer;
                           AFlags: Int32; AVfs: PChar): Int32; cdecl;
  TSqCloseV2Fn         = function(ADb: Pointer): Int32; cdecl;
  TSqExecFn            = function(ADb: Pointer; ASql: PChar;
                           ACb, AArg: Pointer; AErrMsg: PPointer): Int32; cdecl;
  TSqFreeFn            = procedure(APtr: Pointer); cdecl;
  TSqErrMsgFn          = function(ADb: Pointer): PChar; cdecl;
  TSqPrepareV2Fn       = function(ADb: Pointer; AZSql: PChar; ANByte: Int32;
                           AOutStmt: PPointer; ATail: PPointer): Int32; cdecl;
  TSqFinalizeFn        = function(AStmt: Pointer): Int32; cdecl;
  TSqResetFn           = function(AStmt: Pointer): Int32; cdecl;
  TSqStepFn            = function(AStmt: Pointer): Int32; cdecl;
  TSqBindInt64Fn       = function(AStmt: Pointer; AIdx: Int32; AVal: Int64): Int32; cdecl;
  TSqBindDoubleFn      = function(AStmt: Pointer; AIdx: Int32; AVal: Float64): Int32; cdecl;
  TSqBindTextFn        = function(AStmt: Pointer; AIdx: Int32; AVal: PChar;
                           ALen: Int32; ADestructor: Int64): Int32; cdecl;
  TSqBindNullFn        = function(AStmt: Pointer; AIdx: Int32): Int32; cdecl;
  TSqColCountFn        = function(AStmt: Pointer): Int32; cdecl;
  TSqColTypeFn         = function(AStmt: Pointer; ACol: Int32): Int32; cdecl;
  TSqColNameFn         = function(AStmt: Pointer; ACol: Int32): PChar; cdecl;
  TSqColInt64Fn        = function(AStmt: Pointer; ACol: Int32): Int64; cdecl;
  TSqColDoubleFn       = function(AStmt: Pointer; ACol: Int32): Float64; cdecl;
  TSqColTextFn         = function(AStmt: Pointer; ACol: Int32): PChar; cdecl;
  TSqColBytesFn        = function(AStmt: Pointer; ACol: Int32): Int32; cdecl;
  TSqLastInsertRowIdFn = function(ADb: Pointer): Int64; cdecl;
  TSqChangesFn         = function(ADb: Pointer): Int32; cdecl;

const
  SQLITE_OPEN_READWRITE = $00000002;
  SQLITE_OPEN_CREATE    = $00000004;
  SQLITE_TRANSIENT      = -1;

function sq_LoadLibraryA(AName: PChar): Pointer; external 'kernel32' name 'LoadLibraryA';
function sq_GetProcAddress(AMod: Pointer; AName: PChar): Pointer; external 'kernel32' name 'GetProcAddress';

var
  GSqLoaded: Boolean;
  GSqMod: Pointer;
  sq_libversion: TSqLibVersionFn;
  sq_open_v2: TSqOpenV2Fn;
  sq_close_v2: TSqCloseV2Fn;
  sq_exec: TSqExecFn;
  sq_free: TSqFreeFn;
  sq_errmsg: TSqErrMsgFn;
  sq_prepare_v2: TSqPrepareV2Fn;
  sq_finalize: TSqFinalizeFn;
  sq_reset: TSqResetFn;
  sq_step: TSqStepFn;
  sq_bind_int64: TSqBindInt64Fn;
  sq_bind_double: TSqBindDoubleFn;
  sq_bind_text: TSqBindTextFn;
  sq_bind_null: TSqBindNullFn;
  sq_column_count: TSqColCountFn;
  sq_column_type: TSqColTypeFn;
  sq_column_name: TSqColNameFn;
  sq_column_int64: TSqColInt64Fn;
  sq_column_double: TSqColDoubleFn;
  sq_column_text: TSqColTextFn;
  sq_column_bytes: TSqColBytesFn;
  sq_last_insert_rowid: TSqLastInsertRowIdFn;
  sq_changes: TSqChangesFn;

function EnsureSqliteLoaded(): Boolean;
begin
  if GSqLoaded then
    Exit(GSqMod <> nil);
  GSqLoaded := True;
  GSqMod := sq_LoadLibraryA(PChar('sqlite3.dll'));
  if GSqMod = nil then Exit(False);

  sq_libversion       := TSqLibVersionFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_libversion')));
  sq_open_v2          := TSqOpenV2Fn(sq_GetProcAddress(GSqMod, PChar('sqlite3_open_v2')));
  sq_close_v2         := TSqCloseV2Fn(sq_GetProcAddress(GSqMod, PChar('sqlite3_close_v2')));
  sq_exec             := TSqExecFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_exec')));
  sq_free             := TSqFreeFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_free')));
  sq_errmsg           := TSqErrMsgFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_errmsg')));
  sq_prepare_v2       := TSqPrepareV2Fn(sq_GetProcAddress(GSqMod, PChar('sqlite3_prepare_v2')));
  sq_finalize         := TSqFinalizeFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_finalize')));
  sq_reset            := TSqResetFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_reset')));
  sq_step             := TSqStepFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_step')));
  sq_bind_int64       := TSqBindInt64Fn(sq_GetProcAddress(GSqMod, PChar('sqlite3_bind_int64')));
  sq_bind_double      := TSqBindDoubleFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_bind_double')));
  sq_bind_text        := TSqBindTextFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_bind_text')));
  sq_bind_null        := TSqBindNullFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_bind_null')));
  sq_column_count     := TSqColCountFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_column_count')));
  sq_column_type      := TSqColTypeFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_column_type')));
  sq_column_name      := TSqColNameFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_column_name')));
  sq_column_int64     := TSqColInt64Fn(sq_GetProcAddress(GSqMod, PChar('sqlite3_column_int64')));
  sq_column_double    := TSqColDoubleFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_column_double')));
  sq_column_text      := TSqColTextFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_column_text')));
  sq_column_bytes     := TSqColBytesFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_column_bytes')));
  sq_last_insert_rowid := TSqLastInsertRowIdFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_last_insert_rowid')));
  sq_changes          := TSqChangesFn(sq_GetProcAddress(GSqMod, PChar('sqlite3_changes')));

  Result := Assigned(sq_open_v2) and Assigned(sq_close_v2) and
            Assigned(sq_prepare_v2) and Assigned(sq_step);
  if not Result then GSqMod := nil;
end;

procedure RequireSqlite;
begin
  if not EnsureSqliteLoaded() then
    raise ESqliteError.Create('sqlite3.dll not found or incomplete exports');
end;

function DbErrStr(ADb: Pointer): string;
var
  P: PChar;
begin
  if (ADb <> nil) and Assigned(sq_errmsg) then
  begin
    P := sq_errmsg(ADb);
    if P <> nil then Exit(string(P));
  end;
  Result := 'sqlite error';
end;

function IsSqliteAvailable: Boolean;
begin
  Result := EnsureSqliteLoaded();
end;

function SqliteVersion: string;
var
  P: PChar;
begin
  if not EnsureSqliteLoaded() then Exit('');
  if not Assigned(sq_libversion) then Exit('');
  P := sq_libversion();
  if P = nil then Exit('');
  Result := string(P);
end;

{ TSqliteStmt }

constructor TSqliteStmt.Create(ADb, AStmt: Pointer);
begin
  inherited Create();
  FDb := ADb;
  FStmt := AStmt;
end;

destructor TSqliteStmt.Destroy;
begin
  FinalizeStmt();
  inherited Destroy();
end;

procedure TSqliteStmt.FinalizeStmt;
begin
  if FStmt <> nil then
  begin
    if Assigned(sq_finalize) then
      sq_finalize(FStmt);
    FStmt := nil;
  end;
  FDb := nil;
end;

procedure TSqliteStmt.Reset;
begin
  if FStmt = nil then Exit;
  if sq_reset(FStmt) <> SQLITE_OK then
    raise ESqliteError.Create(DbErrStr(FDb));
end;

procedure TSqliteStmt.BindInt64(AParam1Based: Int32; AVal: Int64);
begin
  if sq_bind_int64(FStmt, AParam1Based, AVal) <> SQLITE_OK then
    raise ESqliteError.Create(DbErrStr(FDb));
end;

procedure TSqliteStmt.BindDouble(AParam1Based: Int32; AVal: Float64);
begin
  if sq_bind_double(FStmt, AParam1Based, AVal) <> SQLITE_OK then
    raise ESqliteError.Create(DbErrStr(FDb));
end;

procedure TSqliteStmt.BindText(AParam1Based: Int32; const AVal: string);
begin
  if sq_bind_text(FStmt, AParam1Based, PChar(Pointer(AVal)), Int32(Length(AVal)), SQLITE_TRANSIENT) <> SQLITE_OK then
    raise ESqliteError.Create(DbErrStr(FDb));
end;

procedure TSqliteStmt.BindNull(AParam1Based: Int32);
begin
  if sq_bind_null(FStmt, AParam1Based) <> SQLITE_OK then
    raise ESqliteError.Create(DbErrStr(FDb));
end;

function TSqliteStmt.Step: Boolean;
var
  Rc: Int32;
begin
  Rc := sq_step(FStmt);
  if Rc = SQLITE_ROW then Exit(True);
  if Rc = SQLITE_DONE then Exit(False);
  raise ESqliteError.Create(DbErrStr(FDb) + ' (code ' + IntToStr(Rc) + ')');
end;

function TSqliteStmt.ColumnCount: Int32;
begin
  Result := sq_column_count(FStmt);
end;

function TSqliteStmt.ColumnName(ACol0: Int32): string;
var
  P: PChar;
begin
  P := sq_column_name(FStmt, ACol0);
  if P = nil then Exit('');
  Result := string(P);
end;

function TSqliteStmt.ColumnIsNull(ACol0: Int32): Boolean;
begin
  Result := sq_column_type(FStmt, ACol0) = SQLITE_NULL;
end;

function TSqliteStmt.ColumnInt64(ACol0: Int32): Int64;
begin
  Result := sq_column_int64(FStmt, ACol0);
end;

function TSqliteStmt.ColumnDouble(ACol0: Int32): Float64;
begin
  Result := sq_column_double(FStmt, ACol0);
end;

function TSqliteStmt.ColumnText(ACol0: Int32): string;
type
  PBytePtr = ^Byte;
var
  P: PChar;
  Len: Int32;
begin
  P := sq_column_text(FStmt, ACol0);
  if P = nil then Exit('');
  Len := sq_column_bytes(FStmt, ACol0);
  if Len <= 0 then Exit('');
  SetLength(Result, Len);
  Move(PBytePtr(Pointer(P))^, PBytePtr(Pointer(Result))^, Len);
end;

{ TSqliteDb }

constructor TSqliteDb.Create;
begin
  inherited Create();
  FHandle := nil;
end;

destructor TSqliteDb.Destroy;
begin
  Close();
  inherited Destroy();
end;

procedure TSqliteDb.Open(const APath: string);
var
  Rc: Int32;
  H: Pointer;
begin
  RequireSqlite();
  Close();
  H := nil;
  Rc := sq_open_v2(PChar(Pointer(APath)), @H, SQLITE_OPEN_READWRITE or SQLITE_OPEN_CREATE, nil);
  if Rc <> SQLITE_OK then
  begin
    if (H <> nil) and Assigned(sq_close_v2) then
      sq_close_v2(H);
    raise ESqliteError.Create('sqlite3_open_v2 failed (' + IntToStr(Rc) + ')');
  end;
  FHandle := H;
end;

procedure TSqliteDb.Close;
begin
  if FHandle <> nil then
  begin
    if Assigned(sq_close_v2) then
      sq_close_v2(FHandle);
    FHandle := nil;
  end;
end;

procedure TSqliteDb.Exec(const ASql: string);
var
  ErrP: Pointer;
  Rc: Int32;
  Msg: string;
begin
  if FHandle = nil then raise ESqliteError.Create('database is not open');
  ErrP := nil;
  Rc := sq_exec(FHandle, PChar(Pointer(ASql)), nil, nil, @ErrP);
  if Rc <> SQLITE_OK then
  begin
    if ErrP <> nil then
    begin
      Msg := string(PChar(ErrP));
      if Assigned(sq_free) then sq_free(ErrP);
    end
    else
      Msg := DbErrStr(FHandle);
    raise ESqliteError.Create(Msg);
  end;
end;

function TSqliteDb.Prepare(const ASql: string): TSqliteStmt;
var
  StmtP: Pointer;
  Rc: Int32;
begin
  if FHandle = nil then raise ESqliteError.Create('database is not open');
  StmtP := nil;
  Rc := sq_prepare_v2(FHandle, PChar(Pointer(ASql)), Int32(Length(ASql)), @StmtP, nil);
  if Rc <> SQLITE_OK then
    raise ESqliteError.Create(DbErrStr(FHandle));
  Result := TSqliteStmt.Create(FHandle, StmtP);
end;

procedure TSqliteDb.BeginTransaction; begin Exec('BEGIN IMMEDIATE'); end;
procedure TSqliteDb.Commit; begin Exec('COMMIT'); end;
procedure TSqliteDb.Rollback; begin Exec('ROLLBACK'); end;

function TSqliteDb.LastInsertRowId: Int64;
begin
  if FHandle = nil then Exit(0);
  Result := sq_last_insert_rowid(FHandle);
end;

function TSqliteDb.Changes: Int32;
begin
  if FHandle = nil then Exit(0);
  Result := sq_changes(FHandle);
end;

function TSqliteDb.IsOpen: Boolean;
begin
  Result := FHandle <> nil;
end;

end.
