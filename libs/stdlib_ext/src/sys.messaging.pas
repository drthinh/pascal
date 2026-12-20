{
  Blaise Windows x64 SDK - sys.messaging
  Clean-room lightweight publish/subscribe event bus for decoupled modules
  and multi-tab GUI applications.
}
unit sys.messaging;

interface

uses
  SysUtils, Generics.Collections;

type
  TBusMessage = class
  public
    constructor Create;
    destructor Destroy; override;
  end;

  TTextMessage = class (TBusMessage)
  private
    FText: string;
  public
    constructor Create(const AText: string);
    property Text: string read FText write FText;
  end;

  TIntMessage = class (TBusMessage)
  private
    FValue: Int64;
  public
    constructor Create(AValue: Int64);
    property Value: Int64 read FValue write FValue;
  end;

  TMessageCallback = procedure(const ATopic: string; AMessage: TBusMessage);

  TBusSub = record
    Id: Int32;
    Topic: string;
    Callback: TMessageCallback;
  end;

  TMessageBus = class
  private
    FSubs: array of TBusSub;
    FNextId: Int32;
  public
    constructor Create;
    destructor Destroy; override;

    function Subscribe(const ATopic: string;
      ACallback: TMessageCallback): Int32;
    function Unsubscribe(ASubId: Int32): Boolean;
    procedure Clear;
    function SubscriberCount(const ATopic: string = ''): Int32;
    procedure Publish(const ATopic: string; AMessage: TBusMessage);
    procedure PublishText(const ATopic, AText: string);
    procedure PublishInt(const ATopic: string; AValue: Int64);
  end;

function DefaultMessageBus(): TMessageBus;

implementation

var
  GDefaultBus: TMessageBus = nil;

function DefaultMessageBus(): TMessageBus;
begin
  if GDefaultBus = nil then
    GDefaultBus := TMessageBus.Create();
  Result := GDefaultBus;
end;

{ ---- TBusMessage ---- }

constructor TBusMessage.Create;
begin
  inherited Create();
end;

destructor TBusMessage.Destroy;
begin
  inherited Destroy();
end;

constructor TTextMessage.Create(const AText: string);
begin
  inherited Create();
  FText := AText;
end;

constructor TIntMessage.Create(AValue: Int64);
begin
  inherited Create();
  FValue := AValue;
end;

{ ---- TMessageBus ---- }

constructor TMessageBus.Create;
begin
  inherited Create();
  SetLength(FSubs, 0);
  FNextId := 1;
end;

destructor TMessageBus.Destroy;
begin
  SetLength(FSubs, 0);
  inherited Destroy();
end;

function TMessageBus.Subscribe(const ATopic: string;
  ACallback: TMessageCallback): Int32;
var
  Idx: Int;
begin
  if ACallback = nil then
    Exit(-1);
  Idx := Length(FSubs);
  SetLength(FSubs, Idx + 1);
  FSubs[Idx].Id := FNextId;
  Inc(FNextId);
  FSubs[Idx].Topic := LowerCase(Trim(ATopic));
  FSubs[Idx].Callback := ACallback;
  Result := FSubs[Idx].Id;
end;

function TMessageBus.Unsubscribe(ASubId: Int32): Boolean;
var
  I: Int;
  J: Int;
begin
  for I := 0 to Length(FSubs) - 1 do
  begin
    if FSubs[I].Id = ASubId then
    begin
      for J := I to Length(FSubs) - 2 do
        FSubs[J] := FSubs[J + 1];
      SetLength(FSubs, Length(FSubs) - 1);
      Exit(True);
    end;
  end;
  Result := False;
end;

procedure TMessageBus.Clear;
begin
  SetLength(FSubs, 0);
end;

function TMessageBus.SubscriberCount(const ATopic: string): Int32;
var
  Key: string;
  I: Int;
begin
  Key := LowerCase(Trim(ATopic));
  if Key = '' then
    Exit(Int32(Length(FSubs)));
  Result := 0;
  for I := 0 to Length(FSubs) - 1 do
    if FSubs[I].Topic = Key then
      Inc(Result);
end;

procedure TMessageBus.Publish(const ATopic: string; AMessage: TBusMessage);
var
  Key: string;
  Snapshot: array of TBusSub;
  I: Int;
  Cb: TMessageCallback;
begin
  Key := LowerCase(Trim(ATopic));
  SetLength(Snapshot, Length(FSubs));
  for I := 0 to Length(FSubs) - 1 do
    Snapshot[I] := FSubs[I];
  for I := 0 to Length(Snapshot) - 1 do
  begin
    if (Snapshot[I].Topic = Key) or (Snapshot[I].Topic = '*') then
    begin
      Cb := Snapshot[I].Callback;
      if Cb <> nil then
        Cb(ATopic, AMessage);
    end;
  end;
end;

procedure TMessageBus.PublishText(const ATopic, AText: string);
var
  Msg: TTextMessage;
begin
  Msg := TTextMessage.Create(AText);
  try
    Publish(ATopic, Msg);
  finally
    Msg.Free();
  end;
end;

procedure TMessageBus.PublishInt(const ATopic: string; AValue: Int64);
var
  Msg: TIntMessage;
begin
  Msg := TIntMessage.Create(AValue);
  try
    Publish(ATopic, Msg);
  finally
    Msg.Free();
  end;
end;

end.
