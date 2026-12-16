{
  Log.Logger - Structured logger supporting levels, console output, and size-based log file rotation.
}
unit Log.Logger;

interface

type
  TLogLevel = (llDebug, llInfo, llWarn, llError);

  TLogger = class
  private
    FName: string;
    FMinLevel: TLogLevel;
    FConsoleEnabled: Boolean;
    FFilePath: string;
    FMaxFileBytes: Int64;
    FMaxBackups: Int32;
    FCurrentBytes: Int64;
    procedure RotateIfNeeded(AIncomingBytes: Int);
    procedure WriteFileLine(const ALine: string);
  public
    constructor Create(const AName: string = 'app');
    procedure Log(ALevel: TLogLevel; const AMsg: string);
    procedure Debug(const AMsg: string);
    procedure Info(const AMsg: string);
    procedure Warn(const AMsg: string);
    procedure Error(const AMsg: string);

    property Name: string read FName write FName;
    property MinLevel: TLogLevel read FMinLevel write FMinLevel;
    property ConsoleEnabled: Boolean read FConsoleEnabled write FConsoleEnabled;
    property LogFilePath: string read FFilePath write FFilePath;
    property MaxFileBytes: Int64 read FMaxFileBytes write FMaxFileBytes;
    property MaxBackups: Int32 read FMaxBackups write FMaxBackups;
  end;

implementation

uses
  SysUtils, DateUtils, Streams;

function log_CopyFileA(lpExisting, lpNew: PChar; bFailIfExists: Int32): Int32;
  external 'kernel32' name 'CopyFileA';
function log_DeleteFileA(lpFileName: PChar): Int32;
  external 'kernel32' name 'DeleteFileA';

function LevelTag(ALevel: TLogLevel): string;
begin
  case ALevel of
    llDebug: Result := 'DEBUG';
    llInfo:  Result := 'INFO ';
    llWarn:  Result := 'WARN ';
    llError: Result := 'ERROR';
  end;
end;

constructor TLogger.Create(const AName: string = 'app');
begin
  inherited Create();
  FName := AName;
  FMinLevel := llInfo;
  FConsoleEnabled := True;
  FFilePath := '';
  FMaxFileBytes := 1048576;
  FMaxBackups := 3;
  FCurrentBytes := -1;
end;

procedure TLogger.RotateIfNeeded(AIncomingBytes: Int);
var
  I: Int32;
  SrcPath, DstPath: string;
  FS: TFileInputStream;
begin
  if (FFilePath = '') or (FMaxFileBytes <= 0) then Exit;
  if FCurrentBytes < 0 then
  begin
    if FileExists(FFilePath) then
    begin
      FS := TFileInputStream.Create(FFilePath);
      try
        FCurrentBytes := FS.Size();
      finally
        FS.Close();
        FS.Free();
      end;
    end
    else
      FCurrentBytes := 0;
  end;
  if FCurrentBytes + Int64(AIncomingBytes) <= FMaxFileBytes then Exit;

  if FMaxBackups > 0 then
  begin
    for I := FMaxBackups downto 1 do
    begin
      if I = 1 then SrcPath := FFilePath else SrcPath := FFilePath + '.' + IntToStr(I - 1);
      DstPath := FFilePath + '.' + IntToStr(I);
      if FileExists(SrcPath) then
        log_CopyFileA(Pointer(SrcPath), Pointer(DstPath), 0);
    end;
    SrcPath := '';
    DstPath := '';
  end;
  log_DeleteFileA(Pointer(FFilePath));
  FCurrentBytes := 0;
end;

procedure TLogger.WriteFileLine(const ALine: string);
var
  LineWithNl, Prev: string;
  FR: TFileInputStream;
  FW: TFileOutputStream;
  Sz: Int64;
begin
  if FFilePath = '' then Exit;
  LineWithNl := ALine + #10;
  RotateIfNeeded(Length(LineWithNl));
  Prev := '';
  if FileExists(FFilePath) then
  begin
    FR := TFileInputStream.Create(FFilePath);
    try
      Sz := FR.Size();
      if Sz > 0 then
      begin
        SetLength(Prev, Int(Sz));
        FR.Read(Pointer(Prev), Int(Sz));
      end;
    finally
      FR.Close();
      FR.Free();
    end;
  end;
  ForceDirectories(ExtractFilePath(ExpandFileName(FFilePath)));
  FW := TFileOutputStream.Create(FFilePath);
  try
    if Length(Prev) > 0 then
      FW.Write(Pointer(Prev), Length(Prev));
    FW.Write(Pointer(LineWithNl), Length(LineWithNl));
    FW.Flush();
  finally
    FW.Close();
    FW.Free();
  end;
  FCurrentBytes := Int64(Length(Prev)) + Int64(Length(LineWithNl));
end;

procedure TLogger.Log(ALevel: TLogLevel; const AMsg: string);
var
  Line: string;
begin
  if Ord(ALevel) < Ord(FMinLevel) then Exit;
  Line := '[' + LevelTag(ALevel) + ']';
  if FName <> '' then Line := Line + ' [' + FName + ']';
  Line := Line + ' ' + AMsg;
  if FConsoleEnabled then
  begin
    if ALevel >= llWarn then WriteLn(StdErr, Line)
    else WriteLn(Line);
  end;
  if FFilePath <> '' then
    WriteFileLine(Line);
end;

procedure TLogger.Debug(const AMsg: string);
begin
  Log(llDebug, AMsg);
end;

procedure TLogger.Info(const AMsg: string);
begin
  Log(llInfo, AMsg);
end;

procedure TLogger.Warn(const AMsg: string);
begin
  Log(llWarn, AMsg);
end;

procedure TLogger.Error(const AMsg: string);
begin
  Log(llError, AMsg);
end;

end.
