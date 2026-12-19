{
  Phase 5: Basic Plugin API for pascal_ide.
  - IPlugin interface: Load / Unload / Execute / GetName / GetDescription.
  - TPluginRegistry: scans plugins\ at startup, instantiates plugins, calls Load(),
    stores instances; load failure is logged, never crashes the IDE.
  - IDE services exposed to plugins via TPluginServices (logger + command registry).
  Plugins are Win32 DLLs next to the IDE in the plugins\ folder, each exporting
  CreatePlugin: IPlugin (cdecl). One sample plugin lives under plugins\sample\.
  Zero module-level mutable globals (except the registry singleton, owned by IDE).
}
unit ide.plugin;

interface

uses
  SysUtils,
  gui.win32,
  ide.proc,
  ide.i18n,
  ide.settings,
  ide.commands;

type
  { Callback a plugin uses to log to the IDE Output tab. }
  TPluginLogProc = procedure(const AText: string) of object;

  { Callback a plugin uses to register a command in the IDE command registry. }
  TPluginRegisterCmd = procedure(const AId, AName, ACategory, AShortcut: string;
    ACallback: TCommandProc) of object;

  { Services handed to IPlugin.Load(). Zero module-level mutable globals here;
    the registry owns lifetime. }
  TPluginServices = record
    Log: TPluginLogProc;
    RegisterCommand: TPluginRegisterCmd;
    Settings: Pointer; // ^TIdeSettings owned by the IDE
  end;

  IPlugin = interface
    function GetName(): string;
    function GetDescription(): string;
    procedure Load(const AServices: TPluginServices);
    procedure Unload();
    procedure Execute();
  end;

  TPluginRecord = record
    Name: string;
    Path: string;
    Plugin: IPlugin;
    Handle: Pointer; // loaded DLL handle
    Loaded: Boolean;
    Error: string;
  end;
  TPluginList = array of TPluginRecord;

  TPluginRegistry = class
  private
    FPlugins: TPluginList;
    FServices: TPluginServices;
  public
    constructor Create(); overload;
    constructor Create(const AServices: TPluginServices); overload;
    destructor Destroy(); override;
    procedure SetServices(const ALog: TPluginLogProc;
      const ARegisterCommand: TPluginRegisterCmd; const ASettings: Pointer);
    procedure ScanAndLoad(const APluginsDir: string);
    procedure UnloadAll();
    function Count(): Int32;
    function Item(AIndex: Int32): TPluginRecord;
  end;

function PluginRegistry(): TPluginRegistry;

function FreeLibrary(AModule: Pointer): Boolean; cdecl;
external 'kernel32' name 'FreeLibrary';

implementation

var
  GRegistry: TPluginRegistry = nil;

function PluginRegistry(): TPluginRegistry;
begin
  Result := GRegistry;
end;

{ TPluginRegistry }

constructor TPluginRegistry.Create();
begin
  inherited Create();
  FServices.Log := nil;
  FServices.RegisterCommand := nil;
  FServices.Settings := nil;
  SetLength(FPlugins, 0);
end;

constructor TPluginRegistry.Create(const AServices: TPluginServices);
begin
  inherited Create();
  FServices := AServices;
  SetLength(FPlugins, 0);
end;

procedure TPluginRegistry.SetServices(const ALog: TPluginLogProc;
  const ARegisterCommand: TPluginRegisterCmd; const ASettings: Pointer);
begin
  FServices.Log := ALog;
  FServices.RegisterCommand := ARegisterCommand;
  FServices.Settings := ASettings;
end;

destructor TPluginRegistry.Destroy();
var
  I: Int32;
begin
  UnloadAll();
  SetLength(FPlugins, 0);
  inherited Destroy();
end;

procedure TPluginRegistry.UnloadAll();
var
  I: Int32;
begin
  for I := Length(FPlugins) - 1 downto 0 do
  begin
    if FPlugins[I].Loaded and (FPlugins[I].Plugin <> nil) then
    begin
      try
        FPlugins[I].Plugin.Unload();
      except
        { never crash the IDE during plugin shutdown }
      end;
      FPlugins[I].Plugin := nil;
    end;
    if FPlugins[I].Handle <> nil then
    begin
      FreeLibrary(FPlugins[I].Handle);
      FPlugins[I].Handle := nil;
    end;
    FPlugins[I].Loaded := False;
  end;
