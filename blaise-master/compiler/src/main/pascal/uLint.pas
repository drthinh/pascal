{
  Blaise AST & Semantic Style Linter (Layer 3 Coding Style Enforcement)
  Enforces CODING_STYLE.md rules that require AST / symbol / type information:
    LINT-001: Legacy Delphi types (Integer, Real, AnsiString, etc.)
    LINT-002: Uses layer inversion (gui -> ui/flat/db, ui -> flat/db, db -> flat/ui2d)
    LINT-003: Naming conventions (T/E/I/P types, F private/protected fields, On* events)
    LINT-004: Public instance fields on component/control classes (prefer property)
    LINT-005: Missing [Weak] on known back-reference class fields
    LINT-006: Destructor hygiene (missing inherited Destroy or FOn* := nil cleanup)
    LINT-007: Visual/layout property writing directly to F-field instead of Set* setter
    LINT-008: Oversized routine (> 180 lines)
}
unit uLint;

interface

uses
  Classes, SysUtils, StrUtils, contnrs, Streams, uAST, uSymbolTable;

type
  TLintWarning = class
  public
    RuleId:   string;
    Message:  string;
    Line:     Int;
    Col:      Int;
    UnitName: string;
  end;

procedure LintUnit(AUnit: TUnit; AOut: TObjectList);
procedure LintProgram(AProg: TProgram; AOut: TObjectList);
procedure WriteLintReportFile(const APath, ASourceFile, AUnitName: string;
  AWarnings: TObjectList);

implementation

const
  MAX_ROUTINE_LINES = 180;

function LintStartsWithCI(const AStr, APrefix: string): Boolean;
var
  LP: Int;
begin
  LP := Length(APrefix);
  if Length(AStr) < LP then Exit(False);
  Result := SameText(Copy(AStr, 0, LP), APrefix);
end;

function LintEndsWithCI(const AStr, ASuffix: string): Boolean;
var
  LS, LT: Int;
begin
  LS := Length(AStr);
  LT := Length(ASuffix);
  if LS < LT then Exit(False);
  Result := SameText(Copy(AStr, LS - LT, LT), ASuffix);
end;

procedure AddWarn(AOut: TObjectList; const ARuleId, AMsg: string;
  ALine, ACol: Int; const AUnitName: string);
var
  W: TLintWarning;
begin
  if AOut = nil then Exit;
  W := TLintWarning.Create();
  W.RuleId := ARuleId;
  W.Message := AMsg;
  W.Line := ALine;
  W.Col := ACol;
  W.UnitName := AUnitName;
  AOut.Add(W);
end;

function LegacyTypeReplacement(const ATypeName: string): string;
begin
  if SameText(ATypeName, 'Integer') then Exit('Int32 or Int');
  if SameText(ATypeName, 'Cardinal') or SameText(ATypeName, 'DWORD') then Exit('UInt32');
  if SameText(ATypeName, 'LongInt') then Exit('Int32 or Int64');
  if SameText(ATypeName, 'LongWord') then Exit('UInt32');
  if SameText(ATypeName, 'Real') or SameText(ATypeName, 'Double') then Exit('Float64');
  if SameText(ATypeName, 'Single') then Exit('Float32');
  if SameText(ATypeName, 'AnsiString') or SameText(ATypeName, 'ShortString') then Exit('string');
  if SameText(ATypeName, 'LongBool') or SameText(ATypeName, 'ByteBool') then Exit('Boolean');
  Result := '';
end;

procedure CheckTypeNameRule(AOut: TObjectList; const ATypeName, AContext: string;
  ALine, ACol: Int; const AUnitName: string);
var
  Repl: string;
