{
  Delphi 2010+ Compatibility Facade - System.JSON
  Re-exports Blaise Json.Types & Json.Parser DOM types.
}
unit System.JSON;

interface

uses
  Json.Types, Json.Parser;

type
  EJSONException = Json.Types.EJSONTypeError;
  TJSONType = Json.Types.TJSONType;
  TJSONValue = Json.Types.TJSONData;
  TJSONNull = Json.Types.TJSONNull;
  TJSONBool = Json.Types.TJSONBoolean;
  TJSONNumber = Json.Types.TJSONNumber;
  TJSONString = Json.Types.TJSONString;
  TJSONArray = Json.Types.TJSONArray;
  TJSONObject = Json.Types.TJSONObject;

function ParseJSONValue(const AData: string): TJSONValue;

implementation

function ParseJSONValue(const AData: string): TJSONValue;
var
  P: TJSONParser;
begin
  P := TJSONParser.Create(AData);
  try
    Result := P.Parse();
  finally
    P.Free();
  end;
end;

end.
