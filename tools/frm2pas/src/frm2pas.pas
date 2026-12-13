{
  frm2pas — Clean-room Object Pascal Form Compiler (.frm -> *_ui.pas)
  Compile-time code generation (Option A): parses declarative .frm object trees
  and emits strongly typed GUI TForm base units without runtime RTTI overhead.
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

function ParseFrmText(const ASrc: string): TFrmNode;
var
  Lines: TStringList;
  LineIdx: Int;

  function ParseObjectNode(): TFrmNode;
  var
    Line, Decl, PName, PVal, ItemsAcc, ItemStr: string;
    ColPos, EqPos, K, N: Int;
    InQ: Boolean;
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
        if (Length(PVal) > 0) and (PVal[0] = Ord('(')) then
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

procedure GenerateUnit(ARoot: TFrmNode; const AUnitName, AOutPath: string);
var
  SL, Events, Fields: TStringList;
  I: Int;
  NeedD2D, NeedCoreUi, NeedFlatUi, Need2DUi: Boolean;

  procedure CollectMeta(ANode: TFrmNode; AIsRoot: Boolean);
  var
    K: Int;
    CN: string;
  begin
    CN := ANode.ClassNameStr;
    if Pos('TD2D', CN) = 0 then NeedD2D := True;
    if (Pos('TUi', CN) = 0) then NeedCoreUi := True;
    if (Pos('TFlat', CN) = 0) then begin NeedCoreUi := True; NeedFlatUi := True; end;
    if (CN = 'TLineChart') or (CN = 'TBarChart') or (CN = 'TPieChart') or
       (CN = 'TGaugeControl') or (CN = 'TSparkline') or (CN = 'TCanvas2DScene') then
    begin
      NeedD2D := True;
      NeedCoreUi := True;
      Need2DUi := True;
    end;
    if not AIsRoot then
      Fields.Add('    ' + ANode.ObjName + ': ' + ANode.ClassNameStr + ';');
    for K := 0 to Length(ANode.Props) - 1 do
      if ANode.Props[K].IsEvent then
        if Events.IndexOf(ANode.Props[K].Value) < 0 then
          Events.Add(ANode.Props[K].Value);
    for K := 0 to Length(ANode.Children) - 1 do
      CollectMeta(ANode.Children[K], False);
  end;

  procedure EmitInit(ANode: TFrmNode; const AParentExpr: string; AIsRoot: Boolean);
  var
    K, J: Int;
    TargetRef, PropN, PropV: string;
  begin
    if AIsRoot then
      TargetRef := 'Self'
    else
    begin
      TargetRef := ANode.ObjName;
      SL.Add('  ' + TargetRef + ' := ' + ANode.ClassNameStr + '.Create(Self);');
      SL.Add('  ' + TargetRef + '.Parent := ' + AParentExpr + ';');
    end;

    for K := 0 to Length(ANode.Props) - 1 do
    begin
      PropN := ANode.Props[K].Name;
      PropV := ANode.Props[K].Value;
      if ANode.Props[K].IsItems then
      begin
        for J := 0 to Length(ANode.Props[K].Items) - 1 do
        begin
          if (ANode.ClassNameStr = 'TRadioGroup') or (ANode.ClassNameStr = 'TCheckListBox') then
            SL.Add('  ' + TargetRef + '.AddItem(' + ANode.Props[K].Items[J] + ');')
          else
            SL.Add('  ' + TargetRef + '.Items.Add(' + ANode.Props[K].Items[J] + ');');
        end;
      end
      else if ANode.Props[K].IsEvent then
        SL.Add('  ' + TargetRef + '.' + PropN + ' := @Self.' + PropV + ';')
      else
        SL.Add('  ' + TargetRef + '.' + PropN + ' := ' + PropV + ';');
    end;

    for K := 0 to Length(ANode.Children) - 1 do
      EmitInit(ANode.Children[K], TargetRef, False);
  end;

var
  BaseClassName: string;
begin
  if ARoot = nil then
  begin
    WriteLn(StdErr, 'frm2pas error: no root object found in .frm');
    Halt(1);
  end;
  BaseClassName := 'T' + ARoot.ObjName + 'Base';
  if (Length(ARoot.ClassNameStr) > 1) and (ARoot.ClassNameStr[0] = Ord('T')) then
    BaseClassName := ARoot.ClassNameStr + 'Base';

  SL := TStringList.Create();
  Events := TStringList.Create();
  Fields := TStringList.Create();
  NeedD2D := False;
  NeedCoreUi := False;
  NeedFlatUi := False;
  Need2DUi := False;
  try
    CollectMeta(ARoot, True);

    SL.Add('{ Generated automatically by frm2pas 1.2.0 - DO NOT EDIT MANUALLY }');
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
      if NeedFlatUi then SL.Add('  flat.controls, flat.nav, flat.ribbon,');
      if Need2DUi then SL.Add('  ui2d.charts, ui2d.scene,');
      { Trim trailing comma on last uses line }
      SL.Strings[SL.Count - 1] := Copy(SL.Strings[SL.Count - 1], 0, Length(SL.Strings[SL.Count - 1]) - 1) + ';';
    end
    else
      SL.Add('  gui.comctrls, gui.dialogs, gui.forms, gui.mask;');
    SL.Add('');
    SL.Add('type');
    SL.Add('  ' + BaseClassName + ' = class(TForm)');
    SL.Add('  public');
    for I := 0 to Fields.Count - 1 do
      SL.Add(Fields.Strings[I]);
    SL.Add('    constructor Create(AOwner: TComponent); override;');
    for I := 0 to Events.Count - 1 do
      SL.Add('    procedure ' + Events.Strings[I] + '(Sender: TObject); virtual;');
    SL.Add('  end;');
    SL.Add('');
    SL.Add('implementation');
    SL.Add('');
    SL.Add('constructor ' + BaseClassName + '.Create(AOwner: TComponent);');
    SL.Add('begin');
    SL.Add('  inherited Create(AOwner);');
    EmitInit(ARoot, 'Self', True);
    SL.Add('  Realign();');
    SL.Add('end;');
    SL.Add('');
    for I := 0 to Events.Count - 1 do
    begin
      SL.Add('procedure ' + BaseClassName + '.' + Events.Strings[I] + '(Sender: TObject);');
      SL.Add('begin');
      SL.Add('end;');
      SL.Add('');
    end;
    SL.Add('end.');

    WriteFileStr(AOutPath, SL.Text);
  finally
    Fields.Free();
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
      WriteLn('frm2pas 1.2.0 - Object Pascal Form Compiler (.frm -> *_ui.pas)');
      WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
      Halt(0);
    end
    else if (ParamStr(I) = '--help') or (ParamStr(I) = '-h') then
    begin
      WriteLn('frm2pas 1.2.0 - Object Pascal Form Compiler (.frm -> *_ui.pas)');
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
