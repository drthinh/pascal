{
  Verification test for:
  1. Win64 hardware fault recovery (0xC0000005 nil ptr deref, nil fn ptr call, 0xC0000094 div by zero)
     caught cleanly inside try..except on E: EAccessViolation / EDivByZero.
  2. New Clean-Room Delphi 2010 units in libdelphi.a:
     IOUtils, SyncObjs, Clipbrd, FileCtrl, ExtDlgs, ImgList, ValEdit, DBClient,
     System.Diagnostics, System.Hash, System.NetEncoding, System.JSON,
     System.RegularExpressions, System.Zip.
}
program test_delphi2010_and_faults;
{$APPTYPE CONSOLE}

uses
  SysUtils,
  IOUtils,
  SyncObjs,
  Clipbrd,
  FileCtrl,
  ExtDlgs,
  ImgList,
  ValEdit,
  DBClient,
  System.Diagnostics,
  System.Hash,
  System.NetEncoding,
  System.JSON,
  System.RegularExpressions,
  System.Zip;

type
  TNilFn = procedure; cdecl;
  PUInt32 = ^UInt32;

var
  GPassed: Int32 = 0;
  GFailed: Int32 = 0;

procedure AssertTrue(ACond: Boolean; const AName: string);
begin
  if ACond then
  begin
    Inc(GPassed);
    WriteLn('  [OK] ', AName);
  end
  else
  begin
    Inc(GFailed);
    WriteLn('  [FAIL] ', AName);
  end;
end;

procedure TestHardwareFaults;
var
  P: PUInt32;
  Fn: TNilFn;
  CaughtPtr, CaughtFn, CaughtDiv: Boolean;
  V, Zero, R: Int32;
begin
  WriteLn('=== 1. Win64 Hardware Fault Recovery ===');
  CaughtPtr := False;
  try
    P := nil;
    V := Int32(P^);
    WriteLn('unreachable ', V);
  except
    on E: EAccessViolation do
      CaughtPtr := (Pos('Access violation', E.Message) >= 0);
  end;
  AssertTrue(CaughtPtr, 'nil pointer deref caught as EAccessViolation');

  CaughtFn := False;
  try
    Fn := nil;
    Fn();
  except
    on E: EAccessViolation do
      CaughtFn := (Pos('Access violation', E.Message) >= 0);
  end;
  AssertTrue(CaughtFn, 'nil function pointer call caught as EAccessViolation');

  CaughtDiv := False;
  try
    Zero := 0;
    R := 42 div Zero;
    WriteLn('unreachable ', R);
  except
    on E: EDivByZero do
      CaughtDiv := True;
  end;
  AssertTrue(CaughtDiv, 'integer div by zero caught as EDivByZero');
end;

procedure TestIOUtilsAndFileCtrl;
var
  TmpDir, TmpFile, Joined: string;
  Txt: string;
  Files: TStringDynArray;
begin
  WriteLn('=== 2. IOUtils & FileCtrl ===');
  Joined := TPath.Combine('C:\foo', 'bar.txt');
  AssertTrue(Joined = 'C:\foo\bar.txt', 'TPath.Combine');
  AssertTrue(TPath.GetFileName(Joined) = 'bar.txt', 'TPath.GetFileName');
  AssertTrue(TPath.GetExtension(Joined) = '.txt', 'TPath.GetExtension');
  AssertTrue(TPath.GetFileNameWithoutExtension(Joined) = 'bar', 'TPath.GetFileNameWithoutExtension');
  AssertTrue(TPath.ChangeExtension(Joined, '.md') = 'C:\foo\bar.md', 'TPath.ChangeExtension');
  AssertTrue(TPath.GetDirectoryName(Joined) = 'C:\foo', 'TPath.GetDirectoryName');
  AssertTrue(TPath.IsPathRooted(Joined), 'TPath.IsPathRooted');
  AssertTrue(Pos('...', MinimizeName('C:\alpha\beta\gamma\delta\file.pas', 20)) >= 0, 'FileCtrl.MinimizeName');

  TmpDir := TPath.Combine(TPath.GetTempPath(), 'blaise_d2010_test');
  AssertTrue(ForceDirectories(TmpDir), 'FileCtrl.ForceDirectories');
  AssertTrue(TDirectory.Exists(TmpDir) and DirectoryExists(TmpDir), 'TDirectory.Exists');

  TmpFile := TPath.Combine(TmpDir, 'hello.txt');
  TFile.WriteAllText(TmpFile, 'Xin chao Blaise!');
  TFile.AppendAllText(TmpFile, ' OK');
  AssertTrue(TFile.Exists(TmpFile), 'TFile.Exists');
  Txt := TFile.ReadAllText(TmpFile);
  AssertTrue(Txt = 'Xin chao Blaise! OK', 'TFile.Write/Append/ReadAllText');
  AssertTrue(TFile.GetSize(TmpFile) = Int64(Length(Txt)), 'TFile.GetSize');

  Files := TDirectory.GetFiles(TmpDir, '*.txt');
  AssertTrue(Length(Files) = 1, 'TDirectory.GetFiles');

  TDirectory.Delete(TmpDir, True);
  AssertTrue(not TDirectory.Exists(TmpDir), 'TDirectory.Delete recursive');
end;

procedure TestSyncObjs;
var
  CS: TCriticalSection;
  Ev: TEvent;
  Sem: TSemaphore;
  CD: TCountdownEvent;
