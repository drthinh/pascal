{
  PDR Debugger - Debug Adapter Protocol session

  Copyright (c) 2026 Graeme Geldenhuys

  SPDX-License-Identifier: BSD-3-Clause

  Turns DAP requests into IDebugBackend calls and answers with responses
  and events.  One thread ("main", id 1); a frame's id is its index; the
  Locals scope of frame N has variablesReference N + 1, its Arguments scope
  (its parameters, apart from its other locals) ArgumentsReference + N,
  and the Globals scope GlobalsReference.

  Launch flow: initialize, launch (the program starts paused at its entry
  point), "initialized" event, setBreakpoints..., configurationDone (the
  program runs unless stopOnEntry).  Execution requests block until the
  program stops; meanwhile the reader thread hands requests to
  HandleWhileRunning, which answers pause at once.
}
unit dap_session;

interface

uses
  Classes, SysUtils, StrUtils, Generics.Collections, Json.Types, Json.Reader,
  opdf_types, pdr_ports, pdr_disasm_x64, dap_backend;

type
  TDapSend = procedure(const AJson: String) of object;

  TDapSession = class
  private
    FBackend: IDebugBackend;
    FSend: TDapSend;
    FSeq: Int;
    FStopOnEntry: Boolean;
    FLaunched: Boolean;
    FAttachedOnly: Boolean;
    FFinished: Boolean;
    { Breakpoint handles per source path, replaced by each setBreakpoints. }
    FBreakpoints: TDictionary<string, TList<Int>>;
    FExpandExprs: TStringList;
    FExpandFrames: array of Int;
    FLock: TCriticalSection;
    procedure Send(AMessage: TJSONObject);
    procedure Respond(ARequest: TJSONObject; ABody: TJSONObject);
    procedure Fail(ARequest: TJSONObject; const AMessage: String);
    procedure Event(const AName: String; ABody: TJSONObject);
    procedure ReportStop(const AStop: TStopInfo);
    procedure ClearExpandRefs;
    function AllocExpandRef(AFrame: Int; const AExpr: String; const ATypeName, AVal: String): Int;
    procedure DoInitialize(R: TJSONObject);
    procedure DoLaunch(R: TJSONObject);
    procedure DoAttach(R: TJSONObject);
    procedure DoSetBreakpoints(R: TJSONObject);
    procedure DoConfigurationDone(R: TJSONObject);
    procedure DoThreads(R: TJSONObject);
    procedure DoStackTrace(R: TJSONObject);
    procedure DoScopes(R: TJSONObject);
    procedure DoVariables(R: TJSONObject);
    procedure DoEvaluate(R: TJSONObject);
    procedure DoSetVariable(R: TJSONObject);
    procedure DoReadMemory(R: TJSONObject);
    procedure DoDisassemble(R: TJSONObject);
    procedure DoExecution(R: TJSONObject; const ACommand: String);
    procedure DoDisconnect(R: TJSONObject);
    procedure DoSetExceptionBreakpoints(R: TJSONObject);
    procedure DoPause(R: TJSONObject);
  public
    constructor Create(ABackend: IDebugBackend; ASend: TDapSend);
    destructor Destroy; override;
    { Handle one request (a JSON object). }
    procedure Handle(const ARequest: String);
    { Called on the reader thread while another request may be running:
      handles ARequest now and returns True when it is a pause, else
      returns False and leaves it for Handle. }
    function HandleWhileRunning(const ARequest: String): Boolean;
    { A disconnect or terminate request has been handled. }
    property Finished: Boolean read FFinished;
  end;

implementation

const
  GlobalsReference = 1000000;
  ArgumentsReference = 2000000;
  ExpandReferenceBase = 3000000;

function Args(R: TJSONObject): TJSONObject;
var
  D: TJSONData;
begin
  D := R.Find('arguments');
  if (D <> nil) and (D.JSONType = jtObject) then
    Result := TJSONObject(D)
  else
    Result := nil;
end;

function JStr(O: TJSONObject; const AName: String): String;
var
  D: TJSONData;
begin
  Result := '';
  if O = nil then
    Exit;
  D := O.Find(AName);
  if (D <> nil) and (D.JSONType = jtString) then
    Result := D.AsString;
end;

