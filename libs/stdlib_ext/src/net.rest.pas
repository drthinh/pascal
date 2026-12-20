{
  Blaise Windows x64 SDK - Net.Rest
  Clean-room high-level REST/JSON client wrapping upstream Net.Http.Client
  and Json.Types / Json.Parser.
}
unit Net.Rest;

interface

uses
  SysUtils, StrUtils, Streams, Generics.Collections,
  Net.Http.Client, Json.Types, Json.Parser;

type
  TRestResponse = class
  private
    FStatusCode: Int32;
    FStatusText: string;
    FBody: string;
    FErrorMessage: string;
    FHeaders: TOrderedDictionary<string, string>;
    FJson: TJSONData;
    FJsonParsed: Boolean;
    function GetSuccess(): Boolean;
    function GetJson(): TJSONData;
  public
    constructor Create;
    destructor Destroy; override;

    procedure SetHeader(const AName, AValue: string);
    function Header(const AName: string): string;
    function HasHeader(const AName: string): Boolean;

    property StatusCode: Int32 read FStatusCode write FStatusCode;
    property StatusText: string read FStatusText write FStatusText;
    property Body: string read FBody write FBody;
    property ErrorMessage: string read FErrorMessage write FErrorMessage;
    property Success: Boolean read GetSuccess;
    property Json: TJSONData read GetJson;
  end;

  TRestClient = class
  private
    FHttp: THttpClient;
    FBaseUrl: string;
    FBearerToken: string;
    FUserAgent: string;
    FHeaders: TOrderedDictionary<string, string>;
    function GetConnectTimeoutMs(): Int64;
    procedure SetConnectTimeoutMs(AValue: Int64);
    function GetReadTimeoutMs(): Int64;
    procedure SetReadTimeoutMs(AValue: Int64);
    function GetInsecureSkipVerify(): Boolean;
    procedure SetInsecureSkipVerify(AValue: Boolean);
    function BuildRequestHeaders(const AContentType: string): TList<string>;
  public
    constructor Create;
    destructor Destroy; override;

    procedure SetHeader(const AName, AValue: string);
    function GetHeader(const AName: string): string;
    procedure ClearHeaders;
    function BuildUrl(const APath: string): string;

    function Request(const AMethod, APath: string; const ABody: string = '';
      const AContentType: string = ''): TRestResponse;
    function Get(const APath: string): TRestResponse;
    function Post(const APath, ABody: string;
      const AContentType: string = 'application/json'): TRestResponse;
    function Put(const APath, ABody: string;
      const AContentType: string = 'application/json'): TRestResponse;
    function Patch(const APath, ABody: string;
      const AContentType: string = 'application/json'): TRestResponse;
    function Delete(const APath: string): TRestResponse;
    function PostJson(const APath, AJsonBody: string): TRestResponse;
    function DownloadFile(const APath, ADestFile: string): Boolean;

    property BaseUrl: string read FBaseUrl write FBaseUrl;
    property BearerToken: string read FBearerToken write FBearerToken;
    property UserAgent: string read FUserAgent write FUserAgent;
    property ConnectTimeoutMs: Int64 read GetConnectTimeoutMs
    write SetConnectTimeoutMs;
    property ReadTimeoutMs: Int64 read GetReadTimeoutMs
    write SetReadTimeoutMs;
    property InsecureSkipVerify: Boolean read GetInsecureSkipVerify
    write SetInsecureSkipVerify;
  end;

implementation

function HasScheme(const AUrl: string): Boolean;
var
  Lower: string;
begin
  Lower := LowerCase(Trim(AUrl));
  Result := (Pos('http://', Lower) = 0) or (Pos('https://', Lower) = 0);
end;

{ ---- TRestResponse ---- }

constructor TRestResponse.Create;
begin
  inherited Create();
  FStatusCode := 0;
  FStatusText := '';
  FBody := '';
  FErrorMessage := '';
  FHeaders := TOrderedDictionary<string, string>.Create();
  FJson := nil;
  FJsonParsed := False;
end;

destructor TRestResponse.Destroy;
begin
  if FJson <> nil then
    FJson.Free();
  FHeaders.Free();
  inherited Destroy();