begin
  if ATypeName = '' then Exit;
  Repl := LegacyTypeReplacement(ATypeName);
  if Repl <> '' then
    AddWarn(AOut, 'LINT-001',
      'Legacy type ''' + ATypeName + ''' in ' + AContext + '; use ''' + Repl + '''',
      ALine, ACol, AUnitName);
end;

function UnitLayerRank(const AUnitName: string): Int;
begin
  if LintStartsWithCI(AUnitName, 'gui.') or SameText(AUnitName, 'gui') then Exit(1);
  if LintStartsWithCI(AUnitName, 'ui.') then Exit(2);
  if LintStartsWithCI(AUnitName, 'db.') or SameText(AUnitName, 'db') then Exit(3);
  if LintStartsWithCI(AUnitName, 'flat.') or LintStartsWithCI(AUnitName, 'ui2d.') then Exit(4);
  Result := 0;
end;

procedure CheckUsesLayering(AOut: TObjectList; const ACurUnit: string; AList: TStringList);
var
  CurRank, DepRank, I: Int;
  Dep: string;
begin
  if AList = nil then Exit;
  CurRank := UnitLayerRank(ACurUnit);
  if (CurRank < 1) or (CurRank > 3) then Exit;
  for I := 0 to AList.Count - 1 do
  begin
    Dep := AList[I];
    DepRank := UnitLayerRank(Dep);
    if DepRank > CurRank then
      AddWarn(AOut, 'LINT-002',
        'Layer inversion: unit ''' + ACurUnit + ''' uses higher-layer unit ''' + Dep + '''',
        1, 1, ACurUnit);
  end;
end;

function IsBoxOrWrapperClass(const AClassName: string): Boolean;
begin
  Result :=
    LintEndsWithCI(AClassName, 'Ref') or
    LintEndsWithCI(AClassName, 'Slot') or
    LintEndsWithCI(AClassName, 'Item') or
    LintEndsWithCI(AClassName, 'Entry') or
    LintEndsWithCI(AClassName, 'Placement') or
    LintEndsWithCI(AClassName, 'Row') or
    SameText(AClassName, 'TUiThemeSub');
end;

function LooksLikeBackRefName(const AFieldName: string): Boolean;
begin
  Result :=
    SameText(AFieldName, 'FOwner') or
    LintStartsWithCI(AFieldName, 'FOwner') or
    SameText(AFieldName, 'FParent') or
    LintStartsWithCI(AFieldName, 'FParent') or
    LintStartsWithCI(AFieldName, 'FHost') or
    SameText(AFieldName, 'FGrid') or
    SameText(AFieldName, 'FNav') or
    SameText(AFieldName, 'FControl') or
    SameText(AFieldName, 'FDataSource') or
    SameText(AFieldName, 'FDataSet') or
    SameText(AFieldName, 'FComboBox') or
    SameText(AFieldName, 'FListBox');
end;

function IsClassTypeDesc(ADesc: TTypeDesc; const ATypeName: string): Boolean;
begin
  if ADesc <> nil then
    Exit(ADesc.Kind = tyClass);
  { Fallback if generic template unresolved: only T* names excluding well-known value types }
  if (Length(ATypeName) < 2) or (ATypeName[0] <> 'T') then Exit(False);
  if SameText(ATypeName, 'TColor') or SameText(ATypeName, 'TPoint') or
     SameText(ATypeName, 'TRect') or SameText(ATypeName, 'TUiEdges') or
     SameText(ATypeName, 'TUiTheme') or SameText(ATypeName, 'TUiThemeKind') or
     SameText(ATypeName, 'TDataSetState') or SameText(ATypeName, 'TFieldType') or
     SameText(ATypeName, 'TFlatVariant') or SameText(ATypeName, 'TFlatIcon') then
    Exit(False);
  Result := True;
end;

function IsVisualLayoutPropName(const AName: string): Boolean;
begin
  Result :=
    SameText(AName, 'Radius') or SameText(AName, 'Padding') or
    SameText(AName, 'Gap') or SameText(AName, 'GapX') or SameText(AName, 'GapY') or
    SameText(AName, 'Variant') or SameText(AName, 'Icon') or
    SameText(AName, 'Caption') or SameText(AName, 'Color') or
    SameText(AName, 'Checked') or SameText(AName, 'Position') or
    SameText(AName, 'Title') or SameText(AName, 'Subtitle');
end;

function ClassHasVisualHooks(C: TClassTypeDef): Boolean;
var
  I: Int;
  M: TMethodDecl;
begin
  if LintStartsWithCI(C.ParentName, 'TD2D') or
     SameText(C.ParentName, 'TWinControl') or
     SameText(C.ParentName, 'TControl') or
     SameText(C.ParentName, 'TPanel') or
     SameText(C.ParentName, 'TUiLayoutContainer') or
     SameText(C.ParentName, 'TLayoutContainer') then
    Exit(True);
  for I := 0 to C.Methods.Count - 1 do
  begin
    M := TMethodDecl(C.Methods.Items[I]);
    if SameText(M.Name, 'DoPaint') or SameText(M.Name, 'Realign') then
      Exit(True);
  end;
  Result := False;
end;

procedure ScanStmtStats(AStmt: TASTStmt; var AMinLine, AMaxLine: Int;
  var AHasInheritedDestroy: Boolean; ANilAssigned: TStringList);
var
  I: Int;
  C: TCompoundStmt;
  IfS: TIfStmt;
  W: TWhileStmt;
  R: TRepeatStmt;
  F: TForStmt;
  FI: TForInStmt;
  TF: TTryFinallyStmt;
  TE: TTryExceptStmt;
  CS: TCaseStmt;
  Asgn: TAssignment;
  FAsgn: TFieldAssignment;
  Inh: TInheritedCallStmt;
  Handler: TExceptHandlerClause;
begin
  if AStmt = nil then Exit;
  if AStmt.Line > 0 then
  begin
    if (AMinLine = 0) or (AStmt.Line < AMinLine) then AMinLine := AStmt.Line;
    if AStmt.Line > AMaxLine then AMaxLine := AStmt.Line;
  end;

  if AStmt is TCompoundStmt then
  begin
    C := TCompoundStmt(AStmt);
    for I := 0 to C.Stmts.Count - 1 do
      ScanStmtStats(TASTStmt(C.Stmts.Items[I]), AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
  end
  else if AStmt is TIfStmt then
  begin
    IfS := TIfStmt(AStmt);
    ScanStmtStats(IfS.ThenStmt, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
    ScanStmtStats(IfS.ElseStmt, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
  end
  else if AStmt is TWhileStmt then
    ScanStmtStats(TWhileStmt(AStmt).Body, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned)
  else if AStmt is TRepeatStmt then
  begin
    R := TRepeatStmt(AStmt);
    if R.Body <> nil then
      ScanStmtStats(R.Body, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
  end
  else if AStmt is TForStmt then
  begin
    F := TForStmt(AStmt);
    if F.Body <> nil then
      ScanStmtStats(F.Body, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
  end
  else if AStmt is TForInStmt then
  begin
    FI := TForInStmt(AStmt);
    ScanStmtStats(FI.WalkBody(), AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
  end
  else if AStmt is TTryFinallyStmt then
  begin
    TF := TTryFinallyStmt(AStmt);
    ScanStmtStats(TF.TryBody, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
    ScanStmtStats(TF.FinallyBody, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
  end
  else if AStmt is TTryExceptStmt then
  begin
    TE := TTryExceptStmt(AStmt);
    ScanStmtStats(TE.TryBody, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
    ScanStmtStats(TE.ExceptBody, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
    ScanStmtStats(TE.ElseBody, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
    if TE.Handlers <> nil then
      for I := 0 to TE.Handlers.Count - 1 do
      begin
        Handler := TExceptHandlerClause(TE.Handlers.Items[I]);
        if Handler <> nil then
          ScanStmtStats(Handler.Body, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
      end;
  end
  else if AStmt is TCaseStmt then
  begin
    CS := TCaseStmt(AStmt);
    for I := 0 to CS.Branches.Count - 1 do
      ScanStmtStats(TCaseBranch(CS.Branches.Items[I]).Stmt, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
    ScanStmtStats(CS.ElseStmt, AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
  end
  else if AStmt is TInheritedCallStmt then
  begin
    Inh := TInheritedCallStmt(AStmt);
    if (Inh.Name = '') or SameText(Inh.Name, 'Destroy') then
      AHasInheritedDestroy := True;
  end
  else if (AStmt is TAssignment) and (ANilAssigned <> nil) then
  begin
    Asgn := TAssignment(AStmt);
    if (Asgn.Expr is TNilLiteral) and (Asgn.Name <> '') then
      ANilAssigned.Add(Asgn.Name);
  end
  else if (AStmt is TFieldAssignment) and (ANilAssigned <> nil) then
  begin
    FAsgn := TFieldAssignment(AStmt);
    if (FAsgn.Expr is TNilLiteral) and
       (SameText(FAsgn.RecordName, 'Self') or FAsgn.IsImplicitSelf) and
       (FAsgn.FieldName <> '') then
      ANilAssigned.Add(FAsgn.FieldName);
  end;
end;

procedure ScanBlockStats(ABlk: TBlock; var AMinLine, AMaxLine: Int;
  var AHasInheritedDestroy: Boolean; ANilAssigned: TStringList);
var
  I: Int;
begin
  if ABlk = nil then Exit;
  for I := 0 to ABlk.Stmts.Count - 1 do
    ScanStmtStats(TASTStmt(ABlk.Stmts.Items[I]), AMinLine, AMaxLine, AHasInheritedDestroy, ANilAssigned);
end;

function StringListContainsCI(AList: TStringList; const ATarget: string): Boolean;
var
  I: Int;
begin
  if AList = nil then Exit(False);
  for I := 0 to AList.Count - 1 do
    if SameText(AList[I], ATarget) then Exit(True);
  Result := False;
end;

function FindDestroyImpl(ABlock: TBlock; const AClassName: string): TMethodDecl;
var
  I: Int;
  M: TMethodDecl;
begin
  if ABlock = nil then Exit(nil);
  for I := 0 to ABlock.ProcDecls.Count - 1 do
  begin
    M := TMethodDecl(ABlock.ProcDecls.Items[I]);
    if (M <> nil) and SameText(M.OwnerTypeName, AClassName) and
       SameText(M.Name, 'Destroy') then
      Exit(M);
  end;
  Result := nil;
end;

procedure LintMethodBody(ABody: TBlock; const ADisplayName: string;
  AFallbackLine, AFallbackCol: Int; AOut: TObjectList; const AUnitName: string);
var
  J, MinLn, MaxLn, ReportLn: Int;
  VD: TVarDecl;
  DummyBool: Boolean;
begin
  if ABody = nil then Exit;
  for J := 0 to ABody.Decls.Count - 1 do
  begin
    VD := TVarDecl(ABody.Decls.Items[J]);
    if VD <> nil then
      CheckTypeNameRule(AOut, VD.TypeName, 'local variable in ' + ADisplayName,
        VD.Line, VD.Col, AUnitName);
  end;
  MinLn := 0;
  MaxLn := 0;
  DummyBool := False;
  ScanBlockStats(ABody, MinLn, MaxLn, DummyBool, nil);
  if (MinLn > 0) and (MaxLn > MinLn) and (MaxLn - MinLn > MAX_ROUTINE_LINES) then
  begin
    ReportLn := MinLn;
    if ReportLn <= 0 then ReportLn := AFallbackLine;
    AddWarn(AOut, 'LINT-008',
      'Routine "' + ADisplayName + '" spans ' + IntToStr(MaxLn - MinLn) +
      ' lines (recommended <= ' + IntToStr(MAX_ROUTINE_LINES) + '); consider splitting helpers',
      ReportLn, AFallbackCol, AUnitName);
  end;
end;

procedure LintMethodSignature(M: TMethodDecl; AOut: TObjectList; const AUnitName: string);
var
  I: Int;
  P: TMethodParam;
begin
  if M = nil then Exit;
  CheckTypeNameRule(AOut, M.ReturnTypeName, 'return type of "' + M.Name + '"',
    M.Line, M.Col, AUnitName);
  if M.Params <> nil then
    for I := 0 to M.Params.Count - 1 do
    begin
      P := TMethodParam(M.Params.Items[I]);
      if P <> nil then
        CheckTypeNameRule(AOut, P.TypeName, 'parameter "' + P.ParamName + '"',
          P.Line, P.Col, AUnitName);
    end;
end;

procedure LintClassDef(TD: TTypeDecl; C: TClassTypeDef; AImplBlock: TBlock;
  AOut: TObjectList; const AUnitName: string);
var
  I, J, MinLn, MaxLn, ReportLn, ReportCol: Int;
  FD: TFieldDecl;
  PR: TPropertyDecl;
  M, DestroyDecl, DestroyImpl: TMethodDecl;
  DestroyBody: TBlock;
  FName, EvListNote: string;
  HasStructMembers, HasVisual, HasInhDestroy: Boolean;
  EventFields, NilAssigned: TStringList;
begin
  if (C = nil) or C.IsForward then Exit;

  if (Length(TD.Name) > 0) and (TD.Name[0] <> 'T') and (TD.Name[0] <> 'E') then
    AddWarn(AOut, 'LINT-003',
      'Class "' + TD.Name + '" should use prefix "T" (or "E" for exceptions)',
      TD.Line, TD.Col, AUnitName);

  HasStructMembers := (C.Methods.Count > 0) or (C.Properties.Count > 0);
  HasVisual := ClassHasVisualHooks(C);
  EventFields := TStringList.Create();
  try
    for I := 0 to C.Fields.Count - 1 do
    begin
      FD := TFieldDecl(C.Fields.Items[I]);
      if FD = nil then Continue;
      CheckTypeNameRule(AOut, FD.TypeName, 'field in ' + TD.Name,
        FD.Line, FD.Col, AUnitName);
      for J := 0 to FD.Names.Count - 1 do
      begin
        FName := FD.Names[J];
        if (not FD.IsClassVar) and (FD.Visibility in [mvPrivate, mvProtected]) then
        begin
          if (Length(FName) = 0) or (FName[0] <> 'F') then
            AddWarn(AOut, 'LINT-003',
              'Private/protected field "' + TD.Name + '.' + FName + '" should start with "F"',
              FD.Line, FD.Col, AUnitName);
        end;
        if (not FD.IsClassVar) and HasStructMembers and (not IsBoxOrWrapperClass(TD.Name)) and
           (FD.Visibility in [mvPublic, mvPublished]) then
        begin
          AddWarn(AOut, 'LINT-004',
            'Public field "' + TD.Name + '.' + FName + '" exposes state; wrap in a property',
            FD.Line, FD.Col, AUnitName);
        end;
        if LooksLikeBackRefName(FName) and (not FD.IsWeak) and (not FD.IsUnretained) and
           IsClassTypeDesc(FD.ResolvedType, FD.TypeName) then
        begin
          AddWarn(AOut, 'LINT-005',
            'Back-reference field "' + TD.Name + '.' + FName + ': ' + FD.TypeName +
            '" should carry [Weak] to avoid ARC cycles',
            FD.Line, FD.Col, AUnitName);
        end;
        if LintStartsWithCI(FName, 'FOn') then
          EventFields.Add(FName);
      end;
    end;

    for I := 0 to C.Properties.Count - 1 do
    begin
      PR := TPropertyDecl(C.Properties.Items[I]);
      if PR = nil then Continue;
      CheckTypeNameRule(AOut, PR.TypeName, 'property "' + TD.Name + '.' + PR.Name + '"',
        PR.Line, PR.Col, AUnitName);
      if (LintEndsWithCI(PR.TypeName, 'Event') or LintEndsWithCI(PR.TypeName, 'Callback')) and
         (not LintStartsWithCI(PR.Name, 'On')) then
        AddWarn(AOut, 'LINT-003',
          'Event property "' + TD.Name + '.' + PR.Name + '" should start with "On"',
          PR.Line, PR.Col, AUnitName);
      if HasVisual and IsVisualLayoutPropName(PR.Name) and
         (Length(PR.WriteName) > 1) and (PR.WriteName[0] = 'F') then
        AddWarn(AOut, 'LINT-007',
          'Visual property "' + TD.Name + '.' + PR.Name + '" writes "' + PR.WriteName +
          '" directly; use a Set* setter with Invalidate/Realign',
          PR.Line, PR.Col, AUnitName);
    end;

    DestroyDecl := nil;
    for I := 0 to C.Methods.Count - 1 do
    begin
      M := TMethodDecl(C.Methods.Items[I]);
      LintMethodSignature(M, AOut, AUnitName);
      if (M <> nil) and (not M.IsExternal) and (not M.IsUnitSection) and (not M.IsAnonThunk) and
         (M.Body <> nil) then
        LintMethodBody(M.Body, TD.Name + '.' + M.Name, M.Line, M.Col, AOut, AUnitName);
      if (M <> nil) and SameText(M.Name, 'Destroy') and M.IsOverride then
        DestroyDecl := M;
    end;

    if DestroyDecl <> nil then
    begin
      DestroyImpl := FindDestroyImpl(AImplBlock, TD.Name);
      DestroyBody := DestroyDecl.Body;
      if (DestroyBody = nil) and (DestroyImpl <> nil) then
        DestroyBody := DestroyImpl.Body;
      if DestroyBody <> nil then
      begin
        if DestroyImpl <> nil then
        begin
          ReportLn := DestroyImpl.Line;
          ReportCol := DestroyImpl.Col;
        end
        else
        begin
          ReportLn := DestroyDecl.Line;
          ReportCol := DestroyDecl.Col;
        end;
        MinLn := 0;
        MaxLn := ReportLn;
        HasInhDestroy := False;
        NilAssigned := TStringList.Create();
        try
          ScanBlockStats(DestroyBody, MinLn, MaxLn, HasInhDestroy, NilAssigned);
          if not HasInhDestroy then
            AddWarn(AOut, 'LINT-006',
              'Destructor "' + TD.Name + '.Destroy" is missing inherited Destroy()',
              ReportLn, ReportCol, AUnitName);
          if EventFields.Count > 0 then
          begin
            EvListNote := '';
            for J := 0 to EventFields.Count - 1 do
              if not StringListContainsCI(NilAssigned, EventFields[J]) then
              begin
                if EvListNote <> '' then EvListNote := EvListNote + ', ';
                EvListNote := EvListNote + EventFields[J];
              end;
            if EvListNote <> '' then
              AddWarn(AOut, 'LINT-006',
                'Destructor "' + TD.Name + '.Destroy" does not clear event field(s): ' +
                EvListNote + ' := nil',
                ReportLn, ReportCol, AUnitName);
          end;
        finally
          NilAssigned.Free();
        end;
      end;
    end;
  finally
    EventFields.Free();
  end;
end;

procedure LintBlock(ABlock, AImplBlock: TBlock; AOut: TObjectList; const AUnitName: string);
var
  I, J: Int;
  TD: TTypeDecl;
  VD: TVarDecl;
  RD: TRecordTypeDef;
  FD: TFieldDecl;
  PR: TPropertyDecl;
  MD: TMethodDecl;
begin
  if ABlock = nil then Exit;

  for I := 0 to ABlock.TypeDecls.Count - 1 do
  begin
    TD := TTypeDecl(ABlock.TypeDecls.Items[I]);
    if (TD = nil) or (TD.Def = nil) then Continue;
    if TD.Def is TClassTypeDef then
      LintClassDef(TD, TClassTypeDef(TD.Def), AImplBlock, AOut, AUnitName)
    else if TD.Def is TRecordTypeDef then
    begin
      if (Length(TD.Name) > 0) and (TD.Name[0] <> 'T') then
        AddWarn(AOut, 'LINT-003',
          'Record "' + TD.Name + '" should start with "T"',
          TD.Line, TD.Col, AUnitName);
      RD := TRecordTypeDef(TD.Def);
      for J := 0 to RD.Fields.Count - 1 do
      begin
        FD := TFieldDecl(RD.Fields.Items[J]);
        if FD <> nil then
          CheckTypeNameRule(AOut, FD.TypeName, 'record field in ' + TD.Name,
            FD.Line, FD.Col, AUnitName);
      end;
      for J := 0 to RD.Properties.Count - 1 do
      begin
        PR := TPropertyDecl(RD.Properties.Items[J]);
        if PR <> nil then
          CheckTypeNameRule(AOut, PR.TypeName, 'record property in ' + TD.Name,
            PR.Line, PR.Col, AUnitName);
      end;
    end
    else if TD.Def is TEnumTypeDef then
    begin
      if (Length(TD.Name) > 0) and (TD.Name[0] <> 'T') then
        AddWarn(AOut, 'LINT-003',
          'Enum "' + TD.Name + '" should start with "T"',
          TD.Line, TD.Col, AUnitName);
    end
    else if TD.Def is TInterfaceTypeDef then
    begin
      if (Length(TD.Name) > 0) and (TD.Name[0] <> 'I') then
        AddWarn(AOut, 'LINT-003',
          'Interface "' + TD.Name + '" should start with "I"',
          TD.Line, TD.Col, AUnitName);
    end
    else if TD.Def is TTypeAliasDef then
      CheckTypeNameRule(AOut, TTypeAliasDef(TD.Def).TypeName,
        'type alias "' + TD.Name + '"', TD.Line, TD.Col, AUnitName);
  end;

  for I := 0 to ABlock.Decls.Count - 1 do
  begin
    VD := TVarDecl(ABlock.Decls.Items[I]);
    if VD <> nil then
      CheckTypeNameRule(AOut, VD.TypeName, 'variable declaration',
        VD.Line, VD.Col, AUnitName);
  end;

  for I := 0 to ABlock.ProcDecls.Count - 1 do
  begin
    MD := TMethodDecl(ABlock.ProcDecls.Items[I]);
    if MD = nil then Continue;
    if MD.OwnerTypeName = '' then
      LintMethodSignature(MD, AOut, AUnitName);
    if (not MD.IsExternal) and (not MD.IsUnitSection) and (not MD.IsAnonThunk) and
       (MD.Body <> nil) then
      LintMethodBody(MD.Body, MD.Name, MD.Line, MD.Col, AOut, AUnitName);
  end;
end;

procedure LintUnit(AUnit: TUnit; AOut: TObjectList);
begin
  if (AUnit = nil) or (AOut = nil) then Exit;
  CheckUsesLayering(AOut, AUnit.Name, AUnit.UsedUnits);
  CheckUsesLayering(AOut, AUnit.Name, AUnit.ImplUsedUnits);
  LintBlock(AUnit.IntfBlock, AUnit.ImplBlock, AOut, AUnit.Name);
  LintBlock(AUnit.ImplBlock, AUnit.ImplBlock, AOut, AUnit.Name);
end;

procedure LintProgram(AProg: TProgram; AOut: TObjectList);
begin
  if (AProg = nil) or (AOut = nil) then Exit;
  LintBlock(AProg.Block, AProg.Block, AOut, AProg.Name);
end;

function LintJsonStr(const S: string): string;
var
  I: Int;
  B: Byte;
begin
  Result := '"';
  for I := 0 to Length(S) - 1 do
  begin
    B := Byte(S[I]);
    if B = 34 then Result := Result + '\"'
    else if B = 92 then Result := Result + '\\'
    else if B = 10 then Result := Result + '\n'
    else if B = 13 then Result := Result + '\r'
    else if B = 9 then Result := Result + '\t'
    else if B < 32 then Result := Result + ' '
    else Result := Result + Copy(S, I, 1);
  end;
  Result := Result + '"';
end;

procedure WriteLintReportFile(const APath, ASourceFile, AUnitName: string;
  AWarnings: TObjectList);
var
  SB: TStringBuilder;
  FS: TFileOutputStream;
  I: Int;
  W: TLintWarning;
  Txt: string;
  IsJson: Boolean;
begin
  if APath = '' then Exit;
  IsJson := LintEndsWithCI(APath, '.json');
  SB := TStringBuilder.Create();
  try
    if not IsJson then
    begin
      SB.Append('Blaise AST/Semantic Lint Report' + #10);
      SB.Append('Source: ' + ASourceFile + ' (Unit: ' + AUnitName + ')' + #10);
      SB.Append('Warnings: ' + IntToStr(AWarnings.Count) + #10);
      SB.Append('------------------------------------------------------------' + #10);
    end;
    for I := 0 to AWarnings.Count - 1 do
    begin
      W := TLintWarning(AWarnings.Items[I]);
      if IsJson then
      begin
        SB.Append('{"severity":"warning","kind":"lint","rule":' + LintJsonStr(W.RuleId) +
          ',"message":' + LintJsonStr('[' + W.RuleId + '] ' + W.Message) +
          ',"line":' + IntToStr(W.Line) + ',"col":' + IntToStr(W.Col) +
          ',"file":' + LintJsonStr(ASourceFile) +
          ',"unit":' + LintJsonStr(W.UnitName) + '}' + #10);
      end
      else
      begin
        SB.Append('[' + W.RuleId + '] line ' + IntToStr(W.Line) + ' col ' +
          IntToStr(W.Col) + ' (' + W.UnitName + '): ' + W.Message + #10);
      end;
    end;
    Txt := SB.ToString();
  finally
    SB.Free();
  end;

  FS := TFileOutputStream.Create(APath);
  try
    if Length(Txt) > 0 then
      FS.Write(PChar(Pointer(Txt)), Length(Txt));
    FS.Flush();
  finally
    FS.Close();
    FS.Free();
  end;
end;

end.
