{
  Debug Adapter Protocol (DAP) Client for pdr-dap.exe (Win64 Duplex Pipes)
  Speaks standard Content-Length JSON-RPC over stdin/stdout with Json.Types/Json.Parser.
}
unit ide.dap;

interface

uses
  Json.Types,
  Json.Parser,
  gui.win32,
  gui.classes,
  ide.proc;

type
  TDapFrame = record
    Id: Int32;
    FuncName: string;
    FilePath: string;
    Line: Int32;
    AddrHex: string;
  end;
  TDapFrameList = array of TDapFrame;

  TDapVar = record
    ScopeName: string;
    VarName: string;
    VarValue: string;
    VarType: string;
  end;
  TDapVarList = array of TDapVar;

  TDapClient = class
  private
    FProc: TDuplexPipeProcess;
    FSeq: Int32;
    FActive: Boolean;
    FPaused: Boolean;
    FStoppedReason: string;
    FLastOutput: string;
    FLastError: string;
    FLastBpSummary: string;
    FLastBpVerifiedCount: Int32;
    FOnPump: TNotifyEvent;
    function NextSeq(): Int32;
    function SendRawRequest(const ACommand: string; AArgs: TJSONObject): Int32;
    function ReadDapPacket(ATimeoutMs: UInt32; out AObj: TJSONObject): Boolean;
    procedure HandleEventObj(AObj: TJSONObject);
    function WaitResponse(ATargetSeq: Int32; ATimeoutMs: UInt32; out ABody: TJSONObject): Boolean;
    function SendThreadCommand(const ACommand: string; ATimeoutMs: UInt32): Boolean;
    function SendThreadCommandAsync(const ACommand: string): Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    function StartSession(const ADapExe, AProgramExe, AWorkDir: string; AStopOnEntry: Boolean): Boolean;
    function SetBreakpoints(const ASourceFile: string; const ALines: array of Int32): Boolean; overload;
    function SetBreakpoints(const ASourceFile: string; const ALines: array of Int32;
      const AConditions: array of string): Boolean; overload;
    function SetExceptionBreakpoints(const AFilters: array of string): Boolean;
    function ConfigurationDone(): Boolean;
    function ContinueExec(): Boolean;
    function StepOver(): Boolean;
    function StepIn(): Boolean;
    function StepOut(): Boolean;
    function ContinueAsync(): Boolean;
    function StepOverAsync(): Boolean;
    function StepInAsync(): Boolean;
    function StepOutAsync(): Boolean;
    function PauseExec(): Boolean;
    procedure Disconnect;
    function QueryStackTrace(out AFrames: TDapFrameList): Boolean;
    function QueryVariables(AFrameId: Int32; out AVars: TDapVarList): Boolean;
    function EvaluateExpr(AFrameId: Int32; const AExpr: string; out AResult: string): Boolean;
    procedure PollEvents;
    function IsActive(): Boolean;
    function IsPaused(): Boolean;
    function ConsumeOutput(): string;
    property StoppedReason: string read FStoppedReason;
    property LastError: string read FLastError;
    property LastBpSummary: string read FLastBpSummary;
    property LastBpVerifiedCount: Int32 read FLastBpVerifiedCount;
    property OnPump: TNotifyEvent read FOnPump write FOnPump;
  end;

implementation

function JStr(O: TJSONObject; const AKey: string): string;
var
  D: TJSONData;
begin
  if O = nil then Exit('');
  D := O.Find(AKey);
  if D = nil then Exit('');
  Result := D.AsString;
end;

function JInt(O: TJSONObject; const AKey: string; ADefault: Int32): Int32;
var
  D: TJSONData;
begin
  if O = nil then Exit(ADefault);
  D := O.Find(AKey);
  if D = nil then Exit(ADefault);
  Result := Int32(D.AsInt64);
end;

function JBool(O: TJSONObject; const AKey: string): Boolean;
var
  D: TJSONData;
