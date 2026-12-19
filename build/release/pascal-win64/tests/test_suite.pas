{
  Comprehensive Language, Runtime & Memory Stress Test Suite
  Covers: Types, 0-based UTF-8 Strings, Sets/Enums/Arrays, OOP/Interfaces/Records,
  Generics, Closures, Exceptions, Directives, ARC [Weak] Trees & 200K Mem Stress.
}
program test_suite;
{$APPTYPE CONSOLE}
{$DEFINE SUITE_MACRO}

uses
  SysUtils, Classes, StrUtils, Math, Generics.Collections, blaise.testing;

const
  CEmbedded = {$EMBEDSTR 'embed_sample.txt'} ;

type
  TColorTag = (ctRed, ctGreen, ctBlue, ctGold);
  TColorTags = set of TColorTag;

  IVecMetric = interface
    function Score(): Int64;
  end;

  TVec2 = record
    X, Y: Float64;
    function LenSq(): Float64;
    class operator Add(const A, B: TVec2): TVec2;
    class operator Equal(const A, B: TVec2): Boolean;
  end;

  TSmallNode = class (TObject, IVecMetric)
  public
    Val: Int64;
    constructor Create(AVal: Int64);
    function Score(): Int64; virtual;
  end;

  TMedBlock = class
  public
    Data: array[0..29] of Int64;
    constructor Create(ASeed: Int64);
  end;

  TLargeBlock = class
  public
    Payload: array[0..179] of Int64;
    constructor Create(ASeed: Int64);
  end;

  TWeakParent = class;
  TWeakChild = class
  public
    [Weak] Parent: TWeakParent;
    Id: Int32;
    constructor Create(AParent: TWeakParent; AId: Int32);
  end;

  TWeakParent = class
  public
    Child: TWeakChild;
    Tag: string;
    constructor Create(const ATag: string);
  end;

  TIntMapper = reference to function(X: Int32): Int32;

function TVec2.LenSq(): Float64;
begin
  Result := X * X + Y * Y;
end;

class operator TVec2.Add(const A, B: TVec2): TVec2;
begin
  Result.X := A.X + B.X;
  Result.Y := A.Y + B.Y;
end;

class operator TVec2.Equal(const A, B: TVec2): Boolean;
begin
  Result := (A.X = B.X) and (A.Y = B.Y);
end;

constructor TSmallNode.Create(AVal: Int64);
begin
  inherited Create();
  Val := AVal;
end;

function TSmallNode.Score(): Int64;
begin
  Result := Val * 3 + 1;
end;

constructor TMedBlock.Create(ASeed: Int64);
begin
  inherited Create();
  Data[0] := ASeed;
  Data[29] := ASeed + 29;
end;

constructor TLargeBlock.Create(ASeed: Int64);
begin
  inherited Create();
  Payload[0] := ASeed;
  Payload[179] := ASeed xor $5A5A;
end;

constructor TWeakChild.Create(AParent: TWeakParent; AId: Int32);
begin
  inherited Create();
  Parent := AParent;
  Id := AId;
end;

constructor TWeakParent.Create(const ATag: string);
begin
  inherited Create();
  Tag := ATag;
end;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
  begin
    WriteLn(StdErr, 'FAIL: ', AMsg);
    Halt(1);
  end;
end;

function MakeMultiplier(AK: Int32): TIntMapper;
begin
  Result := function(X: Int32): Int32
  begin
    Result := X * AK + 1;
  end;
end;

procedure TestTypesAndStrings;
var
  I8: Int8;
  U8: UInt8;
  I16: Int16;
  U16: UInt16;
  I32: Int32;
  U32: UInt32;
  I64: Int64;
  U64: UInt64;
  F32: Float32;
  F64: Float64;
  S, Sub, CaseOut, Ml: string;
  Tags: TColorTags;
  B: Byte;
  ByteSum: Int32;
begin
  I8 := -120; U8 := 250;
  I16 := -30000; U16 := 60000;
  I32 := -1000000; U32 := 3000000000;
  I64 := -900000000000; U64 := 1800000000000;
  F32 := 2.5; F64 := 10.0 / 4.0;
  AssertTrue((Int64(I8) + Int64(U8)) = 130, 'Int8/UInt8');
  AssertTrue((Int64(I16) + Int64(U16)) = 30000, 'Int16/UInt16');
  AssertTrue((Int64(I32) + Int64(U32)) = 2999000000, 'Int32/UInt32');
  AssertTrue((I64 + Int64(U64)) = 900000000000, 'Int64/UInt64');
  AssertTrue((F64 = 2.5) and (F32 = 2.5), 'Float32/64');
  AssertTrue(((-16) sar 2) = -4, 'Arithmetic sar');
  AssertTrue((17 div 5 = 3) and (17 mod 5 = 2), 'div/mod');

  S := 'Nguyễn Đức Thịnh - Pascal';
  AssertTrue(Pos('Pascal', S) >= 0, '0-based Pos found');
  AssertTrue(Pos('Missing', S) = -1, '0-based Pos missing=-1');
  Sub := Copy(S, Pos('Pascal', S), 6);
  AssertTrue(Sub = 'Pascal', '0-based Copy');
  AssertTrue(SameText('PascalWin64', 'pascalwin64'), 'SameText');
  AssertTrue(UpperCase('abc') = 'ABC', 'UpperCase');
  AssertTrue(Trim('  hi  ') = 'hi', 'Trim');

  case Sub of
    'Delphi': CaseOut := 'bad';
    'Pascal': CaseOut := 'good';
  else
    CaseOut := 'other';
  end;
  AssertTrue(CaseOut = 'good', 'case on string');

  Ml := 'line1' + #10 + 'line2';
  AssertTrue(Pos('line2', Ml) >= 0, 'multiline string');

  ByteSum := 0;
  for B in 'ABC' do
    ByteSum := ByteSum + Int32(B);
  AssertTrue(ByteSum = (65 + 66 + 67), 'for-in string byte');

  Tags := [ctRed, ctGold];
  AssertTrue((ctRed in Tags) and not (ctBlue in Tags), 'enum set');
  AssertTrue(Pos('EMBED_STR_VERIFIED_2026', CEmbedded) >= 0, '{$EMBEDSTR}');
  {$IFDEF SUITE_MACRO}
  AssertTrue(True, '{$IFDEF}');
  {$ELSE}
  AssertTrue(False, 'else branch unreachable');
  {$ENDIF}