end;

function TRestResponse.GetSuccess(): Boolean;
begin
  Result := (FStatusCode >= 200) and (FStatusCode < 300);
end;

function TRestResponse.GetJson(): TJSONData;
var
  Parser: TJSONParser;
begin
  if not FJsonParsed then
  begin
    FJsonParsed := True;
    if Trim(FBody) <> '' then
    begin
      try
        Parser := TJSONParser.Create(FBody);
        try
          FJson := Parser.Parse();
        finally
          Parser.Free();
        end;
      except
        FJson := nil;
      end;
    end;
  end;
  Result := FJson;
end;

procedure TRestResponse.SetHeader(const AName, AValue: string);
var
  Key: string;
begin
  Key := LowerCase(Trim(AName));
  if FHeaders.ContainsKey(Key) then
    FHeaders.SetItem(Key, AValue)
  else
    FHeaders.Add(Key, AValue);
end;

function TRestResponse.Header(const AName: string): string;
var
  Key: string;
begin
  Key := LowerCase(Trim(AName));
  if FHeaders.ContainsKey(Key) then
    Result := FHeaders[Key]
  else
    Result := '';
end;

function TRestResponse.HasHeader(const AName: string): Boolean;
begin
  Result := FHeaders.ContainsKey(LowerCase(Trim(AName)));
end;

{ ---- TRestClient ---- }

constructor TRestClient.Create;
begin
  inherited Create();
  FHttp := THttpClient.Create();
  FBaseUrl := '';
  FBearerToken := '';
  FUserAgent := 'BlaiseRestClient/1.0';
  FHeaders := TOrderedDictionary<string, string>.Create();
end;

destructor TRestClient.Destroy;
begin
  FHeaders.Free();
  FHttp.Free();
  inherited Destroy();
end;

function TRestClient.GetConnectTimeoutMs(): Int64;
begin
  Result := FHttp.ConnectTimeoutMs;
end;

procedure TRestClient.SetConnectTimeoutMs(AValue: Int64);
begin
  FHttp.ConnectTimeoutMs := AValue;
end;

function TRestClient.GetReadTimeoutMs(): Int64;
begin
  Result := FHttp.ReadTimeoutMs;
end;

procedure TRestClient.SetReadTimeoutMs(AValue: Int64);
begin
  FHttp.ReadTimeoutMs := AValue;
end;

function TRestClient.GetInsecureSkipVerify(): Boolean;
begin
  Result := FHttp.InsecureSkipVerify;
end;

procedure TRestClient.SetInsecureSkipVerify(AValue: Boolean);
begin
  FHttp.InsecureSkipVerify := AValue;
end;

procedure TRestClient.SetHeader(const AName, AValue: string);
var
  Key: string;
begin
  Key := Trim(AName);
  if FHeaders.ContainsKey(Key) then
    FHeaders.SetItem(Key, AValue)
  else
    FHeaders.Add(Key, AValue);
end;

function TRestClient.GetHeader(const AName: string): string;
var
  Key: string;
begin
  Key := Trim(AName);
  if FHeaders.ContainsKey(Key) then
    Result := FHeaders[Key]
  else
    Result := '';
end;

procedure TRestClient.ClearHeaders;
begin
  FHeaders.Free();
  FHeaders := TOrderedDictionary<string, string>.Create();
end;

function TRestClient.BuildUrl(const APath: string): string;
var
  Base: string;
  Path: string;
begin
  Path := Trim(APath);
  if HasScheme(Path) then
    Exit(Path);
  Base := Trim(FBaseUrl);
  if Base = '' then
    Exit(Path);
  if Path = '' then
    Exit(Base);
  while (Length(Base) > 0) and (Base[Length(Base) - 1] = '/') do
    Base := Copy(Base, 0, Length(Base) - 1);
  while (Length(Path) > 0) and (Path[0] = '/') do
    Path := Copy(Path, 1, Length(Path) - 1);
  if Path = '' then
    Result := Base
  else
    Result := Base + '/' + Path;
end;

function TRestClient.BuildRequestHeaders(const AContentType: string): TList<string>;
var
  HasAuth: Boolean;
  HasCT: Boolean;
  HasUA: Boolean;
  I: Int;
  K: string;
  LowerK: string;