begin
  if O = nil then Exit(False);
  D := O.Find(AKey);
  if D = nil then Exit(False);
  Result := D.AsBoolean;
end;

{ TDapClient }

constructor TDapClient.Create;
begin
  inherited Create();
  FProc := TDuplexPipeProcess.Create();
  FSeq := 0;
  FActive := False;
  FPaused := False;
  FStoppedReason := '';
  FLastOutput := '';
  FLastError := '';
end;

destructor TDapClient.Destroy;
begin
  Disconnect();
  FProc.Free();
  inherited Destroy();
end;

function TDapClient.NextSeq(): Int32;
begin
  Inc(FSeq);
  Result := FSeq;
end;

function TDapClient.SendRawRequest(const ACommand: string; AArgs: TJSONObject): Int32;
var
  Req: TJSONObject;
  Payload, Packet: string;
begin
  Result := NextSeq();
  Req := TJSONObject.Create();
  try
    Req.Add('seq', Int64(Result));
    Req.Add('type', 'request');
    Req.Add('command', ACommand);
    if AArgs <> nil then
      Req.Add('arguments', AArgs);
    Payload := Req.AsJSON();
  finally
    Req.Free();
  end;
  Packet := 'Content-Length: ' + IntToStrTiny(Length(Payload)) + #13#10 + #13#10 + Payload;
  if not FProc.WriteBytes(Packet) then
    FLastError := 'Failed to write DAP request: ' + ACommand;
end;

function TDapClient.ReadDapPacket(ATimeoutMs: UInt32; out AObj: TJSONObject): Boolean;
var
  Line, LowL, Payload: string;
  ContentLen: Int;
  P: TJSONParser;
  D: TJSONData;
begin
  AObj := nil;
  ContentLen := 0;
  while True do
  begin
    if not FProc.ReadLine(ATimeoutMs, Line) then Exit(False);
    if Line = '' then
    begin
      if ContentLen > 0 then Break;
      Continue;
    end;
    LowL := LowerAsciiStr(Line);
    if StrStartsWithCI(LowL, 'content-length:') then
      ContentLen := Int(StrToIntTiny(Trim(Copy(Line, 15, Length(Line) - 15))));
  end;

  if (ContentLen <= 0) or (ContentLen > 16 * 1024 * 1024) then Exit(False);
  if not FProc.ReadExactBytes(ContentLen, ATimeoutMs, Payload) then Exit(False);

  P := TJSONParser.Create(Payload);
  D := nil;
  try
    try
      D := P.Parse();
    except
      D := nil;
    end;
    if (D <> nil) and (D is TJSONObject) then
    begin
      AObj := TJSONObject(D);
      D := nil;
      Result := True;
    end
    else
    begin
      if D <> nil then D.Free();
      Result := False;
    end;
  finally
    P.Free();
  end;
end;

procedure TDapClient.HandleEventObj(AObj: TJSONObject);
var
  EvName, OutStr: string;
  Body: TJSONObject;
  D: TJSONData;
begin
  EvName := JStr(AObj, 'event');
  D := AObj.Find('body');
  if (D <> nil) and (D is TJSONObject) then Body := TJSONObject(D)
  else Body := nil;

  if EvName = 'stopped' then
  begin
    FPaused := True;
    FStoppedReason := JStr(Body, 'reason');
    if FStoppedReason = '' then FStoppedReason := 'stopped';
  end
  else if EvName = 'continued' then
  begin
    FPaused := False;
    FStoppedReason := '';
  end
  else if (EvName = 'terminated') or (EvName = 'exited') then
  begin
    FActive := False;
    FPaused := False;
  end
  else if EvName = 'output' then
  begin
    OutStr := JStr(Body, 'output');
    if OutStr <> '' then
      FLastOutput := FLastOutput + OutStr;
  end;
end;

function TDapClient.WaitResponse(ATargetSeq: Int32; ATimeoutMs: UInt32;
  out ABody: TJSONObject): Boolean;
var
  Deadline: UInt64;
  Obj: TJSONObject;
  MsgType: string;
  ReqSeq: Int32;
  D: TJSONData;
