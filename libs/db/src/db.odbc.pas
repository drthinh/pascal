{
  Blaise Windows x64 SDK - db.odbc
  Clean-room ODBC 3.x driver over Windows odbc32.dll with TOdbcConnection
  and TOdbcDataset (extending TMemDataset in libdb.a).
}
unit db.odbc;

interface

uses
  SysUtils, Generics.Collections, gui.classes, db.core, db.mem;

type
  EOdbcError = class (Exception);

  TOdbcConnection = class
  private
    FHenv: Pointer;
    FHdbc: Pointer;
    FConnected: Boolean;
    FConnectionString: string;
    FLastError: string;
    function EnsureEnv(): Boolean;
    function ReadDiag(AHandleType: Int16; AHandle: Pointer): string;
  public
    constructor Create;
    destructor Destroy; override;

    function Connect(const AConnectionString: string): Boolean;
    procedure Disconnect;
    function Execute(const ASql: string): Int64;
    function ListDrivers(): TList<string>;

    property Connected: Boolean read FConnected;
    property ConnectionString: string read FConnectionString;
    property LastError: string read FLastError;
    property Henv: Pointer read FHenv;
    property Hdbc: Pointer read FHdbc;
  end;

  TOdbcDataset = class (TMemDataset)
  private
    FConnection: TOdbcConnection;
    FSqlQuery: string;
  protected
    procedure InternalOpen; override;
  public
    constructor Create(AOwner: TComponent); override;

    property Connection: TOdbcConnection read FConnection write FConnection;
    property SqlQuery: string read FSqlQuery write FSqlQuery;
  end;

implementation

const
  SQL_HANDLE_ENV = 1;
  SQL_HANDLE_DBC = 2;
  SQL_HANDLE_STMT = 3;

  SQL_ATTR_ODBC_VERSION = 200;
  SQL_OV_ODBC3 = 3;

  SQL_SUCCESS = 0;
  SQL_SUCCESS_WITH_INFO = 1;
  SQL_NO_DATA = 100;

  SQL_DRIVER_NOPROMPT = 0;
  SQL_NTS = -3;
  SQL_NULL_DATA = -1;

  SQL_C_CHAR = 1;

  SQL_FETCH_FIRST = 2;
  SQL_FETCH_NEXT = 1;

  SQL_CHAR = 1;
  SQL_NUMERIC = 2;
  SQL_DECIMAL = 3;
  SQL_INTEGER = 4;
  SQL_SMALLINT = 5;
  SQL_FLOAT = 6;
  SQL_REAL = 7;
  SQL_DOUBLE = 8;
  SQL_TYPE_DATE = 91;
  SQL_TYPE_TIME = 92;
  SQL_TYPE_TIMESTAMP = 93;
  SQL_BIGINT = -5;
  SQL_BIT = -7;