function JInt(O: TJSONObject; const AName: String; ADefault: Int): Int;
var
  D: TJSONData;
begin
  Result := ADefault;
  if O = nil then
    Exit;
  D := O.Find(AName);
  if (D <> nil) and (D.JSONType = jtNumber) then
    Result := D.AsInt64;
end;

function JBool(O: TJSONObject; const AName: String): Boolean;
var
  D: TJSONData;
begin
  Result := False;
  if O = nil then
    Exit;
  D := O.Find(AName);
  if (D <> nil) and (D.JSONType = jtBoolean) then
    Result := D.AsBoolean;
end;

constructor TDapSession.Create(ABackend: IDebugBackend; ASend: TDapSend);
begin
  inherited Create();
  FBackend := ABackend;
  FSend := ASend;
  FBreakpoints := TDictionary<string, TList<Int>>.Create();
  FExpandExprs := TStringList.Create();
  FLock := TCriticalSection.Create();
end;

destructor TDapSession.Destroy;
begin
  FExpandExprs.Free();
  SetLength(FExpandFrames, 0);
  FBreakpoints.Free();
  FLock.Free();
  inherited Destroy();
end;

procedure TDapSession.ClearExpandRefs;
begin
  FExpandExprs.Clear();
  SetLength(FExpandFrames, 0);
end;

function TDapSession.AllocExpandRef(AFrame: Int; const AExpr: String;
  const ATypeName, AVal: String): Int;
var
  N: Int;
  IsStruct: Boolean;
begin
  Result := 0;
  if (AExpr = '') or (AVal = 'nil') or (Copy(AVal, 0, 1) = '<') then Exit;
  IsStruct := (Pos('{ ', AVal) >= 0) or (Pos('@$', AVal) >= 0) or
              (Pos('array', LowerCase(ATypeName)) >= 0) or
              (Pos('record', LowerCase(ATypeName)) >= 0);
  if not IsStruct then Exit;
  N := FExpandExprs.Count;
  FExpandExprs.Add(AExpr);
  SetLength(FExpandFrames, N + 1);
  FExpandFrames[N] := AFrame;
  Result := ExpandReferenceBase + N;
end;

function EncodeBytesBase64(const ABytes: array of UInt8; ALen: Int): String;
const
  B64 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
var
  I: Int;
  B0, B1, B2, T: UInt32;
  SB: TStringBuilder;
begin
  if ALen <= 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    I := 0;
    while I < ALen do
    begin
      B0 := ABytes[I];
      if I + 1 < ALen then B1 := ABytes[I + 1] else B1 := 0;
      if I + 2 < ALen then B2 := ABytes[I + 2] else B2 := 0;
      T := (B0 shl 16) or (B1 shl 8) or B2;
      SB.Append(Copy(B64, Int((T shr 18) and 63), 1));
      SB.Append(Copy(B64, Int((T shr 12) and 63), 1));
      if I + 1 < ALen then SB.Append(Copy(B64, Int((T shr 6) and 63), 1))
      else SB.Append('=');
      if I + 2 < ALen then SB.Append(Copy(B64, Int(T and 63), 1))
      else SB.Append('=');
      Inc(I, 3);
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

procedure TDapSession.Send(AMessage: TJSONObject);
begin
  { The reader thread answers pause while the main thread may be sending. }
  FLock.Enter();
  try
    Inc(FSeq);
    AMessage.Add('seq', FSeq);
    FSend(AMessage.AsJSON());
  finally
    FLock.Leave();
    AMessage.Free();
  end;
end;

procedure TDapSession.Respond(ARequest: TJSONObject; ABody: TJSONObject);
var
  M: TJSONObject;
begin
  M := TJSONObject.Create();
  M.Add('type', 'response');
  M.Add('request_seq', JInt(ARequest, 'seq', 0));
  M.Add('success', True);
  M.Add('command', JStr(ARequest, 'command'));
  if ABody <> nil then
    M.Add('body', ABody);
  Send(M);
end;

procedure TDapSession.Fail(ARequest: TJSONObject; const AMessage: String);
var
  M: TJSONObject;
begin
  M := TJSONObject.Create();
  M.Add('type', 'response');
  M.Add('request_seq', JInt(ARequest, 'seq', 0));
  M.Add('success', False);
  M.Add('command', JStr(ARequest, 'command'));
  M.Add('message', AMessage);
  Send(M);