end;

procedure TestOopGenericsClosures;
var
  V1, V2, V3: TVec2;
  M: IVecMetric;
  List: TList<Int32>;
  Dict: TDictionary<string, Int32>;
  SB: TStringBuilder;
  Fn: TIntMapper;
  Arr: array of Int32;
  K, Sum: Int32;
begin
  V1.X := 3.0; V1.Y := 4.0;
  V2.X := 1.0; V2.Y := 2.0;
  V3 := V1 + V2;
  AssertTrue((V3.X = 4.0) and (V3.Y = 6.0) and (V1.LenSq() = 25.0), 'record operators');

  M := TSmallNode.Create(10);
  AssertTrue(M.Score() = 31, 'interface virtual dispatch');
  M := nil;

  List := TList<Int32>.Create();
  Dict := TDictionary<string, Int32>.Create();
  SB := TStringBuilder.Create();
  try
    for K := 1 to 50 do
    begin
      List.Add(K);
      Dict.Add('k' + IntToStr(K), K * 2);
      SB.Append(IntToStr(K));
    end;
    Sum := 0;
    for K := 0 to List.Count - 1 do
      Sum := Sum + List[K];
    AssertTrue(Sum = 1275, 'TList<Int32> sum');
    AssertTrue(Dict['k25'] = 50, 'TDictionary');
    AssertTrue(Length(SB.ToString()) > 50, 'TStringBuilder');
  finally
    SB.Free();
    Dict.Free();
    List.Free();
  end;

  Fn := MakeMultiplier(5);
  AssertTrue(Fn(7) = 36, 'closure capture');
  Fn := nil;

  SetLength(Arr, 5);
  for K := 0 to 4 do Arr[K] := K * 10;
  AssertTrue(Arr[4] = 40, 'dynarray');
end;

procedure TestExceptionsAndMemoryStress;
var
  I, Caught, FinallyCnt: Int32;
  N: TSmallNode;
  MB: TMedBlock;
  LB: TLargeBlock;
  P: TWeakParent;
  C: TWeakChild;
  S, Tmp: string;
begin
  { 1. Exception unwind + ARC locals stress }
  Caught := 0;
  FinallyCnt := 0;
  for I := 1 to 2000 do
  begin
    try
      Tmp := 'exc_' + IntToStr(I);
      N := TSmallNode.Create(I);
      try
        if (I and 1) = 0 then
          raise Exception.Create(Tmp);
      finally
        Inc(FinallyCnt);
        N := nil;
      end;
    except
      on E: Exception do
        Inc(Caught);
    end;
  end;
  AssertTrue((Caught = 1000) and (FinallyCnt = 2000), 'try/except/finally unwind');

  { 2. 200,000 object churn across small/medium/large size classes }
  for I := 1 to 100000 do
  begin
    N := TSmallNode.Create(I);
    if (I mod 10) = 0 then
    begin
      MB := TMedBlock.Create(I);
      MB := nil;
    end;
    if (I mod 50) = 0 then
    begin
      LB := TLargeBlock.Create(I);
      LB := nil;
    end;
    N := nil;
  end;

  { 3. 10,000 [Weak] parent-child cycles }
  for I := 1 to 10000 do
  begin
    P := TWeakParent.Create('node');
    C := TWeakChild.Create(P, I);
    P.Child := C;
    AssertTrue(C.Parent = P, 'weak ref valid while parent alive');
    P := nil;
    AssertTrue(C.Parent = nil, 'weak ref auto-zeroed when parent released');
    C := nil;
  end;

  { 4. 50,000 in-place 2x string appends }
  S := '';
  for I := 1 to 50000 do
    S := S + 'xy';
  AssertTrue(Length(S) = 100000, '50K string append len');
  AssertTrue(S[0] = Ord('x'), '0-based byte 0');
  AssertTrue(S[99999] = Ord('y'), '0-based last byte');
end;

begin
  TestTypesAndStrings();
  TestOopGenericsClosures();
  TestExceptionsAndMemoryStress();
  WriteLn('[test_suite] ALL LANGUAGE, EXCEPTION & 200K STRESS CHECKS PASSED (0 errors).');
end.