begin
  ABody := nil;
  Result := False;
  Deadline := GetTickCount64() + UInt64(ATimeoutMs);

  while GetTickCount64() < Deadline do
  begin
    if not ReadDapPacket(20, Obj) then
    begin
      if Assigned(FOnPump) then FOnPump(Self);
      if not FProc.IsRunning() then
      begin
        FLastError := 'DAP process exited early';
        FActive := False;
        Exit(False);
      end;
      Continue;
    end;
    try
      MsgType := JStr(Obj, 'type');
      if MsgType = 'event' then
        HandleEventObj(Obj)
      else if MsgType = 'response' then
      begin
        ReqSeq := JInt(Obj, 'request_seq', 0);
        if ReqSeq = ATargetSeq then
        begin
          if not JBool(Obj, 'success') then
          begin
            FLastError := JStr(Obj, 'message');
            Exit(False);
          end;
          D := Obj.Extract('body');
          if (D <> nil) and (D is TJSONObject) then
            ABody := TJSONObject(D)
          else if D <> nil then
            D.Free();
          Exit(True);
        end;
      end;
    finally
      Obj.Free();
    end;
  end;
  FLastError := 'DAP response timeout';
end;

function TDapClient.StartSession(const ADapExe, AProgramExe, AWorkDir: string;
  AStopOnEntry: Boolean): Boolean;
var
  Args, Body: TJSONObject;
  Seq: Int32;
begin
  Disconnect();
  FLastError := '';
  FLastOutput := '';
  FLastBpSummary := '';
  FLastBpVerifiedCount := 0;
  FStoppedReason := '';
  FPaused := False;

  if not FileExistsW(ADapExe) then
  begin
    FLastError := 'pdr-dap.exe not found';
    Exit(False);
  end;
  if not FileExistsW(AProgramExe) then
  begin
    FLastError := 'Target executable not found: ' + AProgramExe;
    Exit(False);
  end;

  if not FProc.Start(ADapExe, '', AWorkDir) then
  begin
    FLastError := 'Unable to launch pdr-dap.exe';
    Exit(False);
  end;
  FActive := True;

  { 1. initialize }
  Args := TJSONObject.Create();
  Args.Add('clientID', 'pascal_ide');
  Args.Add('adapterID', 'opdf');
  Args.Add('linesStartAt1', True);
  Args.Add('columnsStartAt1', True);
  Args.Add('pathFormat', 'path');
  Seq := SendRawRequest('initialize', Args);
  if not WaitResponse(Seq, 5000, Body) then
  begin
    Disconnect();
    Exit(False);
  end;
  if Body <> nil then Body.Free();

  { 2. launch }
  Args := TJSONObject.Create();
  Args.Add('program', NormalizeBackslashes(AProgramExe));
  if AWorkDir <> '' then Args.Add('cwd', NormalizeBackslashes(AWorkDir));
  Args.Add('stopOnEntry', AStopOnEntry);
  Seq := SendRawRequest('launch', Args);
  if not WaitResponse(Seq, 8000, Body) then
  begin
    Disconnect();
    Exit(False);
  end;
  if Body <> nil then Body.Free();

  PollEvents();
  Result := True;
end;

function TDapClient.SetBreakpoints(const ASourceFile: string;
  const ALines: array of Int32; const AConditions: array of string): Boolean; overload;
var
  Args, Src, Bp, Body, BpRes: TJSONObject;
  Arr, RespArr: TJSONArray;
  D: TJSONData;
  I, Seq, Ln: Int32;
  Verified: Boolean;
  Msg, Entry: string;
  Cond: string;