end;

procedure TDapSession.Event(const AName: String; ABody: TJSONObject);
var
  M: TJSONObject;
begin
  M := TJSONObject.Create();
  M.Add('type', 'event');
  M.Add('event', AName);
  if ABody <> nil then
    M.Add('body', ABody);
  Send(M);
end;

procedure TDapSession.ReportStop(const AStop: TStopInfo);
var
  B: TJSONObject;
begin
  if AStop.Reason = srExited then
  begin
    B := TJSONObject.Create();
    B.Add('exitCode', AStop.ExitCode);
    Event('exited', B);
    Event('terminated', nil);
    Exit;
  end;
  B := TJSONObject.Create();
  case AStop.Reason of
    srEntry: B.Add('reason', 'entry');
    srBreakpoint: B.Add('reason', 'breakpoint');
    srStep: B.Add('reason', 'step');
    srException: B.Add('reason', 'exception');
    srPause: B.Add('reason', 'pause');
  end;
  if AStop.Text <> '' then
    B.Add('text', AStop.Text);
  B.Add('threadId', 1);
  B.Add('allThreadsStopped', True);
  Event('stopped', B);
end;

procedure TDapSession.DoInitialize(R: TJSONObject);
var
  B, F: TJSONObject;
  L: TJSONArray;
begin
  B := TJSONObject.Create();
  B.Add('supportsConfigurationDoneRequest', True);
  B.Add('supportsConditionalBreakpoints', True);
  B.Add('supportsHitConditionalBreakpoints', True);
  B.Add('supportsEvaluateForHovers', True);
  B.Add('supportsSetVariable', True);
  B.Add('supportsReadMemoryRequest', True);
  B.Add('supportsDisassembleRequest', True);
  B.Add('supportsTerminateRequest', True);
  F := TJSONObject.Create();
  F.Add('filter', 'raised');
  F.Add('label', 'Raised exceptions');
  F.Add('default', True);
  L := TJSONArray.Create();
  L.Add(F);
  B.Add('exceptionBreakpointFilters', L);
  Respond(R, B);
end;

procedure TDapSession.DoLaunch(R: TJSONObject);
var
  A: TJSONObject;
  D: TJSONData;
  ProgArgs: array of String;
  I: Int;
  Err: String;
begin
  A := Args(R);
  if JStr(A, 'program') = '' then
  begin
    Fail(R, 'launch needs a "program"');
    Exit;
  end;
  SetLength(ProgArgs, 0);
  if A <> nil then
  begin
    D := A.Find('args');
    if (D <> nil) and (D.JSONType = jtArray) then
    begin
      SetLength(ProgArgs, D.Count);
      for I := 0 to D.Count - 1 do
        ProgArgs[I] := TJSONArray(D).Items[I].AsString;
    end;
  end;
  FStopOnEntry := JBool(A, 'stopOnEntry');
  if not FBackend.Launch(JStr(A, 'program'), ProgArgs, JStr(A, 'cwd'), Err) then
  begin
    Fail(R, Err);
    Exit;
  end;
  FLaunched := True;
  FAttachedOnly := False;
  Respond(R, nil);
  Event('initialized', nil);
end;

procedure TDapSession.DoAttach(R: TJSONObject);
var
  A: TJSONObject;
  Pid: Int;
  Err: String;
begin
  A := Args(R);
  Pid := JInt(A, 'processId', 0);
  if Pid <= 0 then Pid := JInt(A, 'pid', 0);
  if Pid <= 0 then
  begin
    Fail(R, 'attach needs "processId" or "pid"');
    Exit;
  end;
  if not FBackend.AttachPid(Pid, JStr(A, 'program'), Err) then
  begin
    Fail(R, Err);
    Exit;
  end;
  FLaunched := True;
  FAttachedOnly := True;
  FStopOnEntry := True;
  Respond(R, nil);
  Event('initialized', nil);
end;

procedure TDapSession.DoSetBreakpoints(R: TJSONObject);
var
  A, Src, Bp, Out_: TJSONObject;
  D: TJSONData;
  Path: String;
  I, H: Int;
  Handles: TList<Int>;
  Res: TBreakpointResult;
  List: TJSONArray;
  B: TJSONObject;
