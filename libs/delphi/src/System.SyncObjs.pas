{
  Delphi 2010+ Compatibility Facade - System.SyncObjs
}
unit System.SyncObjs;

interface

uses
  SyncObjs;

const
  INFINITE = SyncObjs.INFINITE;
  wrSignaled = SyncObjs.wrSignaled;
  wrTimeout = SyncObjs.wrTimeout;
  wrAbandoned = SyncObjs.wrAbandoned;
  wrError = SyncObjs.wrError;

type
  TWaitResult = SyncObjs.TWaitResult;
  TSynchroObject = SyncObjs.TSynchroObject;
  TCriticalSection = SyncObjs.TCriticalSection;
  THandleObject = SyncObjs.THandleObject;
  TEvent = SyncObjs.TEvent;
  TSemaphore = SyncObjs.TSemaphore;
  TCountdownEvent = SyncObjs.TCountdownEvent;

implementation

end.
