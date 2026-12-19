{
  PDR Debugger - Debug Adapter Protocol backend over TDebuggerEngine

  Copyright (c) 2026 Graeme Geldenhuys

  SPDX-License-Identifier: BSD-3-Clause

  Wires the platform process controller, the OPDF reader and the
  architecture adapter to a TDebuggerEngine (as pdr-cli does) and maps
  IDebugBackend onto it.
}
unit dap_engine_backend;

interface

uses
  Classes, SysUtils,
  opdf_types, pdr_ports, pdr_engine, pdr_platform, pdr_arch_adapters, pdr_opdf_adapter,
  pdr_disasm_x64, dap_backend;

type
  TEngineBackend = class(IDebugBackend)
  private
    FController: IProcessController;
    FReader: TOPDFReaderAdapter;
    FArch: IArchAdapter;
    FEngine: TDebuggerEngine;
    { Guards FRunning and FPauseRequested, shared with Pause's thread. }
    FLock: TCriticalSection;
    FRunning: Boolean;
    FPauseRequested: Boolean;
    FCatchExceptions: Boolean;
    procedure SetRunning(ARunning: Boolean);
    function StopAfter(AOk: Boolean; AStepping: Boolean): TStopInfo;
  public
    constructor Create;
    destructor Destroy; override;
    function Launch(const AProgram: String; const AArgs: array of String; const ACwd: String;
      out AError: String): Boolean;
    function AttachPid(APid: Int; const AProgram: String; out AError: String): Boolean;
    procedure Detach;
    function SetBreakpoint(const APath: String; ALine: Int; const ACondition: String): TBreakpointResult;
    function SetBreakpointEx(const APath: String; ALine: Int;
      const ACondition, AHitCondition: String): TBreakpointResult;
    procedure ClearBreakpoint(AHandle: Int);
    function Resume: TStopInfo;
    function StepOver: TStopInfo;
    function StepIn: TStopInfo;
    function StepOut: TStopInfo;
    function Frames: TStackFrameArray;
    function Locals(AFrame: Int): TVariableValueArray;
    function Globals: TVariableValueArray;
    function Evaluate(AFrame: Int; const AExpr: String): TVariableValue;
    function SetVariable(AFrame: Int; const AName, AValue: String;
      out AResult: TVariableValue; out AError: String): Boolean;
    function ReadMemory(AAddress: UInt64; ACount: UInt32; out ABytes: TBytes): Boolean;
    function Disassemble(AAddress: UInt64; ACount: Int): TDisasmArray;
    function VariableChildren(AFrame: Int; const AExpr: String): TVariableValueArray;
    procedure Terminate;
    procedure Pause;
    procedure SetCatchExceptions(ACatch: Boolean);
  end;

implementation


constructor TEngineBackend.Create;
begin
  inherited Create();
  FLock := TCriticalSection.Create();
  FCatchExceptions := True;
end;

destructor TEngineBackend.Destroy;
begin
  FLock.Free();
  FEngine.Free();
  inherited Destroy();
end;

function TEngineBackend.Launch(const AProgram: String; const AArgs: array of String; const ACwd: String;
  out AError: String): Boolean;
begin
  Result := False;
  AError := '';
  if not FileExists(AProgram) then
  begin
    AError := 'no such program: ' + AProgram;
    Exit;
  end;
  if (ACwd <> '') and not SetCurrentDir(ACwd) then
  begin
    AError := 'no such working directory: ' + ACwd;
    Exit;
  end;
  FController := CreatePlatformController(False);
  FReader := TOPDFReaderAdapter.Create();
  FArch := CreateArchAdapter(FController.GetCpuArch(), FController);
  FEngine := TDebuggerEngine.Create(FController, FReader, FArch);
  FEngine.CatchExceptions := FCatchExceptions;
  if not FEngine.LoadProgram(AProgram) then
  begin
    AError := 'cannot load ' + AProgram + ' (no OPDF debug information?)';
    Exit;
  end;
  if Length(AArgs) > 0 then
    FEngine.SetCommandLineArgs(AArgs);
  if not FEngine.Run() then
  begin
    AError := 'cannot start ' + AProgram;
    Exit;
  end;
  Result := True;
end;

function TEngineBackend.AttachPid(APid: Int; const AProgram: String;
  out AError: String): Boolean;
begin
  Result := False;
  AError := '';
  if APid <= 0 then
  begin
    AError := 'attach needs a positive pid';
    Exit;
  end;
  FController := CreatePlatformController(False);
  FReader := TOPDFReaderAdapter.Create();
  FArch := CreateArchAdapter(FController.GetCpuArch(), FController);
  FEngine := TDebuggerEngine.Create(FController, FReader, FArch);
  FEngine.CatchExceptions := FCatchExceptions;
  if AProgram <> '' then
    FEngine.LoadProgram(AProgram);
  if not FEngine.Attach(APid) then
  begin
    AError := 'cannot attach to pid ' + IntToStr(APid);
    Exit;
  end;
  Result := True;
end;

procedure TEngineBackend.Detach;
begin
  if FEngine <> nil then
    FEngine.Detach();
end;

function TEngineBackend.SetBreakpoint(const APath: String; ALine: Int;
  const ACondition: String): TBreakpointResult;
begin
  Result := SetBreakpointEx(APath, ALine, ACondition, '');
end;

function TEngineBackend.SetBreakpointEx(const APath: String; ALine: Int;
  const ACondition, AHitCondition: String): TBreakpointResult;
var
  H: TBreakpointHandle;
  HitCnt: Int64;
begin
  Result.Line := ALine;
  Result.Message := '';
  Result.Handle := -1;
  H := FEngine.SetBreakpoint(ExtractFileName(APath) + ':' + IntToStr(ALine));
  Result.Verified := H >= 0;
  if not Result.Verified then
  begin
    Result.Message := 'no code at line ' + IntToStr(ALine);
    Exit;
  end;
  Result.Handle := H;
  if (ACondition <> '') and not FEngine.SetBreakpointExprCondition(H, ACondition) then
    Result.Message := 'condition not understood: ' + ACondition;
  if AHitCondition <> '' then
  begin
    HitCnt := StrToInt64Def(Trim(AHitCondition), 0);
    if (HitCnt <= 0) or (not FEngine.SetBreakpointCondition(H, bctHitCount, Int(HitCnt))) then
      Result.Message := 'hitCondition must be a positive integer: ' + AHitCondition;
  end;
end;

procedure TEngineBackend.ClearBreakpoint(AHandle: Int);
begin
  FEngine.RemoveBreakpoint(AHandle);
end;

function TEngineBackend.StopAfter(AOk: Boolean; AStepping: Boolean): TStopInfo;
var
  E: TExceptionInfo;
  Paused: Boolean;
begin
  FLock.Enter();
  Paused := FPauseRequested;
  FPauseRequested := False;
  FLock.Leave();
  if FEngine.State in [dsTerminated, dsIdle] then
    Exit(StopInfo(srExited, '', 0));
  if Paused and AOk then
    Exit(StopInfo(srPause));
  { A step the engine could not take leaves the program where it was. }
  if not AOk then
    Exit(StopInfo(srStep));
  E := FEngine.LastException;
  if E.IsValid then
  begin
    if E.Message <> '' then
      Exit(StopInfo(srException, E.ClassName + ': ' + E.Message))
    else
      Exit(StopInfo(srException, E.ClassName));
  end;
  if AStepping then
    Result := StopInfo(srStep)
  else
    Result := StopInfo(srBreakpoint);
end;

function TEngineBackend.Resume: TStopInfo;
var
  Ok: Boolean;
begin
  SetRunning(True);
  try
    Ok := FEngine.Resume();
  finally
    SetRunning(False);
  end;
  Result := StopAfter(Ok, False);
end;

function TEngineBackend.StepOver: TStopInfo;
var
  Ok: Boolean;
begin
  SetRunning(True);
  try
    Ok := FEngine.StepOver();
  finally
    SetRunning(False);
  end;
  Result := StopAfter(Ok, True);
end;

function TEngineBackend.StepIn: TStopInfo;
var
  Ok: Boolean;
begin
  SetRunning(True);
  try
    Ok := FEngine.StepInto();
  finally
    SetRunning(False);
  end;
  Result := StopAfter(Ok, True);
end;

function TEngineBackend.StepOut: TStopInfo;
var
  Ok: Boolean;
begin
  SetRunning(True);
  try
    Ok := FEngine.StepOut();
  finally
    SetRunning(False);
  end;
  Result := StopAfter(Ok, True);
end;

function TEngineBackend.Frames: TStackFrameArray;
begin
  if (FEngine = nil) or (FEngine.State <> dsPaused) then
    Exit(nil);
  Result := FEngine.GetStackFrames(0);
end;

function TEngineBackend.Locals(AFrame: Int): TVariableValueArray;
begin
  if (FEngine = nil) or (FEngine.State <> dsPaused) then
    Exit(nil);
  FEngine.SelectFrame(AFrame);
  Result := FEngine.GetLocalVariables();
end;

function TEngineBackend.Globals: TVariableValueArray;
begin
  if (FEngine = nil) or (FEngine.State <> dsPaused) then
    Exit(nil);
  Result := FEngine.GetGlobalVariables();
end;

function TEngineBackend.Evaluate(AFrame: Int; const AExpr: String): TVariableValue;
begin
  Result.IsValid := False;
  if (FEngine = nil) or (FEngine.State <> dsPaused) then
    Exit;
  FEngine.SelectFrame(AFrame);
  Result := FEngine.EvaluateExpression(AExpr);
end;

function TEngineBackend.SetVariable(AFrame: Int; const AName, AValue: String;
  out AResult: TVariableValue; out AError: String): Boolean;
begin
  Result := False;
  AResult.IsValid := False;
  AError := '';
  if (FEngine = nil) or (FEngine.State <> dsPaused) then
  begin
    AError := 'target not paused';
    Exit;
  end;
  FEngine.SelectFrame(AFrame);
  if not FEngine.SetVariable(AName, AValue) then
  begin
    AError := 'cannot assign ' + AName + ' := ' + AValue;
    Exit;
  end;
  AResult := FEngine.EvaluateExpression(AName);
  Result := AResult.IsValid;
  if not Result then
    AError := 'updated but re-evaluation failed for ' + AName;
end;

function TEngineBackend.ReadMemory(AAddress: UInt64; ACount: UInt32;
  out ABytes: TBytes): Boolean;
begin
  SetLength(ABytes, 0);
  if (FEngine = nil) or (FEngine.State <> dsPaused) then Exit(False);
  Result := FEngine.ReadMemoryBytes(AAddress, ACount, ABytes);
end;

function TEngineBackend.Disassemble(AAddress: UInt64; ACount: Int): TDisasmArray;
begin
  SetLength(Result, 0);
  if (FEngine = nil) or (FEngine.State <> dsPaused) then Exit;
  Result := FEngine.DisassembleAt(AAddress, ACount);
end;

function TEngineBackend.VariableChildren(AFrame: Int;
  const AExpr: String): TVariableValueArray;
begin
  SetLength(Result, 0);
  if (FEngine = nil) or (FEngine.State <> dsPaused) then Exit;
  FEngine.SelectFrame(AFrame);
  Result := FEngine.GetVariableChildren(AExpr);
end;

procedure TEngineBackend.SetRunning(ARunning: Boolean);
begin
  FLock.Enter();
  FRunning := ARunning;
  FLock.Leave();
end;

procedure TEngineBackend.Pause;
begin
  FLock.Enter();
  try
    { A program already stopped has nothing to interrupt; a SIGSTOP sent
      now would stop it again as soon as it resumed. }
    if FRunning and (FController <> nil) and not FPauseRequested then
    begin
      FPauseRequested := True;
      FController.SendInterrupt();
    end;
  finally
    FLock.Leave();
  end;
end;

procedure TEngineBackend.SetCatchExceptions(ACatch: Boolean);
begin
  FCatchExceptions := ACatch;
  if FEngine <> nil then
    FEngine.CatchExceptions := ACatch;
end;

procedure TEngineBackend.Terminate;
begin
  if (FController <> nil) and (FEngine.State <> dsTerminated) then
    FController.KillProcess();
end;

end.
