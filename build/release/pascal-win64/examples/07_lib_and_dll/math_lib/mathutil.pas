unit mathutil;

interface

type
  TAccumulator = class
  private
    FTotal: Int64;
  public
    constructor Create(AInitial: Int64);
    procedure Add(ADelta: Int64);
    property Total: Int64 read FTotal;
  end;

function ClampInt(AVal, AMin, AMax: Int64): Int64;

implementation

constructor TAccumulator.Create(AInitial: Int64);
begin
  inherited Create();
  FTotal := AInitial;
end;

procedure TAccumulator.Add(ADelta: Int64);
begin
  FTotal := FTotal + ADelta;
end;

function ClampInt(AVal, AMin, AMax: Int64): Int64;
begin
  if AVal < AMin then Exit(AMin);
  if AVal > AMax then Exit(AMax);
  Result := AVal;
end;

end.
