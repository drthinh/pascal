{
  Command Registry & Command Palette foundation for pascal_ide.
  Every user-facing action is registered as a command with a stable id, a
  human-readable name, an optional category, and an optional shortcut. The
  command palette (Ctrl+Shift+P) lists and executes commands; the keybinding
  editor (Phase 1) remaps shortcuts.
}
unit ide.commands;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  ide.proc,
  ide.i18n;

type
  TCommandProc = procedure(Sender: TObject) of object;

  TCommand = record
    Id: string; // stable id, e.g. "file.save"
    Name: string; // human-readable, shown in palette
    Category: string; // grouping, e.g. "File", "Edit", "Format"
    Shortcut: string; // e.g. "Ctrl+S", "" when none
    Callback: TCommandProc;
  end;
  TCommandArray = array of TCommand;

  TIdIndex = record
    Id: string;
    Index: Int32;
  end;
  TIdIndexArray = array of TIdIndex;

  TCommandRegistry = class
  private
    FCommands: TCommandArray;
    FById: TIdIndexArray;
    function FindIndexById(const AId: string): Int32;
  public
    constructor Create();
    destructor Destroy(); override;
    procedure Register(const AId, AName, ACategory, AShortcut: string; ACallback: TCommandProc);
    procedure Unregister(const AId: string);
    function Get(const AId: string): TCommand; overload;
    function Get(const AId: string; out ACmd: TCommand): Boolean; overload;
    function Count(): Int32;
    function Items(const AIndex: Int32): TCommand;
    function Search(const AQuery: string): TCommandArray; // fuzzy-ish substring match
    procedure SetShortcut(const AId, AShortcut: string);
    function ShortcutOf(const AId: string): string;
    function HasShortcut(const AShortcut: string; out AId: string): Boolean; // conflict check
  end;

var
  CommandRegistry: TCommandRegistry;

procedure InitCommandRegistry();
procedure DoneCommandRegistry();

implementation

procedure InitCommandRegistry();
begin
  if CommandRegistry = nil then
    CommandRegistry := TCommandRegistry.Create();
end;

procedure DoneCommandRegistry();
begin
  if CommandRegistry <> nil then
  begin
    CommandRegistry.Free();
    CommandRegistry := nil;
  end;
end;

{ TCommandRegistry }

constructor TCommandRegistry.Create();
begin
  inherited Create();
  SetLength(FCommands, 0);
  SetLength(FById, 0);
end;

destructor TCommandRegistry.Destroy();
begin
  SetLength(FCommands, 0);
  SetLength(FById, 0);
  inherited Destroy();
end;

function TCommandRegistry.FindIndexById(const AId: string): Int32;
var
  I: Int32;
begin
  Result := -1;
  for I := 0 to Length(FById) - 1 do
    if LowerAsciiStr(FById[I].Id) = LowerAsciiStr(AId) then
  begin
    Result := FById[I].Index;
    Exit;
  end;
end;

procedure TCommandRegistry.Register(const AId, AName, ACategory, AShortcut: string; ACallback: TCommandProc);
var
  Cmd: TCommand;
  Idx: Int32;
begin
  Idx := FindIndexById(AId);
  if Idx >= 0 then
  begin
    { Update existing command }
    FCommands[Idx].Name := AName;
    FCommands[Idx].Category := ACategory;
    FCommands[Idx].Shortcut := AShortcut;
    FCommands[Idx].Callback := ACallback;
    Exit;
  end;

  Cmd.Id := AId;
  Cmd.Name := AName;
  Cmd.Category := ACategory;
  Cmd.Shortcut := AShortcut;
  Cmd.Callback := ACallback;
  Idx := Length(FCommands);
  SetLength(FCommands, Idx + 1);
  FCommands[Idx] := Cmd;

  SetLength(FById, Length(FById) + 1);
  FById[Length(FById) - 1].Id := AId;
  FById[Length(FById) - 1].Index := Idx;
end;

procedure TCommandRegistry.Unregister(const AId: string);
var
  Idx, K: Int32;
begin
  Idx := FindIndexById(AId);
  if Idx < 0 then Exit;
  { Remove from FCommands }
  for K := Idx to Length(FCommands) - 2 do
    FCommands[K] := FCommands[K + 1];
  SetLength(FCommands, Length(FCommands) - 1);
  { Rebuild FById }
  SetLength(FById, 0);
  for K := 0 to Length(FCommands) - 1 do
  begin
    SetLength(FById, Length(FById) + 1);
    FById[Length(FById) - 1].Id := FCommands[K].Id;
    FById[Length(FById) - 1].Index := K;
  end;
end;

function TCommandRegistry.Get(const AId: string): TCommand;
var
  Idx: Int32;
begin
  Idx := FindIndexById(AId);
  if Idx >= 0 then
    Result := FCommands[Idx]
  else
  begin
    Result.Id := '';
    Result.Name := '';
    Result.Category := '';
    Result.Shortcut := '';
    Result.Callback := nil;
  end;
end;

function TCommandRegistry.Get(const AId: string; out ACmd: TCommand): Boolean;
var
  Idx: Int32;
begin
  Idx := FindIndexById(AId);
  if Idx >= 0 then
  begin
    ACmd := FCommands[Idx];
    Result := True;
  end
  else
    Result := False;
end;

function TCommandRegistry.Count(): Int32;
begin
  Result := Length(FCommands);
end;

function TCommandRegistry.Items(const AIndex: Int32): TCommand;
begin
  if (AIndex >= 0) and (AIndex < Length(FCommands)) then
    Result := FCommands[AIndex]
  else
  begin
    Result.Id := '';
    Result.Name := '';
    Result.Category := '';
    Result.Shortcut := '';
    Result.Callback := nil;
  end;
end;

function TCommandRegistry.Search(const AQuery: string): TCommandArray;
var
  Q: string;
  I, K: Int32;
begin
  Q := LowerAsciiStr(Trim(AQuery));
  SetLength(Result, 0);
  for I := 0 to Length(FCommands) - 1 do
  begin
    if (Q = '') or
      (Pos(Q, LowerAsciiStr(FCommands[I].Name)) > 0) or
      (Pos(Q, LowerAsciiStr(FCommands[I].Id)) > 0) or
      (Pos(Q, LowerAsciiStr(FCommands[I].Category)) > 0) then
    begin
      K := Length(Result);
      SetLength(Result, K + 1);
      Result[K] := FCommands[I];
    end;
  end;
end;

procedure TCommandRegistry.SetShortcut(const AId, AShortcut: string);
var
  Idx: Int32;
begin
  Idx := FindIndexById(AId);
  if Idx >= 0 then
    FCommands[Idx].Shortcut := AShortcut;
end;

function TCommandRegistry.ShortcutOf(const AId: string): string;
var
  Cmd: TCommand;
begin
  Result := '';
  if Get(AId, Cmd) then
    Result := Cmd.Shortcut;
end;

function TCommandRegistry.HasShortcut(const AShortcut: string; out AId: string): Boolean;
var
  I: Int32;
begin
  AId := '';
  Result := False;
  if AShortcut = '' then Exit;
  for I := 0 to Length(FCommands) - 1 do
    if LowerAsciiStr(FCommands[I].Shortcut) = LowerAsciiStr(AShortcut) then
  begin
    AId := FCommands[I].Id;
    Exit(True);
  end;
end;

end.