begin
  WriteLn('=== 3. SyncObjs ===');
  CS := TCriticalSection.Create();
  try
    CS.Enter();
    AssertTrue(CS.TryEnter(), 'TCriticalSection reentrant TryEnter');
    CS.Leave();
    CS.Leave();
  finally
    CS.Free();
  end;

  Ev := TEvent.Create(True, False);
  try
    AssertTrue(Ev.WaitFor(0) = wrTimeout, 'TEvent initially nonsignaled');
    Ev.SetEvent();
    AssertTrue(Ev.WaitFor(100) = wrSignaled, 'TEvent signaled');
    Ev.ResetEvent();
    AssertTrue(Ev.WaitFor(0) = wrTimeout, 'TEvent reset');
  finally
    Ev.Free();
  end;

  Sem := TSemaphore.Create(1, 2);
  try
    AssertTrue(Sem.WaitFor(0) = wrSignaled, 'TSemaphore acquire');
    AssertTrue(Sem.WaitFor(0) = wrTimeout, 'TSemaphore empty timeout');
    AssertTrue(Sem.ReleaseCount(1) = 0, 'TSemaphore release');
  finally
    Sem.Free();
  end;

  CD := TCountdownEvent.Create(2);
  try
    AssertTrue(not CD.IsSet, 'TCountdownEvent initial not set');
    AssertTrue(not CD.Signal(1), 'TCountdownEvent count 1');
    AssertTrue(CD.Signal(1), 'TCountdownEvent reached 0');
    AssertTrue(CD.WaitFor(50) = wrSignaled, 'TCountdownEvent signaled');
  finally
    CD.Free();
  end;
end;

procedure TestFacadesAndAliases;
var
  SW: TStopwatch;
  Enc, Dec: string;
  JVal: TJSONValue;
  JObj: TJSONObject;
  Rx: TRegEx;
  M: TMatch;
  OpenPic: TOpenPictureDialog;
  SavePic: TSavePictureDialog;
  CDS: TClientDataSet;
  Img: TImageList;
  Vle: TValueListEditor;
  PrevClip: string;
  H: string;
begin
  WriteLn('=== 4. Modern System.* & VCL Facades ===');
  SW := TStopwatch.StartNew();
  AssertTrue(SW.Running and (SW.ElapsedNs() >= 0), 'System.Diagnostics.TStopwatch');
  SW.Stop();
  SW := nil;

  Enc := TNetEncoding.Base64Encode('Blaise2026');
  Dec := TNetEncoding.Base64Decode(Enc);
  AssertTrue(Dec = 'Blaise2026', 'System.NetEncoding Base64 roundtrip');
  AssertTrue(TNetEncoding.URLDecode(TNetEncoding.URLEncode('a b&c')) = 'a b&c',
    'System.NetEncoding URL roundtrip');
  AssertTrue(TNetEncoding.HTMLDecode(TNetEncoding.HTMLEncode('<b>x</b>')) = '<b>x</b>',
    'System.NetEncoding HTML roundtrip');

  H := THashSHA2.GetHashString('abc');
  AssertTrue(H = 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
    'System.Hash THashSHA2.GetHashString');
  AssertTrue(Length(THashMD5.GetHashString('abc')) = 32, 'System.Hash THashMD5');
  AssertTrue(Length(THashMD5.GetHMAC('data', 'key')) = 32, 'System.Hash THashMD5.GetHMAC');

  JVal := ParseJSONValue('{"lang":"Pascal","ver":2010}');
  try
    JObj := JVal as TJSONObject;
    AssertTrue((JObj.Strings['lang'] = 'Pascal') and (JObj.Integers['ver'] = 2010),
      'System.JSON ParseJSONValue');
  finally
    JVal.Free();
  end;

  Rx := TRegEx.Create('[0-9]+', NoRegexOptions());
  try
    M := Rx.Match('abc 1234 xyz');
    AssertTrue(M.Success and (M.Value = '1234'), 'System.RegularExpressions TRegEx');
  finally
    Rx.Free();
  end;

  { Test Clipboard roundtrip (restoring previous text) }
  PrevClip := Clipboard().AsText;
  Clipboard().AsText := 'BlaiseDelphi2010';
  AssertTrue(Clipboard().AsText = 'BlaiseDelphi2010', 'Clipbrd.Clipboard AsText roundtrip');
  if PrevClip <> '' then
    Clipboard().AsText := PrevClip;

  OpenPic := TOpenPictureDialog.Create(nil);
  SavePic := TSavePictureDialog.Create(nil);
  CDS := TClientDataSet.Create(nil);
  Img := TImageList.Create(nil);
  Vle := TValueListEditor.Create(nil);
  try
    AssertTrue(Pos('png', OpenPic.Filter) >= 0, 'ExtDlgs.TOpenPictureDialog');
    AssertTrue(SavePic.DefaultExt = 'png', 'ExtDlgs.TSavePictureDialog');
    AssertTrue(CDS <> nil, 'DBClient.TClientDataSet alias');
    AssertTrue(Img <> nil, 'ImgList.TImageList alias');
    AssertTrue(Vle <> nil, 'ValEdit.TValueListEditor alias');
  finally
    Vle.Free();
    Img.Free();
    CDS.Free();
    SavePic.Free();
    OpenPic.Free();
  end;
end;

begin
  TestHardwareFaults();
  TestIOUtilsAndFileCtrl();
  TestSyncObjs();
  TestFacadesAndAliases();

  WriteLn('========================================');
  WriteLn('Passed: ', GPassed, '  Failed: ', GFailed);
  if GFailed > 0 then Halt(1);
end.
