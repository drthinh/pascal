{
  frm2pas 1.4.2 — Clean-room Object Pascal Form Compiler (.frm -> *_ui.pas)
  Compile-time code generation (Option A): parses declarative .frm object trees
  including libcoreui declarative layouts (Dock/Flex/Grid/Form/Split/Scroll/Stack/Wrap)
  and TForm/TFrame roots without runtime RTTI overhead.
}
program frm2pas;

uses
  SysUtils, Classes, streams;

function SetConsoleOutputCP(wCodePageID: UInt32): Int32;
  external 'kernel32' name 'SetConsoleOutputCP';

type
  TFrmProp = record
    Name: string;
    Value: string;
    IsEvent: Boolean;
    IsItems: Boolean;
    Items: array of string;
  end;

  TFrmNode = class
  public
    ObjName: string;
    ClassNameStr: string;
    Props: array of TFrmProp;
    Children: array of TFrmNode;
    destructor Destroy; override;
    procedure AddProp(const AName, AVal: string; AIsEvent: Boolean);
    procedure AddItemsProp(const AName: string; const AItems: array of string);
    procedure AddChild(ANode: TFrmNode);
    function FindPropVal(const AName: string): string;
  end;

destructor TFrmNode.Destroy;
var
  I: Int;
begin
  for I := 0 to Length(Children) - 1 do
    Children[I].Free();
  SetLength(Children, 0);
  SetLength(Props, 0);
  inherited Destroy();
end;

procedure TFrmNode.AddProp(const AName, AVal: string; AIsEvent: Boolean);
var
  N: Int;
begin
  N := Length(Props);
  SetLength(Props, N + 1);
  Props[N].Name := AName;
  Props[N].Value := AVal;
  Props[N].IsEvent := AIsEvent;
  Props[N].IsItems := False;
  SetLength(Props[N].Items, 0);
end;

procedure TFrmNode.AddItemsProp(const AName: string; const AItems: array of string);
var
  N, I: Int;
begin
  N := Length(Props);
  SetLength(Props, N + 1);
  Props[N].Name := AName;
  Props[N].Value := '';
  Props[N].IsEvent := False;
  Props[N].IsItems := True;
  SetLength(Props[N].Items, Length(AItems));
  for I := 0 to Length(AItems) - 1 do
    Props[N].Items[I] := AItems[I];
end;

procedure TFrmNode.AddChild(ANode: TFrmNode);
var
  N: Int;
begin
  N := Length(Children);
  SetLength(Children, N + 1);
  Children[N] := ANode;
end;

function TFrmNode.FindPropVal(const AName: string): string;
var
  I: Int;
begin
  for I := 0 to Length(Props) - 1 do
    if SameText(Props[I].Name, AName) then
      Exit(Props[I].Value);
  Result := '';
end;

function ReadFileStr(const APath: string): string;
var
  FS: TFileInputStream;
  Sz: Int64;
begin
  FS := TFileInputStream.Create(APath);
  try
    Sz := FS.Size();
    if Sz <= 0 then Exit('');
    SetLength(Result, Int(Sz));
    FS.Read(PChar(Result), Int(Sz));
  finally
    FS.Close();
    FS.Free();
  end;
end;

procedure WriteFileStr(const APath, AText: string);
var
  FS: TFileOutputStream;
begin
  FS := TFileOutputStream.Create(APath);
  try
    if Length(AText) > 0 then
      FS.Write(PChar(AText), Length(AText));
  finally
    FS.Close();
    FS.Free();
  end;
end;

function IsEventPropName(const AName: string): Boolean;
begin
  Result := (Length(AName) > 2) and (Copy(AName, 0, 2) = 'On');
end;

function CleanIdent(const S: string): string;
var
  I: Int;
  Ch: Byte;
begin
  Result := '';
  for I := 0 to Length(S) - 1 do
  begin
    Ch := S[I];
    if ((Ch >= Ord('a')) and (Ch <= Ord('z'))) or ((Ch >= Ord('A')) and (Ch <= Ord('Z'))) or
       ((Ch >= Ord('0')) and (Ch <= Ord('9'))) or (Ch = Ord('_')) then
      Result := Result + Chr(Ch)
    else
      Result := Result + '_';
  end;
end;

function IsPureIntLiteral(const S: string): Boolean;
var
  T: string;
  I, StartI: Int;
  Ch: Byte;
