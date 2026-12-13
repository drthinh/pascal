{
  .frm Form Parser, Visual Preview Canvas (TFrmPreviewBox) & frm2pas.exe Runner
}
unit ide.frmpreview;

interface

uses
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
    FOnSelectNode: TFrmSelectNodeEvent;
    procedure ComputeLayout;
  protected
    procedure DoPaint; override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure LoadFromText(const AFrmText: string);
    function NodeCount(): Int32;
    function GetNode(AIdx: Int32): TFrmNode;
    property SelectedIndex: Int32 read FSelectedIdx write FSelectedIdx;
    property OnSelectNode: TFrmSelectNodeEvent read FOnSelectNode write FOnSelectNode;
  end;

procedure ParseFrmText(const AText: string; out ANodes: TFrmNodeList);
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
  if Length(FNodes) > 0 then FSelectedIdx := 0 else FSelectedIdx := -1;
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

procedure TFrmPreviewBox.DoPaint;
var
  I, X, Y, W, H: Int32;
  Lbl: string;
  C: TCanvas;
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
end;

procedure TFrmPreviewBox.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
var
  I, Hit: Int32;
  Ev: TFrmSelectNodeEvent;
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton <> mbLeft then Exit;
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
    Invalidate();
    Ev := FOnSelectNode;
    if Assigned(Ev) then Ev(Self, Hit);
  end;
end;

end.