end;

function TPluginRegistry.Count(): Int32;
begin
  Result := Length(FPlugins);
end;

function TPluginRegistry.Item(AIndex: Int32): TPluginRecord;
begin
  if (AIndex >= 0) and (AIndex < Length(FPlugins)) then
    Result := FPlugins[AIndex]
  else
  begin
    Result.Name := '';
    Result.Path := '';
    Result.Plugin := nil;
    Result.Handle := nil;
    Result.Loaded := False;
    Result.Error := '';
  end;
end;

function LoadPluginFromDll(const APath: string; out APlugin: IPlugin;
  out AHandle: Pointer; out AError: string): Boolean;
type
  TCreatePluginFn = procedure(out APlugin: IPlugin); cdecl;
var
  FN: Pointer;
  Cpfn: TCreatePluginFn;
begin
  AError := '';
  AHandle := LoadLibraryW(WidePtr(Utf8ToWide(APath)));
  if AHandle = nil then
  begin
    AError := 'cannot load DLL';
    Exit(False);
  end;
  FN := GetProcAddress(AHandle, PChar('CreatePlugin'));
  if FN = nil then
  begin
    AError := 'CreatePlugin export not found';
    FreeLibrary(AHandle);
    AHandle := nil;
    Exit(False);
  end;
  Cpfn := TCreatePluginFn(FN);
  try
    Cpfn(APlugin);
  except
    on E: Exception do
    begin
      AError := 'CreatePlugin raised: ' + E.Message;
      FreeLibrary(AHandle);
      AHandle := nil;
      Exit(False);
    end;
  end;
  if APlugin = nil then
  begin
    AError := 'CreatePlugin returned nil';
    FreeLibrary(AHandle);
    AHandle := nil;
    Exit(False);
  end;
  Result := True;
end;

procedure TPluginRegistry.ScanAndLoad(const APluginsDir: string);
var
  Entries: TDirEntryList;
  I, K: Int32;
  Path, Err: string;
  Plug: IPlugin;
  Hnd: Pointer;
  Rec: TPluginRecord;
begin
  if not DirExistsW(APluginsDir) then Exit;
  Entries := ListDirEntries(APluginsDir);
  for I := 0 to Length(Entries) - 1 do
  begin
    if Entries[I].IsDir then Continue;
    Path := Entries[I].FullPath;
    if LowerAsciiStr(ExtractFileExtLower(Path)) <> '.dll' then Continue;

    Rec.Name := ExtractFileNameOnly(Path);
    Rec.Path := Path;
    Rec.Plugin := nil;
    Rec.Handle := nil;
    Rec.Loaded := False;
    Rec.Error := '';

    if not LoadPluginFromDll(Path, Plug, Hnd, Err) then
    begin
      Rec.Error := Err;
      if Assigned(FServices.Log) then FServices.Log(
        Tr(langVi, 'msg_plugin_failed') + ' ' + Rec.Name + ': ' + Err);
      Continue;
    end;

    { Call Load() with IDE services; any exception is caught, never crashes IDE. }
    try
      Plug.Load(FServices);
    except
      on E: Exception do
      begin
        Rec.Error := 'Load() raised: ' + E.Message;
        FreeLibrary(Hnd);
        if Assigned(FServices.Log) then FServices.Log(
          Tr(langVi, 'msg_plugin_failed') + ' ' + Rec.Name + ': ' + Rec.Error);
        Continue;
      end;
    end;

    Rec.Plugin := Plug;
    Rec.Handle := Hnd;
    Rec.Loaded := True;
    Rec.Name := Plug.GetName();
    if Rec.Name = '' then Rec.Name := ExtractFileNameOnly(Path);
    if Assigned(FServices.Log) then FServices.Log(
      Tr(langVi, 'msg_plugin_loaded') + ' ' + Rec.Name);

    K := Length(FPlugins);
    SetLength(FPlugins, K + 1);
    FPlugins[K] := Rec;
  end;
end;

initialization
GRegistry := nil;

finalization
if GRegistry <> nil then
begin
  GRegistry.Free();
  GRegistry := nil;
end;

end.
