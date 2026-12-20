{
  Blaise Windows x64 SDK - System.Messaging
  Thin Delphi 10.4 facade over native sys.messaging (libstdlib.a).
}
unit System.Messaging;

interface

uses
  sys.messaging;

type
  TMessage = sys.messaging.TBusMessage;
  TStringMessage = sys.messaging.TTextMessage;
  TMessageListener = sys.messaging.TMessageCallback;
  TMessageManager = sys.messaging.TMessageBus;

function DefaultMessageManager(): TMessageManager;

implementation

function DefaultMessageManager(): TMessageManager;
begin
  Result := sys.messaging.DefaultMessageBus();
end;

end.