begin
  FLastBpSummary := '';
  FLastBpVerifiedCount := 0;
  if not FActive then Exit(False);
  Src := TJSONObject.Create();
  Src.Add('name', ExtractFileNameOnly(ASourceFile));
  Src.Add('path', NormalizeBackslashes(ASourceFile));

  Arr := TJSONArray.Create();
  for I := 0 to Length(ALines) - 1 do
  begin
    Bp := TJSONObject.Create();
    Bp.Add('line', Int64(ALines[I]));
    if I < Length(AConditions) then
      Cond := Trim(AConditions[I])
    else
      Cond := '';
    if Cond <> '' then
      Bp.Add('condition', Cond);
    Arr.Add(Bp);
  end;

  Args := TJSONObject.Create();
  Args.Add('source', Src);
  Args.Add('breakpoints', Arr);

  Seq := SendRawRequest('setBreakpoints', Args);
  Result := WaitResponse(Seq, 5000, Body);
  if Body <> nil then
  begin
    try
      D := Body.Find('breakpoints');
      if (D <> nil) and (D is TJSONArray) then
      begin
        RespArr := TJSONArray(D);
        for I := 0 to RespArr.Count - 1 do
        begin
          BpRes := RespArr.Objects[I];
          Ln := JInt(BpRes, 'line', 0);
          if (Ln <= 0) and (I < Length(ALines)) then Ln := ALines[I];
          Verified := JBool(BpRes, 'verified');
          Msg := JStr(BpRes, 'message');
          if Verified then
          begin
            Inc(FLastBpVerifiedCount);
            Entry := 'line ' + IntToStrTiny(Ln) + ': VERIFIED';
          end
          else
          begin
            Entry := 'line ' + IntToStrTiny(Ln) + ': UNVERIFIED';
            if Msg <> '' then Entry := Entry + ' (' + Msg + ')';
          end;
          if FLastBpSummary <> '' then FLastBpSummary := FLastBpSummary + '; ';
          FLastBpSummary := FLastBpSummary + Entry;
        end;
      end;
    finally
      Body.Free();
    end;
  end;
  if (Length(ALines) = 0) and Result then
    FLastBpSummary := 'cleared';
end;

function TDapClient.SetBreakpoints(const ASourceFile: string;
  const ALines: array of Int32): Boolean; overload;
var
  EmptyConds: array of string;
begin
  SetLength(EmptyConds, 0);
  Result := SetBreakpoints(ASourceFile, ALines, EmptyConds);
end;

function TDapClient.SetExceptionBreakpoints(const AFilters: array of string): Boolean;
var
  Args, Body, FilterArr: TJSONObject;
  Filters: TJSONArray;
  I, Seq: Int32;
begin
  Result := False;
  if not FActive then Exit;
  Args := TJSONObject.Create();
  try
    Filters := TJSONArray.Create();
    for I := 0 to Length(AFilters) - 1 do
      Filters.Add(AFilters[I]);
    Args.Add('filters', Filters);
    Seq := SendRawRequest('setExceptionBreakpoints', Args);
    Result := WaitResponse(Seq, 5000, Body);
    if Body <> nil then Body.Free();
  finally
    Args.Free();
  end;
end;

function TDapClient.ConfigurationDone(): Boolean;
var
  Body: TJSONObject;
  Seq: Int32;
begin
  if not FActive then Exit(False);
  Seq := SendRawRequest('configurationDone', nil);
  Result := WaitResponse(Seq, 5000, Body);
  if Body <> nil then Body.Free();
  PollEvents();
end;

function TDapClient.SendThreadCommand(const ACommand: string; ATimeoutMs: UInt32): Boolean;
var
  Args, Body: TJSONObject;
  Seq: Int32;
begin
  if not FActive then Exit(False);
  FPaused := False;
  Args := TJSONObject.Create();
  Args.Add('threadId', Int64(1));
  Seq := SendRawRequest(ACommand, Args);
  Result := WaitResponse(Seq, ATimeoutMs, Body);
  if Body <> nil then Body.Free();
  PollEvents();
end;

function TDapClient.SendThreadCommandAsync(const ACommand: string): Boolean;
var
  Args: TJSONObject;
  Deadline: UInt64;
