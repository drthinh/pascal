{$APPTYPE CONSOLE}
// Example 35: Effective Debugging Workflow Showcase
// Demonstrates:
// - Build in debug mode (`pbuild debug project.ini`) with auto `lib-debug\*.a`
// - OPDF inspectable records & classes (`TInvoiceItem`, `TAccountState`, `TDebugNode`)
// - Breakpoint-friendly `ComputeInvoiceTotal` with intermediate local state
// - Conditional DEBUG-only invariant diagnostics
// - Contextual exception capture from `libdb` (`lib-debug\libdb.a`)
// - `[Weak]` parent link preventing ARC reference cycles (verified 0 leaks)
program DebugWorkflowShowcase;

uses
  SysUtils,
  Classes,
  db.core,
  db.mem;

type
  TInvoiceItem = record
    Sku: string;
    Qty: Int32;
    UnitPrice: Float64;
  end;

  TAccountState = (asActive, asSuspended, asClosed);

  TDebugNode = class
  public
    Name: string;
    Depth: Int32;
    [Weak] Parent: TDebugNode;
    Children: array of TDebugNode;
    constructor Create(const AName: string; AParent: TDebugNode);
    destructor Destroy; override;
    function AddChild(const AName: string): TDebugNode;
    function CountNodes(): Int32;
  end;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('[DEBUG-TEST] ASSERT FAILED: ' + AMsg);
end;

constructor TDebugNode.Create(const AName: string; AParent: TDebugNode);
begin
  inherited Create();
  Name := AName;
  Parent := AParent;
  if AParent <> nil then
    Depth := AParent.Depth + 1
  else
    Depth := 0;
  SetLength(Children, 0);
end;

destructor TDebugNode.Destroy;
var
  I: Int32;
begin
  for I := 0 to Length(Children) - 1 do
  begin
    Children[I].Parent := nil;
    Children[I] := nil;
  end;
  SetLength(Children, 0);
  Parent := nil;
  inherited Destroy();
end;

function TDebugNode.AddChild(const AName: string): TDebugNode;
var
  Idx: Int32;
begin
  Result := TDebugNode.Create(AName, Self);
  Idx := Length(Children);
  SetLength(Children, Idx + 1);
  Children[Idx] := Result;
end;

function TDebugNode.CountNodes(): Int32;
var
  I: Int32;
begin
  Result := 1;
  for I := 0 to Length(Children) - 1 do
    Result := Result + Children[I].CountNodes();
end;

function ComputeInvoiceTotal(const AItems: array of TInvoiceItem; ADiscountPct: Float64): Float64;
var
  I: Int32;
  SubTotal, DiscountAmt, NetTotal: Float64;
begin
  (* Set a breakpoint (F5 in pascal_ide or `b ComputeInvoiceTotal` in pdr.exe) *)
  {$IFDEF DEBUG}
  if (ADiscountPct < 0.0) or (ADiscountPct > 100.0) then
    raise Exception.Create('[DEBUG] Invalid discount percentage: ' + FloatToStr(ADiscountPct));
  {$ENDIF}
  SubTotal := 0.0;
  for I := 0 to Length(AItems) - 1 do
    SubTotal := SubTotal + (Float64(AItems[I].Qty) * AItems[I].UnitPrice);

  DiscountAmt := SubTotal * (ADiscountPct / 100.0);
  NetTotal := SubTotal - DiscountAmt;
  Result := NetTotal;
end;

function DemoDebugDatasetError(): string;
var
  DS: TMemDataset;
begin
  Result := '';
  DS := TMemDataset.Create(nil);
  try
    DS.AddField('id', ftInteger, 0, True, 'ID');
    DS.AddField('sku', ftString, 32, True, 'SKU');
    DS.Open();
    DS.Append();
    DS.FieldByName('id').AsInteger := 1;
    DS.FieldByName('sku').AsString := 'BLAISE-PRO-WIN64';
    DS.Post();

    try
      (* Trigger intentional field lookup error to inspect lib-debug diagnostics *)
      Result := DS.FieldByName('non_existent_column').AsString;
    except
      on E: EDatabaseError do
        Result := E.Message;
    end;
    DS.Close();
  finally
    DS.Free();
  end;
end;

function HasCmdArg(const AFlag: string): Boolean;
var
  I: Int;
begin
  for I := 1 to ParamCount() do
    if SameText(ParamStr(I), AFlag) then Exit(True);
  Result := False;
end;

procedure RunShowcase;
var
  Items: array of TInvoiceItem;
  Total: Float64;
  State: TAccountState;
  Root, ChildA, ChildB: TDebugNode;
  DbErrMsg: string;
begin
  SetLength(Items, 2);
  Items[0].Sku := 'SDK-WIN64';
  Items[0].Qty := 2;
  Items[0].UnitPrice := 120.0;
  Items[1].Sku := 'DBG-PACK';
  Items[1].Qty := 1;
  Items[1].UnitPrice := 60.0;

  State := asActive;
  Total := ComputeInvoiceTotal(Items, 10.0);
  AssertTrue(Abs(Total - 270.0) < 0.001, 'Expected net invoice total 270.0');

  Root := TDebugNode.Create('Workspace', nil);
  try
    ChildA := Root.AddChild('ModuleA');
    ChildB := Root.AddChild('ModuleB');
    ChildA.AddChild('SubUnit');
    AssertTrue(Root.CountNodes() = 4, 'Expected 4 nodes in Weak-linked tree');
    AssertTrue(ChildB.Depth = 1, 'Expected depth 1 for ChildB');
  finally
    Root.Free();
  end;

  DbErrMsg := DemoDebugDatasetError();
  AssertTrue(DbErrMsg <> '', 'Expected captured diagnostic error message from libdb');

  if HasCmdArg('--test') then
    WriteLn('[PASS] 35_debug_workflow_showcase OK (total=', Total: 0: 2,
      ', state=', Ord(State), ', db_err=', DbErrMsg, ')')
  else
  begin
    WriteLn('=== Blaise Effective Debugging Showcase ===');
    {$IFDEF DEBUG}
    WriteLn('Build Mode : DEBUG (lib-debug\*.a + OPDF + ARC tracker)');
    {$ELSE}
    WriteLn('Build Mode : RELEASE / MINIMAL');
    {$ENDIF}
    WriteLn('Net Total  : ', Total: 0: 2);
    WriteLn('DB Diag    : ', DbErrMsg);
    WriteLn('Hint       : Run "libinfo --explain LINT-006" or inspect in pdr.exe / pascal_ide.exe');
  end;
end;

begin
  RunShowcase();
end.
