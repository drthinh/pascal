{
  .frm Form Parser, Visual Preview Canvas (TFrmPreviewBox) & frm2pas.exe Runner
  Supports both traditional Left/Top/Align controls and declarative libcoreui layouts
  (TUiDockLayout, TUiSplitLayout, TUiFlexLayout, TUiGridLayout, TUiFormLayout, TUiStackLayout, TUiScrollLayout).
}
unit ide.frmpreview;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.extctrls,
  ide.proc;

type
  TFrmNode = record
    Name: string;
    ClassName: string;
    Caption: string;
    Align: string;
    Left: Int32;
    Top: Int32;
    Width: Int32;
    Height: Int32;
    ParentIdx: Int32;
    AbsX: Int32;
    AbsY: Int32;
    RenderW: Int32;
    RenderH: Int32;
    Dock: string;
    Slot: string;
    Orientation: string;
    Gap: Int32;
    Padding: Int32;
    LabelWidth: Int32;
    Columns: Int32;
    GridCol: Int32;
    GridRow: Int32;
    ColSpan: Int32;
    RowSpan: Int32;
    HasGridPos: Boolean;
    Flex: Float32;
    FixedSize: Int32;
    FormLabel: string;
    RowHeight: Int32;
    Ratio: Float32;
    ExtraLines: TStringArray;
  end;
  TFrmNodeList = array of TFrmNode;

  TFrmSelectNodeEvent = procedure(Sender: TObject; ANodeIndex: Int32) of object;

  TFrmPreviewBox = class(TPaintBox)
  private
    FNodes: TFrmNodeList;
    FSelectedIdx: Int32;
    FDragMode: Int32;
    FDragStartX: Int32;
    FDragStartY: Int32;
    FOrigLeft: Int32;
    FOrigTop: Int32;
    FOrigW: Int32;
    FOrigH: Int32;
    FDragMoved: Boolean;
    FOnSelectNode: TFrmSelectNodeEvent;
    FOnNodesChanged: TNotifyEvent;
    procedure ComputeNodeChildren(APIdx: Int; ACX, ACY, ACW, ACH: Int32);
    procedure ComputeLayout;
    function HitHandle(const ANode: TFrmNode; AX, AY: Int32): Int32;
    function NameExists(const AName: string): Boolean;
  protected
    procedure DoPaint; override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure LoadFromText(const AFrmText: string);
    function NodeCount(): Int32;
    function GetNode(AIdx: Int32): TFrmNode;
    function AddComponent(const AClassName, ANamePrefix: string): Int32;
    function DeleteSelected(): Boolean;
    function UpdateNodeProperty(AIdx: Int32; const AName, ACaption, AAlign: string;
      ALeft, ATop, AW, AH: Int32): Boolean;
    function ToFrmText(): string;
    property SelectedIndex: Int32 read FSelectedIdx write FSelectedIdx;
    property OnSelectNode: TFrmSelectNodeEvent read FOnSelectNode write FOnSelectNode;
    property OnNodesChanged: TNotifyEvent read FOnNodesChanged write FOnNodesChanged;
  end;

procedure ParseFrmText(const AText: string; out ANodes: TFrmNodeList);
function SerializeFrmNodes(const ANodes: TFrmNodeList): string;
function CompileFrmWithTool(const AFrm2PasExe, AFrmPath: string; out ALog: string): Boolean;

implementation

function StripQuotes(const S: string): string;
var
  T: string;