begin
  if not FActive then Exit(False);
  FPaused := False;
  Args := TJSONObject.Create();
  Args.Add('threadId', Int64(1));
  SendRawRequest(ACommand, Args);
  Deadline := GetTickCount64() + 120;
  while FActive and (not FPaused) and (GetTickCount64() < Deadline) do
  begin
    PollEvents();
    if FActive and (not FPaused) then
    begin
      if Assigned(FOnPump) then FOnPump(Self);
      Sleep(10);
    end;
  end;
  Result := True;
end;

function TDapClient.ContinueExec(): Boolean; begin Result := SendThreadCommand('continue', 5000); end;
function TDapClient.StepOver(): Boolean; begin Result := SendThreadCommand('next', 5000); end;
function TDapClient.StepIn(): Boolean; begin Result := SendThreadCommand('stepIn', 5000); end;
function TDapClient.StepOut(): Boolean; begin Result := SendThreadCommand('stepOut', 5000); end;

function TDapClient.ContinueAsync(): Boolean; begin Result := SendThreadCommandAsync('continue'); end;
function TDapClient.StepOverAsync(): Boolean; begin Result := SendThreadCommandAsync('next'); end;
function TDapClient.StepInAsync(): Boolean; begin Result := SendThreadCommandAsync('stepIn'); end;
function TDapClient.StepOutAsync(): Boolean; begin Result := SendThreadCommandAsync('stepOut'); end;

function TDapClient.PauseExec(): Boolean;
var
  Args, Body: TJSONObject;
  Seq: Int32;
begin
  if not FActive then Exit(False);
  Args := TJSONObject.Create();
  Args.Add('threadId', Int64(1));
  Seq := SendRawRequest('pause', Args);
  Result := WaitResponse(Seq, 3000, Body);
  if Body <> nil then Body.Free();
  PollEvents();
end;

procedure TDapClient.Disconnect;
var
  Args, Body: TJSONObject;
  Seq: Int32;
begin
  if FActive and FProc.IsRunning() then
  begin
    Args := TJSONObject.Create();
    Args.Add('terminateDebuggee', True);
    Seq := SendRawRequest('disconnect', Args);
    if WaitResponse(Seq, 1000, Body) then
      if Body <> nil then Body.Free();
  end;
  FActive := False;
  FPaused := False;
  FProc.Stop();
end;

function TDapClient.QueryStackTrace(out AFrames: TDapFrameList): Boolean;
var
  Args, Body, FObj, SrcObj: TJSONObject;
  D, SD: TJSONData;
  Arr: TJSONArray;
  I, Seq: Int32;
begin
  SetLength(AFrames, 0);
  if not FActive then Exit(False);
  Args := TJSONObject.Create();
  Args.Add('threadId', Int64(1));
  Args.Add('startFrame', Int64(0));
  Args.Add('levels', Int64(32));
  Seq := SendRawRequest('stackTrace', Args);
  if not WaitResponse(Seq, 4000, Body) then Exit(False);
  try
    if Body = nil then Exit(False);
    D := Body.Find('stackFrames');
    if (D = nil) or (not (D is TJSONArray)) then Exit(False);
    Arr := TJSONArray(D);
    SetLength(AFrames, Arr.Count);
    for I := 0 to Arr.Count - 1 do
    begin
      FObj := Arr.Objects[I];
      AFrames[I].Id := JInt(FObj, 'id', I);
      AFrames[I].FuncName := JStr(FObj, 'name');
      AFrames[I].Line := JInt(FObj, 'line', 0);
      AFrames[I].AddrHex := JStr(FObj, 'instructionPointerReference');
      AFrames[I].FilePath := '';
      SD := FObj.Find('source');
      if (SD <> nil) and (SD is TJSONObject) then
      begin
        SrcObj := TJSONObject(SD);
        AFrames[I].FilePath := JStr(SrcObj, 'path');
        if AFrames[I].FilePath = '' then
          AFrames[I].FilePath := JStr(SrcObj, 'name');
      end;
    end;
    Result := True;
  finally
    if Body <> nil then Body.Free();
  end;