begin
  T := Trim(S);
  if Length(T) = 0 then Exit(False);
  StartI := 0;
  if (T[0] = Ord('-')) or (T[0] = Ord('+')) then
  begin
    if Length(T) = 1 then Exit(False);
    StartI := 1;
  end;
  for I := StartI to Length(T) - 1 do
  begin
    Ch := T[I];
    if (Ch < Ord('0')) or (Ch > Ord('9')) then Exit(False);
  end;
  Result := True;
end;

function NormalizeSpecArray(const S: string): string;
var
  T: string;
  N: Int;
begin
  T := Trim(S);
  N := Length(T);
  if (N >= 2) and ((T[0] = Ord('(')) or (T[0] = Ord('['))) then
    T := Copy(T, 1, N - 2);
  Result := '[' + Trim(T) + ']';
end;

function IsLayoutPseudoProp(const AName: string): Boolean;
var
  L: string;
begin
  L := LowerCase(Trim(AName));
  Result := (L = 'dock') or (L = 'dockside') or
            (L = 'flex') or (L = 'fixedsize') or
            (L = 'gridcol') or (L = 'gridrow') or (L = 'colspan') or (L = 'rowspan') or
            (L = 'formlabel') or (L = 'rowheight') or
            (L = 'slot') or (L = 'cardtitle') or
            (L = 'columnspecs') or (L = 'rowspecs') or
            (L = 'autoheight');
end;

function IsUiEdgesPaddingContainer(const AClassName: string): Boolean;
var
  L: string;
begin
  L := LowerCase(Trim(AClassName));
  Result := (L = 'tuistacklayout') or (L = 'tuiflexlayout') or
            (L = 'tuidocklayout') or (L = 'tuiformlayout') or
            (L = 'tuiscrolllayout');
end;

function IsLayoutContainer(const AClassName: string): Boolean;
var
  L: string;
begin
  L := LowerCase(Trim(AClassName));
  Result := (L = 'tuistacklayout') or (L = 'tuiflexlayout') or
            (L = 'tuigridlayout') or (L = 'tuiwraplayout') or
            (L = 'tuidocklayout') or (L = 'tuiformlayout') or
            (L = 'tuisplitlayout') or (L = 'tuiscrolllayout');
end;

