{
  Delphi 2010+ Compatibility Facade - System.NetEncoding (TNetEncoding)
  Clean-room wrapper over Encoding.Base64, Encoding.Url, and Text.Html.
}
unit System.NetEncoding;

interface

type
  TBase64Encoding = class
  public
    static function Encode(const AInput: string): string;
    static function Decode(const AInput: string): string;
  end;

  TURLEncoding = class
  public
    static function Encode(const AInput: string): string;
    static function Decode(const AInput: string): string;
  end;

  THTMLEncoding = class
  public
    static function Encode(const AInput: string): string;
    static function Decode(const AInput: string): string;
  end;

  TNetEncoding = class
  public
    static function Base64Encode(const AInput: string): string;
    static function Base64Decode(const AInput: string): string;
    static function URLEncode(const AInput: string): string;
    static function URLDecode(const AInput: string): string;
    static function HTMLEncode(const AInput: string): string;
    static function HTMLDecode(const AInput: string): string;
  end;

implementation

uses
  Encoding.Base64, Encoding.Url, Text.Html;

static function TBase64Encoding.Encode(const AInput: string): string;
begin
  Result := Encoding.Base64.Base64Encode(AInput);
end;

static function TBase64Encoding.Decode(const AInput: string): string;
begin
  Result := Encoding.Base64.Base64Decode(AInput);
end;

static function TURLEncoding.Encode(const AInput: string): string;
begin
  Result := Encoding.Url.UrlEncode(AInput, False);
end;

static function TURLEncoding.Decode(const AInput: string): string;
begin
  Result := Encoding.Url.UrlDecode(AInput, True);
end;

static function THTMLEncoding.Encode(const AInput: string): string;
begin
  Result := Text.Html.HtmlEscape(AInput);
end;

static function THTMLEncoding.Decode(const AInput: string): string;
begin
  Result := Text.Html.HtmlUnescape(AInput);
end;

static function TNetEncoding.Base64Encode(const AInput: string): string;
begin
  Result := Encoding.Base64.Base64Encode(AInput);
end;

static function TNetEncoding.Base64Decode(const AInput: string): string;
begin
  Result := Encoding.Base64.Base64Decode(AInput);
end;

static function TNetEncoding.URLEncode(const AInput: string): string;
begin
  Result := Encoding.Url.UrlEncode(AInput, False);
end;

static function TNetEncoding.URLDecode(const AInput: string): string;
begin
  Result := Encoding.Url.UrlDecode(AInput, True);
end;

static function TNetEncoding.HTMLEncode(const AInput: string): string;
begin
  Result := Text.Html.HtmlEscape(AInput);
end;

static function TNetEncoding.HTMLDecode(const AInput: string): string;
begin
  Result := Text.Html.HtmlUnescape(AInput);
end;

end.
