{
  PDR Debugger - Lightweight x86-64 Disassembler for Blaise Binaries

  Decodes common x86-64 instructions (REX, ModR/M, SIB, RIP-relative,
  push/pop/mov/lea/add/sub/xor/cmp/test/jmp/jcc/call/ret/nop/int3/shift)
  returning a human-readable mnemonic string and exact instruction length.
}
unit pdr_disasm_x64;

interface

uses
  SysUtils;

type
  TDisasmInstruction = record
    Address: UInt64;
    Mnemonic: string;
    RawHex: string;
    ByteLen: Int32;
  end;
  TDisasmArray = array of TDisasmInstruction;

function DisassembleX64One(const ABytes: array of UInt8; AOffset, AMaxLen: Int32;
  AAddr: UInt64): TDisasmInstruction;
function DisassembleX64Buffer(const ABytes: array of UInt8; ALen: Int32;
  ABaseAddr: UInt64): TDisasmArray;

implementation

const
  REG64: array[0..15] of string = (
    'rax', 'rcx', 'rdx', 'rbx', 'rsp', 'rbp', 'rsi', 'rdi',
    'r8', 'r9', 'r10', 'r11', 'r12', 'r13', 'r14', 'r15'
  );
  REG32: array[0..15] of string = (
    'eax', 'ecx', 'edx', 'ebx', 'esp', 'ebp', 'esi', 'edi',
    'r8d', 'r9d', 'r10d', 'r11d', 'r12d', 'r13d', 'r14d', 'r15d'
  );
  REG8: array[0..15] of string = (
    'al', 'cl', 'dl', 'bl', 'spl', 'bpl', 'sil', 'dil',
    'r8b', 'r9b', 'r10b', 'r11b', 'r12b', 'r13b', 'r14b', 'r15b'
  );
  CC_NAME: array[0..15] of string = (
    'o', 'no', 'b', 'ae', 'e', 'ne', 'be', 'a',
    's', 'ns', 'p', 'np', 'l', 'ge', 'le', 'g'
  );
  ALU_GRP1: array[0..7] of string = (
    'add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', 'cmp'
  );
  SHIFT_GRP2: array[0..7] of string = (
    'rol', 'ror', 'rcl', 'rcr', 'shl', 'shr', 'sal', 'sar'
  );

function RegName(AIdx: Int32; AIs64, AIs8: Boolean): string;
var
  I: Int32;
begin
  I := AIdx and 15;
  if AIs8 then Result := REG8[I]
  else if AIs64 then Result := REG64[I]
  else Result := REG32[I];
end;

function ReadS8(const B: array of UInt8; P: Int32): Int8;
begin
  Result := Int8(B[P]);
end;

function ReadS32(const B: array of UInt8; P: Int32): Int32;
var
  U: UInt32;
begin
  U := UInt32(B[P]) or (UInt32(B[P + 1]) shl 8) or
       (UInt32(B[P + 2]) shl 16) or (UInt32(B[P + 3]) shl 24);
  Result := Int32(U);
end;

function ReadU64At(const B: array of UInt8; P: Int32): UInt64;
begin
  Result := UInt64(B[P]) or (UInt64(B[P + 1]) shl 8) or
            (UInt64(B[P + 2]) shl 16) or (UInt64(B[P + 3]) shl 24) or
            (UInt64(B[P + 4]) shl 32) or (UInt64(B[P + 5]) shl 40) or
            (UInt64(B[P + 6]) shl 48) or (UInt64(B[P + 7]) shl 56);
end;

function HexU64(V: UInt64): string;
begin
  Result := '0x' + LowerCase(IntToHex(Int64(V), 1));
end;

function HexS32(V: Int32): string;
begin
  if V < 0 then
    Result := '-0x' + LowerCase(IntToHex(-Int64(V), 1))
  else
    Result := '0x' + LowerCase(IntToHex(Int64(V), 1));
end;

function FormatModRM(const B: array of UInt8; var P: Int32; AEnd: Int32;
  ARexB, ARexX, AIs64, AIs8: Boolean; out ARegField: Int32; AInstrAddr: UInt64): string;
var
  ModRM, ModBits, RmBits, Sib, Scale, IdxBits, BaseBits: Int32;
  Disp32: Int32;
  Disp8: Int8;
  Mem: string;