begin
  A := Args(R);
  Src := nil;
  if A <> nil then
  begin
    D := A.Find('source');
    if (D <> nil) and (D.JSONType = jtObject) then
      Src := TJSONObject(D);
  end;
  Path := JStr(Src, 'path');
  if Path = '' then
  begin
    Fail(R, 'setBreakpoints needs source.path');
    Exit;
  end;
  { Replace the file's breakpoints. }
  Handles := nil;
  if FBreakpoints.TryGetValue(Path, Handles) then
  begin
    for I := 0 to Handles.Count - 1 do
      FBackend.ClearBreakpoint(Handles[I]);
    Handles.Clear();
  end
  else
  begin
    Handles := TList<Int>.Create();
    FBreakpoints.Add(Path, Handles);
  end;
  List := TJSONArray.Create();
  D := nil;
  if A <> nil then
    D := A.Find('breakpoints');
  if (D <> nil) and (D.JSONType = jtArray) then
    for I := 0 to D.Count - 1 do
    begin
      if TJSONArray(D).Items[I].JSONType <> jtObject then
        Continue;
      Bp := TJSONObject(TJSONArray(D).Items[I]);
      Res := FBackend.SetBreakpointEx(Path, JInt(Bp, 'line', 0),
        JStr(Bp, 'condition'), JStr(Bp, 'hitCondition'));
      Out_ := TJSONObject.Create();
      Out_.Add('verified', Res.Verified);
      Out_.Add('line', Res.Line);
      if Res.Verified then
      begin
        H := Res.Handle;
        Out_.Add('id', H);
        Handles.Add(H);
      end;
      if Res.Message <> '' then
        Out_.Add('message', Res.Message);
      List.Add(Out_);
    end;
  B := TJSONObject.Create();
  B.Add('breakpoints', List);
  Respond(R, B);
end;

procedure TDapSession.DoConfigurationDone(R: TJSONObject);
begin
  Respond(R, nil);
  if not FLaunched then
    Exit;
  if FStopOnEntry then
    ReportStop(StopInfo(srEntry))
  else
    ReportStop(FBackend.Resume());
end;

procedure TDapSession.DoThreads(R: TJSONObject);
var
  B, T: TJSONObject;
  L: TJSONArray;
begin
  T := TJSONObject.Create();
  T.Add('id', 1);
  T.Add('name', 'main');
  L := TJSONArray.Create();
  L.Add(T);
  B := TJSONObject.Create();
  B.Add('threads', L);
  Respond(R, B);
end;

procedure TDapSession.DoStackTrace(R: TJSONObject);
var
  Frames: TStackFrameArray;
  L: TJSONArray;
  F, Src, B: TJSONObject;
  I: Int;
begin
  Frames := FBackend.Frames();
  L := TJSONArray.Create();
  for I := 0 to High(Frames) do
  begin
    F := TJSONObject.Create();
    F.Add('id', I);
    F.Add('name', Frames[I].FunctionName);
    if Frames[I].HasLine then
    begin
      Src := TJSONObject.Create();
      Src.Add('name', ExtractFileName(Frames[I].FileName));
      Src.Add('path', Frames[I].FileName);
      F.Add('source', Src);
      F.Add('line', Frames[I].LineNumber);
    end
    else
      F.Add('line', 0);
    F.Add('column', 1);
    F.Add('instructionPointerReference', '0x' + IntToHex(Frames[I].Address, 16));
    L.Add(F);
  end;
  B := TJSONObject.Create();
  B.Add('stackFrames', L);
  B.Add('totalFrames', Length(Frames));
  Respond(R, B);
end;

procedure TDapSession.DoScopes(R: TJSONObject);
var
  S, B: TJSONObject;
  L: TJSONArray;
begin
  L := TJSONArray.Create();
  S := TJSONObject.Create();
  S.Add('name', 'Arguments');
  S.Add('presentationHint', 'arguments');
  S.Add('variablesReference', ArgumentsReference + JInt(Args(R), 'frameId', 0));
  S.Add('expensive', False);
  L.Add(S);
  S := TJSONObject.Create();
  S.Add('name', 'Locals');
  S.Add('presentationHint', 'locals');
  S.Add('variablesReference', JInt(Args(R), 'frameId', 0) + 1);
  S.Add('expensive', False);
  L.Add(S);
  S := TJSONObject.Create();
  S.Add('name', 'Globals');
  S.Add('variablesReference', GlobalsReference);
  S.Add('expensive', False);
  L.Add(S);
  B := TJSONObject.Create();
  B.Add('scopes', L);
  Respond(R, B);
end;

procedure TDapSession.DoVariables(R: TJSONObject);
var
  Ref, I, ExpIdx, FrameForExp, ChildRef: Int;
  Arguments: Boolean;
  Vars: TVariableValueArray;
  L: TJSONArray;
  V, B: TJSONObject;
  BaseExpr, ChildExpr: String;
begin
  Ref := JInt(Args(R), 'variablesReference', 0);
  L := TJSONArray.Create();
  if Ref >= ExpandReferenceBase then
  begin
    ExpIdx := Ref - ExpandReferenceBase;
    if (ExpIdx >= 0) and (ExpIdx < FExpandExprs.Count) then
    begin
      FrameForExp := FExpandFrames[ExpIdx];
      BaseExpr := FExpandExprs.Strings[ExpIdx];
      Vars := FBackend.VariableChildren(FrameForExp, BaseExpr);
      for I := 0 to High(Vars) do
      begin
        V := TJSONObject.Create();
        V.Add('name', Vars[I].Name);
        if Vars[I].IsValid then
          V.Add('value', Vars[I].Value)
        else
          V.Add('value', '<unavailable>');
        V.Add('type', Vars[I].TypeName);
        if Vars[I].Address <> 0 then
          V.Add('memoryReference', '0x' + LowerCase(IntToHex(Int64(Vars[I].Address), 1)));
        if (Copy(Vars[I].Name, 0, 1) = '[') then
          ChildExpr := BaseExpr + Vars[I].Name
        else
          ChildExpr := BaseExpr + '.' + Vars[I].Name;
        ChildRef := AllocExpandRef(FrameForExp, ChildExpr, Vars[I].TypeName, Vars[I].Value);
        V.Add('variablesReference', ChildRef);
        L.Add(V);
      end;
    end;
  end
  else if Ref > 0 then
  begin
    { A frame's parameters (Arguments) and its other locals (Locals) are
      one list from the engine, split by IsParameter. }
    Arguments := Ref >= ArgumentsReference;
    if Ref = GlobalsReference then
    begin
      Vars := FBackend.Globals();
      FrameForExp := 0;
    end
    else if Arguments then
    begin
      FrameForExp := Ref - ArgumentsReference;
      Vars := FBackend.Locals(FrameForExp);
    end
    else
    begin
      FrameForExp := Ref - 1;
      Vars := FBackend.Locals(FrameForExp);
    end;
    for I := 0 to High(Vars) do
    begin
      if (Ref = GlobalsReference) or (Vars[I].IsParameter = Arguments) then
      begin
        V := TJSONObject.Create();
        V.Add('name', Vars[I].Name);
        if Vars[I].IsValid then
          V.Add('value', Vars[I].Value)
        else
          V.Add('value', '<unavailable>');
        V.Add('type', Vars[I].TypeName);
        if Vars[I].Address <> 0 then
          V.Add('memoryReference', '0x' + LowerCase(IntToHex(Int64(Vars[I].Address), 1)));
        ChildRef := AllocExpandRef(FrameForExp, Vars[I].Name, Vars[I].TypeName, Vars[I].Value);
        V.Add('variablesReference', ChildRef);
        L.Add(V);
      end;
    end;
  end;
  B := TJSONObject.Create();
  B.Add('variables', L);
  Respond(R, B);
end;

procedure TDapSession.DoEvaluate(R: TJSONObject);
var
  V: TVariableValue;
  B: TJSONObject;
  Fr, ChildRef: Int;
  ExprStr: String;
begin
  Fr := JInt(Args(R), 'frameId', 0);
  ExprStr := JStr(Args(R), 'expression');
  V := FBackend.Evaluate(Fr, ExprStr);
  if not V.IsValid then
  begin
    Fail(R, 'cannot evaluate ' + ExprStr);
    Exit;
  end;
  B := TJSONObject.Create();
  B.Add('result', V.Value);
  B.Add('type', V.TypeName);
  if V.Address <> 0 then
    B.Add('memoryReference', '0x' + LowerCase(IntToHex(Int64(V.Address), 1)));
  ChildRef := AllocExpandRef(Fr, ExprStr, V.TypeName, V.Value);
  B.Add('variablesReference', ChildRef);
  Respond(R, B);
end;

procedure TDapSession.DoSetVariable(R: TJSONObject);
var
  A, B: TJSONObject;
  Ref, Fr: Int;
  NameStr, ValStr, ErrStr: String;
  ResVar: TVariableValue;
begin
  A := Args(R);
  Ref := JInt(A, 'variablesReference', 0);
  NameStr := JStr(A, 'name');
  ValStr := JStr(A, 'value');
  if (NameStr = '') or (ValStr = '') then
  begin
    Fail(R, 'setVariable requires name and value');
    Exit;
  end;
  if Ref >= ArgumentsReference then Fr := Ref - ArgumentsReference
  else if (Ref >= 1) and (Ref < GlobalsReference) then Fr := Ref - 1
  else Fr := 0;
  if not FBackend.SetVariable(Fr, NameStr, ValStr, ResVar, ErrStr) then
  begin
    Fail(R, ErrStr);
    Exit;
  end;
  B := TJSONObject.Create();
  B.Add('value', ResVar.Value);
  B.Add('type', ResVar.TypeName);
  B.Add('variablesReference', 0);
  Respond(R, B);
end;

function ParseAddrStr(const S: String): UInt64;
var
  T: String;
begin
  T := Trim(S);
  if (Length(T) > 2) and SameText(Copy(T, 0, 2), '0x') then
    T := '$' + Copy(T, 2, Length(T) - 2);
  Result := UInt64(StrToInt64Def(T, 0));
end;

procedure TDapSession.DoReadMemory(R: TJSONObject);
var
  A, B: TJSONObject;
  AddrStr: String;
  Addr64: UInt64;
  Count, Off: Int64;
  Buf: TBytes;
begin
  A := Args(R);
  AddrStr := JStr(A, 'memoryReference');
  Off := JInt(A, 'offset', 0);
  Count := JInt(A, 'count', 64);
  if Count < 1 then Count := 1;
  if Count > 4096 then Count := 4096;
  Addr64 := ParseAddrStr(AddrStr) + UInt64(Off);
  if (Addr64 = 0) or (not FBackend.ReadMemory(Addr64, UInt32(Count), Buf)) then
  begin
    Fail(R, 'cannot read memory at ' + AddrStr);
    Exit;
  end;
  B := TJSONObject.Create();
  B.Add('address', '0x' + LowerCase(IntToHex(Int64(Addr64), 1)));
  B.Add('unreadableBytes', 0);
  B.Add('data', EncodeBytesBase64(Buf, Length(Buf)));
  Respond(R, B);
end;

procedure TDapSession.DoDisassemble(R: TJSONObject);
var
  A, B, Obj: TJSONObject;
  Arr: TJSONArray;
  AddrStr: String;
  Addr64: UInt64;
  Off, Cnt: Int64;
  Insts: TDisasmArray;
  I: Int;
begin
  A := Args(R);
  AddrStr := JStr(A, 'memoryReference');
  Off := JInt(A, 'instructionOffset', 0);
  Cnt := JInt(A, 'instructionCount', 16);
  if Cnt < 1 then Cnt := 16;
  Addr64 := ParseAddrStr(AddrStr);
  Insts := FBackend.Disassemble(Addr64 + UInt64(Off), Int(Cnt));
  Arr := TJSONArray.Create();
  for I := 0 to High(Insts) do
  begin
    Obj := TJSONObject.Create();
    Obj.Add('address', '0x' + LowerCase(IntToHex(Int64(Insts[I].Address), 1)));
    Obj.Add('instructionBytes', Insts[I].RawHex);
    Obj.Add('instruction', Insts[I].Mnemonic);
    Arr.Add(Obj);
  end;
  B := TJSONObject.Create();
  B.Add('instructions', Arr);
  Respond(R, B);
end;

procedure TDapSession.DoExecution(R: TJSONObject; const ACommand: String);
var
  B: TJSONObject;
begin
  ClearExpandRefs();
  if ACommand = 'continue' then
  begin
    B := TJSONObject.Create();
    B.Add('allThreadsContinued', True);
    Respond(R, B);
    ReportStop(FBackend.Resume());
  end
  else
  begin
    Respond(R, nil);
    if ACommand = 'next' then
      ReportStop(FBackend.StepOver())
    else if ACommand = 'stepIn' then
      ReportStop(FBackend.StepIn())
    else
      ReportStop(FBackend.StepOut());
  end;
end;

procedure TDapSession.DoSetExceptionBreakpoints(R: TJSONObject);
var
  D: TJSONData;
  I: Int;
  Catch: Boolean;
begin
  Catch := False;
  if Args(R) <> nil then
  begin
    D := Args(R).Find('filters');
    if (D <> nil) and (D.JSONType = jtArray) then
      for I := 0 to D.Count - 1 do
        if TJSONArray(D).Items[I].AsString = 'raised' then
          Catch := True;
  end;
  FBackend.SetCatchExceptions(Catch);
  Respond(R, nil);
end;

procedure TDapSession.DoPause(R: TJSONObject);
begin
  FBackend.Pause();
  Respond(R, nil);
end;

function TDapSession.HandleWhileRunning(const ARequest: String): Boolean;
var
  D: TJSONData;
begin
  Result := False;
  try
    D := GetJSON(ARequest);
  except
    on E: Exception do
      Exit;
  end;
  try
    if (D.JSONType = jtObject) and (JStr(TJSONObject(D), 'type') = 'request')
      and (JStr(TJSONObject(D), 'command') = 'pause') then
    begin
      DoPause(TJSONObject(D));
      Result := True;
    end;
  finally
    D.Free();
  end;
end;

procedure TDapSession.DoDisconnect(R: TJSONObject);
var
  ForceTerm: Boolean;
begin
  ForceTerm := JBool(Args(R), 'terminateDebuggee');
  if FLaunched then
  begin
    if FAttachedOnly and (not ForceTerm) then
      FBackend.Detach()
    else
      FBackend.Terminate();
  end;
  FLaunched := False;
  FAttachedOnly := False;
  ClearExpandRefs();
  Respond(R, nil);
  FFinished := True;
end;

procedure TDapSession.Handle(const ARequest: String);
var
  D: TJSONData;
  R: TJSONObject;
  Cmd: String;
begin
  try
    D := GetJSON(ARequest);
  except
    on E: Exception do
      Exit;
  end;
  try
    if D.JSONType <> jtObject then
      Exit;
    R := TJSONObject(D);
    if JStr(R, 'type') <> 'request' then
      Exit;
    Cmd := JStr(R, 'command');
    try
      if Cmd = 'initialize' then DoInitialize(R)
      else if Cmd = 'launch' then DoLaunch(R)
      else if Cmd = 'attach' then DoAttach(R)
      else if Cmd = 'setBreakpoints' then DoSetBreakpoints(R)
      else if Cmd = 'setExceptionBreakpoints' then DoSetExceptionBreakpoints(R)
      else if Cmd = 'pause' then DoPause(R)
      else if Cmd = 'configurationDone' then DoConfigurationDone(R)
      else if Cmd = 'threads' then DoThreads(R)
      else if Cmd = 'stackTrace' then DoStackTrace(R)
      else if Cmd = 'scopes' then DoScopes(R)
      else if Cmd = 'variables' then DoVariables(R)
      else if Cmd = 'evaluate' then DoEvaluate(R)
      else if Cmd = 'setVariable' then DoSetVariable(R)
      else if Cmd = 'readMemory' then DoReadMemory(R)
      else if Cmd = 'disassemble' then DoDisassemble(R)
      else if (Cmd = 'continue') or (Cmd = 'next') or (Cmd = 'stepIn') or (Cmd = 'stepOut') then
        DoExecution(R, Cmd)
      else if (Cmd = 'disconnect') or (Cmd = 'terminate') then DoDisconnect(R)
      else
        Fail(R, 'unsupported request: ' + Cmd);
    except
      on E: Exception do
        Fail(R, E.ClassName + ': ' + E.Message);
    end;
  finally
    D.Free();
  end;
end;

end.
