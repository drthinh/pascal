unit task_lang;

interface

type
  TLangId = (liEnglish, liVietnamese);

var
  AppLang: TLangId = liVietnamese;

function L(const AEn, AVi: string): string; overload;
function L(const AKey: string): string; overload;
procedure SetLang(ALang: TLangId);
function LangName(ALang: TLangId): string;
function IsEnglish: Boolean;
function IsVietnamese: Boolean;

implementation

function L(const AEn, AVi: string): string;
begin
  if AppLang = liEnglish then
    Result := AEn
  else
    Result := AVi;
end;

function L(const AKey: string): string;
begin
  Result := AKey;
end;

procedure SetLang(ALang: TLangId);
begin
  AppLang := ALang;
end;

function LangName(ALang: TLangId): string;
begin
  case ALang of
    liEnglish: Result := 'English';
    liVietnamese: Result := 'Tiếng Việt';
  else
    Result := '?';
  end;
end;

function IsEnglish: Boolean;
begin
  Result := AppLang = liEnglish;
end;

function IsVietnamese: Boolean;
begin
  Result := AppLang = liVietnamese;
end;

end.