begin
  if P >= AEnd then
  begin
    ARegField := 0;
    Exit('?');
  end;
  ModRM := B[P];
  Inc(P);
  ModBits := (ModRM shr 6) and 3;
  ARegField := (ModRM shr 3) and 7;
  RmBits := ModRM and 7;
  if ARexB then RmBits := RmBits or 8;

  if ModBits = 3 then
  begin
    Result := RegName(RmBits, AIs64, AIs8);
    Exit;
  end;

  Mem := '';
  if (RmBits and 7) = 4 then
  begin
    if P >= AEnd then Exit('[?]');
    Sib := B[P];
    Inc(P);
    Scale := 1 shl ((Sib shr 6) and 3);
    IdxBits := (Sib shr 3) and 7;
    if ARexX then IdxBits := IdxBits or 8;
    BaseBits := Sib and 7;
    if ARexB then BaseBits := BaseBits or 8;

    if (BaseBits and 7) <> 5 then Mem := REG64[BaseBits]
    else if ModBits = 0 then
    begin
      if P + 4 <= AEnd then
      begin
        Disp32 := ReadS32(B, P);
        Inc(P, 4);
        Mem := HexS32(Disp32);
      end;
    end
    else
      Mem := REG64[BaseBits];

    if IdxBits <> 4 then
    begin
      if Mem <> '' then Mem := Mem + '+';
      Mem := Mem + REG64[IdxBits];
      if Scale > 1 then Mem := Mem + '*' + IntToStr(Scale);
    end;
  end
  else if (ModBits = 0) and ((RmBits and 7) = 5) then
  begin
    if P + 4 <= AEnd then
    begin
      Disp32 := ReadS32(B, P);
      Inc(P, 4);
      Mem := 'rip' + HexS32(Disp32);
      if AInstrAddr <> 0 then
        Mem := Mem + ' {' + HexU64(UInt64(Int64(AInstrAddr) + Disp32)) + '}';
    end
    else
      Mem := 'rip+?';
  end
  else
    Mem := REG64[RmBits];

  if ModBits = 1 then
  begin
    if P < AEnd then
    begin
      Disp8 := ReadS8(B, P);
      Inc(P);
      if Disp8 > 0 then Mem := Mem + '+' + HexS32(Disp8)
      else if Disp8 < 0 then Mem := Mem + HexS32(Disp8);
    end;
  end
  else if ModBits = 2 then
  begin
    if P + 4 <= AEnd then
    begin
      Disp32 := ReadS32(B, P);
      Inc(P, 4);
      if Disp32 > 0 then Mem := Mem + '+' + HexS32(Disp32)
      else if Disp32 < 0 then Mem := Mem + HexS32(Disp32);
    end;
  end;
  Result := '[' + Mem + ']';
end;

function DisassembleX64One(const ABytes: array of UInt8; AOffset, AMaxLen: Int32;
  AAddr: UInt64): TDisasmInstruction;
var
  P, StartP, I, RegFld, NextEst: Int32;
  Op, Op2, Rex: UInt8;
  HasRex, RexW, RexR, RexX, RexB, Is64: Boolean;
  RmStr, RegStr: string;
  Imm32: Int32;
  Imm8: Int8;
  Imm64: UInt64;
  Rel64: UInt64;