begin
  T := Trim(S);
  if (Length(T) >= 2) and (T[0] = '''') and (T[Length(T) - 1] = '''') then
    Result := Copy(T, 1, Length(T) - 2)
  else
    Result := T;
end;

function ParseFloatSimple(const S: string; ADefault: Float32): Float32;
var
  T: string;
  I, N, DecDiv: Int;
  Neg, InDec: Boolean;
  Acc: Float32;
  Ch: Byte;
begin
  T := Trim(S);
  N := Length(T);
  if N = 0 then Exit(ADefault);
  I := 0;
  Neg := False;
  if T[0] = '-' then begin Neg := True; Inc(I); end
  else if T[0] = '+' then Inc(I);
  if I >= N then Exit(ADefault);
  Acc := 0.0;
  InDec := False;
  DecDiv := 1;
  while I < N do
  begin
    Ch := UInt8(T[I]);
    if (Ch = Ord('.')) and (not InDec) then
      InDec := True
    else if (Ch >= Ord('0')) and (Ch <= Ord('9')) then
    begin
      if not InDec then
        Acc := Acc * 10.0 + Float32(Ch - Ord('0'))
      else
      begin
        DecDiv := DecDiv * 10;
        Acc := Acc + Float32(Ch - Ord('0')) / Float32(DecDiv);
      end;
    end
    else
      Exit(ADefault);
    Inc(I);
  end;
  if Neg then Result := -Acc else Result := Acc;
end;

function IsLayoutClassStr(const S: string): Boolean;
var
  L: string;
begin
  L := LowerAsciiStr(Trim(S));
  Result := (L = 'tuidocklayout') or (L = 'tuisplitlayout') or
            (L = 'tuiflexlayout') or (L = 'tuigridlayout') or
            (L = 'tuistacklayout') or (L = 'tuiwraplayout') or
            (L = 'tuiformlayout') or (L = 'tuiscrolllayout');
end;

procedure AppendExtraLine(var ANode: TFrmNode; const ALine: string);
var
  N: Int;
begin
  N := Length(ANode.ExtraLines);
  SetLength(ANode.ExtraLines, N + 1);
  ANode.ExtraLines[N] := ALine;
end;

procedure InitDefaultFrmNode(var ANode: TFrmNode; const AName, AClass: string; AParentIdx: Int32);
begin
  ANode.Name := AName;
  ANode.ClassName := AClass;
  ANode.Caption := '';
  ANode.Align := 'alNone';
  ANode.Left := 0;
  ANode.Top := 0;
  if AParentIdx < 0 then
  begin
    ANode.Width := 480;
    ANode.Height := 340;
  end
  else
  begin
    ANode.Width := 120;
    ANode.Height := 28;
  end;
  ANode.ParentIdx := AParentIdx;
  ANode.AbsX := 0;
  ANode.AbsY := 0;
  ANode.RenderW := ANode.Width;
  ANode.RenderH := ANode.Height;
  ANode.Dock := '';
  ANode.Slot := '';
  ANode.Orientation := '';
  ANode.Gap := 8;
  ANode.Padding := 8;
  ANode.LabelWidth := 130;
  ANode.Columns := 2;
  ANode.GridCol := 0;
  ANode.GridRow := 0;
  ANode.ColSpan := 1;
  ANode.RowSpan := 1;
  ANode.HasGridPos := False;
  ANode.Flex := 0.0;
  ANode.FixedSize := -1;
  ANode.FormLabel := '';
  ANode.RowHeight := 30;
  ANode.Ratio := 0.25;
  SetLength(ANode.ExtraLines, 0);
end;

procedure ParseFrmText(const AText: string; out ANodes: TFrmNodeList);
var
  Lines: TStringArray;
  Stack: array of Int32;
  I, Sp, EqP, ColonP, CurIdx, ParentIdx, N: Int;
  Line, NameStr, ClassStr, Key, Val: string;
  Node: TFrmNode;
begin
  SetLength(ANodes, 0);
  SetLength(Stack, 0);
  SplitLines(AText, Lines);

  I := 0;
  while I < Length(Lines) do
  begin
    Line := Trim(Lines[I]);
    Inc(I);
    if Line = '' then Continue;

    if StrStartsWithCI(Line, 'object ') then
    begin
      ColonP := Pos(':', Line);
      if ColonP > 7 then
      begin
        NameStr := Trim(Copy(Line, 7, ColonP - 7));
        ClassStr := Trim(Copy(Line, ColonP + 1, Length(Line) - ColonP - 1));
      end
      else
      begin
        NameStr := Trim(Copy(Line, 7, Length(Line) - 7));
        ClassStr := 'TControl';
      end;

      if Length(Stack) > 0 then ParentIdx := Stack[Length(Stack) - 1]
      else ParentIdx := -1;

      InitDefaultFrmNode(Node, NameStr, ClassStr, ParentIdx);
      if LowerAsciiStr(ClassStr) = 'tuidocklayout' then
      begin
        Node.Padding := 0;
        Node.Gap := 0;
      end;

      CurIdx := Int32(Length(ANodes));
      SetLength(ANodes, CurIdx + 1);
      ANodes[CurIdx] := Node;

      N := Length(Stack);
      SetLength(Stack, N + 1);
      Stack[N] := CurIdx;
    end
    else if LowerAsciiStr(Line) = 'end' then
    begin
      if Length(Stack) > 0 then
        SetLength(Stack, Length(Stack) - 1);
    end
    else if Length(Stack) > 0 then
    begin
      CurIdx := Stack[Length(Stack) - 1];
      EqP := Pos('=', Line);
      if EqP > 0 then
      begin
        Key := LowerAsciiStr(Trim(Copy(Line, 0, EqP)));
        Val := Trim(Copy(Line, EqP + 1, Length(Line) - EqP - 1));
        if (Length(Val) > 0) and (Val[0] = '(') and (Val[Length(Val) - 1] <> ')') then
        begin
          while (I < Length(Lines)) and (Val[Length(Val) - 1] <> ')') do
          begin
            Val := Val + #10'    ' + Trim(Lines[I]);
            Inc(I);
          end;
          Line := Trim(Copy(Line, 0, EqP)) + ' = ' + Val;
        end;

        if (Key = 'caption') or (Key = 'text') or (Key = 'simpletext') then
        begin
          ANodes[CurIdx].Caption := StripQuotes(Val);
          if Key <> 'caption' then AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'left' then ANodes[CurIdx].Left := Int32(StrToIntTiny(Val))
        else if Key = 'top' then ANodes[CurIdx].Top := Int32(StrToIntTiny(Val))
        else if Key = 'width' then
        begin
          ANodes[CurIdx].Width := Int32(StrToIntTiny(Val));
          ANodes[CurIdx].RenderW := ANodes[CurIdx].Width;
        end
        else if Key = 'height' then
        begin
          ANodes[CurIdx].Height := Int32(StrToIntTiny(Val));
          ANodes[CurIdx].RenderH := ANodes[CurIdx].Height;
        end
        else if Key = 'align' then ANodes[CurIdx].Align := Val
        else if (Key = 'dock') or (Key = 'dockside') then
        begin
          ANodes[CurIdx].Dock := Val;
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'slot' then
        begin
          ANodes[CurIdx].Slot := Val;
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if (Key = 'orientation') or (Key = 'direction') then
        begin
          ANodes[CurIdx].Orientation := Val;
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if (Key = 'gap') or (Key = 'rowgap') or (Key = 'gapx') then
        begin
          ANodes[CurIdx].Gap := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'padding' then
        begin
          ANodes[CurIdx].Padding := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'labelwidth' then
        begin
          ANodes[CurIdx].LabelWidth := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'columns' then
        begin
          ANodes[CurIdx].Columns := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'gridcol' then
        begin
          ANodes[CurIdx].GridCol := Int32(StrToIntTiny(Val));
          ANodes[CurIdx].HasGridPos := True;
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'gridrow' then
        begin
          ANodes[CurIdx].GridRow := Int32(StrToIntTiny(Val));
          ANodes[CurIdx].HasGridPos := True;
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'colspan' then
        begin
          ANodes[CurIdx].ColSpan := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'rowspan' then
        begin
          ANodes[CurIdx].RowSpan := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'flex' then
        begin
          ANodes[CurIdx].Flex := ParseFloatSimple(Val, 1.0);
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'fixedsize' then
        begin
          ANodes[CurIdx].FixedSize := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'formlabel' then
        begin
          ANodes[CurIdx].FormLabel := StripQuotes(Val);
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'rowheight' then
        begin
          ANodes[CurIdx].RowHeight := Int32(StrToIntTiny(Val));
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else if Key = 'ratio' then
        begin
          ANodes[CurIdx].Ratio := ParseFloatSimple(Val, 0.25);
          AppendExtraLine(ANodes[CurIdx], Line);
        end
        else
          AppendExtraLine(ANodes[CurIdx], Line);
      end;
    end;
  end;
  Sp := 0; { keep compiler happy }
  if Sp < 0 then Exit;
end;

function EscapeFrmQuotes(const S: string): string;
var
  I: Int;
begin
  Result := '';
  for I := 0 to Length(S) - 1 do
  begin
    if Copy(S, I, 1) = '''' then Result := Result + ''''''
    else Result := Result + Copy(S, I, 1);
  end;
end;

procedure EmitFrmNodeRec(const ANodes: TFrmNodeList; AIdx, ADepth: Int; var AOut: string);
var
  I: Int;
  Ind, PInd: string;
  Node: TFrmNode;
  ParentIsLayout: Boolean;
begin
  Ind := '';
  for I := 1 to ADepth do Ind := Ind + '  ';
  PInd := Ind + '  ';
  Node := ANodes[AIdx];
  ParentIsLayout := (Node.ParentIdx >= 0) and (Node.ParentIdx < Int32(Length(ANodes))) and
                    IsLayoutClassStr(ANodes[Node.ParentIdx].ClassName);
  AOut := AOut + Ind + 'object ' + Node.Name + ': ' + Node.ClassName + #10;
  if Node.Caption <> '' then
    AOut := AOut + PInd + 'Caption = ''' + EscapeFrmQuotes(Node.Caption) + '''' + #10;
  if (Node.Left <> 0) or ((Node.ParentIdx >= 0) and (not ParentIsLayout)) then
    AOut := AOut + PInd + 'Left = ' + IntToStr(Node.Left) + #10;
  if (Node.Top <> 0) or ((Node.ParentIdx >= 0) and (not ParentIsLayout)) then
    AOut := AOut + PInd + 'Top = ' + IntToStr(Node.Top) + #10;
  AOut := AOut + PInd + 'Width = ' + IntToStr(Node.Width) + #10;
  AOut := AOut + PInd + 'Height = ' + IntToStr(Node.Height) + #10;
  if (Node.Align <> '') and (LowerAsciiStr(Node.Align) <> 'alnone') then
    AOut := AOut + PInd + 'Align = ' + Node.Align + #10;
  for I := 0 to Length(Node.ExtraLines) - 1 do
    AOut := AOut + PInd + Node.ExtraLines[I] + #10;
  for I := 0 to Length(ANodes) - 1 do
    if ANodes[I].ParentIdx = Int32(AIdx) then
      EmitFrmNodeRec(ANodes, I, ADepth + 1, AOut);
  AOut := AOut + Ind + 'end' + #10;
end;

function SerializeFrmNodes(const ANodes: TFrmNodeList): string;
var
  I: Int;
begin
  Result := '';
  for I := 0 to Length(ANodes) - 1 do
    if ANodes[I].ParentIdx < 0 then
      EmitFrmNodeRec(ANodes, I, 0, Result);
end;

function Snap8(AV: Int32): Int32;
begin
  if AV >= 0 then Result := ((AV + 4) div 8) * 8
  else Result := ((AV - 4) div 8) * 8;
end;

function AbsI32(AV: Int32): Int32;
begin
  if AV < 0 then Result := -AV else Result := AV;
end;

function CompileFrmWithTool(const AFrm2PasExe, AFrmPath: string; out ALog: string): Boolean;
var
  ExCode: Int32;
  Args: string;
begin
  ALog := '';
  if (not FileExistsW(AFrm2PasExe)) or (not FileExistsW(AFrmPath)) then
  begin
    ALog := 'frm2pas.exe or .frm file missing.';
    Exit(False);
  end;
  Args := '"' + NormalizeBackslashes(AFrmPath) + '"';
  if not RunCommandCapture(AFrm2PasExe, Args, ExtractFileDir(AFrmPath), ALog, ExCode) then
    Exit(False);
  Result := (ExCode = 0);
end;

{ TFrmPreviewBox }

constructor TFrmPreviewBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSelectedIdx := -1;
  FDragMode := 0;
  FDragMoved := False;
  Color := RGB(241, 245, 249);
end;

destructor TFrmPreviewBox.Destroy;
begin
  SetLength(FNodes, 0);
  inherited Destroy();
end;

procedure TFrmPreviewBox.ComputeNodeChildren(APIdx: Int; ACX, ACY, ACW, ACH: Int32);
var
  CIdx: array of Int;
  K, N, I, CurX, CurY, L, T, R, B, CW, CH, Pad, Gap: Int32;
  SplitPos, Cols, Row, Col, CellW, CellH, CS, RS, EdX, EdW, LW: Int32;
  FixedSum, Rem, X, Y, Avail: Int32;
  TotalFlex: Float32;
  LowCls, LowDock, LowAlign, LowSlot: string;
  IsHorz: Boolean;
begin
  SetLength(CIdx, 0);
  for I := 0 to Length(FNodes) - 1 do
    if FNodes[I].ParentIdx = Int32(APIdx) then
    begin
      N := Int32(Length(CIdx));
      SetLength(CIdx, N + 1);
      CIdx[N] := Int32(I);
    end;
  N := Int32(Length(CIdx));
  if N = 0 then Exit;

  LowCls := LowerAsciiStr(Trim(FNodes[APIdx].ClassName));
  Pad := FNodes[APIdx].Padding;
  if Pad < 0 then Pad := 0;
  Gap := FNodes[APIdx].Gap;
  if Gap < 0 then Gap := 0;

  if LowCls = 'tuidocklayout' then
  begin
    L := ACX + Pad; T := ACY + Pad; R := ACX + ACW - Pad; B := ACY + ACH - Pad;
    for K := 0 to N - 1 do
    begin
      I := CIdx[K];
      LowDock := LowerAsciiStr(Trim(FNodes[I].Dock));
      CW := FNodes[I].Width; if CW < 24 then CW := 160;
      CH := FNodes[I].Height; if CH < 16 then CH := 32;
      if (LowDock = 'udtop') or (LowDock = 'top') then
      begin
        FNodes[I].AbsX := L; FNodes[I].AbsY := T;
        FNodes[I].RenderW := R - L; FNodes[I].RenderH := CH;
        T := T + CH + Gap;
      end
      else if (LowDock = 'udbottom') or (LowDock = 'bottom') then
      begin
        FNodes[I].AbsX := L; FNodes[I].AbsY := B - CH;
        FNodes[I].RenderW := R - L; FNodes[I].RenderH := CH;
        B := B - CH - Gap;
      end
      else if (LowDock = 'udleft') or (LowDock = 'left') then
      begin
        FNodes[I].AbsX := L; FNodes[I].AbsY := T;
        FNodes[I].RenderW := CW; FNodes[I].RenderH := B - T;
        L := L + CW + Gap;
      end
      else if (LowDock = 'udright') or (LowDock = 'right') then
      begin
        FNodes[I].AbsX := R - CW; FNodes[I].AbsY := T;
        FNodes[I].RenderW := CW; FNodes[I].RenderH := B - T;
        R := R - CW - Gap;
      end
      else
      begin
        FNodes[I].AbsX := L; FNodes[I].AbsY := T;
        FNodes[I].RenderW := R - L; FNodes[I].RenderH := B - T;
      end;
      if FNodes[I].RenderW < 16 then FNodes[I].RenderW := 16;
      if FNodes[I].RenderH < 16 then FNodes[I].RenderH := 16;
      ComputeNodeChildren(I, FNodes[I].AbsX, FNodes[I].AbsY, FNodes[I].RenderW, FNodes[I].RenderH);
    end;
    Exit;
  end;

  if LowCls = 'tuisplitlayout' then
  begin
    IsHorz := LowerAsciiStr(Trim(FNodes[APIdx].Orientation)) <> 'uovertical';
    if FNodes[APIdx].Ratio <= 0.05 then FNodes[APIdx].Ratio := 0.25;
    if FNodes[APIdx].Ratio >= 0.95 then FNodes[APIdx].Ratio := 0.75;
    if IsHorz then SplitPos := Trunc(Float32(ACW - 6) * FNodes[APIdx].Ratio)
    else SplitPos := Trunc(Float32(ACH - 6) * FNodes[APIdx].Ratio);
    if SplitPos < 36 then SplitPos := 36;
    for K := 0 to N - 1 do
    begin
      I := CIdx[K];
      LowSlot := LowerAsciiStr(Trim(FNodes[I].Slot));
      if (LowSlot = 'pane2') or ((LowSlot = '') and (K >= 1)) then
      begin
        if IsHorz then
        begin FNodes[I].AbsX := ACX + SplitPos + 6; FNodes[I].AbsY := ACY; FNodes[I].RenderW := ACW - SplitPos - 6; FNodes[I].RenderH := ACH; end
        else
        begin FNodes[I].AbsX := ACX; FNodes[I].AbsY := ACY + SplitPos + 6; FNodes[I].RenderW := ACW; FNodes[I].RenderH := ACH - SplitPos - 6; end;
      end
      else
      begin
        if IsHorz then
        begin FNodes[I].AbsX := ACX; FNodes[I].AbsY := ACY; FNodes[I].RenderW := SplitPos; FNodes[I].RenderH := ACH; end
        else
        begin FNodes[I].AbsX := ACX; FNodes[I].AbsY := ACY; FNodes[I].RenderW := ACW; FNodes[I].RenderH := SplitPos; end;
      end;
      ComputeNodeChildren(I, FNodes[I].AbsX, FNodes[I].AbsY, FNodes[I].RenderW, FNodes[I].RenderH);
    end;
    Exit;
  end;

  if LowCls = 'tuiflexlayout' then
  begin
    IsHorz := LowerAsciiStr(Trim(FNodes[APIdx].Orientation)) <> 'uovertical';
    if IsHorz then Avail := ACW - Pad * 2 - (N - 1) * Gap else Avail := ACH - Pad * 2 - (N - 1) * Gap;
    if Avail < 20 then Avail := 20;
    FixedSum := 0;
    TotalFlex := 0.0;
    for K := 0 to N - 1 do
    begin
      I := CIdx[K];
      if FNodes[I].FixedSize >= 0 then FixedSum := FixedSum + FNodes[I].FixedSize
      else if FNodes[I].Flex > 0.0 then TotalFlex := TotalFlex + FNodes[I].Flex
      else if IsHorz then FixedSum := FixedSum + FNodes[I].Width
      else FixedSum := FixedSum + FNodes[I].Height;
    end;
    Rem := Avail - FixedSum;
    if Rem < 0 then Rem := 0;
    CurX := ACX + Pad; CurY := ACY + Pad;
    for K := 0 to N - 1 do
    begin
      I := CIdx[K];
      if FNodes[I].FixedSize >= 0 then CW := FNodes[I].FixedSize
      else if (FNodes[I].Flex > 0.0) and (TotalFlex > 0.001) then
        CW := Trunc(Float32(Rem) * (FNodes[I].Flex / TotalFlex))
      else if IsHorz then CW := FNodes[I].Width
      else CW := FNodes[I].Height;
      if CW < 12 then CW := 12;
      if IsHorz then
      begin
        FNodes[I].AbsX := CurX; FNodes[I].AbsY := CurY;
        FNodes[I].RenderW := CW; FNodes[I].RenderH := ACH - Pad * 2;
        if FNodes[I].RenderH < 16 then FNodes[I].RenderH := 16;
        CurX := CurX + CW + Gap;
      end
      else
      begin
        FNodes[I].AbsX := CurX; FNodes[I].AbsY := CurY;
        FNodes[I].RenderW := ACW - Pad * 2; FNodes[I].RenderH := CW;
        if FNodes[I].RenderW < 24 then FNodes[I].RenderW := 24;
        CurY := CurY + CW + Gap;
      end;
      ComputeNodeChildren(I, FNodes[I].AbsX, FNodes[I].AbsY, FNodes[I].RenderW, FNodes[I].RenderH);
    end;
    Exit;
  end;

  if (LowCls = 'tuistacklayout') or (LowCls = 'tuiscrolllayout') then
  begin
    IsHorz := (LowCls = 'tuistacklayout') and (LowerAsciiStr(Trim(FNodes[APIdx].Orientation)) = 'uohorizontal');
    CurX := ACX + Pad; CurY := ACY + Pad;
    for K := 0 to N - 1 do
    begin
      I := CIdx[K];
      if IsHorz then
      begin
        FNodes[I].AbsX := CurX; FNodes[I].AbsY := CurY;
        FNodes[I].RenderW := FNodes[I].Width;
        FNodes[I].RenderH := ACH - Pad * 2;
        CurX := CurX + FNodes[I].RenderW + Gap;
      end
      else
      begin
        FNodes[I].AbsX := CurX; FNodes[I].AbsY := CurY;
        FNodes[I].RenderW := ACW - Pad * 2;
        if (LowerAsciiStr(FNodes[I].ClassName) = 'tuiformlayout') and (FNodes[I].Height <= 32) then
          FNodes[I].RenderH := 120
        else
          FNodes[I].RenderH := FNodes[I].Height;
        CurY := CurY + FNodes[I].RenderH + Gap;
      end;
      ComputeNodeChildren(I, FNodes[I].AbsX, FNodes[I].AbsY, FNodes[I].RenderW, FNodes[I].RenderH);
    end;
    Exit;
  end;

  if LowCls = 'tuigridlayout' then
  begin
    Cols := FNodes[APIdx].Columns;
    if Cols < 1 then Cols := 2;
    Row := (N + Cols - 1) div Cols;
    if Row < 1 then Row := 1;
    CellW := (ACW - Pad * 2 - (Cols - 1) * Gap) div Cols;
    if CellW < 30 then CellW := 30;
    CellH := (ACH - Pad * 2 - (Row - 1) * Gap) div Row;
    if CellH < 24 then CellH := 24;
    for K := 0 to N - 1 do
    begin
      I := CIdx[K];
      if FNodes[I].HasGridPos then
      begin Col := FNodes[I].GridCol; Row := FNodes[I].GridRow; end
      else
      begin Col := K mod Cols; Row := K div Cols; end;
      CS := FNodes[I].ColSpan; if CS < 1 then CS := 1;
      RS := FNodes[I].RowSpan; if RS < 1 then RS := 1;
      FNodes[I].AbsX := ACX + Pad + Col * (CellW + Gap);
      FNodes[I].AbsY := ACY + Pad + Row * (CellH + Gap);
      FNodes[I].RenderW := CS * CellW + (CS - 1) * Gap;
      FNodes[I].RenderH := RS * CellH + (RS - 1) * Gap;
      ComputeNodeChildren(I, FNodes[I].AbsX, FNodes[I].AbsY, FNodes[I].RenderW, FNodes[I].RenderH);
    end;
    Exit;
  end;

  if LowCls = 'tuiformlayout' then
  begin
    LW := FNodes[APIdx].LabelWidth; if LW < 40 then LW := 120;
    EdX := ACX + Pad + LW + 10;
    EdW := ACW - Pad * 2 - LW - 10;
    if EdW < 40 then EdW := 40;
    CurY := ACY + Pad;
    for K := 0 to N - 1 do
    begin
      I := CIdx[K];
      CH := FNodes[I].RowHeight; if CH < 18 then CH := FNodes[I].Height;
      if CH < 18 then CH := 28;
      FNodes[I].AbsX := EdX;
      FNodes[I].AbsY := CurY;
      FNodes[I].RenderW := EdW;
      FNodes[I].RenderH := CH;
      CurY := CurY + CH + Gap;
      ComputeNodeChildren(I, FNodes[I].AbsX, FNodes[I].AbsY, FNodes[I].RenderW, FNodes[I].RenderH);
    end;
    Exit;
  end;

  { Default Win32 Align / Left+Top container }
  L := ACX; T := ACY; R := ACX + ACW; B := ACY + ACH;
  for K := 0 to N - 1 do
  begin
    I := CIdx[K];
    LowAlign := LowerAsciiStr(Trim(FNodes[I].Align));
    if LowAlign = 'altop' then
    begin
      FNodes[I].AbsX := L; FNodes[I].AbsY := T;
      FNodes[I].RenderW := R - L; FNodes[I].RenderH := FNodes[I].Height;
      T := T + FNodes[I].Height;
    end
    else if LowAlign = 'albottom' then
    begin
      FNodes[I].AbsX := L; FNodes[I].AbsY := B - FNodes[I].Height;
      FNodes[I].RenderW := R - L; FNodes[I].RenderH := FNodes[I].Height;
      B := B - FNodes[I].Height;
    end
    else if LowAlign = 'alleft' then
    begin
      FNodes[I].AbsX := L; FNodes[I].AbsY := T;
      FNodes[I].RenderW := FNodes[I].Width; FNodes[I].RenderH := B - T;
      L := L + FNodes[I].Width;
    end
    else if LowAlign = 'alright' then
    begin
      FNodes[I].AbsX := R - FNodes[I].Width; FNodes[I].AbsY := T;
      FNodes[I].RenderW := FNodes[I].Width; FNodes[I].RenderH := B - T;
      R := R - FNodes[I].Width;
    end
    else if LowAlign = 'alclient' then
    begin
      FNodes[I].AbsX := L; FNodes[I].AbsY := T;
      FNodes[I].RenderW := R - L; FNodes[I].RenderH := B - T;
    end
    else
    begin
      X := ACX + FNodes[I].Left;
      Y := ACY + FNodes[I].Top;
      FNodes[I].AbsX := X; FNodes[I].AbsY := Y;
      FNodes[I].RenderW := FNodes[I].Width; FNodes[I].RenderH := FNodes[I].Height;
    end;
    if FNodes[I].RenderW < 12 then FNodes[I].RenderW := 12;
    if FNodes[I].RenderH < 12 then FNodes[I].RenderH := 12;
    ComputeNodeChildren(I, FNodes[I].AbsX, FNodes[I].AbsY, FNodes[I].RenderW, FNodes[I].RenderH);
  end;
end;

procedure TFrmPreviewBox.ComputeLayout;
var
  FW, FH: Int32;
begin
  if Length(FNodes) = 0 then Exit;
  FNodes[0].AbsX := 16;
  FNodes[0].AbsY := 16;
  FW := FNodes[0].Width; if FW < 200 then FW := 480;
  FH := FNodes[0].Height; if FH < 140 then FH := 340;
  FNodes[0].RenderW := FW;
  FNodes[0].RenderH := FH;
  ComputeNodeChildren(0, FNodes[0].AbsX + 2, FNodes[0].AbsY + 28, FW - 4, FH - 30);
end;

procedure TFrmPreviewBox.LoadFromText(const AFrmText: string);
begin
  ParseFrmText(AFrmText, FNodes);
  ComputeLayout();
  if Length(FNodes) = 0 then
    FSelectedIdx := -1
  else if FSelectedIdx < 0 then
    FSelectedIdx := 0
  else if FSelectedIdx >= Int32(Length(FNodes)) then
    FSelectedIdx := Int32(Length(FNodes)) - 1;
  Invalidate();
end;

function TFrmPreviewBox.NodeCount(): Int32;
begin
  Result := Int32(Length(FNodes));
end;

function TFrmPreviewBox.GetNode(AIdx: Int32): TFrmNode;
begin
  Result := FNodes[AIdx];
end;

function TFrmPreviewBox.NameExists(const AName: string): Boolean;
var
  I: Int;
  Low: string;
begin
  Low := LowerAsciiStr(AName);
  for I := 0 to Length(FNodes) - 1 do
    if LowerAsciiStr(FNodes[I].Name) = Low then Exit(True);
  Result := False;
end;

function TFrmPreviewBox.AddComponent(const AClassName, ANamePrefix: string): Int32;
var
  Idx, Num, ChildCnt: Int32;
  NName: string;
  Node: TFrmNode;
begin
  if Length(FNodes) = 0 then
  begin
    SetLength(FNodes, 1);
    InitDefaultFrmNode(FNodes[0], 'Form1', 'TForm', -1);
    FNodes[0].Caption := 'Form1';
  end;
  Num := 1;
  NName := ANamePrefix + IntToStr(Num);
  while NameExists(NName) do
  begin
    Inc(Num);
    NName := ANamePrefix + IntToStr(Num);
  end;
  ChildCnt := Int32(Length(FNodes)) - 1;
  InitDefaultFrmNode(Node, NName, AClassName, 0);
  Node.Caption := NName;
  Node.Left := Snap8(16 + ((ChildCnt * 24) mod 192));
  Node.Top := Snap8(16 + ((ChildCnt * 16) mod 160));
  if AClassName = 'TLabel' then begin Node.Width := 96; Node.Height := 20; end
  else if AClassName = 'TButton' then begin Node.Width := 96; Node.Height := 28; end
  else if AClassName = 'TEdit' then begin Node.Width := 160; Node.Height := 24; Node.Caption := ''; end
  else if AClassName = 'TCheckBox' then begin Node.Width := 136; Node.Height := 22; end
  else if AClassName = 'TPanel' then begin Node.Width := 200; Node.Height := 112; Node.Caption := ''; end
  else if AClassName = 'TListView' then begin Node.Width := 224; Node.Height := 128; Node.Caption := ''; end
  else begin Node.Width := 120; Node.Height := 28; end;
  Node.RenderW := Node.Width;
  Node.RenderH := Node.Height;

  Idx := Int32(Length(FNodes));
  SetLength(FNodes, Idx + 1);
  FNodes[Idx] := Node;
  FSelectedIdx := Idx;
  ComputeLayout();
  Invalidate();
  Result := Idx;
end;

function TFrmPreviewBox.DeleteSelected(): Boolean;
var
  N, I, K, WriteIdx: Int;
  Removed: array of Boolean;
  MapIdx: array of Int32;
  NextNodes: TFrmNodeList;
  P: Int32;
begin
  N := Length(FNodes);
  if (FSelectedIdx <= 0) or (FSelectedIdx >= N) then Exit(False);
  SetLength(Removed, N);
  for I := 0 to N - 1 do Removed[I] := False;
  Removed[FSelectedIdx] := True;
  { Propagate removal down child subtrees in parent-before-child order }
  for I := 0 to N - 1 do
  begin
    P := FNodes[I].ParentIdx;
    if (P >= 0) and (P < N) and Removed[P] then
      Removed[I] := True;
  end;
  SetLength(MapIdx, N);
  WriteIdx := 0;
  for I := 0 to N - 1 do
    if Removed[I] then MapIdx[I] := -1
    else begin MapIdx[I] := WriteIdx; Inc(WriteIdx); end;
  SetLength(NextNodes, WriteIdx);
  K := 0;
  for I := 0 to N - 1 do
    if not Removed[I] then
    begin
      NextNodes[K] := FNodes[I];
      if FNodes[I].ParentIdx >= 0 then
        NextNodes[K].ParentIdx := MapIdx[FNodes[I].ParentIdx]
      else
        NextNodes[K].ParentIdx := -1;
      Inc(K);
    end;
  FNodes := NextNodes;
  if Length(FNodes) > 0 then FSelectedIdx := 0 else FSelectedIdx := -1;
  ComputeLayout();
  Invalidate();
  Result := True;
end;

function TFrmPreviewBox.UpdateNodeProperty(AIdx: Int32; const AName, ACaption, AAlign: string;
  ALeft, ATop, AW, AH: Int32): Boolean;
var
  CleanName: string;
begin
  if (AIdx < 0) or (AIdx >= Int32(Length(FNodes))) then Exit(False);
  CleanName := Trim(AName);
  if CleanName <> '' then FNodes[AIdx].Name := CleanName;
  FNodes[AIdx].Caption := ACaption;
  if Trim(AAlign) <> '' then FNodes[AIdx].Align := Trim(AAlign)
  else FNodes[AIdx].Align := 'alNone';
  if AIdx = 0 then
  begin
    if AW < 200 then AW := 200;
    if AH < 140 then AH := 140;
    FNodes[AIdx].Left := ALeft;
    FNodes[AIdx].Top := ATop;
  end
  else
  begin
    if ALeft < 0 then ALeft := 0;
    if ATop < 0 then ATop := 0;
    if AW < 24 then AW := 24;
    if AH < 16 then AH := 16;
    FNodes[AIdx].Left := ALeft;
    FNodes[AIdx].Top := ATop;
  end;
  FNodes[AIdx].Width := AW;
  FNodes[AIdx].Height := AH;
  ComputeLayout();
  Invalidate();
  Result := True;
end;

function TFrmPreviewBox.ToFrmText(): string;
begin
  Result := SerializeFrmNodes(FNodes);
end;

procedure TFrmPreviewBox.DoPaint;
var
  I, X, Y, W, H, GX, GY, MX, MY, LW: Int32;
  Lbl: string;
  C: TCanvas;

  procedure DrawHandle(AHx, AHy: Int32);
  begin
    C.FillRect(AHx - 3, AHy - 3, AHx + 4, AHy + 4);
  end;
begin
  C := Self.Canvas;
  if C = nil then Exit;
  C.Brush.Color := RGB(226, 232, 240);
  C.FillRect(0, 0, ClientWidth, ClientHeight);

  if Length(FNodes) = 0 then
  begin
    C.Font.Name := 'Segoe UI';
    C.Font.Size := 9;
    C.Font.Color := RGB(71, 85, 105);
    C.TextOut(16, 16, 'No .frm objects parsed');
    Exit;
  end;

  { Draw Form Frame (Node 0) }
  X := FNodes[0].AbsX; Y := FNodes[0].AbsY;
  W := FNodes[0].RenderW; H := FNodes[0].RenderH;
  if W < 200 then W := 480;
  if H < 140 then H := 320;
  C.Brush.Color := RGB(248, 250, 252);
  if FSelectedIdx = 0 then C.Pen.Color := RGB(37, 99, 235)
  else C.Pen.Color := RGB(100, 116, 139);
  C.Pen.Width := 2;
  C.Rectangle(X, Y, X + W, Y + H);

  { Subtle 16px designer grid dots inside form body }
  C.Brush.Color := RGB(203, 213, 225);
  GY := Y + 34;
  while GY < Y + H - 6 do
  begin
    GX := X + 8;
    while GX < X + W - 6 do
    begin
      C.FillRect(GX, GY, GX + 2, GY + 2);
      GX := GX + 16;
    end;
    GY := GY + 16;
  end;

  { Titlebar }
  C.Brush.Color := RGB(30, 64, 175);
  C.FillRect(X + 1, Y + 1, X + W - 1, Y + 26);
  C.Font.Name := 'Segoe UI';
  C.Font.Size := 9;
  C.Font.Bold := True;
  C.Font.Color := RGB(255, 255, 255);
  Lbl := FNodes[0].Caption;
  if Lbl = '' then Lbl := FNodes[0].Name + ': ' + FNodes[0].ClassName;
  C.TextOut(X + 8, Y + 5, Lbl);

  { Child controls }
  C.Font.Bold := False;
  C.Font.Size := 8;
  for I := 1 to Length(FNodes) - 1 do
  begin
    X := FNodes[I].AbsX; Y := FNodes[I].AbsY;
    W := FNodes[I].RenderW; H := FNodes[I].RenderH;
    if W < 16 then W := 80;
    if H < 14 then H := 24;

    if FSelectedIdx = Int32(I) then
    begin
      C.Pen.Color := RGB(37, 99, 235);
      C.Pen.Width := 2;
      C.Brush.Color := RGB(219, 234, 254);
    end
    else if IsLayoutClassStr(FNodes[I].ClassName) then
    begin
      C.Pen.Color := RGB(124, 58, 237);
      C.Pen.Width := 1;
      C.Brush.Color := RGB(245, 243, 255);
    end
    else if LowerAsciiStr(FNodes[I].ClassName) = 'tbutton' then
    begin
      C.Pen.Color := RGB(100, 116, 139);
      C.Pen.Width := 1;
      C.Brush.Color := RGB(241, 245, 249);
    end
    else if LowerAsciiStr(FNodes[I].ClassName) = 'tpanel' then
    begin
      C.Pen.Color := RGB(148, 163, 184);
      C.Pen.Width := 1;
      C.Brush.Color := RGB(244, 247, 250);
    end
    else
    begin
      C.Pen.Color := RGB(148, 163, 184);
      C.Pen.Width := 1;
      C.Brush.Color := RGB(255, 255, 255);
    end;
    C.Rectangle(X, Y, X + W, Y + H);

    C.Font.Color := RGB(15, 23, 42);
    if FNodes[I].FormLabel <> '' then
    begin
      LW := FNodes[FNodes[I].ParentIdx].LabelWidth; if LW < 40 then LW := 120;
      C.TextRect(X - LW - 10, Y + 4, X - 4, Y + H, FNodes[I].FormLabel, DT_LEFT or DT_SINGLELINE);
    end;
    Lbl := FNodes[I].Caption;
    if Lbl = '' then Lbl := FNodes[I].Name + ' (' + FNodes[I].ClassName + ')';
    C.TextRect(X + 4, Y + 3, X + W - 4, Y + H - 2, Lbl, DT_LEFT or DT_SINGLELINE);
  end;

  { 8 resize handles around currently selected object }
  if (FSelectedIdx >= 0) and (FSelectedIdx < Int32(Length(FNodes))) then
  begin
    X := FNodes[FSelectedIdx].AbsX;
    Y := FNodes[FSelectedIdx].AbsY;
    W := FNodes[FSelectedIdx].RenderW;
    H := FNodes[FSelectedIdx].RenderH;
    if W < 16 then W := 24;
    if H < 14 then H := 16;
    MX := X + (W div 2);
    MY := Y + (H div 2);
    C.Brush.Color := RGB(37, 99, 235);
    DrawHandle(X, Y);
    DrawHandle(MX, Y);
    DrawHandle(X + W, Y);
    DrawHandle(X + W, MY);
    DrawHandle(X + W, Y + H);
    DrawHandle(MX, Y + H);
    DrawHandle(X, Y + H);
    DrawHandle(X, MY);
  end;
end;

function TFrmPreviewBox.HitHandle(const ANode: TFrmNode; AX, AY: Int32): Int32;
var
  X, Y, W, H, MX, MY: Int32;

  function NearPt(APx, APy: Int32): Boolean;
  begin
    Result := (AX >= APx - 5) and (AX <= APx + 5) and
              (AY >= APy - 5) and (AY <= APy + 5);
  end;
begin
  X := ANode.AbsX;
  Y := ANode.AbsY;
  W := ANode.RenderW;
  H := ANode.RenderH;
  MX := X + (W div 2);
  MY := Y + (H div 2);
  if NearPt(X, Y) then Exit(2);
  if NearPt(MX, Y) then Exit(3);
  if NearPt(X + W, Y) then Exit(4);
  if NearPt(X + W, MY) then Exit(5);
  if NearPt(X + W, Y + H) then Exit(6);
  if NearPt(MX, Y + H) then Exit(7);
  if NearPt(X, Y + H) then Exit(8);
  if NearPt(X, MY) then Exit(9);
  Result := 0;
end;

procedure TFrmPreviewBox.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  I, Hit, Hnd: Int32;
  Ev: TFrmSelectNodeEvent;
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  FDragMode := 0;
  FDragMoved := False;

  { Check resize handles of active selection first }
  if (FSelectedIdx >= 0) and (FSelectedIdx < Int32(Length(FNodes))) then
  begin
    Hnd := HitHandle(FNodes[FSelectedIdx], AX, AY);
    if Hnd >= 2 then
    begin
      FDragMode := Hnd;
      FDragStartX := AX;
      FDragStartY := AY;
      FOrigLeft := FNodes[FSelectedIdx].Left;
      FOrigTop := FNodes[FSelectedIdx].Top;
      FOrigW := FNodes[FSelectedIdx].Width;
      FOrigH := FNodes[FSelectedIdx].Height;
      if Handle <> nil then SetCapture(Handle);
      Exit;
    end;
  end;

  Hit := -1;
  for I := Int32(Length(FNodes)) - 1 downto 0 do
  begin
    if (AX >= FNodes[I].AbsX) and (AX <= FNodes[I].AbsX + FNodes[I].RenderW) and
       (AY >= FNodes[I].AbsY) and (AY <= FNodes[I].AbsY + FNodes[I].RenderH) then
    begin
      Hit := I;
      Break;
    end;
  end;
  if Hit >= 0 then
  begin
    FSelectedIdx := Hit;
    if (Hit > 0) and ((FNodes[Hit].Align = '') or (LowerAsciiStr(FNodes[Hit].Align) = 'alnone')) and
       ((FNodes[Hit].ParentIdx < 0) or (not IsLayoutClassStr(FNodes[FNodes[Hit].ParentIdx].ClassName))) then
    begin
      FDragMode := 1;
      FDragStartX := AX;
      FDragStartY := AY;
      FOrigLeft := FNodes[Hit].Left;
      FOrigTop := FNodes[Hit].Top;
      FOrigW := FNodes[Hit].Width;
      FOrigH := FNodes[Hit].Height;
      if Handle <> nil then SetCapture(Handle);
    end;
    Invalidate();
    Ev := FOnSelectNode;
    if Assigned(Ev) then Ev(Self, Hit);
  end;
end;

procedure TFrmPreviewBox.DoMouseMove(AX, AY: Int32);
var
  Dx, Dy, NL, NT, NW, NH, MinW, MinH: Int32;
begin
  inherited DoMouseMove(AX, AY);
  if (FDragMode = 0) or (FSelectedIdx < 0) or (FSelectedIdx >= Int32(Length(FNodes))) then Exit;
  Dx := AX - FDragStartX;
  Dy := AY - FDragStartY;
  if (AbsI32(Dx) > 2) or (AbsI32(Dy) > 2) then FDragMoved := True;

  if FDragMode = 1 then
  begin
    NL := Snap8(FOrigLeft + Dx);
    NT := Snap8(FOrigTop + Dy);
    if NL < 0 then NL := 0;
    if NT < 0 then NT := 0;
    FNodes[FSelectedIdx].Left := NL;
    FNodes[FSelectedIdx].Top := NT;
    ComputeLayout();
    Invalidate();
    Exit;
  end;

  NL := FOrigLeft;
  NT := FOrigTop;
  NW := FOrigW;
  NH := FOrigH;
  if FSelectedIdx = 0 then begin MinW := 200; MinH := 140; end
  else begin MinW := 24; MinH := 16; end;

  { Horizontal edges: W = 2,8,9; E = 4,5,6 }
  if (FDragMode = 4) or (FDragMode = 5) or (FDragMode = 6) then
  begin
    NW := Snap8(FOrigW + Dx);
    if NW < MinW then NW := MinW;
  end;
  if (FDragMode = 2) or (FDragMode = 8) or (FDragMode = 9) then
  begin
    if FSelectedIdx > 0 then
    begin
      NL := Snap8(FOrigLeft + Dx);
      if NL < 0 then NL := 0;
      NW := FOrigW - (NL - FOrigLeft);
      if NW < MinW then begin NL := FOrigLeft + FOrigW - MinW; NW := MinW; end;
    end;
  end;

  { Vertical edges: N = 2,3,4; S = 6,7,8 }
  if (FDragMode = 6) or (FDragMode = 7) or (FDragMode = 8) then
  begin
    NH := Snap8(FOrigH + Dy);
    if NH < MinH then NH := MinH;
  end;
  if (FDragMode = 2) or (FDragMode = 3) or (FDragMode = 4) then
  begin
    if FSelectedIdx > 0 then
    begin
      NT := Snap8(FOrigTop + Dy);
      if NT < 0 then NT := 0;
      NH := FOrigH - (NT - FOrigTop);
      if NH < MinH then begin NT := FOrigTop + FOrigH - MinH; NH := MinH; end;
    end;
  end;

  FNodes[FSelectedIdx].Left := NL;
  FNodes[FSelectedIdx].Top := NT;
  FNodes[FSelectedIdx].Width := NW;
  FNodes[FSelectedIdx].Height := NH;
  ComputeLayout();
  Invalidate();
end;

procedure TFrmPreviewBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Chg: TNotifyEvent;
  WasMoved: Boolean;
begin
  inherited DoMouseUp(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
  if FDragMode <> 0 then
  begin
    WasMoved := FDragMoved;
    FDragMode := 0;
    FDragMoved := False;
    ReleaseCapture();
    if WasMoved then
    begin
      ComputeLayout();
      Invalidate();
      Chg := FOnNodesChanged;
      if Assigned(Chg) then Chg(Self);
    end;
  end;
end;

end.
