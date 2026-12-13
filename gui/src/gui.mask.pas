{
  GUI Mask - Clean-Room Masked Input Edit Control (TMaskEdit)
}
unit gui.mask;

interface

uses
  gui.win32,
  gui.classes,
  gui.stdctrls;

type
  TMaskEdit = class(TEdit)
  private
    FEditMask: string;
    FMaskChar: string;
    FUpdatingMask: Boolean;
    procedure SetEditMask(const AValue: string);
    procedure SetMaskChar(const AValue: string);
    function EffectiveMaskChar(): Byte;
    function ApplyMaskToText(const ARaw: string): string;
  protected
    procedure AfterCreateHandle; override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
  public
    constructor Create(AOwner: TComponent); override;
    function IsMasked(): Boolean;
    function ValidateEdit(): Boolean;
    property EditMask: string read FEditMask write SetEditMask;
    property MaskChar: string read FMaskChar write SetMaskChar;
  end;

implementation

function IsMaskPlaceholder(M: Byte): Boolean;
begin
  Result := (M = Ord('0')) or (M = Ord('9')) or (M = Ord('#')) or
            (M = Ord('L')) or (M = Ord('l')) or (M = Ord('?')) or
            (M = Ord('A')) or (M = Ord('a'));
end;

function CharMatchesMask(Ch, M: Byte): Boolean;
var
  IsDig, IsAlpha: Boolean;
begin
  IsDig := (Ch >= Ord('0')) and (Ch <= Ord('9'));
  IsAlpha := ((Ch >= Ord('A')) and (Ch <= Ord('Z'))) or
             ((Ch >= Ord('a')) and (Ch <= Ord('z')));
  case M of
    Ord('0'), Ord('9'): Result := IsDig;
    Ord('#'): Result := IsDig or (Ch = Ord('+')) or (Ch = Ord('-'));
    Ord('L'), Ord('l'), Ord('?'): Result := IsAlpha;
    Ord('A'), Ord('a'): Result := IsDig or IsAlpha;
  else
    Result := Ch = M;
  end;
end;

function IsRequiredMaskCode(M: Byte): Boolean;
begin
  Result := (M = Ord('0')) or (M = Ord('L')) or (M = Ord('A'));
end;

constructor TMaskEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEditMask := '';
  FMaskChar := '_';
  FUpdatingMask := False;
end;

function TMaskEdit.EffectiveMaskChar(): Byte;
begin
  if Length(FMaskChar) > 0 then Result := FMaskChar[0]
  else Result := Ord('_');
end;

function TMaskEdit.IsMasked(): Boolean;
begin
  Result := FEditMask <> '';
end;

function TMaskEdit.ApplyMaskToText(const ARaw: string): string;
var
  Mi, Ri, MLen, RLen: Int;
  MCh, BlankCh: Byte;
begin
  if FEditMask = '' then Exit(ARaw);
  MLen := Length(FEditMask);
  RLen := Length(ARaw);
  BlankCh := EffectiveMaskChar();
  Result := '';
  Mi := 0;
  Ri := 0;
  while Mi < MLen do
  begin
    MCh := FEditMask[Mi];
    if IsMaskPlaceholder(MCh) then
    begin
      while (Ri < RLen) and (not CharMatchesMask(ARaw[Ri], MCh)) do
      begin
        if (ARaw[Ri] = BlankCh) or (ARaw[Ri] = Ord(' ')) then
          Break;
        Inc(Ri);
      end;
      if Ri < RLen then
      begin
        if CharMatchesMask(ARaw[Ri], MCh) then
          Result := Result + Chr(ARaw[Ri])
        else
          Result := Result + Chr(BlankCh);
        Inc(Ri);
      end
      else
        Result := Result + Chr(BlankCh);
    end
    else
    begin
      Result := Result + Chr(MCh);
      if (Ri < RLen) and (ARaw[Ri] = MCh) then
        Inc(Ri);
    end;
    Inc(Mi);
  end;
end;

procedure TMaskEdit.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  if FEditMask <> '' then
  begin
    FUpdatingMask := True;
    try
      Text := ApplyMaskToText(Text);
    finally
      FUpdatingMask := False;
    end;
  end;
end;

procedure TMaskEdit.SetEditMask(const AValue: string);
begin
  FEditMask := AValue;
  if FEditMask <> '' then
  begin
    FUpdatingMask := True;
    try
      Text := ApplyMaskToText(Text);
    finally
      FUpdatingMask := False;
    end;
  end;
end;

procedure TMaskEdit.SetMaskChar(const AValue: string);
begin
  if AValue <> '' then FMaskChar := Copy(AValue, 0, 1)
  else FMaskChar := '_';
  if FEditMask <> '' then
  begin
    FUpdatingMask := True;
    try
      Text := ApplyMaskToText(Text);
    finally
      FUpdatingMask := False;
    end;
  end;
end;

procedure TMaskEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
var
  Cur, Formatted: string;
begin
  if (ANotifyCode = EN_CHANGE) and (not FUpdatingMask) and (FEditMask <> '') then
  begin
    Cur := Text;
    Formatted := ApplyMaskToText(Cur);
    if Formatted <> Cur then
    begin
      FUpdatingMask := True;
      try
        Text := Formatted;
      finally
        FUpdatingMask := False;
      end;
    end;
  end;
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
end;

function TMaskEdit.ValidateEdit(): Boolean;
var
  S: string;
  I, N: Int;
  MCh, BlankCh: Byte;
begin
  if FEditMask = '' then Exit(True);
  S := Text;
  N := Length(FEditMask);
  if Length(S) < N then Exit(False);
  BlankCh := EffectiveMaskChar();
  for I := 0 to N - 1 do
  begin
    MCh := FEditMask[I];
    if IsRequiredMaskCode(MCh) then
    begin
      if (S[I] = BlankCh) or (not CharMatchesMask(S[I], MCh)) then
        Exit(False);
    end
    else if IsMaskPlaceholder(MCh) then
    begin
      if (S[I] <> BlankCh) and (not CharMatchesMask(S[I], MCh)) then
        Exit(False);
    end;
  end;
  Result := True;
end;

end.
