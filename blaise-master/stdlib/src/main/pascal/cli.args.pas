{
  CLI.Args - Structured command-line argument parser supporting flags, key=val, short options, subcommands, and usage formatting.
}
unit CLI.Args;

interface

uses
  Classes;

type
  TArgSpec = record
    LongName: string;
    ShortName: string;
    ExpectsValue: Boolean;
    HelpText: string;
    DefaultValue: string;
  end;

  TArgParser = class
  private
    FSpecs: array of TArgSpec;
    FOptNames: TStringList;
    FOptVals: TStringList;
    FFlags: TStringList;
    FPositionals: TStringList;
    FProgramName: string;
    FProgramDesc: string;
    FHelpRequested: Boolean;
    function FindSpecByLong(const ALong: string): Int;
    function FindSpecByShort(const AShort: string): Int;
    procedure SetOpt(const AName, AVal: string);
    procedure SetFlag(const AName: string);
  public
    constructor Create(const AProgramName: string = ''; const ADesc: string = '');
    destructor Destroy; override;
    procedure AddFlag(const ALongName, AShortName, AHelpText: string);
    procedure AddOption(const ALongName, AShortName, AHelpText: string;
      const ADefaultValue: string = '');
    procedure ParseStrings(AArgs: TStringList);
    procedure ParseProcessArgs;
    function HasFlag(const AName: string): Boolean;
    function GetOption(const AName: string; const ADefault: string = ''): string;
    function GetIntOption(const AName: string; ADefault: Int64 = 0): Int64;
    function PositionalCount(): Int;
    function Positional(AIndex: Int): string;
    function Subcommand(): string;
    function FormatHelp(): string;

    property HelpRequested: Boolean read FHelpRequested;
  end;

implementation

uses
  SysUtils, StrUtils;

function NormalizeName(const S: string): string;
begin
  Result := LowerCase(Trim(S));
  while (Length(Result) > 0) and (UInt8(Result[0]) = 45) do
    Result := Copy(Result, 1, Length(Result) - 1);
end;

constructor TArgParser.Create(const AProgramName: string = ''; const ADesc: string = '');
begin
  inherited Create();
  FProgramName := AProgramName;
  FProgramDesc := ADesc;
  FOptNames := TStringList.Create();
  FOptVals := TStringList.Create();
  FFlags := TStringList.Create();
  FPositionals := TStringList.Create();
  FHelpRequested := False;
  SetLength(FSpecs, 0);
end;

destructor TArgParser.Destroy;
begin
  SetLength(FSpecs, 0);
  FPositionals.Free();
  FFlags.Free();
  FOptVals.Free();
  FOptNames.Free();
  inherited Destroy();
end;

function TArgParser.FindSpecByLong(const ALong: string): Int;
var
  I: Int;
begin
  for I := 0 to Length(FSpecs) - 1 do
    if SameText(FSpecs[I].LongName, ALong) then Exit(I);
  Result := -1;
end;

function TArgParser.FindSpecByShort(const AShort: string): Int;
var
  I: Int;
begin
  if AShort = '' then Exit(-1);
  for I := 0 to Length(FSpecs) - 1 do
    if FSpecs[I].ShortName = AShort then Exit(I);
  Result := -1;
end;

procedure TArgParser.AddFlag(const ALongName, AShortName, AHelpText: string);
var
  N: Int;
begin
  N := Length(FSpecs);
  SetLength(FSpecs, N + 1);
  FSpecs[N].LongName := NormalizeName(ALongName);
  FSpecs[N].ShortName := NormalizeName(AShortName);
  FSpecs[N].ExpectsValue := False;
  FSpecs[N].HelpText := AHelpText;
  FSpecs[N].DefaultValue := '';
end;

procedure TArgParser.AddOption(const ALongName, AShortName, AHelpText: string;
  const ADefaultValue: string = '');
var
  N: Int;
begin
  N := Length(FSpecs);
  SetLength(FSpecs, N + 1);
  FSpecs[N].LongName := NormalizeName(ALongName);
  FSpecs[N].ShortName := NormalizeName(AShortName);
  FSpecs[N].ExpectsValue := True;
  FSpecs[N].HelpText := AHelpText;
  FSpecs[N].DefaultValue := ADefaultValue;
end;

procedure TArgParser.SetOpt(const AName, AVal: string);
var
  I: Int;
  Key: string;
begin
  Key := NormalizeName(AName);
  for I := 0 to FOptNames.Count - 1 do
    if SameText(FOptNames.Strings[I], Key) then
    begin
      FOptVals.Strings[I] := AVal;
      Exit;
    end;
  FOptNames.Add(Key);
  FOptVals.Add(AVal);
end;

procedure TArgParser.SetFlag(const AName: string);
var
  Key: string;
  I: Int;
begin
  Key := NormalizeName(AName);
  if (Key = 'help') or (Key = 'h') then
    FHelpRequested := True;
  for I := 0 to FFlags.Count - 1 do
    if SameText(FFlags.Strings[I], Key) then Exit;
  FFlags.Add(Key);
end;

procedure TArgParser.ParseStrings(AArgs: TStringList);
var
  I, EqPos, SpecIdx: Int;
  Arg, Key, Val: string;
  RestPositional: Boolean;
