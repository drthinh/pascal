{
  Blaise Windows x64 SDK - TypInfo
  Thin Delphi-compatible facade over native sys.rtti (libstdlib.a).
}
unit TypInfo;

interface

uses
  Generics.Collections, sys.rtti;

type
  TTypeKind = sys.rtti.TRttiTypeKind;
  TPropInfo = sys.rtti.TRttiPropInfo;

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
  sys.rtti.DefaultRtti().RegisterEnum(ATypeName, ANames);
end;

function GetEnumName(const ATypeName: string; AValue: Int32): string;
begin
  Result := sys.rtti.DefaultRtti().GetEnumName(ATypeName, AValue);
end;

function GetEnumValue(const ATypeName, AName: string): Int32;
begin
  Result := sys.rtti.DefaultRtti().GetEnumValue(ATypeName, AName);
end;

procedure RegisterProp(const AClassName, APropName: string; AKind: TTypeKind;
  AReadOnly: Boolean);
begin
  sys.rtti.DefaultRtti().RegisterProp(AClassName, APropName, AKind, AReadOnly);
end;

function HasProp(const AClassName, APropName: string): Boolean;
begin
  Result := sys.rtti.DefaultRtti().HasProp(AClassName, APropName);
end;

function GetPropInfo(const AClassName, APropName: string;
  out AInfo: TPropInfo): Boolean;
begin
  Result := sys.rtti.DefaultRtti().GetPropInfo(AClassName, APropName, AInfo);
end;

function ListProps(const AClassName: string): TList<string>;
begin
  Result := sys.rtti.DefaultRtti().ListProps(AClassName);
end;

end.
