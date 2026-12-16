{
  PDR Debugger - Debug Adapter Protocol backend port

  Copyright (c) 2026 Graeme Geldenhuys

  SPDX-License-Identifier: BSD-3-Clause

  What the DAP session needs from a debugger, so the protocol logic can be
  tested without a debuggee: TEngineBackend implements it over
  TDebuggerEngine, the tests implement it with a script.  Lines are
  1-based, frames are numbered from the innermost (0).
}
unit dap_backend;

interface

uses
  SysUtils, opdf_types, pdr_ports, pdr_disasm_x64;

type
  TStopReason = (srEntry, srBreakpoint, srStep, srException, srPause, srExited);

  TStopInfo = record
    Reason: TStopReason;
    { Exception class and message, for srException. }
    Text: String;
    ExitCode: Int;
  end;

  TBreakpointResult = record
    Handle: Int;
    Verified: Boolean;
    Line: Int;
    Message: String;
  end;

  IDebugBackend = interface
    { Load AProgram and start it, paused at its entry point. }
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
    { Interrupt the running program; the blocked Resume or step returns
      srPause.  Called on another thread while Resume or a step runs. }
    procedure Pause;
    { Stop when the program raises an exception (the default). }
    procedure SetCatchExceptions(ACatch: Boolean);
  end;

function StopInfo(AReason: TStopReason; const AText: String = ''; AExitCode: Int = 0): TStopInfo;

implementation

function StopInfo(AReason: TStopReason; const AText: String; AExitCode: Int): TStopInfo;
begin
  Result.Reason := AReason;
  Result.Text := AText;
  Result.ExitCode := AExitCode;
end;

end.
