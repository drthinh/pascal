{
  Text.Html - Safe HTML entity escaping, unescaping, and lightweight tag stripping.
}
unit Text.Html;

interface

function HtmlEscape(const AText: string): string;
function HtmlUnescape(const AHtml: string): string;
function StripHtmlTags(const AHtml: string): string;

implementation

uses
  SysUtils, StrUtils;

function HtmlEscape(const AText: string): string;
var
  SB: TStringBuilder;
  I, N: Int;
  B: UInt8;
begin
  N := Length(AText);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
    begin
      B := UInt8(AText[I]);
      case B of
        38: SB.Append('&amp;');
        60: SB.Append('&lt;');
        62: SB.Append('&gt;');
        34: SB.Append('&quot;');
        39: SB.Append('&#39;');
      else
        SB.AppendByte(B);
      end;
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function HtmlUnescape(const AHtml: string): string;
var
  SB: TStringBuilder;
  I, N, Semi, J, CodeVal: Int;
  Ent: string;
begin
  N := Length(AHtml);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    I := 0;
    while I < N do
    begin
      if UInt8(AHtml[I]) = 38 then
      begin
        Semi := -1;
        J := I + 1;
        while (J < N) and (J - I <= 10) do
        begin
          if UInt8(AHtml[J]) = 59 then begin Semi := J; Break; end;
          Inc(J);
        end;
        if Semi > I + 1 then
        begin
          Ent := Copy(AHtml, I + 1, Semi - (I + 1));
          if Ent = 'amp' then begin SB.AppendByte(38); I := Semi + 1; Continue; end
          else if Ent = 'lt' then begin SB.AppendByte(60); I := Semi + 1; Continue; end
          else if Ent = 'gt' then begin SB.AppendByte(62); I := Semi + 1; Continue; end
          else if Ent = 'quot' then begin SB.AppendByte(34); I := Semi + 1; Continue; end
          else if (Ent = '#39') or (Ent = 'apos') then begin SB.AppendByte(39); I := Semi + 1; Continue; end
          else if Ent = 'nbsp' then begin SB.AppendByte(32); I := Semi + 1; Continue; end
          else if (Length(Ent) > 1) and (UInt8(Ent[0]) = 35) then
          begin
            CodeVal := StrToIntDef(Copy(Ent, 1, Length(Ent) - 1), -1);
            if (CodeVal >= 32) and (CodeVal <= 126) then
            begin
              SB.AppendByte(UInt8(CodeVal));
              I := Semi + 1;
              Continue;
            end;
          end;
        end;
      end;
      SB.AppendByte(UInt8(AHtml[I]));
      Inc(I);
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function StripHtmlTags(const AHtml: string): string;
var
  SB: TStringBuilder;
  I, N: Int;
  InTag: Boolean;
  B: UInt8;
begin
  N := Length(AHtml);
  if N = 0 then Exit('');
  InTag := False;
  SB := TStringBuilder.Create();
  try
    for I := 0 to N - 1 do
    begin
      B := UInt8(AHtml[I]);
      if B = 60 then InTag := True
      else if B = 62 then InTag := False
      else if not InTag then SB.AppendByte(B);
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

end.