begin
  FOptNames.Clear();
  FOptVals.Clear();
  FFlags.Clear();
  FPositionals.Clear();
  FHelpRequested := False;
  if AArgs = nil then Exit;

  RestPositional := False;
  I := 0;
  while I < AArgs.Count do
  begin
    Arg := AArgs.Strings[I];
    if RestPositional then
    begin
      FPositionals.Add(Arg);
      Inc(I);
      Continue;
    end;
    if Arg = '--' then
    begin
      RestPositional := True;
      Inc(I);
      Continue;
    end;
    if (Length(Arg) > 2) and (Copy(Arg, 0, 2) = '--') then
    begin
      EqPos := Pos('=', Arg);
      if EqPos >= 0 then
      begin
        Key := NormalizeName(Copy(Arg, 2, EqPos - 2));
        Val := Copy(Arg, EqPos + 1, Length(Arg) - (EqPos + 1));
        SetOpt(Key, Val);
        Inc(I);
      end
      else
      begin
        Key := NormalizeName(Arg);
        SpecIdx := FindSpecByLong(Key);
        if (SpecIdx >= 0) and FSpecs[SpecIdx].ExpectsValue and (I + 1 < AArgs.Count) then
        begin
          SetOpt(Key, AArgs.Strings[I + 1]);
          I := I + 2;
        end
        else
        begin
          SetFlag(Key);
          Inc(I);
        end;
      end;
    end
    else if (Length(Arg) >= 2) and (UInt8(Arg[0]) = 45) then
    begin
      Key := NormalizeName(Arg);
      SpecIdx := FindSpecByShort(Key);
      if (SpecIdx >= 0) and FSpecs[SpecIdx].ExpectsValue and (I + 1 < AArgs.Count) then
      begin
        SetOpt(FSpecs[SpecIdx].LongName, AArgs.Strings[I + 1]);
        I := I + 2;
      end
      else if SpecIdx >= 0 then
      begin
        SetFlag(FSpecs[SpecIdx].LongName);
        Inc(I);
      end
      else
      begin
        SetFlag(Key);
        Inc(I);
      end;
    end
    else
    begin
      FPositionals.Add(Arg);
      Inc(I);
    end;
  end;
end;

procedure TArgParser.ParseProcessArgs;
var
  List: TStringList;
  I: Int;
begin
  List := TStringList.Create();
  try
    for I := 1 to ParamCount() do
      List.Add(ParamStr(I));
    ParseStrings(List);
  finally
    List.Free();
  end;
end;

function TArgParser.HasFlag(const AName: string): Boolean;
var
  I: Int;
  Key: string;
begin
  Key := NormalizeName(AName);
  for I := 0 to FFlags.Count - 1 do
    if SameText(FFlags.Strings[I], Key) then Exit(True);
  Result := False;
end;

function TArgParser.GetOption(const AName: string; const ADefault: string = ''): string;
var
  I, SpecIdx: Int;
  Key: string;
begin
  Key := NormalizeName(AName);
  for I := 0 to FOptNames.Count - 1 do
    if SameText(FOptNames.Strings[I], Key) then Exit(FOptVals.Strings[I]);
  SpecIdx := FindSpecByLong(Key);
  if (SpecIdx >= 0) and (FSpecs[SpecIdx].DefaultValue <> '') and (ADefault = '') then
    Exit(FSpecs[SpecIdx].DefaultValue);
  Result := ADefault;
end;

function TArgParser.GetIntOption(const AName: string; ADefault: Int64 = 0): Int64;
var
  S: string;
begin
  S := Trim(GetOption(AName, ''));
  if S = '' then Exit(ADefault);
  Result := StrToInt64Def(S, ADefault);
end;

function TArgParser.PositionalCount(): Int;
begin
  Result := FPositionals.Count;
end;

function TArgParser.Positional(AIndex: Int): string;
begin
  if (AIndex >= 0) and (AIndex < FPositionals.Count) then
    Result := FPositionals.Strings[AIndex]
  else
    Result := '';
end;

function TArgParser.Subcommand(): string;
begin
  Result := Positional(0);
end;

function TArgParser.FormatHelp(): string;
var
  SB: TStringBuilder;
  I: Int;
  FlagStr: string;
begin
  SB := TStringBuilder.Create();
  try
    if FProgramName <> '' then
      SB.Append('Usage: ' + FProgramName + ' [options] [args]' + #10);
    if FProgramDesc <> '' then
      SB.Append(FProgramDesc + #10);
    if Length(FSpecs) > 0 then
    begin
      SB.Append(#10 + 'Options:' + #10);
      for I := 0 to Length(FSpecs) - 1 do
      begin
        FlagStr := '  ';
        if FSpecs[I].ShortName <> '' then
          FlagStr := FlagStr + '-' + FSpecs[I].ShortName + ', ';
        FlagStr := FlagStr + '--' + FSpecs[I].LongName;
        if FSpecs[I].ExpectsValue then
          FlagStr := FlagStr + ' <val>';
        while Length(FlagStr) < 28 do
          FlagStr := FlagStr + ' ';
        SB.Append(FlagStr + FSpecs[I].HelpText + #10);
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

end.
