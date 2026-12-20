{
  Blaise Windows x64 SDK - System.TypInfo
  Scoped Delphi XE2+/10.4 facade over TypInfo / native sys.rtti.
}
unit System.TypInfo;

interface

uses
  Generics.Collections, TypInfo;

type
  TTypeKind = TypInfo.TTypeKind;
  TPropInfo = TypInfo.TPropInfo;

procedure RegisterEnum(const ATypeName: string; const ANames: array of string);
function GetEnumName(const ATypeName: string; AValue: Int32): string;
function GetEnumValue(const ATypeName, AName: string): Int32;

procedure RegisterProp(const AClassName, APropName: string; AKind: TTypeKind;
  AReadOnly: Boolean = False);
function HasProp(const AClassName, APropName: string): Boolean;
function GetPropInfo(const AClassName, APropName: string;
  out AInfo: TPropInfo): Boolean;
function ListProps(const AClassName: string): TList<string>;

implementation

procedure RegisterEnum(const ATypeName: string; const ANames: array of string);
begin
  TypInfo.RegisterEnum(ATypeName, ANames);
end;

function GetEnumName(const ATypeName: string; AValue: Int32): string;
begin
  Result := TypInfo.GetEnumName(ATypeName, AValue);
end;

function GetEnumValue(const ATypeName, AName: string): Int32;
begin
  Result := TypInfo.GetEnumValue(ATypeName, AName);
end;

procedure RegisterProp(const AClassName, APropName: string; AKind: TTypeKind;
  AReadOnly: Boolean);
begin
  TypInfo.RegisterProp(AClassName, APropName, AKind, AReadOnly);
end;

function HasProp(const AClassName, APropName: string): Boolean;
begin
  Result := TypInfo.HasProp(AClassName, APropName);
end;

function GetPropInfo(const AClassName, APropName: string;
  out AInfo: TPropInfo): Boolean;
begin
  Result := TypInfo.GetPropInfo(AClassName, APropName, AInfo);
end;

function ListProps(const AClassName: string): TList<string>;
begin
  Result := TypInfo.ListProps(AClassName);
end;

end.
