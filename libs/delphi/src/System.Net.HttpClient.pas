{
  Blaise Windows x64 SDK - System.Net.HttpClient
  Thin Delphi 10.4 facade over upstream Net.Http.Client (libstdlib.a).
}
unit System.Net.HttpClient;

interface

uses
  Net.Http.Client;

type
  THTTPClient = Net.Http.Client.THttpClient;
  THTTPResponse = Net.Http.Client.THttpClientResponse;

implementation

end.
