{
  GUI Validation System - Reusable non-intrusive form/control validation for libgui & FlatUI.
  Supports Required, MinLength, MaxLength, IntRange, FloatRange, Regex (via Text.Regex), and Custom rules.
}
unit gui.validation;

interface

uses
  SysUtils,
  Text.Regex,
  gui.classes,
  gui.controls;

type
  TValidationRuleKind = (
    vrRequired,
    vrMinLength,
    vrMaxLength,
    vrIntRange,
    vrFloatRange,
    vrRegex,
    vrCustom
  );

  TCustomValidateCallback = function(ASender: TObject; AControl: TControl;
    const AValue: string; out AErrorMsg: string): Boolean of object;

  TValidationChangedEvent = procedure(ASender: TObject; AControl: TControl;
    AIsValid: Boolean; const AErrorMsg: string) of object;

  TValidationRule = class
  private
    [Weak] FTarget: TControl;
    [Weak] FErrorLabel: TControl;
    FKind: TValidationRuleKind;
    FErrorMessage: string;
    FMinInt: Int64;
    FMaxInt: Int64;
    FMinFloat: Float64;
    FMaxFloat: Float64;
    FPattern: string;
    FIgnoreCase: Boolean;
    FOnCustomValidate: TCustomValidateCallback;
  public
    constructor Create;
    destructor Destroy; override;
    function Evaluate(ASender: TObject; const AValue: string; out AErr: string): Boolean;
    property Target: TControl read FTarget write FTarget;
    property ErrorLabel: TControl read FErrorLabel write FErrorLabel;
    property Kind: TValidationRuleKind read FKind write FKind;
    property ErrorMessage: string read FErrorMessage write FErrorMessage;
    property MinInt: Int64 read FMinInt write FMinInt;
    property MaxInt: Int64 read FMaxInt write FMaxInt;
    property MinFloat: Float64 read FMinFloat write FMinFloat;
    property MaxFloat: Float64 read FMaxFloat write FMaxFloat;
    property Pattern: string read FPattern write FPattern;
    property IgnoreCase: Boolean read FIgnoreCase write FIgnoreCase;
    property OnCustomValidate: TCustomValidateCallback read FOnCustomValidate write FOnCustomValidate;
  end;

  TValidator = class(TComponent)
  private
    FRules: array of TValidationRule;
    FLastError: string;
    [Weak] FFirstInvalidControl: TControl;
    FOnValidationChanged: TValidationChangedEvent;
    procedure ApplyControlError(ACtrl: TControl; const AErr: string);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddRule(ARule: TValidationRule): TValidationRule;
    function AddRequired(ACtrl: TControl; const AMsg: string = 'This field is required';
      AErrLabel: TControl = nil): TValidationRule;
    function AddMinLength(ACtrl: TControl; AMinLen: Int32; const AMsg: string = '';
      AErrLabel: TControl = nil): TValidationRule;
    function AddMaxLength(ACtrl: TControl; AMaxLen: Int32; const AMsg: string = '';
      AErrLabel: TControl = nil): TValidationRule;
    function AddIntRange(ACtrl: TControl; AMinVal, AMaxVal: Int64; const AMsg: string = '';
      AErrLabel: TControl = nil): TValidationRule;
    function AddFloatRange(ACtrl: TControl; AMinVal, AMaxVal: Float64; const AMsg: string = '';
      AErrLabel: TControl = nil): TValidationRule;
    function AddRegex(ACtrl: TControl; const APattern: string;
      const AMsg: string = 'Invalid format'; AIgnoreCase: Boolean = False;
      AErrLabel: TControl = nil): TValidationRule;
    function AddCustom(ACtrl: TControl; ACallback: TCustomValidateCallback;
      const AMsg: string = 'Validation failed'; AErrLabel: TControl = nil): TValidationRule;
    procedure ClearRules;
    function RuleCount(): Int32;
    function ValidateControl(ACtrl: TControl): Boolean;
    function ValidateAll(AFocusFirstInvalid: Boolean = False): Boolean;
    procedure ClearErrors;

    property LastError: string read FLastError;
    property FirstInvalidControl: TControl read FFirstInvalidControl;
    property OnValidationChanged: TValidationChangedEvent read FOnValidationChanged write FOnValidationChanged;
  end;