function SQLAllocHandle(AHandleType: Int16; AInputHandle: Pointer;
  AOutputHandlePtr: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLAllocHandle';

function SQLFreeHandle(AHandleType: Int16; AHandle: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLFreeHandle';

function SQLSetEnvAttr(AEnvHandle: Pointer; AAttribute: Int32; AValue: Pointer;
  AStringLength: Int32): Int16; cdecl;
external 'odbc32' name 'SQLSetEnvAttr';

function SQLDriverConnectA(AConnHandle: Pointer; AHwnd: Pointer;
  AInConnStr: Pointer; AInLen: Int16; AOutConnStr: Pointer; AOutMax: Int16;
  AOutLenPtr: Pointer; ADriverCompletion: UInt16): Int16; cdecl;
external 'odbc32' name 'SQLDriverConnectA';

function SQLDisconnect(AConnHandle: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLDisconnect';

function SQLExecDirectA(AStmtHandle: Pointer; ASqlText: Pointer;
  ATextLen: Int32): Int16; cdecl;
external 'odbc32' name 'SQLExecDirectA';

function SQLNumResultCols(AStmtHandle: Pointer;
  AColumnCountPtr: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLNumResultCols';

function SQLDescribeColA(AStmtHandle: Pointer; AColNum: UInt16;
  AColName: Pointer; ABufLen: Int16; ANameLenPtr: Pointer;
  ADataTypePtr: Pointer; AColSizePtr: Pointer; ADecDigitsPtr: Pointer;
  ANullablePtr: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLDescribeColA';

function SQLFetch(AStmtHandle: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLFetch';

function SQLGetData(AStmtHandle: Pointer; AColNum: UInt16; ATargetType: Int16;
  ATargetValuePtr: Pointer; ABufLen: Int64;
  AStrLenOrIndPtr: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLGetData';

function SQLRowCount(AStmtHandle: Pointer; ARowCountPtr: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLRowCount';

function SQLGetDiagRecA(AHandleType: Int16; AHandle: Pointer; ARecNum: Int16;
  ASqlState: Pointer; ANativeErrorPtr: Pointer; AMessageText: Pointer;
  ABufLen: Int16; ATextLenPtr: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLGetDiagRecA';

function SQLDriversA(AEnvHandle: Pointer; ADirection: UInt16;
  ADriverDesc: Pointer; ABufLen1: Int16; ADescLenPtr: Pointer;
  ADriverAttrs: Pointer; ABufLen2: Int16; AAttrsLenPtr: Pointer): Int16; cdecl;
external 'odbc32' name 'SQLDriversA';

function SqlOk(ARc: Int16): Boolean;
begin
  Result := (ARc = SQL_SUCCESS) or (ARc = SQL_SUCCESS_WITH_INFO);
end;

function BytesToAnsiString(const ABuf: array of UInt8; ALen: Int32): string;
var
  I: Int32;
  MaxLen: Int32;
begin
  Result := '';
  MaxLen := ALen;
  if MaxLen > Length(ABuf) then
    MaxLen := Length(ABuf);
  for I := 0 to MaxLen - 1 do
  begin
    if ABuf[I] = 0 then
      Break;
    Result := Result + Chr(ABuf[I]);
  end;
end;

function MapOdbcFieldType(ASqlType: Int16): TFieldType;
begin
  case ASqlType of
    SQL_INTEGER, SQL_SMALLINT:
      Result := ftInteger;
    SQL_BIGINT:
      Result := ftInt64;
    SQL_FLOAT, SQL_REAL, SQL_DOUBLE, SQL_NUMERIC, SQL_DECIMAL:
      Result := ftFloat;
    SQL_BIT:
      Result := ftBoolean;
    SQL_TYPE_DATE, SQL_TYPE_TIME, SQL_TYPE_TIMESTAMP:
      Result := ftDateTime;
  else
    Result := ftString;
  end;
end;

{ ---- TOdbcConnection ---- }

constructor TOdbcConnection.Create;
begin
  inherited Create();
  FHenv := nil;
  FHdbc := nil;
  FConnected := False;
  FConnectionString := '';
  FLastError := '';
end;

destructor TOdbcConnection.Destroy;
begin
  Disconnect();
  if FHenv <> nil then
  begin
    SQLFreeHandle(SQL_HANDLE_ENV, FHenv);
    FHenv := nil;
  end;
  inherited Destroy();
end;

function TOdbcConnection.EnsureEnv(): Boolean;
var
  EnvPtr: Pointer;
  Rc: Int16;
begin
  if FHenv <> nil then
    Exit(True);
  EnvPtr := nil;
  Rc := SQLAllocHandle(SQL_HANDLE_ENV, nil, @EnvPtr);
  if (not SqlOk(Rc)) or (EnvPtr = nil) then
  begin
    FLastError := 'Failed to allocate ODBC environment handle';
    Exit(False);
  end;
  FHenv := EnvPtr;
  Rc := SQLSetEnvAttr(FHenv, SQL_ATTR_ODBC_VERSION, Pointer(UInt64(SQL_OV_ODBC3)),
    0);
  if not SqlOk(Rc) then
  begin
    FLastError := ReadDiag(SQL_HANDLE_ENV, FHenv);
    SQLFreeHandle(SQL_HANDLE_ENV, FHenv);
    FHenv := nil;
    Exit(False);
  end;
  Result := True;
end;

function TOdbcConnection.ReadDiag(AHandleType: Int16; AHandle: Pointer): string;
var
  StateBuf: array[0..7] of UInt8;
  MsgBuf: array[0..511] of UInt8;
  NativeErr: Int32;
  TextLen: Int16;
  Rc: Int16;
begin
  Result := '';
  if AHandle = nil then
    Exit;
  NativeErr := 0;
  TextLen := 0;
  Rc := SQLGetDiagRecA(AHandleType, AHandle, 1, @StateBuf[0], @NativeErr,
    @MsgBuf[0], 512, @TextLen);
  if SqlOk(Rc) and (TextLen > 0) then
    Result := '[' + BytesToAnsiString(StateBuf, 5) + '] ' +
      BytesToAnsiString(MsgBuf, Int32(TextLen));
end;

function TOdbcConnection.Connect(const AConnectionString: string): Boolean;
var
  DbcPtr: Pointer;
  ConnCStr: string;
  OutBuf: array[0..1023] of UInt8;
  OutLen: Int16;
  Rc: Int16;
begin
  Result := False;
  FLastError := '';
  Disconnect();
  if Trim(AConnectionString) = '' then
  begin
    FLastError := 'Empty ODBC connection string';
    Exit;
  end;
  if not EnsureEnv() then
    Exit;

  DbcPtr := nil;
  Rc := SQLAllocHandle(SQL_HANDLE_DBC, FHenv, @DbcPtr);
  if (not SqlOk(Rc)) or (DbcPtr = nil) then
  begin
    FLastError := ReadDiag(SQL_HANDLE_ENV, FHenv);
    if FLastError = '' then
      FLastError := 'Failed to allocate ODBC connection handle';
    Exit;
  end;
  FHdbc := DbcPtr;

  ConnCStr := AConnectionString + #0;
  OutLen := 0;
  Rc := SQLDriverConnectA(FHdbc, nil, @ConnCStr[0], SQL_NTS, @OutBuf[0], 1024,
    @OutLen, SQL_DRIVER_NOPROMPT);
  if not SqlOk(Rc) then
  begin
    FLastError := ReadDiag(SQL_HANDLE_DBC, FHdbc);
    if FLastError = '' then
      FLastError := 'SQLDriverConnectA failed';
    SQLFreeHandle(SQL_HANDLE_DBC, FHdbc);
    FHdbc := nil;
    Exit;
  end;

  FConnectionString := AConnectionString;
  FConnected := True;
  Result := True;
end;

procedure TOdbcConnection.Disconnect;
begin
  if FHdbc <> nil then
  begin
    if FConnected then
      SQLDisconnect(FHdbc);
    SQLFreeHandle(SQL_HANDLE_DBC, FHdbc);
    FHdbc := nil;
  end;
  FConnected := False;
end;

function TOdbcConnection.Execute(const ASql: string): Int64;
var
  StmtPtr: Pointer;
  SqlCStr: string;
  Rc: Int16;
  Affected: Int64;
begin
  Result := -1;
  FLastError := '';
  if (not FConnected) or (FHdbc = nil) then
  begin
    FLastError := 'ODBC connection is not open';
    Exit;
  end;

  StmtPtr := nil;
  Rc := SQLAllocHandle(SQL_HANDLE_STMT, FHdbc, @StmtPtr);
  if (not SqlOk(Rc)) or (StmtPtr = nil) then
  begin
    FLastError := ReadDiag(SQL_HANDLE_DBC, FHdbc);
    Exit;
  end;

  try
    SqlCStr := ASql + #0;
    Rc := SQLExecDirectA(StmtPtr, @SqlCStr[0], SQL_NTS);
    if (not SqlOk(Rc)) and (Rc <> SQL_NO_DATA) then
    begin
      FLastError := ReadDiag(SQL_HANDLE_STMT, StmtPtr);
      Exit;
    end;
    Affected := 0;
    if SqlOk(SQLRowCount(StmtPtr, @Affected)) then
      Result := Affected
    else
      Result := 0;
  finally
    SQLFreeHandle(SQL_HANDLE_STMT, StmtPtr);
  end;
end;

function TOdbcConnection.ListDrivers(): TList<string>;
var
  DescBuf: array[0..255] of UInt8;
  AttrBuf: array[0..511] of UInt8;
  DescLen: Int16;
  AttrLen: Int16;
  Rc: Int16;
  Dir: UInt16;
  Name: string;
begin
  Result := TList<string>.Create();
  if not EnsureEnv() then
    Exit;
  Dir := SQL_FETCH_FIRST;
  while True do
  begin
    DescLen := 0;
    AttrLen := 0;
    Rc := SQLDriversA(FHenv, Dir, @DescBuf[0], 256, @DescLen, @AttrBuf[0], 512,
      @AttrLen);
    if not SqlOk(Rc) then
      Break;
    Name := BytesToAnsiString(DescBuf, Int32(DescLen));
    if Name <> '' then
      Result.Add(Name);
    Dir := SQL_FETCH_NEXT;
  end;
end;

{ ---- TOdbcDataset ---- }

constructor TOdbcDataset.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FConnection := nil;
  FSqlQuery := '';
end;

procedure TOdbcDataset.InternalOpen;
var
  StmtPtr: Pointer;
  SqlCStr: string;
  Rc: Int16;
  ColCount: Int16;
  I: Int16;
  ColNameBuf: array[0..255] of UInt8;
  NameLen: Int16;
  DataType: Int16;
  ColSize: UInt64;
  DecDigits: Int16;
  Nullable: Int16;
  ColName: string;
  ValBuf: array[0..4095] of UInt8;
  StrLenInd: Int64;
  ValStr: string;
  FldIdx: Int32;
begin
  if (FConnection <> nil) and FConnection.Connected and (Trim(FSqlQuery) <> '') then
  begin
    ClearRows();
    ClearFields();

    StmtPtr := nil;
    Rc := SQLAllocHandle(SQL_HANDLE_STMT, FConnection.Hdbc, @StmtPtr);
    if SqlOk(Rc) and (StmtPtr <> nil) then
    begin
      try
        SqlCStr := FSqlQuery + #0;
        Rc := SQLExecDirectA(StmtPtr, @SqlCStr[0], SQL_NTS);
        if SqlOk(Rc) then
        begin
          ColCount := 0;
          if SqlOk(SQLNumResultCols(StmtPtr, @ColCount)) and (ColCount > 0) then
          begin
            for I := 1 to ColCount do
            begin
              NameLen := 0;
              DataType := SQL_CHAR;
              ColSize := 0;
              DecDigits := 0;
              Nullable := 1;
              if SqlOk(SQLDescribeColA(StmtPtr, UInt16(I), @ColNameBuf[0], 256,
                @NameLen, @DataType, @ColSize, @DecDigits, @Nullable)) then
              begin
                ColName := BytesToAnsiString(ColNameBuf, Int32(NameLen));
                if ColName = '' then
                  ColName := 'col_' + IntToStr(I);
                AddField(ColName, MapOdbcFieldType(DataType), 0, False, '');
              end
              else
                AddField('col_' + IntToStr(I), ftString, 0, False, '');
            end;

            inherited InternalOpen();
            while SqlOk(SQLFetch(StmtPtr)) do
            begin
              Append();
              for I := 1 to ColCount do
              begin
                FldIdx := Int32(I - 1);
                StrLenInd := 0;
                Rc := SQLGetData(StmtPtr, UInt16(I), SQL_C_CHAR, @ValBuf[0],
                  4096, @StrLenInd);
                if (not SqlOk(Rc)) or (StrLenInd = SQL_NULL_DATA) then
                  SetFieldNull(FldIdx, True)
                else
                begin
                  ValStr := BytesToAnsiString(ValBuf, 4095);
                  SetFieldValue(FldIdx, ValStr);
                end;
              end;
              Post();
            end;
            First();
            Exit;
          end;
        end;
      finally
        SQLFreeHandle(SQL_HANDLE_STMT, StmtPtr);
      end;
    end;
  end;
  inherited InternalOpen();
end;

end.