end;

function TDapClient.QueryVariables(AFrameId: Int32; out AVars: TDapVarList): Boolean;
var
  Args, Body, ScObj, VBody, VObj: TJSONObject;
  D, VD: TJSONData;
  ScArr, VArr: TJSONArray;
  I, J, Seq, ScRef, OutCnt: Int32;
  ScName: string;
  Item: TDapVar;
begin
  SetLength(AVars, 0);
  if not FActive then Exit(False);

  Args := TJSONObject.Create();
  Args.Add('frameId', Int64(AFrameId));
  Seq := SendRawRequest('scopes', Args);
  if not WaitResponse(Seq, 4000, Body) then Exit(False);
  try
    if Body = nil then Exit(False);
    D := Body.Find('scopes');
    if (D = nil) or (not (D is TJSONArray)) then Exit(False);
    ScArr := TJSONArray(D);
    OutCnt := 0;

    for I := 0 to ScArr.Count - 1 do
    begin
      ScObj := ScArr.Objects[I];
      ScName := JStr(ScObj, 'name');
      ScRef := JInt(ScObj, 'variablesReference', 0);
      if ScRef <= 0 then Continue;

      Args := TJSONObject.Create();
      Args.Add('variablesReference', Int64(ScRef));
      Seq := SendRawRequest('variables', Args);
      if WaitResponse(Seq, 4000, VBody) then
      begin
        try
          if VBody <> nil then
          begin
            VD := VBody.Find('variables');
            if (VD <> nil) and (VD is TJSONArray) then
            begin
              VArr := TJSONArray(VD);
              for J := 0 to VArr.Count - 1 do
              begin
                VObj := VArr.Objects[J];
                Item.ScopeName := ScName;
                Item.VarName := JStr(VObj, 'name');
                Item.VarValue := JStr(VObj, 'value');
                Item.VarType := JStr(VObj, 'type');
                SetLength(AVars, OutCnt + 1);
                AVars[OutCnt] := Item;
                Inc(OutCnt);
              end;
            end;
          end;
        finally
          if VBody <> nil then VBody.Free();
        end;
      end;
    end;
    Result := True;
  finally
    if Body <> nil then Body.Free();
  end;
end;

function TDapClient.EvaluateExpr(AFrameId: Int32; const AExpr: string;
  out AResult: string): Boolean;
var
  Args, Body: TJSONObject;
  Seq: Int32;
begin
  AResult := '';
  if (not FActive) or (AExpr = '') then Exit(False);
  Args := TJSONObject.Create();
  Args.Add('frameId', Int64(AFrameId));
  Args.Add('expression', AExpr);
  Seq := SendRawRequest('evaluate', Args);
  if not WaitResponse(Seq, 4000, Body) then
  begin
    AResult := FLastError;
    if AResult = '' then AResult := 'Evaluation failed';
    Exit(False);
  end;
  try
    if Body <> nil then AResult := JStr(Body, 'result');
    Result := True;
  finally
    if Body <> nil then Body.Free();
  end;
end;

procedure TDapClient.PollEvents;
var
  Avail: UInt32;
  Obj: TJSONObject;
  MsgType: string;
begin
  if not FActive then Exit;
  while FProc.HasBufferedInput() or (FProc.PollAvailable(Avail) and (Avail > 0)) do
  begin
    if not ReadDapPacket(30, Obj) then Break;
    try
      MsgType := JStr(Obj, 'type');
      if MsgType = 'event' then
        HandleEventObj(Obj);
    finally
      Obj.Free();
    end;
  end;
  if not FProc.IsRunning() then
  begin
    FActive := False;
    FPaused := False;
  end;
end;

function TDapClient.IsActive(): Boolean; begin Result := FActive; end;
function TDapClient.IsPaused(): Boolean; begin Result := FPaused; end;

function TDapClient.ConsumeOutput(): string;
begin
  Result := FLastOutput;
  FLastOutput := '';
end;

end.