function ParseFrmText(const ASrc: string): TFrmNode;
var
  Lines: TStringList;
  LineIdx: Int;

  function ParseObjectNode(): TFrmNode;
  var
    Line, Decl, PName, PVal, ItemsAcc, ItemStr, LowName: string;
    ColPos, EqPos, K, N: Int;
    InQ, IsArraySpec: Boolean;
    ItemsArr: array of string;
  begin
    Result := nil;
    while LineIdx < Lines.Count do
    begin
      Line := Trim(Lines.Strings[LineIdx]);
      Inc(LineIdx);
      if (Line = '') or (Pos('//', Line) = 0) then Continue;
      if Pos('object ', Line) = 0 then
      begin
        Decl := Trim(Copy(Line, 7, Length(Line) - 7));
        ColPos := Pos(':', Decl);
        Result := TFrmNode.Create();
        if ColPos >= 0 then
        begin
          Result.ObjName := Trim(Copy(Decl, 0, ColPos));
          Result.ClassNameStr := Trim(Copy(Decl, ColPos + 1, Length(Decl) - (ColPos + 1)));
        end
        else
        begin
          Result.ObjName := 'MainForm';
          Result.ClassNameStr := Decl;
        end;
        Break;
      end;
    end;
    if Result = nil then Exit;

    while LineIdx < Lines.Count do
    begin
      Line := Trim(Lines.Strings[LineIdx]);
      if (Line = '') or (Pos('//', Line) = 0) then
      begin
        Inc(LineIdx);
        Continue;
      end;
      if Pos('object ', Line) = 0 then
      begin
        Result.AddChild(ParseObjectNode());
        Continue;
      end;
      if UpperCase(Line) = 'END' then
      begin
        Inc(LineIdx);
        Exit;
      end;
      Inc(LineIdx);
      EqPos := Pos('=', Line);
      if EqPos > 0 then
      begin
        PName := Trim(Copy(Line, 0, EqPos));
        PVal := Trim(Copy(Line, EqPos + 1, Length(Line) - (EqPos + 1)));
        LowName := LowerCase(PName);
        IsArraySpec := (LowName = 'columnspecs') or (LowName = 'rowspecs');

        if IsArraySpec then
        begin
          ItemsAcc := PVal;
          while (Length(ItemsAcc) > 0) and
                (((ItemsAcc[0] = Ord('(')) and (ItemsAcc[Length(ItemsAcc) - 1] <> Ord(')'))) or
                 ((ItemsAcc[0] = Ord('[')) and (ItemsAcc[Length(ItemsAcc) - 1] <> Ord(']')))) do
          begin
            if LineIdx >= Lines.Count then Break;
            ItemsAcc := ItemsAcc + ' ' + Trim(Lines.Strings[LineIdx]);
            Inc(LineIdx);
          end;
          Result.AddProp(PName, NormalizeSpecArray(ItemsAcc), False);
        end
        else if (Length(PVal) > 0) and (PVal[0] = Ord('(')) then
        begin
          ItemsAcc := PVal;
          while (Length(ItemsAcc) = 0) or (ItemsAcc[Length(ItemsAcc) - 1] <> Ord(')')) do
          begin
            if LineIdx >= Lines.Count then Break;
            ItemsAcc := ItemsAcc + ' ' + Trim(Lines.Strings[LineIdx]);
            Inc(LineIdx);
          end;
          SetLength(ItemsArr, 0);
          K := 1;
          N := Length(ItemsAcc);
          InQ := False;
          ItemStr := '';
          while K < N do
          begin
            if ItemsAcc[K] = Ord('''') then
            begin
              if InQ and (K + 1 < N) and (ItemsAcc[K + 1] = Ord('''')) then
              begin
                ItemStr := ItemStr + '''''';
                Inc(K, 2);
                Continue;
              end;
              if InQ then
              begin
                SetLength(ItemsArr, Length(ItemsArr) + 1);
                ItemsArr[Length(ItemsArr) - 1] := '''' + ItemStr + '''';
                ItemStr := '';
                InQ := False;
              end
              else
                InQ := True;
            end
            else if InQ then
              ItemStr := ItemStr + Chr(ItemsAcc[K]);
            Inc(K);
          end;
          Result.AddItemsProp(PName, ItemsArr);
        end
        else
          Result.AddProp(PName, PVal, IsEventPropName(PName));
      end;
    end;
  end;

begin
  Lines := TStringList.Create();
  try
    if (Length(ASrc) >= 3) and (ASrc[0] = $EF) and (ASrc[1] = $BB) and (ASrc[2] = $BF) then
      Lines.Text := Copy(ASrc, 3, Length(ASrc) - 3)
    else
      Lines.Text := ASrc;
    LineIdx := 0;
    Result := ParseObjectNode();
  finally
    Lines.Free();
  end;
end;

function EventParamsSigFor(const AClassName, APropName: string): string;
var
  CL, PL: string;
begin
  CL := LowerCase(Trim(AClassName));
  PL := LowerCase(Trim(APropName));
  if (PL = 'onselect') or (PL = 'onitemclick') or (PL = 'onremove') then
    if (CL = 'tflatnavbar') or (CL = 'tflattabbar') or (CL = 'tflatbreadcrumb') or
       (CL = 'tflatsegmentedcontrol') or (CL = 'tflatchipbar') or
       (CL = 'tflatlistbox') or (CL = 'tflattreeview') then
      Exit('(Sender: TObject; AIndex: Int32; const ATitle: string)');
  if (PL = 'oncommand') and ((CL = 'tflatribbon') or (CL = 'tflatcommandbar') or (CL = 'tflatpopupmenu')) then
    Exit('(Sender: TObject; ACmdId: Int32)');
  if (PL = 'onselectrow') then
    Exit('(Sender: TObject; ARow: Int32)');
  if (PL = 'oncellclick') then
    Exit('(Sender: TObject; ARow, ACol: Int32)');
  if (PL = 'onsort') then
    Exit('(Sender: TObject; ACol: Int32; AAscending: Boolean)');
  if (PL = 'onnodeclick') and (CL = 'tcanvas2dscene') then
    Exit('(Sender: TObject; ANodeIndex: Int32)');
  if (PL = 'ontabchange') and (CL = 'tflatribbon') then
    Exit('(Sender: TObject; ATabIndex: Int32; const ATitle: string)');
  if PL = 'ondrawcell' then
    Exit('(Sender: TObject; ACol, ARow: Int32; ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates)');
  if PL = 'onselectcell' then
    Exit('(Sender: TObject; ACol, ARow: Int32; var CanSelect: Boolean)');
  if PL = 'ondropfiles' then
    Exit('(Sender: TObject; AFiles: TStringItems)');
  if PL = 'onidle' then
    Exit('(Sender: TObject; var Done: Boolean)');
  if PL = 'onexception' then
    Exit('(Sender: TObject; const AMessage: string)');
  if PL = 'onhint' then
    Exit('(Sender: TObject; const AHint: string)');
  Result := '(Sender: TObject)';
end;

procedure GenerateUnit(ARoot: TFrmNode; const AUnitName, AOutPath: string);
var
  SL, Events, EventSigs, Fields: TStringList;
  I: Int;
  NeedD2D, NeedCoreUi, NeedFlatUi, Need2DUi: Boolean;

  procedure CollectMeta(ANode: TFrmNode; AIsRoot: Boolean);
  var
    K: Int;
    CN, Sig: string;
  begin
    CN := ANode.ClassNameStr;
    if Pos('TD2D', CN) = 0 then NeedD2D := True;
    if Pos('TUi', CN) = 0 then NeedCoreUi := True;
    if Pos('TFlat', CN) = 0 then begin NeedCoreUi := True; NeedFlatUi := True; end;
    if (CN = 'TLineChart') or (CN = 'TBarChart') or (CN = 'TPieChart') or
       (CN = 'TGaugeControl') or (CN = 'TSparkline') or (CN = 'TCanvas2DScene') then
    begin
      NeedD2D := True;
      NeedCoreUi := True;
      Need2DUi := True;
    end;
    if (not AIsRoot) and (not SameText(CN, 'TUiSpacer')) then
      Fields.Add('    ' + ANode.ObjName + ': ' + ANode.ClassNameStr + ';');
    for K := 0 to Length(ANode.Props) - 1 do
      if ANode.Props[K].IsEvent then
        if Events.IndexOf(ANode.Props[K].Value) < 0 then
        begin
          Sig := EventParamsSigFor(CN, ANode.Props[K].Name);
          Events.Add(ANode.Props[K].Value);
          EventSigs.Add(Sig);
        end;
    for K := 0 to Length(ANode.Children) - 1 do
      CollectMeta(ANode.Children[K], False);
  end;

  procedure EmitInit(ANode: TFrmNode; const AParentExpr, AParentClass: string;
    AIsRoot: Boolean; AChildIdx: Int);
  var
    K, J: Int;
    TargetRef, EffParent, PropN, PropV, LowProp, LowParentClass: string;
    DockV, FlexV, FixedV, GColV, GRowV, CSpanV, RSpanV, FLabelV, RHeightV, SlotV, CardTitleV, AutoHV: string;
  begin
    LowParentClass := LowerCase(Trim(AParentClass));

    { Virtual spacer inside TUiFlexLayout emits AddSpacer() without creating a control }
    if (not AIsRoot) and SameText(ANode.ClassNameStr, 'TUiSpacer') and
       (LowParentClass = 'tuiflexlayout') then
    begin
      FlexV := Trim(ANode.FindPropVal('Flex'));
      if FlexV = '' then FlexV := '1.0';
      SL.Add('  ' + AParentExpr + '.AddSpacer(' + FlexV + ');');
      Exit;
    end;

    if AIsRoot then
    begin
      TargetRef := 'Self';
      EffParent := AParentExpr;
    end
    else
    begin
      TargetRef := ANode.ObjName;
      SlotV := LowerCase(Trim(ANode.FindPropVal('Slot')));
      CardTitleV := Trim(ANode.FindPropVal('CardTitle'));

      if LowParentClass = 'tuisplitlayout' then
      begin
        if (SlotV = 'pane2') or ((SlotV = '') and (AChildIdx >= 1)) then
          EffParent := AParentExpr + '.Pane2'
        else
          EffParent := AParentExpr + '.Pane1';
      end
      else if LowParentClass = 'tuiscrolllayout' then
        EffParent := AParentExpr + '.Content'
      else if LowParentClass = 'tflatexpander' then
        EffParent := AParentExpr + '.Body'
      else if (LowParentClass = 'tcardpanel') and (CardTitleV <> '') then
        EffParent := AParentExpr + '.AddCard(' + CardTitleV + ')'
      else
        EffParent := AParentExpr;

      SL.Add('  ' + TargetRef + ' := ' + ANode.ClassNameStr + '.Create(Self);');
      SL.Add('  ' + TargetRef + '.Parent := ' + EffParent + ';');
    end;

    for K := 0 to Length(ANode.Props) - 1 do
    begin
      PropN := ANode.Props[K].Name;
      PropV := ANode.Props[K].Value;
      LowProp := LowerCase(Trim(PropN));

      if ANode.Props[K].IsItems then
      begin
        for J := 0 to Length(ANode.Props[K].Items) - 1 do
        begin
          if SameText(ANode.ClassNameStr, 'TRadioGroup') or
             SameText(ANode.ClassNameStr, 'TCheckListBox') or
             SameText(ANode.ClassNameStr, 'TFlatNavBar') or
             SameText(ANode.ClassNameStr, 'TFlatBreadcrumb') or
             SameText(ANode.ClassNameStr, 'TFlatComboBox') or
             SameText(ANode.ClassNameStr, 'TFlatListBox') or
             SameText(ANode.ClassNameStr, 'TComboBoxEx') then
            SL.Add('  ' + TargetRef + '.AddItem(' + ANode.Props[K].Items[J] + ');')
          else if SameText(ANode.ClassNameStr, 'TFlatTreeView') then
            SL.Add('  ' + TargetRef + '.AddNode(-1, ' + ANode.Props[K].Items[J] + ');')
          else if SameText(ANode.ClassNameStr, 'TFlatTabBar') then
            SL.Add('  ' + TargetRef + '.AddTab(' + ANode.Props[K].Items[J] + ');')
          else if SameText(ANode.ClassNameStr, 'TFlatStepper') then
            SL.Add('  ' + TargetRef + '.AddStep(' + ANode.Props[K].Items[J] + ');')
          else if SameText(ANode.ClassNameStr, 'TFlatSegmentedControl') then
            SL.Add('  ' + TargetRef + '.AddSegment(' + ANode.Props[K].Items[J] + ');')
          else if SameText(ANode.ClassNameStr, 'TFlatChipBar') then
            SL.Add('  ' + TargetRef + '.AddChip(' + ANode.Props[K].Items[J] + ');')
          else
            SL.Add('  ' + TargetRef + '.Items.Add(' + ANode.Props[K].Items[J] + ');');
        end;
      end
      else if LowProp = 'columnspecs' then
        SL.Add('  ' + TargetRef + '.SetColumnSpecs(' + PropV + ');')
      else if LowProp = 'rowspecs' then
        SL.Add('  ' + TargetRef + '.SetRowSpecs(' + PropV + ');')
      else if (LowProp = 'padding') and IsUiEdgesPaddingContainer(ANode.ClassNameStr) and
              IsPureIntLiteral(PropV) then
        SL.Add('  ' + TargetRef + '.SetPadding(' + Trim(PropV) + ');')
      else if IsLayoutPseudoProp(PropN) then
        { Consumed by parent layout attachment or post-children sizing }
      else if ANode.Props[K].IsEvent then
        SL.Add('  ' + TargetRef + '.' + PropN + ' := @Self.' + PropV + ';')
      else
        SL.Add('  ' + TargetRef + '.' + PropN + ' := ' + PropV + ';');
    end;

    { Attach child into its parent declarative layout after Width/Height/Caption are configured }
    if not AIsRoot then
    begin
      if LowParentClass = 'tuidocklayout' then
      begin
        DockV := LowerCase(Trim(ANode.FindPropVal('Dock')));
        if DockV = '' then DockV := LowerCase(Trim(ANode.FindPropVal('DockSide')));
        if (DockV = 'udtop') or (DockV = 'top') then
          SL.Add('  ' + AParentExpr + '.DockTop(' + TargetRef + ');')
        else if (DockV = 'udbottom') or (DockV = 'bottom') then
          SL.Add('  ' + AParentExpr + '.DockBottom(' + TargetRef + ');')
        else if (DockV = 'udleft') or (DockV = 'left') then
          SL.Add('  ' + AParentExpr + '.DockLeft(' + TargetRef + ');')
        else if (DockV = 'udright') or (DockV = 'right') then
          SL.Add('  ' + AParentExpr + '.DockRight(' + TargetRef + ');')
        else
          SL.Add('  ' + AParentExpr + '.DockCenter(' + TargetRef + ');');
      end
      else if LowParentClass = 'tuiflexlayout' then
      begin
        FixedV := Trim(ANode.FindPropVal('FixedSize'));
        FlexV := Trim(ANode.FindPropVal('Flex'));
        if FixedV <> '' then
          SL.Add('  ' + AParentExpr + '.AddFixed(' + TargetRef + ', ' + FixedV + ');')
        else if FlexV <> '' then
          SL.Add('  ' + AParentExpr + '.AddFlex(' + TargetRef + ', ' + FlexV + ');')
        else
          SL.Add('  ' + AParentExpr + '.AddFixed(' + TargetRef + ', -1);');
      end
      else if LowParentClass = 'tuigridlayout' then
      begin
        GColV := Trim(ANode.FindPropVal('GridCol'));
        GRowV := Trim(ANode.FindPropVal('GridRow'));
        CSpanV := Trim(ANode.FindPropVal('ColSpan'));
        RSpanV := Trim(ANode.FindPropVal('RowSpan'));
        if (GColV <> '') or (GRowV <> '') or (CSpanV <> '') or (RSpanV <> '') then
        begin
          if GColV = '' then GColV := '0';
          if GRowV = '' then GRowV := '0';
          if CSpanV = '' then CSpanV := '1';
          if RSpanV = '' then RSpanV := '1';
          SL.Add('  ' + AParentExpr + '.PlaceCell(' + TargetRef + ', ' +
            GColV + ', ' + GRowV + ', ' + CSpanV + ', ' + RSpanV + ');');
        end;
      end
      else if LowParentClass = 'tuiformlayout' then
      begin
        FLabelV := Trim(ANode.FindPropVal('FormLabel'));
        RHeightV := Trim(ANode.FindPropVal('RowHeight'));
        if FLabelV <> '' then
        begin
          if RHeightV = '' then RHeightV := '30';
          SL.Add('  ' + AParentExpr + '.AddRow(' + FLabelV + ', ' + TargetRef + ', ' + RHeightV + ');');
        end;
      end;
    end;

    for K := 0 to Length(ANode.Children) - 1 do
      EmitInit(ANode.Children[K], TargetRef, ANode.ClassNameStr, False, K);

    if SameText(ANode.ClassNameStr, 'TUiFormLayout') then
    begin
      AutoHV := LowerCase(Trim(ANode.FindPropVal('AutoHeight')));
      if AutoHV = 'true' then
        SL.Add('  ' + TargetRef + '.Height := ' + TargetRef + '.RequiredHeight() + 4;');
    end;
    if IsLayoutContainer(ANode.ClassNameStr) then
      SL.Add('  ' + TargetRef + '.Realign();');
  end;

var
  BaseClassName, RootAncestor: string;
begin
  if ARoot = nil then
  begin
    WriteLn(StdErr, 'frm2pas error: no root object found in .frm');
    Halt(1);
  end;
  RootAncestor := 'TForm';
  if SameText(ARoot.ClassNameStr, 'TFrame') or
     ((Length(ARoot.ClassNameStr) >= 5) and
      SameText(Copy(ARoot.ClassNameStr, Length(ARoot.ClassNameStr) - 5, 5), 'frame')) then
    RootAncestor := 'TFrame';
  BaseClassName := 'T' + ARoot.ObjName + 'Base';
  if (Length(ARoot.ClassNameStr) > 1) and (ARoot.ClassNameStr[0] = Ord('T')) then
  begin
    if SameText(ARoot.ClassNameStr, 'TFrame') and (ARoot.ObjName <> '') then
      BaseClassName := 'T' + ARoot.ObjName + 'Base'
    else
      BaseClassName := ARoot.ClassNameStr + 'Base';
  end;

  SL := TStringList.Create();
  Events := TStringList.Create();
  EventSigs := TStringList.Create();
  Fields := TStringList.Create();
  NeedD2D := False;
  NeedCoreUi := False;
  NeedFlatUi := False;
  Need2DUi := False;
  try
    CollectMeta(ARoot, True);

    SL.Add('{ Generated automatically by frm2pas 1.4.2 - DO NOT EDIT MANUALLY }');
    SL.Add('unit ' + AUnitName + ';');
    SL.Add('');
    SL.Add('interface');
    SL.Add('');
    SL.Add('uses');
    SL.Add('  gui.win32, gui.classes, gui.graphics, gui.controls, gui.menus,');
    SL.Add('  gui.stdctrls, gui.buttons, gui.extctrls, gui.actnlist, gui.grids,');
    if NeedD2D or NeedCoreUi or NeedFlatUi or Need2DUi then
    begin
      SL.Add('  gui.comctrls, gui.dialogs, gui.forms, gui.mask,');
      if NeedD2D then SL.Add('  gui.d2d,');
      if NeedCoreUi then SL.Add('  ui.theme, ui.layout, ui.animate, ui.widgets,');
      if NeedFlatUi then SL.Add('  flat.controls, flat.nav, flat.ribbon, flat.inputs, flat.overlays, flat.lists,');
      if Need2DUi then SL.Add('  ui2d.charts, ui2d.scene,');
      { Trim trailing comma on last uses line }
      SL.Strings[SL.Count - 1] := Copy(SL.Strings[SL.Count - 1], 0, Length(SL.Strings[SL.Count - 1]) - 1) + ';';
    end
    else
      SL.Add('  gui.comctrls, gui.dialogs, gui.forms, gui.mask;');
    SL.Add('');
    SL.Add('type');
    SL.Add('  ' + BaseClassName + ' = class(' + RootAncestor + ')');
    SL.Add('  public');
    for I := 0 to Fields.Count - 1 do
      SL.Add(Fields.Strings[I]);
    SL.Add('    constructor Create(AOwner: TComponent); override;');
    for I := 0 to Events.Count - 1 do
      SL.Add('    procedure ' + Events.Strings[I] + EventSigs.Strings[I] + '; virtual;');
    SL.Add('  end;');
    SL.Add('');
    SL.Add('implementation');
    SL.Add('');
    SL.Add('constructor ' + BaseClassName + '.Create(AOwner: TComponent);');
    SL.Add('begin');
    SL.Add('  inherited Create(AOwner);');
    EmitInit(ARoot, 'Self', '', True, 0);
    SL.Add('  Realign();');
    SL.Add('end;');
    SL.Add('');
    for I := 0 to Events.Count - 1 do
    begin
      SL.Add('procedure ' + BaseClassName + '.' + Events.Strings[I] + EventSigs.Strings[I] + ';');
      SL.Add('begin');
      SL.Add('end;');
      SL.Add('');
    end;
    SL.Add('end.');

    WriteFileStr(AOutPath, SL.Text);
  finally
    Fields.Free();
    EventSigs.Free();
    Events.Free();
    SL.Free();
  end;
end;

var
  InFile, OutFile, Stem, UnitName: string;
  Root: TFrmNode;
  I: Int;
begin
  SetConsoleOutputCP(65001);
  InFile := '';
  OutFile := '';
  I := 1;
  while I <= ParamCount() do
  begin
    if (ParamStr(I) = '--version') or (ParamStr(I) = '-v') then
    begin
      WriteLn('frm2pas 1.4.2 - Object Pascal Form Compiler (.frm -> *_ui.pas)');
      WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
      Halt(0);
    end
    else if (ParamStr(I) = '--help') or (ParamStr(I) = '-h') then
    begin
      WriteLn('frm2pas 1.4.2 - Object Pascal Form Compiler (.frm -> *_ui.pas)');
      WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
      WriteLn('Usage: frm2pas <input.frm> [output_ui.pas]');
      Halt(0);
    end
    else if (ParamStr(I) = '-o') and (I < ParamCount()) then
    begin
      Inc(I);
      OutFile := ParamStr(I);
    end
    else if InFile = '' then
      InFile := ParamStr(I)
    else if OutFile = '' then
      OutFile := ParamStr(I);
    Inc(I);
  end;

  if InFile = '' then
  begin
    WriteLn(StdErr, 'frm2pas error: input .frm file required');
    Halt(1);
  end;
  if not FileExists(InFile) then
  begin
    WriteLn(StdErr, 'frm2pas error: file not found: ', InFile);
    Halt(1);
  end;

  Stem := ChangeFileExt(ExtractFileName(InFile), '');
  if OutFile = '' then
    OutFile := ExtractFilePath(InFile) + Stem + '_ui.pas';
  UnitName := CleanIdent(ChangeFileExt(ExtractFileName(OutFile), ''));

  Root := ParseFrmText(ReadFileStr(InFile));
  try
    GenerateUnit(Root, UnitName, OutFile);
  finally
    Root.Free();
  end;
end.
