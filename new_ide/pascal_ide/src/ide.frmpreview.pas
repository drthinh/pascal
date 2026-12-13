{
  .frm Form Parser, Visual Preview Canvas (TFrmPreviewBox) & frm2pas.exe Runner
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

  for I := 0 to Length(Lines) - 1 do
  begin
    Line := Trim(Lines[I]);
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

      Node.Name := NameStr;
      Node.ClassName := ClassStr;
      Node.Caption := '';
      Node.Align := 'alNone';
      Node.Left := 0;
      Node.Top := 0;
      if ParentIdx < 0 then
      begin
        Node.Width := 480;
        Node.Height := 340;
      end
      else
      begin
        Node.Width := 120;
        Node.Height := 28;
      end;
      Node.ParentIdx := ParentIdx;
      Node.AbsX := 0;
      Node.AbsY := 0;

      CurIdx := Length(ANodes);
      SetLength(ANodes, CurIdx + 1);
      ANodes[CurIdx] := Node;

      N := Length(Stack);
      SetLength(Stack, N + 1);
      Stack[N] := Int32(CurIdx);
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
        if (Key = 'caption') or (Key = 'text') or (Key = 'simpletext') then
          ANodes[CurIdx].Caption := StripQuotes(Val)
        else if Key = 'left' then ANodes[CurIdx].Left := Int32(StrToIntTiny(Val))
        else if Key = 'top' then ANodes[CurIdx].Top := Int32(StrToIntTiny(Val))
        else if Key = 'width' then ANodes[CurIdx].Width := Int32(StrToIntTiny(Val))
        else if Key = 'height' then ANodes[CurIdx].Height := Int32(StrToIntTiny(Val))
        else if Key = 'align' then ANodes[CurIdx].Align := Val;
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
begin
  Ind := '';
  for I := 1 to ADepth do Ind := Ind + '  ';
  PInd := Ind + '  ';
  Node := ANodes[AIdx];
  AOut := AOut + Ind + 'object ' + Node.Name + ': ' + Node.ClassName + #10;
  if Node.Caption <> '' then
    AOut := AOut + PInd + 'Caption = ''' + EscapeFrmQuotes(Node.Caption) + '''' + #10;
  if (Node.ParentIdx >= 0) or (Node.Left <> 0) then
    AOut := AOut + PInd + 'Left = ' + IntToStr(Node.Left) + #10;
  if (Node.ParentIdx >= 0) or (Node.Top <> 0) then
    AOut := AOut + PInd + 'Top = ' + IntToStr(Node.Top) + #10;
  AOut := AOut + PInd + 'Width = ' + IntToStr(Node.Width) + #10;
  AOut := AOut + PInd + 'Height = ' + IntToStr(Node.Height) + #10;
  if (Node.Align <> '') and (LowerAsciiStr(Node.Align) <> 'alnone') then
    AOut := AOut + PInd + 'Align = ' + Node.Align + #10;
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

procedure TFrmPreviewBox.ComputeLayout;
var
  I, PIdx, TopOff, BotOff: Int;
begin
  if Length(FNodes) = 0 then Exit;
  FNodes[0].AbsX := 16;
  FNodes[0].AbsY := 16;
  TopOff := 30;
  BotOff := FNodes[0].Height;
  if BotOff < 100 then BotOff := 320;

  for I := 1 to Length(FNodes) - 1 do
  begin
    PIdx := FNodes[I].ParentIdx;
    if (PIdx >= 0) and (PIdx < I) then
    begin
      if LowerAsciiStr(FNodes[I].Align) = 'altop' then
      begin
        FNodes[I].AbsX := FNodes[PIdx].AbsX + 2;
        FNodes[I].AbsY := FNodes[PIdx].AbsY + TopOff;
        FNodes[I].Width := FNodes[PIdx].Width - 4;
        TopOff := TopOff + FNodes[I].Height;
      end
      else if LowerAsciiStr(FNodes[I].Align) = 'albottom' then
      begin
        FNodes[I].AbsX := FNodes[PIdx].AbsX + 2;
        FNodes[I].AbsY := FNodes[PIdx].AbsY + BotOff - FNodes[I].Height;
        FNodes[I].Width := FNodes[PIdx].Width - 4;
        BotOff := BotOff - FNodes[I].Height;
      end
      else
      begin
        FNodes[I].AbsX := FNodes[PIdx].AbsX + FNodes[I].Left;
        FNodes[I].AbsY := FNodes[PIdx].AbsY + 28 + FNodes[I].Top;
      end;
    end;
  end;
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
    FNodes[0].Name := 'Form1';
    FNodes[0].ClassName := 'TForm';
    FNodes[0].Caption := 'Form1';
    FNodes[0].Align := 'alNone';
    FNodes[0].Left := 0;
    FNodes[0].Top := 0;
    FNodes[0].Width := 480;
    FNodes[0].Height := 340;
    FNodes[0].ParentIdx := -1;
  end;
  Num := 1;
  NName := ANamePrefix + IntToStr(Num);
  while NameExists(NName) do
  begin
    Inc(Num);
    NName := ANamePrefix + IntToStr(Num);
  end;
  ChildCnt := Int32(Length(FNodes)) - 1;
  Node.Name := NName;
  Node.ClassName := AClassName;
  Node.Caption := NName;
  Node.Align := 'alNone';
  Node.Left := Snap8(16 + ((ChildCnt * 24) mod 192));
  Node.Top := Snap8(16 + ((ChildCnt * 16) mod 160));
  if AClassName = 'TLabel' then begin Node.Width := 96; Node.Height := 20; end
  else if AClassName = 'TButton' then begin Node.Width := 96; Node.Height := 28; end
  else if AClassName = 'TEdit' then begin Node.Width := 160; Node.Height := 24; Node.Caption := ''; end
  else if AClassName = 'TCheckBox' then begin Node.Width := 136; Node.Height := 22; end
  else if AClassName = 'TPanel' then begin Node.Width := 200; Node.Height := 112; Node.Caption := ''; end
  else if AClassName = 'TListView' then begin Node.Width := 224; Node.Height := 128; Node.Caption := ''; end
  else begin Node.Width := 120; Node.Height := 28; end;
  Node.ParentIdx := 0;
  Node.AbsX := 0;
  Node.AbsY := 0;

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
  I, X, Y, W, H, GX, GY, MX, MY, Hs: Int32;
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
  W := FNodes[0].Width; H := FNodes[0].Height;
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
    W := FNodes[I].Width; H := FNodes[I].Height;
    if W < 24 then W := 80;
    if H < 16 then H := 24;

    if FSelectedIdx = Int32(I) then
    begin
      C.Pen.Color := RGB(37, 99, 235);
      C.Pen.Width := 2;
      C.Brush.Color := RGB(219, 234, 254);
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
    Lbl := FNodes[I].Caption;
    if Lbl = '' then Lbl := FNodes[I].Name + ' (' + FNodes[I].ClassName + ')';
    C.TextRect(X + 4, Y + 3, X + W - 4, Y + H - 2, Lbl, DT_LEFT or DT_SINGLELINE);
  end;

  { 8 resize handles around currently selected object }
  if (FSelectedIdx >= 0) and (FSelectedIdx < Int32(Length(FNodes))) then
  begin
    X := FNodes[FSelectedIdx].AbsX;
    Y := FNodes[FSelectedIdx].AbsY;
    W := FNodes[FSelectedIdx].Width;
    H := FNodes[FSelectedIdx].Height;
    if W < 24 then W := 24;
    if H < 16 then H := 16;
    MX := X + (W div 2);
    MY := Y + (H div 2);
    C.Brush.Color := RGB(37, 99, 235);
    Hs := 0;
    if Hs = 0 then ;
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
  W := ANode.Width;
  H := ANode.Height;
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
    if (AX >= FNodes[I].AbsX) and (AX <= FNodes[I].AbsX + FNodes[I].Width) and
       (AY >= FNodes[I].AbsY) and (AY <= FNodes[I].AbsY + FNodes[I].Height) then
    begin
      Hit := I;
      Break;
    end;
  end;
  if Hit >= 0 then
  begin
    FSelectedIdx := Hit;
    if (Hit > 0) and ((FNodes[Hit].Align = '') or (LowerAsciiStr(FNodes[Hit].Align) = 'alnone')) then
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
