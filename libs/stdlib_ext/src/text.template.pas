(*
  Text.Template - Lightweight placeholder & conditional block template renderer ({{key}}, {{{raw}}}, {{#if key}}...{{/if}}).
*)
unit Text.Template;

interface

uses
  Classes;

type
  TTextTemplate = class
  private
    FTemplate: string;
    FKeys: TStringList;
    FVals: TStringList;
    FEscapeHtml: Boolean;
    function FindVal(const AKey: string; out AVal: string): Boolean;
    function IsTruthy(const AKey: string): Boolean;
    function RenderSlice(const ASrc: string): string;
  public
    constructor Create(const ATemplate: string = ''; AEscapeHtml: Boolean = False);
    destructor Destroy; override;
    procedure ClearVars;
    procedure SetVar(const AKey, AValue: string);
    function Render(): string;

    property Template: string read FTemplate write FTemplate;
    property EscapeHtml: Boolean read FEscapeHtml write FEscapeHtml;
  end;

function RenderTemplate(const ATemplate: string; AVars: TStringList;
  AEscapeHtml: Boolean = False): string;

implementation

uses
  SysUtils, StrUtils, Text.Html;

constructor TTextTemplate.Create(const ATemplate: string = ''; AEscapeHtml: Boolean = False);
begin
  inherited Create();
  FTemplate := ATemplate;
  FEscapeHtml := AEscapeHtml;
  FKeys := TStringList.Create();
  FVals := TStringList.Create();
end;

destructor TTextTemplate.Destroy;
begin
  FVals.Free();
  FKeys.Free();
  inherited Destroy();
end;

procedure TTextTemplate.ClearVars;
begin
  FKeys.Clear();
  FVals.Clear();
end;

procedure TTextTemplate.SetVar(const AKey, AValue: string);
var
  I: Int;
begin
  for I := 0 to FKeys.Count - 1 do
    if SameText(FKeys.Strings[I], AKey) then
    begin
      FVals.Strings[I] := AValue;
      Exit;
    end;
  FKeys.Add(AKey);
  FVals.Add(AValue);
end;

function TTextTemplate.FindVal(const AKey: string; out AVal: string): Boolean;
var
  I: Int;
begin
  for I := 0 to FKeys.Count - 1 do
    if SameText(FKeys.Strings[I], AKey) then
    begin
      AVal := FVals.Strings[I];
      Exit(True);
    end;
  AVal := '';
  Result := False;
end;

function TTextTemplate.IsTruthy(const AKey: string): Boolean;
var
  V, Low: string;
begin
  if not FindVal(AKey, V) then Exit(False);
  Low := LowerCase(Trim(V));
  Result := (Low <> '') and (Low <> '0') and (Low <> 'false');
end;

function FindSubFrom(const AHaystack, ANeedle: string; AStart: Int): Int;
var
  Sub: string;
  P: Int;
begin
  if AStart <= 0 then Exit(Pos(ANeedle, AHaystack));
  if AStart >= Length(AHaystack) then Exit(-1);
  Sub := Copy(AHaystack, AStart, Length(AHaystack) - AStart);
  P := Pos(ANeedle, Sub);
  if P >= 0 then Result := AStart + P else Result := -1;
end;

function TTextTemplate.RenderSlice(const ASrc: string): string;
var
  SB: TStringBuilder;
  I, N, ClosePos, EndIfPos: Int;
  Key, Val, Inner: string;
begin
  N := Length(ASrc);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    I := 0;
    while I < N do
    begin
      if (I + 2 < N) and (Copy(ASrc, I, 3) = '{{{') then
      begin
        ClosePos := FindSubFrom(ASrc, '}}}', I + 3);
        if ClosePos > I + 3 then
        begin
          Key := Trim(Copy(ASrc, I + 3, ClosePos - (I + 3)));
          if FindVal(Key, Val) then SB.Append(Val);
          I := ClosePos + 3;
          Continue;
        end;
      end;
      if (I + 1 < N) and (Copy(ASrc, I, 2) = '{{') then
      begin
        ClosePos := FindSubFrom(ASrc, '}}', I + 2);
        if ClosePos > I + 2 then
        begin
          Key := Trim(Copy(ASrc, I + 2, ClosePos - (I + 2)));
          if (Length(Key) > 4) and (Copy(Key, 0, 4) = '#if ') then
          begin
            Key := Trim(Copy(Key, 4, Length(Key) - 4));
            EndIfPos := FindSubFrom(ASrc, '{{/if}}', ClosePos + 2);
            if EndIfPos >= ClosePos + 2 then
            begin
              Inner := Copy(ASrc, ClosePos + 2, EndIfPos - (ClosePos + 2));
              if IsTruthy(Key) then
                SB.Append(RenderSlice(Inner));
              I := EndIfPos + 7;
              Continue;
            end;
          end;
          if FindVal(Key, Val) then
          begin
            if FEscapeHtml then SB.Append(HtmlEscape(Val))
            else SB.Append(Val);
          end;
          I := ClosePos + 2;
          Continue;
        end;
      end;
      SB.AppendByte(UInt8(ASrc[I]));
      Inc(I);
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function TTextTemplate.Render(): string;
begin
  Result := RenderSlice(FTemplate);
end;

function RenderTemplate(const ATemplate: string; AVars: TStringList;
  AEscapeHtml: Boolean = False): string;
var
  Tpl: TTextTemplate;
  I, EqPos: Int;
  Line, K, V: string;
begin
  Tpl := TTextTemplate.Create(ATemplate, AEscapeHtml);
  try
    if AVars <> nil then
      for I := 0 to AVars.Count - 1 do
      begin
        Line := AVars.Strings[I];
        EqPos := Pos('=', Line);
        if EqPos > 0 then
        begin
          K := Trim(Copy(Line, 0, EqPos));
          V := Copy(Line, EqPos + 1, Length(Line) - (EqPos + 1));
          Tpl.SetVar(K, V);
        end;
      end;
    Result := Tpl.Render();
  finally
    Tpl.Free();
  end;
end;

end.
