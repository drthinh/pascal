{
  Blaise Windows x64 SDK - sys.rtti
  Clean-room lightweight runtime enum and property metadata registry
  (zero compiler changes required).
}
unit sys.rtti;

interface

uses
  SysUtils, Generics.Collections;

type
  TRttiTypeKind = (
    rtkUnknown,
    rtkInteger,
    rtkInt64,
    rtkFloat,
    rtkString,
    rtkBoolean,
    rtkEnum,
    rtkClass,
    rtkRecord
  );

  TRttiPropInfo = record
    ClassName: string;
    PropName: string;
    Kind: TRttiTypeKind;
    ReadOnly: Boolean;
  end;

  TRttiEnumEntry = record
    TypeName: string;
    Names: array of string;
  end;

  TRttiRegistry = class
  private
    FEnums: array of TRttiEnumEntry;
    FProps: array of TRttiPropInfo;
    function FindEnumIndex(const ATypeName: string): Int;
    function FindPropIndex(const AClassName, APropName: string): Int;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Clear;
    procedure RegisterEnum(const ATypeName: string;
      const ANames: array of string);
    function GetEnumName(const ATypeName: string; AValue: Int32): string;
    function GetEnumValue(const ATypeName, AName: string): Int32;

    procedure RegisterProp(const AClassName, APropName: string;
      AKind: TRttiTypeKind; AReadOnly: Boolean = False);
    function HasProp(const AClassName, APropName: string): Boolean;
    function GetPropInfo(const AClassName, APropName: string;
      out AInfo: TRttiPropInfo): Boolean;
    function ListProps(const AClassName: string): TList<string>;
  end;

function DefaultRtti(): TRttiRegistry;

implementation

var
  GDefaultRtti: TRttiRegistry = nil;

function DefaultRtti(): TRttiRegistry;
begin
  if GDefaultRtti = nil then
    GDefaultRtti := TRttiRegistry.Create();
  Result := GDefaultRtti;
end;

constructor TRttiRegistry.Create;
begin
  inherited Create();
  SetLength(FEnums, 0);
  SetLength(FProps, 0);
end;

destructor TRttiRegistry.Destroy;
begin
  SetLength(FEnums, 0);
  SetLength(FProps, 0);
  inherited Destroy();
end;

procedure TRttiRegistry.Clear;
begin
  SetLength(FEnums, 0);
  SetLength(FProps, 0);
end;

function TRttiRegistry.FindEnumIndex(const ATypeName: string): Int;
var
  Key: string;
  I: Int;
begin
  Key := LowerCase(Trim(ATypeName));
  for I := 0 to Length(FEnums) - 1 do
    if FEnums[I].TypeName = Key then
      Exit(I);
  Result := -1;
end;

function TRttiRegistry.FindPropIndex(const AClassName, APropName: string): Int;
var
  CKey: string;
  PKey: string;
  I: Int;
begin
  CKey := LowerCase(Trim(AClassName));
  PKey := LowerCase(Trim(APropName));
  for I := 0 to Length(FProps) - 1 do
    if (LowerCase(FProps[I].ClassName) = CKey) and
      (LowerCase(FProps[I].PropName) = PKey) then
      Exit(I);
  Result := -1;
end;

procedure TRttiRegistry.RegisterEnum(const ATypeName: string;
  const ANames: array of string);
var
  Idx: Int;
  I: Int;
begin
  Idx := FindEnumIndex(ATypeName);
  if Idx < 0 then
  begin
    Idx := Length(FEnums);
    SetLength(FEnums, Idx + 1);
    FEnums[Idx].TypeName := LowerCase(Trim(ATypeName));
  end;
  SetLength(FEnums[Idx].Names, Length(ANames));
  for I := 0 to Length(ANames) - 1 do
    FEnums[Idx].Names[I] := ANames[I];
end;

function TRttiRegistry.GetEnumName(const ATypeName: string;
  AValue: Int32): string;
var
  Idx: Int;
begin
  Idx := FindEnumIndex(ATypeName);
  if (Idx < 0) or (AValue < 0) or
    (AValue >= Int32(Length(FEnums[Idx].Names))) then
    Exit('');
  Result := FEnums[Idx].Names[AValue];
end;

function TRttiRegistry.GetEnumValue(const ATypeName, AName: string): Int32;
var
  Idx: Int;
  Target: string;
  I: Int;
begin
  Idx := FindEnumIndex(ATypeName);
  if Idx < 0 then
    Exit(-1);
  Target := LowerCase(Trim(AName));
  for I := 0 to Length(FEnums[Idx].Names) - 1 do
    if LowerCase(FEnums[Idx].Names[I]) = Target then
      Exit(Int32(I));
  Result := -1;
end;

procedure TRttiRegistry.RegisterProp(const AClassName, APropName: string;
  AKind: TRttiTypeKind; AReadOnly: Boolean);
var
  Idx: Int;
begin
  Idx := FindPropIndex(AClassName, APropName);
  if Idx < 0 then
  begin
    Idx := Length(FProps);
    SetLength(FProps, Idx + 1);
  end;
  FProps[Idx].ClassName := Trim(AClassName);
  FProps[Idx].PropName := Trim(APropName);
  FProps[Idx].Kind := AKind;
  FProps[Idx].ReadOnly := AReadOnly;
end;

function TRttiRegistry.HasProp(const AClassName, APropName: string): Boolean;
begin
  Result := FindPropIndex(AClassName, APropName) >= 0;
end;

function TRttiRegistry.GetPropInfo(const AClassName, APropName: string;
  out AInfo: TRttiPropInfo): Boolean;
var
  Idx: Int;
begin
  Idx := FindPropIndex(AClassName, APropName);
  if Idx < 0 then
  begin
    AInfo.ClassName := '';
    AInfo.PropName := '';
    AInfo.Kind := rtkUnknown;
    AInfo.ReadOnly := False;
    Exit(False);
  end;
  AInfo := FProps[Idx];
  Result := True;
end;

function TRttiRegistry.ListProps(const AClassName: string): TList<string>;
var
  CKey: string;
  I: Int;
begin
  Result := TList<string>.Create();
  CKey := LowerCase(Trim(AClassName));
  for I := 0 to Length(FProps) - 1 do
    if LowerCase(FProps[I].ClassName) = CKey then
      Result.Add(FProps[I].PropName);
end;

end.
