unit ClassTypes;

interface

uses
  SysUtils, Classes;

type
  TColor = (clRed, clGreen);
  TBox<T> = class
  private
    FItems: array of T;
    FCount: Int32;
    procedure SetCount(AValue: Int32);
  protected
    procedure DoChange; virtual;
  public
    constructor Create;
    destructor Destroy; override;
    property Count: Int32 read FCount write SetCount;
  end;

  TPoint = record
    X, Y: Int32;
  end;

  PPoint = ^TPoint;

implementation

constructor TBox<T>.Create;
begin
  inherited Create();
  FCount := 0;
end;

destructor TBox<T>.Destroy;
begin
  inherited Destroy();
end;

procedure TBox<T>.SetCount(AValue: Int32);
begin
  if FCount <> AValue then
  begin
    FCount := AValue;
    DoChange();
  end;
end;

procedure TBox<T>.DoChange;
begin
end;

end.
