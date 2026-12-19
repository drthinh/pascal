{
  GUI ActnList - Object Pascal TAction & TActionList
}
unit gui.actnlist;

interface

uses
  gui.classes;

type
  TActionList = class;

  TAction = class(TComponent)
  private
    FCaption: string;
    FHint: string;
    FEnabled: Boolean;
    FChecked: Boolean;
    [Weak] FActionList: TActionList;
    FOnExecute: TNotifyEvent;
    FOnUpdate: TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Execute; virtual;
    procedure Update; virtual;
    property Caption: string read FCaption write FCaption;
    property Hint: string read FHint write FHint;
    property Enabled: Boolean read FEnabled write FEnabled;
    property Checked: Boolean read FChecked write FChecked;
    property ActionList: TActionList read FActionList write FActionList;
    property OnExecute: TNotifyEvent read FOnExecute write FOnExecute;
    property OnUpdate: TNotifyEvent read FOnUpdate write FOnUpdate;
  end;

  TActionList = class(TComponent)
  private
    FActions: array of TAction;
  public
    destructor Destroy; override;
    function AddAction(const ACaption: string): TAction;
    function ActionCount(): Int32;
    function GetAction(AIndex: Int32): TAction;
    function ExecuteAction(AIndex: Int32): Boolean;
    procedure UpdateAll;
  end;

implementation

{ TAction }

constructor TAction.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEnabled := True;
  FChecked := False;
  FActionList := nil;
end;

procedure TAction.Execute;
var
  Ev: TNotifyEvent;
begin
  if not FEnabled then Exit;
  Ev := FOnExecute;
  if Assigned(Ev) then Ev(Self);
end;

procedure TAction.Update;
var
  Ev: TNotifyEvent;
begin
  Ev := FOnUpdate;
  if Assigned(Ev) then Ev(Self);
end;

{ TActionList }

destructor TActionList.Destroy;
begin
  SetLength(FActions, 0);
  inherited Destroy();
end;

function TActionList.AddAction(const ACaption: string): TAction;
var
  N: Int;
begin
  Result := TAction.Create(Self);
  Result.Caption := ACaption;
  Result.ActionList := Self;
  N := Length(FActions);
  SetLength(FActions, N + 1);
  FActions[N] := Result;
end;

function TActionList.ActionCount(): Int32;
begin
  Result := Int32(Length(FActions));
end;

function TActionList.GetAction(AIndex: Int32): TAction;
begin
  if (AIndex < 0) or (Int(AIndex) >= Length(FActions)) then Exit(nil);
  Result := FActions[AIndex];
end;

function TActionList.ExecuteAction(AIndex: Int32): Boolean;
var
  Act: TAction;
begin
  Act := GetAction(AIndex);
  if Act = nil then Exit(False);
  Act.Execute();
  Result := True;
end;

procedure TActionList.UpdateAll;
var
  I: Int;
begin
  for I := 0 to Length(FActions) - 1 do
    if FActions[I] <> nil then
      FActions[I].Update();
end;

end.