implementation

function TrimWs(const S: string): string;
var
  L, R: Int;
begin
  L := 0;
  R := Length(S) - 1;
  while (L <= R) and (Ord(S[L]) <= 32) do Inc(L);
  while (R >= L) and (Ord(S[R]) <= 32) do Dec(R);
  if R < L then Exit('');
  Result := Copy(S, L, R - L + 1);
end;

{ TValidationRule }

constructor TValidationRule.Create;
begin
  inherited Create();
  FTarget := nil;
  FErrorLabel := nil;
  FKind := vrRequired;
  FErrorMessage := '';
  FMinInt := 0;
  FMaxInt := 0;
  FMinFloat := 0.0;
  FMaxFloat := 0.0;
  FPattern := '';
  FIgnoreCase := False;
  FOnCustomValidate := nil;
end;

destructor TValidationRule.Destroy;
begin
  FTarget := nil;
  FErrorLabel := nil;
  FOnCustomValidate := nil;
  inherited Destroy();
end;

function TValidationRule.Evaluate(ASender: TObject; const AValue: string;
  out AErr: string): Boolean;
var
  IV: Int64;
  FV: Float64;
  Trimmed: string;
  Rx: TRegex;
  Opts: TRegexOptions;
  Cb: TCustomValidateCallback;
begin
  AErr := '';
  Result := True;
  case FKind of
    vrRequired:
      begin
        if TrimWs(AValue) = '' then
        begin
          Result := False;
          if FErrorMessage <> '' then AErr := FErrorMessage
          else AErr := 'This field is required';
        end;
      end;
    vrMinLength:
      begin
        if Int64(Length(AValue)) < FMinInt then
        begin
          Result := False;
          if FErrorMessage <> '' then AErr := FErrorMessage
          else AErr := 'Must be at least ' + IntToStr(FMinInt) + ' characters';
        end;
      end;
    vrMaxLength:
      begin
        if Int64(Length(AValue)) > FMaxInt then
        begin
          Result := False;
          if FErrorMessage <> '' then AErr := FErrorMessage
          else AErr := 'Must be at most ' + IntToStr(FMaxInt) + ' characters';
        end;
      end;
    vrIntRange:
      begin
        Trimmed := TrimWs(AValue);
        if (Trimmed = '') or (not TryStrToInt64(Trimmed, IV)) or
           (IV < FMinInt) or (IV > FMaxInt) then
        begin
          Result := False;
          if FErrorMessage <> '' then AErr := FErrorMessage
          else AErr := 'Must be an integer between ' + IntToStr(FMinInt) + ' and ' + IntToStr(FMaxInt);
        end;
      end;
    vrFloatRange:
      begin
        Trimmed := TrimWs(AValue);
        if (Trimmed = '') or (not TryStrToFloat(Trimmed, FV)) or
           (FV < FMinFloat) or (FV > FMaxFloat) then
        begin
          Result := False;
          if FErrorMessage <> '' then AErr := FErrorMessage
          else AErr := 'Number out of allowed range';
        end;
      end;
    vrRegex:
      begin
        if FPattern <> '' then
        begin
          try
            if FIgnoreCase then
            begin
              Opts := [roIgnoreCase];
              Rx := TRegex.Create(FPattern, Opts);
            end
            else
              Rx := TRegex.Create(FPattern);
            try
              if not Rx.IsMatch(AValue) then
              begin
                Result := False;
                if FErrorMessage <> '' then AErr := FErrorMessage
                else AErr := 'Invalid format';
              end;
            finally
              Rx.Free();
            end;
          except
            on E: Exception do
            begin
              Result := False;
              if FErrorMessage <> '' then AErr := FErrorMessage
              else AErr := E.Message;
            end;
          end;
        end;
      end;
    vrCustom:
      begin
        Cb := FOnCustomValidate;
        if Assigned(Cb) then
        begin
          Result := Cb(ASender, FTarget, AValue, AErr);
          if (not Result) and (AErr = '') then
          begin
            if FErrorMessage <> '' then AErr := FErrorMessage
            else AErr := 'Validation failed';
          end;
        end;
      end;
  end;
