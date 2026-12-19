{
  Example 31: Stdlib Config, CLI, Logger, Encoding, Template & Binary Pack
  Showcases Config.Ini (spaces after '='), Config.Env, CLI.Args, Log.Logger
  rotation, Encoding.Hex, Encoding.Url, Text.Html, Text.Template,
  Data.Binary (endian + varint), Time.Stopwatch, Win32.Paths, and IO.Files.
}
program StdlibConfigCliLogDemo;

uses
  SysUtils,
  Classes,
  Config.Ini,
  Config.Env,
  CLI.Args,
  Log.Logger,
  Encoding.Hex,
  Encoding.Url,
  Text.Html,
  Text.Template,
  Data.Binary,
  Time.Stopwatch,
  Win32.Paths,
  IO.Files;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

function RunCliAndEnvDemo(): string;
var
  Args: TArgParser;
  SimArgs: TStringList;
  Env: TEnvConfig;
begin
  Args := TArgParser.Create('cfg_tool', 'Demo CLI & Env inspector');
  SimArgs := TStringList.Create();
  Env := TEnvConfig.Create();
  try
    Args.AddFlag('test', 't', 'Run automated self-test');
    Args.AddOption('profile', 'p', 'Active config profile', 'dev');
    Args.AddOption('title', 'n', 'Banner title with spaces', 'Default');
    SimArgs.Add('status');
    SimArgs.Add('--profile=staging');
    SimArgs.Add('-n');
    SimArgs.Add('Hello Pascal World');
    SimArgs.Add('--test');
    Args.ParseStrings(SimArgs);
    AssertTrue(Args.Subcommand() = 'status', 'Subcommand status');
    AssertTrue(Args.HasFlag('test'), 'Flag --test');
    AssertTrue(Args.GetOption('profile') = 'staging', 'Opt profile');
    AssertTrue(Args.GetOption('title') = 'Hello Pascal World', 'Opt spaces');

    Env.LoadFromText('APP_MODE=production'#10'APP_GREETING="Xin chao Pascal"'#10);
    AssertTrue(Env.Get('APP_MODE') = 'production', 'Env APP_MODE');
    AssertTrue(Env.Get('APP_GREETING') = 'Xin chao Pascal', 'Env quoted value');
    AssertTrue(SetEnvVar('BLAISE_EX31_VAR', 'Win64 SDK OK'), 'SetEnvVar');
    AssertTrue(GetEnvVar('BLAISE_EX31_VAR') = 'Win64 SDK OK', 'GetEnvVar');
    Result := Args.GetOption('title') + ' [' + Env.Get('APP_MODE') + ']';
  finally
    Env.Free();
    SimArgs.Free();
    Args.Free();
  end;
end;

function RunIniAndTemplateDemo(const ATmpDir, ABanner: string): string;
var
  Ini: TIniFile;
  IniPath, RawUrl, EncUrl, HexOut, HtmlRaw: string;
  Tpl: TTextTemplate;
begin
  IniPath := JoinPath(ATmpDir, 'app_settings.ini');
  Ini := TIniFile.Create(IniPath);
  try
    Ini.WriteString('app', 'title', ABanner);
    Ini.WriteString('app', 'note', 'Cau co dau cach sau dau bang');
    Ini.WriteInt('limits', 'max_items', 42);
    Ini.WriteBool('limits', 'enable_cache', True);
    AssertTrue(Ini.SaveToFile(), 'Save ini');
  finally
    Ini.Free();
  end;

  Ini := TIniFile.Create();
  try
    AssertTrue(Ini.LoadFromFile(IniPath), 'Reload ini');
    AssertTrue(Ini.ReadString('app', 'title') = ABanner, 'Ini title spaces');
    AssertTrue(Ini.ReadString('app', 'note') = 'Cau co dau cach sau dau bang', 'Ini note');
    AssertTrue(Ini.ReadInt('limits', 'max_items') = 42, 'Ini int');
    AssertTrue(Ini.ReadBool('limits', 'enable_cache'), 'Ini bool');
  finally
    Ini.Free();
  end;

  RawUrl := 'a=1&q=' + UrlEncode('Pascal Win64 & UTF-8', True);
  EncUrl := UrlDecode('Pascal+Win64+%26+UTF-8', True);
  AssertTrue(EncUrl = 'Pascal Win64 & UTF-8', 'UrlDecode');
  HexOut := HexEncode('Blaise64', True);
  AssertTrue(HexDecode(HexOut) = 'Blaise64', 'Hex round-trip');
  HtmlRaw := HtmlEscape('<tag attr="x"> & ok');
  AssertTrue(HtmlUnescape(HtmlRaw) = '<tag attr="x"> & ok', 'Html round-trip');

  Tpl := TTextTemplate.Create('<h1>{{title}}</h1><p>url={{query}} | hex={{hex}}</p>', True);
  try
    Tpl.SetVar('title', ABanner + ' <v1>');
    Tpl.SetVar('query', RawUrl);
    Tpl.SetVar('hex', HexOut);
    Result := Tpl.Render();
    AssertTrue(Pos('&lt;v1&gt;', Result) >= 0, 'Template HTML escaping');
  finally
    Tpl.Free();
  end;
end;

procedure RunBinaryAndLoggerDemo(const ATmpDir: string);
var
  BW: TBinaryWriter;
  BR: TBinaryReader;
  Log: TLogger;
  LogPath: string;
  Raw: TBinaryBytes;
  I: Int32;
begin
  BW := TBinaryWriter.Create(enBig);
  try
    BW.WriteUInt32($424C5331);
    BW.Endian := enLittle;
    BW.WriteVarUInt(300123);
    BW.WriteFloat64(98.75);
    BW.WriteLengthString('Win64-Packet');
    Raw := BW.ToBytes();
  finally
    BW.Free();
  end;

  BR := TBinaryReader.Create(Raw, enBig);
  try
    AssertTrue(BR.ReadUInt32() = $424C5331, 'Binary magic BE');
    BR.Endian := enLittle;
    AssertTrue(BR.ReadVarUInt() = 300123, 'Binary varint');
    AssertTrue(BR.ReadFloat64() > 98.7, 'Binary float64');
    AssertTrue(BR.ReadLengthString() = 'Win64-Packet', 'Binary string');
    AssertTrue(BR.Eof(), 'Binary EOF');
  finally
    BR.Free();
  end;

  LogPath := JoinPath(ATmpDir, 'service.log');
  Log := TLogger.Create('ex31');
  try
    Log.ConsoleEnabled := False;
    Log.LogFilePath := LogPath;
    Log.MaxFileBytes := 120;
    Log.MaxBackups := 2;
    for I := 1 to 10 do
      Log.Info('Log rotation line #' + IntToStr(I) + ' payload=0123456789ABCDEF');
    AssertTrue(FileExists(LogPath), 'Active log exists');
    AssertTrue(FileExists(LogPath + '.1'), 'Rotated log .1 exists');
  finally
    Log.Free();
  end;
end;

procedure RunMain;
var
  SW: TStopwatch;
  TmpDir, Banner, Report: string;
  TestMode: Boolean;
  I: Int;
begin
  TestMode := False;
  for I := 1 to ParamCount() do
    if SameText(ParamStr(I), '--test') then TestMode := True;

  SW := TStopwatch.StartNew();
  TmpDir := CreateTempDir('ex31_');
  try
    Banner := RunCliAndEnvDemo();
    Report := RunIniAndTemplateDemo(TmpDir, Banner);
    RunBinaryAndLoggerDemo(TmpDir);
    SW.Stop();
    if not TestMode then
    begin
      WriteLn('Rendered HTML: ', Report);
      WriteLn('Temp artifacts verified in: ', TmpDir);
    end;
    WriteLn('[PASS] 31_stdlib_config_cli_log OK (', Round(SW.ElapsedMs()), ' ms)');
  finally
    SW.Free();
    if DirectoryExists(TmpDir) then
      DeleteTree(TmpDir);
  end;
end;

begin
  RunMain();
end.
