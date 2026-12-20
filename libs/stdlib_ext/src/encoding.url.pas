{
  Encoding.Url - RFC 3986 percent-encoding, form-encoding, and query string helpers.
}
unit Encoding.Url;

interface

uses
  Classes;

{ Percent-encode a string (space as %20 unless AFormPlus = True which uses '+'). }
function UrlEncode(const AValue: string; AFormPlus: Boolean = False): string;
function UrlDecode(const AValue: string; AFormPlus: Boolean = True): string;

{ Parse 'a=1&b=hello%20world' into TStringList entries in 'key=value' form. }
procedure ParseQueryString(const AQuery: string; ADest: TStringList;
  AFormPlus: Boolean = True);
function BuildQueryString(APairs: TStringList; AFormPlus: Boolean = False): string;

implementation

uses
  SysUtils, StrUtils;

const
  URL_HEX = '0123456789ABCDEF';

function IsUnreserved(B: UInt8): Boolean;
begin
  Result :=
    ((B >= 65) and (B <= 90)) or
    ((B >= 97) and (B <= 122)) or
    ((B >= 48) and (B <= 57)) or
    (B = 45) or (B = 46) or (B = 95) or (B = 126); { - . _ ~ }
end;

function UrlHexVal(B: UInt8): Int32;
begin
  if (B >= 48) and (B <= 57) then Exit(B - 48);
  if (B >= 65) and (B <= 70) then Exit(B - 65 + 10);
  if (B >= 97) and (B <= 102) then Exit(B - 97 + 10);
  Result := -1;
end;

function UrlEncode(const AValue: string; AFormPlus: Boolean = False): string;
var
  SB: TStringBuilder;
  I, N: Int;
  B: UInt8;
begin
  N := Length(AValue);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
    begin
      B := UInt8(AValue[I]);
      if IsUnreserved(B) then
        SB.AppendByte(B)
      else if AFormPlus and (B = 32) then
        SB.AppendByte(43)
      else
      begin
        SB.AppendByte(37);
        SB.AppendByte(UInt8(URL_HEX[(B shr 4) and $0F]));
        SB.AppendByte(UInt8(URL_HEX[B and $0F]));
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function UrlDecode(const AValue: string; AFormPlus: Boolean = True): string;
var
  SB: TStringBuilder;
  I, N: Int;
  B: UInt8;
  HiN, LoN: Int32;
begin
  N := Length(AValue);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    I := 0;
    while I < N do
    begin
      B := UInt8(AValue[I]);
      if AFormPlus and (B = 43) then
      begin
        SB.AppendByte(32);
        Inc(I);
      end
      else if (B = 37) and (I + 2 < N) then
      begin
        HiN := UrlHexVal(UInt8(AValue[I + 1]));
        LoN := UrlHexVal(UInt8(AValue[I + 2]));
        if (HiN >= 0) and (LoN >= 0) then
        begin
          SB.AppendByte(UInt8((HiN shl 4) or LoN));
          I := I + 3;
        end
        else
        begin
          SB.AppendByte(B);
          Inc(I);
        end;
      end
      else
      begin
        SB.AppendByte(B);
        Inc(I);
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

procedure ParseQueryString(const AQuery: string; ADest: TStringList;
  AFormPlus: Boolean = True);
var
  Q, Part, K, V: string;
  Start, I, EqPos: Int;
begin
  if ADest = nil then Exit;
  Q := Trim(AQuery);
  if (Length(Q) > 0) and (Q[0] = 63) then { '?' }
    Q := Copy(Q, 1, Length(Q) - 1);
  if Q = '' then Exit;

  Start := 0;
  for I := 0 to Length(Q) do
  begin
    if (I = Length(Q)) or (UInt8(Q[I]) = 38) then { '&' }
    begin
      if I > Start then
      begin
        Part := Copy(Q, Start, I - Start);
        EqPos := Pos('=', Part);
        if EqPos >= 0 then
        begin
          K := UrlDecode(Copy(Part, 0, EqPos), AFormPlus);
          V := UrlDecode(Copy(Part, EqPos + 1, Length(Part) - (EqPos + 1)), AFormPlus);
          ADest.Add(K + '=' + V);
        end
        else
          ADest.Add(UrlDecode(Part, AFormPlus) + '=');
      end;
      Start := I + 1;
    end;
  end;
end;

function BuildQueryString(APairs: TStringList; AFormPlus: Boolean = False): string;
var
  SB: TStringBuilder;
  I, EqPos: Int;
  Item, K, V: string;
begin
  if (APairs = nil) or (APairs.Count = 0) then Exit('');
  SB := TStringBuilder.Create();
  try
    for I := 0 to APairs.Count - 1 do
    begin
      if I > 0 then SB.AppendByte(38);
      Item := APairs.Strings[I];
      EqPos := Pos('=', Item);
      if EqPos >= 0 then
      begin
        K := Copy(Item, 0, EqPos);
        V := Copy(Item, EqPos + 1, Length(Item) - (EqPos + 1));
        SB.Append(UrlEncode(K, AFormPlus));
        SB.AppendByte(61);
        SB.Append(UrlEncode(V, AFormPlus));
      end
      else
        SB.Append(UrlEncode(Item, AFormPlus));
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

end.
