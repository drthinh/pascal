{
  High-Precision Win64 Performance Benchmark Suite
  Measures compiler codegen (-O0..-Oz) & deep runtime optimizations using QPC.
}
program bench_suite;
{$APPTYPE CONSOLE}

uses
  SysUtils, Compression.Checksums;

type
  PUInt8 = ^UInt8;

function QueryPerformanceCounter(ACount: Pointer): Int32; cdecl;
  external 'kernel32' name 'QueryPerformanceCounter';
function QueryPerformanceFrequency(AFreq: Pointer): Int32; cdecl;
  external 'kernel32' name 'QueryPerformanceFrequency';

var
  GFreq: Int64;

function NowUs(): Int64;
var
  C: Int64;
begin
  QueryPerformanceCounter(@C);
  Result := (C * 1000000) div GFreq;
end;

function Fib(N: Int32): Int64;
begin
  if N <= 1 then Exit(N);
  Result := Fib(N - 1) + Fib(N - 2);
end;

function RunLoop50M(): UInt64;
var
  I: Int32;
  Acc: UInt64;
begin
  Acc := 1;
  for I := 1 to 50000000 do
    Acc := (Acc + UInt64(I * 3)) xor (Acc shr 5);
  Result := Acc;
end;

function Make32MB(): string;
var
  I, Sz: Int;
  Seed: UInt32;
  P: PUInt8;
begin
  Sz := 32 * 1024 * 1024;
  SetLength(Result, Sz);
  Seed := 2026;
  P := PUInt8(PChar(Result));
  for I := 0 to Sz - 1 do
  begin
    if (I and 1023) = 0 then
      Seed := Seed * 1103515245 + 12345;
    PUInt8(Pointer(P) + I)^ := UInt8(65 + ((I shr 3) xor (Seed shr 16)) mod 26);
  end;
end;

function AdlerLoop(P: PUInt8; N: Int): UInt32;
var
  A, B: UInt32;
  I: Int;
begin
  A := 1;
  B := 0;
  for I := 0 to N - 1 do
  begin
    A := A + PUInt8(Pointer(P) + I)^;
    B := B + A;
  end;
  Result := A xor B;
end;

type
  TBufObj = class
  public
    V: Int64;
    constructor Create(AV: Int64);
  end;

constructor TBufObj.Create(AV: Int64);
begin
  inherited Create();
  V := AV;
end;

function FmtMs(AUs: Int64): string;
begin
  Result := IntToStr(AUs div 1000) + '.' + IntToStr((AUs mod 1000) div 100);
end;

var
  T0, T1: Int64;
  FibRes: Int64;
  LoopRes: UInt64;
  Buf, Dst, S: string;
  Adl, Crc: UInt32;
  R, I: Int32;
  Obj: TBufObj;
  Hit: Int64;
  BestFib, BestLoop, BestAdler, BestCrc, BestMove, BestObj, BestCat, BestSame: Int64;
begin
  QueryPerformanceFrequency(@GFreq);

  { 1. Recursion Fib(34) }
  BestFib := 1000000000;
  FibRes := 0;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    FibRes := Fib(34);
    T1 := NowUs() - T0;
    if T1 < BestFib then BestFib := T1;
  end;

  { 2. Tight 50M integer loop }
  BestLoop := 1000000000;
  LoopRes := 0;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    LoopRes := RunLoop50M();
    T1 := NowUs() - T0;
    if T1 < BestLoop then BestLoop := T1;
  end;

  { 3. 32 MB Byte Sum & CRC-32 & Move/FillByte 100 MB }
  Buf := Make32MB();
  SetLength(Dst, 10 * 1024 * 1024);

  BestAdler := 1000000000;
  Adl := 0;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    Adl := AdlerLoop(PUInt8(PChar(Buf)), Length(Buf));
    T1 := NowUs() - T0;
    if T1 < BestAdler then BestAdler := T1;
  end;

  BestCrc := 1000000000;
  Crc := 0;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    Crc := Crc32UpdateBuf(0, PChar(Buf), Length(Buf));
    T1 := NowUs() - T0;
    if T1 < BestCrc then BestCrc := T1;
  end;

  BestMove := 1000000000;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    for I := 1 to 10 do
    begin
      FillByte(PUInt8(PChar(Dst))^, 10 * 1024 * 1024, UInt8(I));
      Move(PUInt8(PChar(Buf))^, PUInt8(PChar(Dst))^, 10 * 1024 * 1024);
    end;
    T1 := NowUs() - T0;
    if T1 < BestMove then BestMove := T1;
  end;
  Buf := '';
  Dst := '';

  { 4. 200K Object churn (runtime.mem + lock-free runtime.weak) }
  BestObj := 1000000000;
  Hit := 0;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    for I := 1 to 200000 do
    begin
      Obj := TBufObj.Create(I);
      Hit := Hit + (Obj.V and 1);
      Obj := nil;
    end;
    T1 := NowUs() - T0;
    if T1 < BestObj then BestObj := T1;
  end;

  { 5. 50K String append (2x growth) & 500K SameText }
  BestCat := 1000000000;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    S := '';
    for I := 1 to 50000 do
      S := S + 'abc';
    T1 := NowUs() - T0;
    if T1 < BestCat then BestCat := T1;
  end;

  BestSame := 1000000000;
  for R := 1 to 3 do
  begin
    T0 := NowUs();
    for I := 1 to 500000 do
      if SameText('PascalWin64SDK', 'pascalwin64sdk') then
        Inc(Hit);
    T1 := NowUs() - T0;
    if T1 < BestSame then BestSame := T1;
  end;
  S := '';

  WriteLn('CHECKSUMS: Fib34=', FibRes, ' Loop=', LoopRes, ' Adler=', Adl,
    ' Crc32=', Crc, ' Hit=', Hit);
  WriteLn('TIMINGS_MS: Fib34=', FmtMs(BestFib),
    ' Loop50M=', FmtMs(BestLoop),
    ' Adler32M=', FmtMs(BestAdler),
    ' Crc32M=', FmtMs(BestCrc),
    ' Mem100M=', FmtMs(BestMove),
    ' Obj200K=', FmtMs(BestObj),
    ' StrCat50K=', FmtMs(BestCat),
    ' SameText500K=', FmtMs(BestSame));
end.