end;

{ TValidator }

constructor TValidator.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetLength(FRules, 0);
  FLastError := '';
  FFirstInvalidControl := nil;
  FOnValidationChanged := nil;
end;

destructor TValidator.Destroy;
begin
  FOnValidationChanged := nil;
  FFirstInvalidControl := nil;
  ClearRules();
  inherited Destroy();
end;

function TValidator.AddRule(ARule: TValidationRule): TValidationRule;
var
  N: Int;
begin
  Result := ARule;
  if ARule = nil then Exit;
  N := Length(FRules);
  SetLength(FRules, N + 1);
  FRules[N] := ARule;
end;

function TValidator.AddRequired(ACtrl: TControl; const AMsg: string = 'This field is required';
  AErrLabel: TControl = nil): TValidationRule;
var
  R: TValidationRule;
begin
  R := TValidationRule.Create();
  R.Target := ACtrl;
  R.ErrorLabel := AErrLabel;
  R.Kind := vrRequired;
  R.ErrorMessage := AMsg;
  Result := AddRule(R);
end;

function TValidator.AddMinLength(ACtrl: TControl; AMinLen: Int32; const AMsg: string = '';
  AErrLabel: TControl = nil): TValidationRule;
var
  R: TValidationRule;
begin
  R := TValidationRule.Create();
  R.Target := ACtrl;
  R.ErrorLabel := AErrLabel;
  R.Kind := vrMinLength;
  R.MinInt := AMinLen;
  R.ErrorMessage := AMsg;
  Result := AddRule(R);
end;

function TValidator.AddMaxLength(ACtrl: TControl; AMaxLen: Int32; const AMsg: string = '';
  AErrLabel: TControl = nil): TValidationRule;
var
  R: TValidationRule;
begin
  R := TValidationRule.Create();
  R.Target := ACtrl;
  R.ErrorLabel := AErrLabel;
  R.Kind := vrMaxLength;
  R.MaxInt := AMaxLen;
  R.ErrorMessage := AMsg;
  Result := AddRule(R);
end;

function TValidator.AddIntRange(ACtrl: TControl; AMinVal, AMaxVal: Int64; const AMsg: string = '';
  AErrLabel: TControl = nil): TValidationRule;
var
  R: TValidationRule;
begin
  R := TValidationRule.Create();
  R.Target := ACtrl;
  R.ErrorLabel := AErrLabel;
  R.Kind := vrIntRange;
  R.MinInt := AMinVal;
  R.MaxInt := AMaxVal;
  R.ErrorMessage := AMsg;
  Result := AddRule(R);
end;

function TValidator.AddFloatRange(ACtrl: TControl; AMinVal, AMaxVal: Float64; const AMsg: string = '';
  AErrLabel: TControl = nil): TValidationRule;
var
  R: TValidationRule;
begin
  R := TValidationRule.Create();
  R.Target := ACtrl;
  R.ErrorLabel := AErrLabel;
  R.Kind := vrFloatRange;
  R.MinFloat := AMinVal;
  R.MaxFloat := AMaxVal;
  R.ErrorMessage := AMsg;
  Result := AddRule(R);
end;

function TValidator.AddRegex(ACtrl: TControl; const APattern: string;
  const AMsg: string = 'Invalid format'; AIgnoreCase: Boolean = False;
  AErrLabel: TControl = nil): TValidationRule;
var
  R: TValidationRule;
begin
  R := TValidationRule.Create();
  R.Target := ACtrl;
  R.ErrorLabel := AErrLabel;
  R.Kind := vrRegex;
  R.Pattern := APattern;
  R.IgnoreCase := AIgnoreCase;
  R.ErrorMessage := AMsg;
  Result := AddRule(R);
end;