begin
  Result := TList<string>.Create();
  HasAuth := False;
  HasCT := False;
  HasUA := False;
  for I := 0 to Int(FHeaders.Count) - 1 do
  begin
    K := FHeaders.GetKey(I);
    LowerK := LowerCase(K);
    if LowerK = 'authorization' then
      HasAuth := True
    else if LowerK = 'content-type' then
      HasCT := True
    else if LowerK = 'user-agent' then
      HasUA := True;
    Result.Add(K + ': ' + FHeaders[K]);
  end;
  if (not HasUA) and (FUserAgent <> '') then
    Result.Add('User-Agent: ' + FUserAgent);
  if (not HasAuth) and (FBearerToken <> '') then
    Result.Add('Authorization: Bearer ' + FBearerToken);
  if (not HasCT) and (AContentType <> '') then
    Result.Add('Content-Type: ' + AContentType);
end;

function TRestClient.Request(const AMethod, APath: string; const ABody: string;
  const AContentType: string): TRestResponse;
var
  FullUrl: string;
  ReqHeaders: TList<string>;
  HttpResp: THttpClientResponse;
  I: Int;
  HK: string;
begin
  Result := TRestResponse.Create();
  FullUrl := BuildUrl(APath);
  if FullUrl = '' then
  begin
    Result.ErrorMessage := 'Empty request URL';
    Exit;
  end;

  ReqHeaders := BuildRequestHeaders(AContentType);
  try
    try
      HttpResp := FHttp.Request(UpperCase(Trim(AMethod)), FullUrl, ReqHeaders,
        ABody);
      if HttpResp = nil then
      begin
        Result.ErrorMessage := 'HTTP request failed or timed out';
        Exit;
      end;
      try
        Result.StatusCode := Int32(HttpResp.Status);
        Result.StatusText := HttpResp.StatusText;
        Result.Body := HttpResp.Body;
        for I := 0 to Int(HttpResp.Headers.Count) - 1 do
        begin
          HK := HttpResp.Headers.GetKey(I);
          Result.SetHeader(HK, HttpResp.Headers[HK]);
        end;
      finally
        HttpResp.Free();
      end;
    except
      on E: Exception do
        Result.ErrorMessage := E.Message;
    end;
  finally
    ReqHeaders.Free();
  end;
end;

function TRestClient.Get(const APath: string): TRestResponse;
begin
  Result := Request('GET', APath, '', '');
end;

function TRestClient.Post(const APath, ABody: string;
  const AContentType: string): TRestResponse;
begin
  Result := Request('POST', APath, ABody, AContentType);
end;

function TRestClient.Put(const APath, ABody: string;
  const AContentType: string): TRestResponse;
begin
  Result := Request('PUT', APath, ABody, AContentType);
end;

function TRestClient.Patch(const APath, ABody: string;
  const AContentType: string): TRestResponse;
begin
  Result := Request('PATCH', APath, ABody, AContentType);
end;

function TRestClient.Delete(const APath: string): TRestResponse;
begin
  Result := Request('DELETE', APath, '', '');
end;

function TRestClient.PostJson(const APath, AJsonBody: string): TRestResponse;
begin
  Result := Post(APath, AJsonBody, 'application/json');
end;

function TRestClient.DownloadFile(const APath, ADestFile: string): Boolean;
var
  Resp: TRestResponse;
  FS: TFileOutputStream;
  BodyStr: string;
  Written: Int;
begin
  Result := False;
  if Trim(ADestFile) = '' then
    Exit;
  Resp := Get(APath);
  try
    if not Resp.Success then
      Exit;
    BodyStr := Resp.Body;
    try
      FS := TFileOutputStream.Create(ADestFile, fmCreate);
      try
        if Length(BodyStr) > 0 then
        begin
          Written := FS.Write(@BodyStr[0], Length(BodyStr));
          Result := Written = Length(BodyStr);
        end
        else
          Result := True;
      finally
        FS.Close();
        FS.Free();
      end;
    except
      Result := False;
    end;
  finally
    Resp.Free();
  end;
end;

end.
