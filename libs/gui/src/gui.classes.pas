{
  GUI Classes - Object Pascal Event Types, TComponent Ownership & String Collection
  Uses [Weak] FOwner to prevent ARC cycles.
}
unit gui.classes;

interface

type
  TNotifyEvent = procedure(Sender: TObject) of object;
  TCloseQueryEvent = procedure(Sender: TObject; var CanClose: Boolean) of object;
  TMouseButton = (mbLeft, mbRight, mbMiddle);
  TShiftStateItem = (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
  TShiftState = set of TShiftStateItem;
  TMouseEvent = procedure(Sender: TObject; Button: TMouseButton;
    Shift: TShiftState; X, Y: Int32) of object;
  TMouseMoveEvent = procedure(Sender: TObject; Shift: TShiftState; X, Y: Int32) of object;
  TMouseWheelEvent = procedure(Sender: TObject; ADelta, AX, AY: Int32) of object;
  TKeyEvent = procedure(Sender: TObject; var Key: UInt16; Shift: TShiftState) of object;

  TComponent = class
  private
    [Weak] FOwner: TComponent;
    FComponents: array of TComponent;
    FName: string;
    FTag: Int64;
  protected
    procedure AddOwnedComponent(AComp: TComponent);
    procedure RemoveOwnedComponent(AComp: TComponent);
  public
    constructor Create(AOwner: TComponent); virtual;
    destructor Destroy; override;
    function ComponentCount(): Int32;
    function GetComponent(AIndex: Int32): TComponent;
    property Owner: TComponent read FOwner;
    property Name: string read FName write FName;
    property Tag: Int64 read FTag write FTag;
  end;

  TStringItems = class
  private
    FItems: array of string;
  public
    function Add(const S: string): Int32; virtual;
    procedure Clear; virtual;
    function Count(): Int32; virtual;
    function GetString(AIndex: Int32): string; virtual;
    procedure SetString(AIndex: Int32; const AValue: string); virtual;
    property Strings[AIndex: Int32]: string read GetString write SetString; default;
  end;

implementation

constructor TComponent.Create(AOwner: TComponent);
begin
  inherited Create();
  FOwner := AOwner;
  if AOwner <> nil then
    AOwner.AddOwnedComponent(Self);
end;

destructor TComponent.Destroy;
var
  I: Int;
begin
  if FOwner <> nil then
    FOwner.RemoveOwnedComponent(Self);
  for I := Length(FComponents) - 1 downto 0 do
    if FComponents[I] <> nil then
    begin
      FComponents[I].FOwner := nil;
      FComponents[I].Free();
    end;
  SetLength(FComponents, 0);
  inherited Destroy();
end;

procedure TComponent.AddOwnedComponent(AComp: TComponent);
var
  N: Int;
begin
  if AComp = nil then Exit;
  N := Length(FComponents);
  SetLength(FComponents, N + 1);
  FComponents[N] := AComp;
end;

procedure TComponent.RemoveOwnedComponent(AComp: TComponent);
var
  I, J, N: Int;
begin
  N := Length(FComponents);
  for I := 0 to N - 1 do
    if FComponents[I] = AComp then
    begin
      for J := I to N - 2 do
        FComponents[J] := FComponents[J + 1];
      SetLength(FComponents, N - 1);
      Exit;
    end;
end;

function TComponent.ComponentCount(): Int32;
begin
  Result := Int32(Length(FComponents));
end;

function TComponent.GetComponent(AIndex: Int32): TComponent;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FComponents)) then Exit(nil);
  Result := FComponents[AIndex];
end;

function TStringItems.Add(const S: string): Int32;
var
  N: Int;
begin
  N := Length(FItems);
  SetLength(FItems, N + 1);
  FItems[N] := S;
  Result := Int32(N);
end;

procedure TStringItems.Clear;
begin
  SetLength(FItems, 0);
end;

function TStringItems.Count(): Int32;
begin
  Result := Int32(Length(FItems));
end;

function TStringItems.GetString(AIndex: Int32): string;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FItems)) then Exit('');
  Result := FItems[AIndex];
end;

procedure TStringItems.SetString(AIndex: Int32; const AValue: string);
begin
  if (AIndex >= 0) and (Int(AIndex) < Length(FItems)) then
    FItems[AIndex] := AValue;
end;

end.