function TValidator.AddCustom(ACtrl: TControl; ACallback: TCustomValidateCallback;
  const AMsg: string = 'Validation failed'; AErrLabel: TControl = nil): TValidationRule;
var
  R: TValidationRule;
begin
  R := TValidationRule.Create();
  R.Target := ACtrl;
  R.ErrorLabel := AErrLabel;
  R.Kind := vrCustom;
  R.OnCustomValidate := ACallback;
  R.ErrorMessage := AMsg;
  Result := AddRule(R);
end;

procedure TValidator.ClearRules;
var
  I: Int;
begin
  for I := 0 to Length(FRules) - 1 do
  begin
    if FRules[I] <> nil then
    begin
      FRules[I].Target := nil;
      FRules[I].ErrorLabel := nil;
      FRules[I].OnCustomValidate := nil;
      FRules[I].Free();
      FRules[I] := nil;
    end;
  end;
  SetLength(FRules, 0);
end;

function TValidator.RuleCount(): Int32;
begin
  Result := Int32(Length(FRules));
end;

procedure TValidator.ApplyControlError(ACtrl: TControl; const AErr: string);
var
  I: Int;
  Lbl: TControl;
begin
  if ACtrl <> nil then
    ACtrl.SetValidationError(AErr);
  for I := 0 to Length(FRules) - 1 do
  begin
    if (FRules[I] <> nil) and (FRules[I].Target = ACtrl) and (FRules[I].ErrorLabel <> nil) then
    begin
      Lbl := FRules[I].ErrorLabel;
      Lbl.Caption := AErr;
      Lbl.Visible := (AErr <> '');
    end;
  end;
end;

function TValidator.ValidateControl(ACtrl: TControl): Boolean;
var
  I: Int;
  Val, Err: string;
  Ev: TValidationChangedEvent;
begin
  Result := True;
  Err := '';
  if ACtrl = nil then Exit(True);
  Val := ACtrl.GetValidationValue();
  for I := 0 to Length(FRules) - 1 do
  begin
    if (FRules[I] <> nil) and (FRules[I].Target = ACtrl) then
    begin
      if not FRules[I].Evaluate(Self, Val, Err) then
      begin
        Result := False;
        Break;
      end;
    end;
  end;
  ApplyControlError(ACtrl, Err);
  Ev := FOnValidationChanged;
  if Assigned(Ev) then Ev(Self, ACtrl, Result, Err);
end;

function TValidator.ValidateAll(AFocusFirstInvalid: Boolean = False): Boolean;
var
  Targets: array of TControl;
  I, J, N: Int;
  C: TControl;
  Seen, OkOne: Boolean;
begin
  Result := True;
  FLastError := '';
  FFirstInvalidControl := nil;

  N := 0;
  SetLength(Targets, 0);
  for I := 0 to Length(FRules) - 1 do
  begin
    if (FRules[I] = nil) or (FRules[I].Target = nil) then Continue;
    C := FRules[I].Target;
    Seen := False;
    for J := 0 to N - 1 do
      if Targets[J] = C then begin Seen := True; Break; end;
    if not Seen then
    begin
      Inc(N);
      SetLength(Targets, N);
      Targets[N - 1] := C;
    end;
  end;

  for I := 0 to N - 1 do
  begin
    OkOne := ValidateControl(Targets[I]);
    if not OkOne then
    begin
      Result := False;
      if FFirstInvalidControl = nil then
      begin
        FFirstInvalidControl := Targets[I];
        FLastError := Targets[I].ValidationError;
      end;
    end;
  end;

  if (not Result) and AFocusFirstInvalid and (FFirstInvalidControl <> nil) and
     (FFirstInvalidControl is TWinControl) then
    TWinControl(FFirstInvalidControl).SetFocus();
end;

procedure TValidator.ClearErrors;
var
  I: Int;
begin
  FLastError := '';
  FFirstInvalidControl := nil;
  for I := 0 to Length(FRules) - 1 do
    if (FRules[I] <> nil) and (FRules[I].Target <> nil) then
      ApplyControlError(FRules[I].Target, '');
end;

end.