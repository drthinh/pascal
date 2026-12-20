{
  Example 39: TOML 1.0 config — parse, typed reads, build & round-trip
  Demonstrates:
  - Toml.Parser (TTOMLParser.Parse) reading a TOML document string
  - Toml.Types typed accessors (GetString/GetInt64/GetBoolean/TryGetInt64/…)
  - Building a document by hand (TTOMLTable.Put, EnsureTable, Add)
  - Serialisation back to TOML text (AsTOML / WriteDocument)
  - --test self-test mode
}
program TomlConfigDemo;

uses
  SysUtils,
  Classes,
  Toml.Parser,
  Toml.Types;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

procedure RunSelfTest;
var
  Src: string;
  Parser: TTOMLParser;
  Root: TTOMLTable;
  Win: TTOMLTable;
  Port, MaxMem: Int64;
  Auto, Debug: Boolean;
  Title, Host: string;
  Built: TTOMLTable;
  OutToml: string;
  Reparsed: TTOMLTable;
begin
  // ---- 1. Parse a TOML document -----------------------------------------
  Src :=
    'title = "Blaise App"'#13#10 +
    'port = 8080'#13#10 +
    'max_memory = 4096'#13#10 +
    'auto_update = true'#13#10 +
    'debug = false'#13#10 +
    '[server]'#13#10 +
    'host = "127.0.0.1"'#13#10 +
    'timeout = 30'#13#10;

  Parser := TTOMLParser.Create(Src);
  try
    Root := Parser.Parse();
  finally
    Parser.Free();
  end;
  try
    AssertTrue(Root.GetString('title', '') = 'Blaise App', 'title string');
    AssertTrue(Root.TryGetInt64('port', Port), 'port present');
    AssertTrue(Port = 8080, 'port value');
    AssertTrue(Root.GetInt64('missing_key', -1) = -1, 'missing key default');
    AssertTrue(Root.GetBoolean('auto_update', False), 'auto_update bool');
    AssertTrue(not Root.GetBoolean('debug', True), 'debug bool false');

    Win := Root.FindTable('server');
    AssertTrue(Win <> nil, '[server] table found');
    AssertTrue(Win.GetString('host', '') = '127.0.0.1', 'server.host');
    AssertTrue(Win.TryGetInt64('timeout', MaxMem), 'server.timeout present');
    AssertTrue(MaxMem = 30, 'server.timeout value');
  finally
    Root.Free();
  end;

  // ---- 2. Build a document by hand --------------------------------------
  Built := TTOMLTable.Create();
  try
    Built.Put('app_name', 'ConfigTool');
    Built.Put('version', Int64(2));
    Built.Put('enabled', True);
    Built.Put('pi', 3.14159);

    Win := Built.EnsureTable('database');
    Win.Put('host', 'localhost');
    Win.Put('port', Int64(5432));

    OutToml := Built.AsTOML();

    // ---- 3. Round-trip: parse what we wrote -----------------------------
    Parser := TTOMLParser.Create(OutToml);
    try
      Reparsed := Parser.Parse();
    finally
      Parser.Free();
    end;
    try
      AssertTrue(Reparsed.GetString('app_name', '') = 'ConfigTool', 'round-trip app_name');
      AssertTrue(Reparsed.TryGetInt64('version', MaxMem), 'round-trip version present');
      AssertTrue(MaxMem = 2, 'round-trip version value');
      AssertTrue(Reparsed.GetBoolean('enabled', False), 'round-trip enabled');
    finally
      Reparsed.Free();
    end;
  finally
    Built.Free();
  end;

  WriteLn('[PASS] 39_toml_config OK');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: toml_config.exe --test');
end.