begin
  Result.Address := AAddr;
  Result.Mnemonic := '';
  Result.RawHex := '';
  Result.ByteLen := 1;
  StartP := AOffset;
  P := AOffset;
  if P >= AMaxLen then Exit;

  HasRex := False;
  RexW := False;
  RexR := False;
  RexX := False;
  RexB := False;

  { Skip simple prefixes ($66/$F2/$F3) and optional REX ($40..$4F) }
  while (P < AMaxLen) and ((ABytes[P] = $66) or (ABytes[P] = $F2) or (ABytes[P] = $F3)) do
    Inc(P);
  if (P < AMaxLen) and (ABytes[P] >= $40) and (ABytes[P] <= $4F) then
  begin
    HasRex := True;
    Rex := ABytes[P];
    RexW := (Rex and 8) <> 0;
    RexR := (Rex and 4) <> 0;
    RexX := (Rex and 2) <> 0;
    RexB := (Rex and 1) <> 0;
    Inc(P);
  end;

  if P >= AMaxLen then
  begin
    Result.ByteLen := P - StartP;
    if Result.ByteLen < 1 then Result.ByteLen := 1;
    Result.Mnemonic := 'db 0x' + LowerCase(IntToHex(ABytes[StartP], 2));
  end
  else
  begin
    Op := ABytes[P];
    Inc(P);
    Is64 := RexW;
    if Op = $90 then Result.Mnemonic := 'nop'
    else if Op = $C3 then Result.Mnemonic := 'ret'
    else if Op = $CC then Result.Mnemonic := 'int3'
    else if (Op >= $50) and (Op <= $57) then
      Result.Mnemonic := 'push ' + REG64[(Op - $50) or (Ord(RexB) shl 3)]
    else if (Op >= $58) and (Op <= $5F) then
      Result.Mnemonic := 'pop ' + REG64[(Op - $58) or (Ord(RexB) shl 3)]
    else if (Op >= $B8) and (Op <= $BF) then
    begin
      if Is64 and (P + 8 <= AMaxLen) then
      begin
        Imm64 := ReadU64At(ABytes, P);
        Inc(P, 8);
        Result.Mnemonic := 'mov ' + REG64[(Op - $B8) or (Ord(RexB) shl 3)] + ', ' + HexU64(Imm64);
      end
      else if P + 4 <= AMaxLen then
      begin
        Imm32 := ReadS32(ABytes, P);
        Inc(P, 4);
        Result.Mnemonic := 'mov ' + RegName((Op - $B8) or (Ord(RexB) shl 3), False, False) +
                           ', ' + HexU64(UInt64(UInt32(Imm32)));
      end;
    end
    else if (Op = $E8) and (P + 4 <= AMaxLen) then
    begin
      Imm32 := ReadS32(ABytes, P);
      Inc(P, 4);
      Rel64 := UInt64(Int64(AAddr) + Int64(P - StartP) + Int64(Imm32));
      Result.Mnemonic := 'call ' + HexU64(Rel64);
    end
    else if (Op = $E9) and (P + 4 <= AMaxLen) then
    begin
      Imm32 := ReadS32(ABytes, P);
      Inc(P, 4);
      Rel64 := UInt64(Int64(AAddr) + Int64(P - StartP) + Int64(Imm32));
      Result.Mnemonic := 'jmp ' + HexU64(Rel64);
    end
    else if (Op = $EB) and (P < AMaxLen) then
    begin
      Imm8 := ReadS8(ABytes, P);
      Inc(P);
      Rel64 := UInt64(Int64(AAddr) + Int64(P - StartP) + Int64(Imm8));
      Result.Mnemonic := 'jmp short ' + HexU64(Rel64);
    end
    else if (Op >= $70) and (Op <= $7F) and (P < AMaxLen) then
    begin
      Imm8 := ReadS8(ABytes, P);
      Inc(P);
      Rel64 := UInt64(Int64(AAddr) + Int64(P - StartP) + Int64(Imm8));
      Result.Mnemonic := 'j' + CC_NAME[Op and 15] + ' ' + HexU64(Rel64);
    end
    else if (Op = $0F) and (P < AMaxLen) then
    begin
      Op2 := ABytes[P];
      Inc(P);
      if (Op2 >= $80) and (Op2 <= $8F) and (P + 4 <= AMaxLen) then
      begin
        Imm32 := ReadS32(ABytes, P);
        Inc(P, 4);
        Rel64 := UInt64(Int64(AAddr) + Int64(P - StartP) + Int64(Imm32));
        Result.Mnemonic := 'j' + CC_NAME[Op2 and 15] + ' ' + HexU64(Rel64);
      end
      else if (Op2 = $B6) or (Op2 = $BE) or (Op2 = $B7) or (Op2 = $BF) or (Op2 = $AF) then
      begin
        RmStr := FormatModRM(ABytes, P, AMaxLen, RexB, RexX, Is64, False, RegFld, 0);
        if RexR then RegFld := RegFld or 8;
        RegStr := RegName(RegFld, Is64, False);
        if Op2 = $AF then Result.Mnemonic := 'imul ' + RegStr + ', ' + RmStr
        else if Op2 = $B6 then Result.Mnemonic := 'movzx ' + RegStr + ', byte ' + RmStr
        else if Op2 = $B7 then Result.Mnemonic := 'movzx ' + RegStr + ', word ' + RmStr
        else if Op2 = $BE then Result.Mnemonic := 'movsx ' + RegStr + ', byte ' + RmStr
        else Result.Mnemonic := 'movsx ' + RegStr + ', word ' + RmStr;
      end;
    end
    else if (Op = $88) or (Op = $89) or (Op = $8A) or (Op = $8B) or (Op = $8D) or
            (Op = $84) or (Op = $85) or (Op = $38) or (Op = $39) or (Op = $3A) or (Op = $3B) or
            (Op = $00) or (Op = $01) or (Op = $02) or (Op = $03) or
            (Op = $28) or (Op = $29) or (Op = $2A) or (Op = $2B) or
            (Op = $30) or (Op = $31) or (Op = $32) or (Op = $33) then
    begin
      NextEst := P + 5; { rough estimate for RIP-rel display }
      RmStr := FormatModRM(ABytes, P, AMaxLen, RexB, RexX, Is64,
        (Op = $88) or (Op = $8A) or (Op = $84) or (Op = $00) or (Op = $28) or (Op = $30) or (Op = $38),
        RegFld, AAddr + UInt64(NextEst - StartP));
      if RexR then RegFld := RegFld or 8;
      RegStr := RegName(RegFld, Is64,
        (Op = $88) or (Op = $8A) or (Op = $84) or (Op = $00) or (Op = $28) or (Op = $30) or (Op = $38));
      if Op = $8D then Result.Mnemonic := 'lea ' + RegName(RegFld, Is64 or HasRex, False) + ', ' + RmStr
      else if (Op = $84) or (Op = $85) then Result.Mnemonic := 'test ' + RmStr + ', ' + RegStr
      else if (Op = $88) or (Op = $89) then Result.Mnemonic := 'mov ' + RmStr + ', ' + RegStr
      else if (Op = $8A) or (Op = $8B) then Result.Mnemonic := 'mov ' + RegStr + ', ' + RmStr
      else if (Op = $38) or (Op = $39) then Result.Mnemonic := 'cmp ' + RmStr + ', ' + RegStr
      else if (Op = $3A) or (Op = $3B) then Result.Mnemonic := 'cmp ' + RegStr + ', ' + RmStr
      else if (Op = $00) or (Op = $01) then Result.Mnemonic := 'add ' + RmStr + ', ' + RegStr
      else if (Op = $02) or (Op = $03) then Result.Mnemonic := 'add ' + RegStr + ', ' + RmStr
      else if (Op = $28) or (Op = $29) then Result.Mnemonic := 'sub ' + RmStr + ', ' + RegStr
      else if (Op = $2A) or (Op = $2B) then Result.Mnemonic := 'sub ' + RegStr + ', ' + RmStr
      else if (Op = $30) or (Op = $31) then Result.Mnemonic := 'xor ' + RmStr + ', ' + RegStr
      else Result.Mnemonic := 'xor ' + RegStr + ', ' + RmStr;
    end
    else if (Op = $81) or (Op = $83) or (Op = $C7) or (Op = $C1) or (Op = $FF) then
    begin
      RmStr := FormatModRM(ABytes, P, AMaxLen, RexB, RexX, Is64 or (Op = $FF), False, RegFld, 0);
      if Op = $83 then
      begin
        if P < AMaxLen then
        begin
          Imm8 := ReadS8(ABytes, P); Inc(P);
          Result.Mnemonic := ALU_GRP1[RegFld] + ' ' + RmStr + ', ' + HexS32(Imm8);
        end;
      end
      else if (Op = $81) and (P + 4 <= AMaxLen) then
      begin
        Imm32 := ReadS32(ABytes, P); Inc(P, 4);
        Result.Mnemonic := ALU_GRP1[RegFld] + ' ' + RmStr + ', ' + HexS32(Imm32);
      end
      else if (Op = $C7) and (P + 4 <= AMaxLen) then
      begin
        Imm32 := ReadS32(ABytes, P); Inc(P, 4);
        Result.Mnemonic := 'mov ' + RmStr + ', ' + HexS32(Imm32);
      end
      else if (Op = $C1) and (P < AMaxLen) then
      begin
        Imm8 := ReadS8(ABytes, P); Inc(P);
        Result.Mnemonic := SHIFT_GRP2[RegFld] + ' ' + RmStr + ', ' + IntToStr(UInt8(Imm8));
      end
      else if Op = $FF then
      begin
        case RegFld of
          0: Result.Mnemonic := 'inc ' + RmStr;
          1: Result.Mnemonic := 'dec ' + RmStr;
          2: Result.Mnemonic := 'call ' + RmStr;
          4: Result.Mnemonic := 'jmp ' + RmStr;
          6: Result.Mnemonic := 'push ' + RmStr;
        else
          Result.Mnemonic := 'grp5/' + IntToStr(RegFld) + ' ' + RmStr;
        end;
      end;
    end;

    if Result.Mnemonic = '' then
    begin
      P := StartP + 1;
      Result.Mnemonic := 'db 0x' + LowerCase(IntToHex(ABytes[StartP], 2));
    end;
    Result.ByteLen := P - StartP;
    if Result.ByteLen < 1 then Result.ByteLen := 1;
  end;

  for I := 0 to Result.ByteLen - 1 do
  begin
    if StartP + I >= AMaxLen then Break;
    if I > 0 then Result.RawHex := Result.RawHex + ' ';
    Result.RawHex := Result.RawHex + LowerCase(IntToHex(ABytes[StartP + I], 2));
  end;
end;

function DisassembleX64Buffer(const ABytes: array of UInt8; ALen: Int32;
  ABaseAddr: UInt64): TDisasmArray;
var
  Off, Cnt: Int32;
  Inst: TDisasmInstruction;
begin
  SetLength(Result, 0);
  Off := 0;
  Cnt := 0;
  while Off < ALen do
  begin
    Inst := DisassembleX64One(ABytes, Off, ALen, ABaseAddr + UInt64(Off));
    SetLength(Result, Cnt + 1);
    Result[Cnt] := Inst;
    Inc(Cnt);
    Inc(Off, Inst.ByteLen);
  end;
end;

end.
