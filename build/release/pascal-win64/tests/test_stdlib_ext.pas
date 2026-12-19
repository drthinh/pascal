{
  Verification test for the 7 new stdlib module groups (12 units) under --debug (0-leak check).
}
program TestStdlibExt;

uses
  SysUtils, Classes,
  Config.Ini, Config.Env, CLI.Args, Log.Logger,
  Encoding.Hex, Encoding.Url, Text.Html, Text.Template,
  Win32.Paths, Win32.Registry, Data.Binary, Time.Stopwatch;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
  begin
    WriteLn('ASSERT FAILED: ', AMsg);
    Halt(1);
  end;
end;

procedure TestIniAndEnv;
var
  Ini: TIniFile;
  Env: TEnvConfig;
  Secs, Keys: TStringList;
  TmpIni, TmpEnv: string;
begin
  Ini := TIniFile.Create();
  Secs := TStringList.Create();
  Keys := TStringList.Create();
  try
    Ini.LoadFromText(
      '[project]' + #10 +
      'name=My App Có Dấu Cách' + #10 +
      'title="Câu có dấu cách giữ nguyên"' + #10 +
      'port=8080' + #10 +
      'enabled=true' + #10 +
      '[hooks]' + #10 +
      'post=echo Xong rồi' + #10);
    AssertTrue(Ini.ReadString('project', 'name') = 'My App Có Dấu Cách', 'ini spaces after =');
    AssertTrue(Ini.ReadString('project', 'title') = 'Câu có dấu cách giữ nguyên', 'ini quoted spaces');
    AssertTrue(Ini.ReadInt('project', 'port') = 8080, 'ini ReadInt');
    AssertTrue(Ini.ReadBool('project', 'enabled'), 'ini ReadBool');
    AssertTrue(Ini.ReadString('hooks', 'post') = 'echo Xong rồi', 'ini section hooks');
    Ini.ReadSections(Secs);
    AssertTrue(Secs.Count = 2, 'ini section count');
    Ini.ReadSection('project', Keys);
    AssertTrue(Keys.Count = 4, 'ini keys count');
    TmpIni := CreateTempFilePath('ini_', '.ini');
    AssertTrue(Ini.SaveToFile(TmpIni), 'ini SaveToFile');
    Ini.Clear();
    AssertTrue(Ini.LoadFromFile(TmpIni), 'ini LoadFromFile');
    AssertTrue(Ini.ReadString('project', 'name') = 'My App Có Dấu Cách', 'ini reload spaces');
    DeleteFile(TmpIni);
  finally
    Keys.Free();
    Secs.Free();
    Ini.Free();
  end;

  Env := TEnvConfig.Create();
  try
    Env.LoadFromText('# comment' + #10 + 'export APP_MSG="Xin chào Blaise"' + #10 + 'PORT=9000' + #10);
    AssertTrue(Env.Get('APP_MSG') = 'Xin chào Blaise', 'env quoted value');
    AssertTrue(Env.Get('PORT') = '9000', 'env PORT');
    TmpEnv := CreateTempFilePath('env_', '.env');
    AssertTrue(Env.SaveToFile(TmpEnv), 'env SaveToFile');
    DeleteFile(TmpEnv);
  finally
    Env.Free();
  end;

  AssertTrue(SetEnvVar('BLAISE_TEST_ENV_VAR', 'Giá trị UTF8'), 'SetEnvVar');
  AssertTrue(GetEnvVar('BLAISE_TEST_ENV_VAR') = 'Giá trị UTF8', 'GetEnvVar');
end;

procedure TestCliAndLogger;
var
  AP: TArgParser;
  Args: TStringList;
  Log: TLogger;
  LogPath: string;
begin
  AP := TArgParser.Create('demo', 'Demo CLI');
  Args := TStringList.Create();
  try
    AP.AddFlag('verbose', 'v', 'Verbose output');
    AP.AddOption('output', 'o', 'Output path', 'out.exe');
    AP.AddOption('count', 'n', 'Repeat count', '1');
    Args.Add('build');
    Args.Add('-v');
    Args.Add('--output=bin\câu có dấu cách.exe');
    Args.Add('-n');
    Args.Add('42');
    Args.Add('input.pas');
    AP.ParseStrings(Args);
    AssertTrue(AP.Subcommand() = 'build', 'cli subcommand');
    AssertTrue(AP.HasFlag('verbose'), 'cli flag -v');
    AssertTrue(AP.GetOption('output') = 'bin\câu có dấu cách.exe', 'cli opt with spaces');
    AssertTrue(AP.GetIntOption('count') = 42, 'cli int opt');
    AssertTrue(AP.PositionalCount() = 2, 'cli pos count');
    AssertTrue(Pos('--output <val>', AP.FormatHelp()) >= 0, 'cli help');
  finally
    Args.Free();
    AP.Free();
  end;

  LogPath := CreateTempFilePath('log_', '.log');
  Log := TLogger.Create('test');
  try
    Log.ConsoleEnabled := False;
    Log.MinLevel := llDebug;
    Log.LogFilePath := LogPath;
    Log.MaxFileBytes := 60;
    Log.MaxBackups := 2;
    Log.Debug('Line 1 message for rotation check');
    Log.Info('Line 2 message triggers rotation cleanly');
    Log.Warn('Line 3 after rotate');
    AssertTrue(FileExists(LogPath), 'logger primary file');
    AssertTrue(FileExists(LogPath + '.1'), 'logger rotated backup .1');
    DeleteFile(LogPath);
    if FileExists(LogPath + '.1') then DeleteFile(LogPath + '.1');
    if FileExists(LogPath + '.2') then DeleteFile(LogPath + '.2');
  finally
    Log.Free();
  end;
end;

procedure TestEncodingsAndTemplate;
var
  B, BOut: THexBytes;
  HexS, UrlS, HtmlS, OutTpl: string;
  QS: TStringList;
  Tpl: TTextTemplate;
begin
  SetLength(B, 3);
  B[0] := $0A;
  B[1] := $FE;
  B[2] := $99;
  HexS := BytesToHex(B, True);
  AssertTrue(HexS = '0AFE99', 'BytesToHex upper');
  AssertTrue(IsValidHex(HexS), 'IsValidHex');
  AssertTrue(HexToBytes('0afe99', BOut) and (Length(BOut) = 3) and (BOut[1] = $FE), 'HexToBytes');
  AssertTrue(HexDecode(HexEncode('Blaise UTF-8')) = 'Blaise UTF-8', 'HexEncode/Decode');

  UrlS := UrlEncode('câu có dấu cách & a=b');
  AssertTrue(UrlDecode(UrlS, False) = 'câu có dấu cách & a=b', 'UrlEncode/Decode');
  QS := TStringList.Create();
  try
    ParseQueryString('?q=hello+world&n=10', QS);
    AssertTrue((QS.Count = 2) and (QS.Strings[0] = 'q=hello world'), 'ParseQueryString');
    AssertTrue(Pos('q=hello', BuildQueryString(QS)) >= 0, 'BuildQueryString');
  finally
    QS.Free();
  end;

  HtmlS := HtmlEscape('<tag a="1''2">&');
  AssertTrue(HtmlS = '&lt;tag a=&quot;1&#39;2&quot;&gt;&amp;', 'HtmlEscape');
  AssertTrue(HtmlUnescape(HtmlS) = '<tag a="1''2">&', 'HtmlUnescape');
  AssertTrue(StripHtmlTags('<p>Hi <b>Blaise</b></p>') = 'Hi Blaise', 'StripHtmlTags');

  Tpl := TTextTemplate.Create('<h1>{{title}}</h1>{{#if show}}<p>{{{raw}}}</p>{{/if}}', True);
  try
    Tpl.SetVar('title', '<A&B>');
    Tpl.SetVar('show', 'true');
    Tpl.SetVar('raw', '<em>OK</em>');
    OutTpl := Tpl.Render();
    AssertTrue(OutTpl = '<h1>&lt;A&amp;B&gt;</h1><p><em>OK</em></p>', 'TextTemplate render');
  finally
    Tpl.Free();
  end;
end;

procedure TestBinaryStopwatchPathsRegistry;
var
  BW: TBinaryWriter;
  BR: TBinaryReader;
  Raw: TBinaryBytes;
  SW: TStopwatch;
  I: Int;
  Acc: Int64;
  Reg: TWinRegistry;
  SubKey: string;
begin
  BW := TBinaryWriter.Create(enBig);
  try
    BW.WriteUInt16($1234);
    BW.WriteInt32(-42);
    BW.WriteUInt64($0102030405060708);
    BW.WriteFloat64(3.14159265);
    BW.WriteVarUInt(300);
    BW.WriteLengthString('Blaise Bin!');
    Raw := BW.ToBytes();
  finally
    BW.Free();
  end;

  BR := TBinaryReader.Create(Raw, enBig);
  try
    AssertTrue(BR.ReadUInt16() = $1234, 'bin uint16');
    AssertTrue(BR.ReadInt32() = -42, 'bin int32');
    AssertTrue(BR.ReadUInt64() = $0102030405060708, 'bin uint64');
    AssertTrue(Abs(BR.ReadFloat64() - 3.14159265) < 1e-7, 'bin float64');
    AssertTrue(BR.ReadVarUInt() = 300, 'bin varuint');
    AssertTrue(BR.ReadLengthString() = 'Blaise Bin!', 'bin lenstr');
    AssertTrue(BR.Eof(), 'bin eof');
  finally
    BR.Free();
  end;

  SW := TStopwatch.StartNew();
  try
    Acc := 0;
    for I := 0 to 10000 do Acc := Acc + I;
    SW.Stop();
    AssertTrue((Acc > 0) and (SW.ElapsedNs() >= 0) and (SW.ElapsedMs() >= 0.0), 'stopwatch');
  finally
    SW.Free();
  end;

  AssertTrue((GetExeDir() <> '') and (GetTempDir() <> '') and (GetAppDataDir() <> ''), 'win32 paths');
  AssertTrue(JoinPath('C:\Foo\', '\Bar\a.txt') = 'C:\Foo\Bar\a.txt', 'JoinPath');

  Reg := TWinRegistry.Create(HKEY_CURRENT_USER);
  SubKey := 'Software\BlaiseSdkTest\StdlibProbe';
  try
    AssertTrue(Reg.WriteString(SubKey, 'Greeting', 'Xin chào'), 'reg WriteString');
    AssertTrue(Reg.WriteDWord(SubKey, 'BuildNum', 2026), 'reg WriteDWord');
    AssertTrue(Reg.KeyExists(SubKey) and Reg.ValueExists(SubKey, 'Greeting'), 'reg Exists');
    AssertTrue(Reg.ReadString(SubKey, 'Greeting') = 'Xin chào', 'reg ReadString');
    AssertTrue(Reg.ReadDWord(SubKey, 'BuildNum') = 2026, 'reg ReadDWord');
    Reg.DeleteValue(SubKey, 'Greeting');
    Reg.DeleteValue(SubKey, 'BuildNum');
    Reg.DeleteKey(SubKey);
    Reg.DeleteKey('Software\BlaiseSdkTest');
  finally
    Reg.Free();
  end;
end;

begin
  TestIniAndEnv();
  TestCliAndLogger();
  TestEncodingsAndTemplate();
  TestBinaryStopwatchPathsRegistry();
  WriteLn('STDLIB_EXT_OK');
end.
