param(
    [switch]$Full,
    [switch]$SkipUpstream,
    [switch]$SkipCompiler
)

$ErrorActionPreference = 'Stop'

function Get-RuntimeGuiFingerprint {
    param([string]$RootDir)
    $libDir       = Join-Path $RootDir '..\lib'
    $workspace    = Join-Path $RootDir '..\..\..'
    $blaiseMaster = Join-Path $workspace 'blaise-master'
    $guiRepo      = Join-Path $workspace 'gui'

    $parts = @()
    foreach ($libName in @('librtl.a', 'libgui.a')) {
        $libPath = Join-Path $libDir $libName
        if (Test-Path $libPath) {
            $h = (Get-FileHash -Path $libPath -Algorithm SHA256).Hash
            $parts += "$libName`:$h"
        } else {
            $parts += "$libName`:missing"
        }
    }
    if (Test-Path (Join-Path $workspace '.git')) {
        $monoHead = (git -C $workspace rev-parse HEAD 2>$null | Out-String).Trim()
        $rtDiff   = (git -C $workspace status --porcelain -- blaise-master/compiler/src/main/pascal/runtime*.pas blaise-master/compiler/src/main/pascal/rtl.platform*.pas gui/src/ 2>$null | Out-String).Trim()
        $parts += "mono:$monoHead`:$rtDiff"
    } else {
        if (Test-Path (Join-Path $blaiseMaster '.git')) {
            $rtHead = (git -C $blaiseMaster rev-parse HEAD 2>$null | Out-String).Trim()
            $rtDiff = (git -C $blaiseMaster status --porcelain -- compiler/src/main/pascal/runtime*.pas compiler/src/main/pascal/rtl.platform*.pas 2>$null | Out-String).Trim()
            $parts += "blaise:$rtHead`:$rtDiff"
        }
        if (Test-Path (Join-Path $guiRepo '.git')) {
            $guiHead = (git -C $guiRepo rev-parse HEAD 2>$null | Out-String).Trim()
            $guiDiff = (git -C $guiRepo status --porcelain -- src/ 2>$null | Out-String).Trim()
            $parts += "gui:$guiHead`:$guiDiff"
        }
    }
    return ($parts -join '|')
}

$binDir = Join-Path $PSScriptRoot '..\bin'
$pascal = Join-Path $binDir 'pascal.exe'
$work   = Join-Path $PSScriptRoot '.test-work'
if (Test-Path $work) { Remove-Item -Recurse -Force $work }
New-Item -ItemType Directory -Path "$work\u" | Out-Null

Write-Host "=== 1. Language + Runtime + ARC Stress Suite (-O2) ==="
& $pascal -O2 --source (Join-Path $PSScriptRoot 'test_suite.pas') --output "$work\test_suite_o2.exe" --unit-cache "$work\u"
if ($LASTEXITCODE -ne 0) { throw "test_suite -O2 compile failed" }
& "$work\test_suite_o2.exe"
if ($LASTEXITCODE -ne 0) { throw "test_suite -O2 run failed" }

Write-Host "`n=== 2. Language + Runtime + ARC Stress Suite (--debug 0-leak check) ==="
$uDbg = "$work\u_dbg"
New-Item -ItemType Directory -Path $uDbg | Out-Null
& $pascal -O0 --debug --source (Join-Path $PSScriptRoot 'test_suite.pas') --output "$work\test_suite_dbg.exe" --unit-cache $uDbg
if ($LASTEXITCODE -ne 0) { throw "test_suite --debug compile failed" }
$dbgOut = & "$work\test_suite_dbg.exe" 2>&1 | Out-String
Write-Host $dbgOut.Trim()
if ($LASTEXITCODE -ne 0 -or $dbgOut.Contains('leak')) { throw "test_suite --debug failed or leaked!" }
Write-Host "[PASS] test_suite --debug: 0 leaks"

Write-Host "`n=== 3. GUI Stress Test (300 HWNDs, 10K lookups, 5K GDI ops, 400 VLE rows, --debug) ==="
& $pascal -O0 --debug --source (Join-Path $PSScriptRoot 'gui_stress.pas') --output "$work\gui_stress_dbg.exe" --unit-cache $uDbg
if ($LASTEXITCODE -ne 0) { throw "gui_stress --debug compile failed" }
$guiOut = & "$work\gui_stress_dbg.exe" 2>&1 | Out-String
if ($LASTEXITCODE -ne 0 -or $guiOut.Contains('leak')) { Write-Host $guiOut; throw "gui_stress --debug failed or leaked!" }
Write-Host "[PASS] gui_stress --debug: 0 leaks"

Write-Host "`n=== 4. Optimization Level Benchmark Comparison (-O0 .. -Oz) ==="
$benchSrc = Join-Path $PSScriptRoot 'bench_suite.pas'
foreach ($opt in @('-O0', '-O1', '-O2', '-O3', '-Os', '-Oz')) {
    $oTag = $opt.Replace('-', '')
    $exe = "$work\bench_$oTag.exe"
    $oc = "$work\u_$oTag"
    New-Item -ItemType Directory -Force -Path $oc | Out-Null
    & $pascal $opt --source $benchSrc --output $exe --unit-cache $oc | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "bench_suite compile failed for $opt" }
    $sz = (Get-Item $exe).Length
    $outLines = & $exe
    if ($LASTEXITCODE -ne 0) { throw "bench_suite run failed for $opt" }
    $ck = ($outLines | Where-Object { $_ -like 'CHECKSUMS:*' })
    $tm = ($outLines | Where-Object { $_ -like 'TIMINGS_MS:*' })
    Write-Host ("{0,-4} Size={1,6} B | {2} | {3}" -f $opt, $sz, $tm, $ck)
}

Write-Host "`n=== 5. frm2pas Regression Test (Win32 + CoreUI Layout + FlatUI + Apostrophe Escape) ==="
$frm2pas = Join-Path $binDir 'frm2pas.exe'
$regFrm = "$work\reg_form.frm"
$regPas = "$work\reg_form_ui.pas"
$regContent = @"
object RegForm: TRegForm
  Caption = 'Regression Form'
  Width = 640
  Height = 420
  object RootStack: TUiStackLayout
    Orientation = uoVertical
    Gap = 8
    object BtnTest: TButton
      Caption = 'Don''t break'
      Width = 140
      Height = 30
    end
    object PbMain: TFlatProgressBar
      Position = 65
      Radius = 6
      Height = 22
    end
  end
end
"@
[System.IO.File]::WriteAllText($regFrm, $regContent, [System.Text.UTF8Encoding]::new($false))
& $frm2pas $regFrm $regPas | Out-Null
if ($LASTEXITCODE -ne 0 -or -not (Test-Path $regPas)) { throw "frm2pas failed generating reg_form_ui.pas" }
$genTxt = Get-Content -Raw $regPas
foreach ($needle in @('TRegFormBase = class(TForm)', 'TUiStackLayout', 'TFlatProgressBar', "Don''t break")) {
    if (-not $genTxt.Contains($needle)) { throw "frm2pas regression output missing '$needle'" }
}
& $pascal --check --source $regPas --unit-cache $uDbg | Out-Null
if ($LASTEXITCODE -ne 0) { throw "frm2pas generated unit failed pascal --check ($LASTEXITCODE)" }
Write-Host "[PASS] frm2pas regression: Win32 + CoreUI + FlatUI + quote escaping verified"

Write-Host "`n=== 6. Layer 1 & Layer 3 Style Enforcement (pasfmt + pascal --lint console/JSON/file/strict) ==="
$pasfmt = Join-Path $binDir 'pasfmt.exe'
if (Test-Path $pasfmt) {
    & $pasfmt --check (Join-Path $PSScriptRoot '..\examples') $PSScriptRoot
    if ($LASTEXITCODE -ne 0) { throw "pasfmt --check failed on sdk examples/tests ($LASTEXITCODE)" }
    $pasfmtSuite = Join-Path $PSScriptRoot '..\..\tools\pasfmt\tests\run_pasfmt_tests.ps1'
    if (Test-Path $pasfmtSuite) {
        & powershell -ExecutionPolicy Bypass -File $pasfmtSuite -Pasfmt $pasfmt
        if ($LASTEXITCODE -ne 0) { throw "pasfmt golden regression suite failed ($LASTEXITCODE)" }
    }
}
$badLint = "$work\bad_lint.pas"
$badLintSrc = @'
unit bad_lint;
interface
uses Classes, SysUtils, ClassicPascalTypes, Classes;
const
  BadConstName = 7;
type
  TBoolPtr = ^Boolean;
  TNotifyEv = procedure(Sender: TObject) of object;
  badWidget = class
  public
    ExposedVal: Int32;
    {$LINT OFF LINT-004}
    SuppressedPub: Int32;
    {$LINT ON LINT-004}
  private
    FOwner: TStringList;
    FRadius: Int32;
    FOnChange: TNotifyEv;
    FTween: TObject;
    LegacyInt: Integer;
  public
    destructor Destroy; override;
    procedure DoPaint;
    procedure ProcessWork(badParam: Int32);
    property Radius: Int32 read FRadius write FRadius;
    property ChangeEvent: TNotifyEv read FOnChange write FOnChange;
  end;
implementation
type
  TDummyD2D = class
  public
    function BeginPaint: Boolean;
    procedure EndPaint;
  end;
function TDummyD2D.BeginPaint: Boolean; begin Result := True; end;
procedure TDummyD2D.EndPaint; begin end;
procedure badWidget.DoPaint;
var
  D: TDummyD2D;
begin
  D := TDummyD2D.Create();
  try
    if D.BeginPaint() then ExposedVal := 1;
  finally
    D.EndPaint();
  end;
end;
procedure badWidget.ProcessWork(badParam: Int32);
var
  I: Int;
  S: string;
  Arr: array of Int32;
  Tmp: TStringList;
begin
  S := 'abc';
  for I := 1 to Length(S) do
    SetLength(Arr, Length(Arr) + 1);
  Tmp := TStringList.Create();
  ExposedVal := Tmp.Count + badParam;
end;
destructor badWidget.Destroy;
begin
  ExposedVal := 0;
end;
end.
'@
[System.IO.File]::WriteAllText($badLint, $badLintSrc, [System.Text.UTF8Encoding]::new($false))
$lintTxt = "$work\lint_report.txt"
$lintJson = "$work\lint_report.json"

$ErrorActionPreference = 'Continue'
$consoleLintOut = (& $pascal --check --lint --lint-out $lintTxt --source $badLint --unit-cache $uDbg 2>&1 | Out-String)
$rcConsole = $LASTEXITCODE
$jsonLintOut = (& $pascal --check --lint --diagnostics=json --lint-out $lintJson --source $badLint --unit-cache $uDbg 2>&1 | Out-String)
$rcJson = $LASTEXITCODE
$disLintOut = (& $pascal --check --lint --lint-disable=LINT-004 --source $badLint --unit-cache $uDbg 2>&1 | Out-String)
$rcDis = $LASTEXITCODE
& $pascal --check --lint-strict --source $badLint --unit-cache $uDbg 2>$null | Out-Null
$rcStrict = $LASTEXITCODE
$ErrorActionPreference = 'Stop'

if ($rcConsole -ne 0 -or $rcJson -ne 0 -or $rcDis -ne 0) { throw "pascal --lint non-strict exited non-zero" }
if ($rcStrict -eq 0) { throw "pascal --lint-strict should fail on violations" }
if (-not (Test-Path $lintTxt) -or -not (Test-Path $lintJson)) { throw "--lint-out report files missing" }
$repTxt = Get-Content -Raw $lintTxt
$repJson = Get-Content -Raw $lintJson
foreach ($code in @('LINT-001', 'LINT-003', 'LINT-004', 'LINT-005', 'LINT-006', 'LINT-007', 'LINT-009', 'LINT-010', 'LINT-011', 'LINT-012', 'LINT-013', 'LINT-014', 'LINT-015')) {
    if (-not $consoleLintOut.Contains($code)) { throw "Console lint output missing $code" }
    if (-not $repTxt.Contains($code)) { throw "Text lint report missing $code" }
    if (-not $jsonLintOut.Contains($code) -or -not $repJson.Contains($code)) { throw "JSON lint output missing $code" }
}
if ($consoleLintOut.Contains('SuppressedPub')) { throw "LINT OFF pragma did not suppress SuppressedPub" }
if ($disLintOut.Contains('[LINT-004]')) { throw "--lint-disable=LINT-004 did not disable LINT-004" }
Write-Host "[PASS] AST lint (LINT-001..015 + pragmas + --lint-disable + --lint-out + --lint-strict) verified"

Write-Host "`n=== 7. Wave 1, libdb & Extended stdlib --debug 0-leak Verification ==="
foreach ($tsrc in @('test_gui_wave1_ext.pas', 'test_db.pas', 'test_stdlib_ext.pas')) {
    $tpath = Join-Path $PSScriptRoot $tsrc
    $texe = "$work\$([System.IO.Path]::GetFileNameWithoutExtension($tsrc))_dbg.exe"
    & $pascal -O0 --debug --source $tpath --output $texe --unit-cache $uDbg
    if ($LASTEXITCODE -ne 0) { throw "$tsrc --debug compile failed" }
    $tout = & $texe 2>&1 | Out-String
    Write-Host $tout.Trim()
    if ($LASTEXITCODE -ne 0 -or $tout.Contains('leak')) { throw "$tsrc --debug failed or leaked!" }
}
Write-Host "[PASS] Wave 1 GUI + libdb + Extended stdlib --debug: 0 leaks"

Write-Host "`n=== 8. libinfo --explain & pbuild Rich project.ini / Incremental Cache ==="
$libinfo = Join-Path $binDir 'libinfo.exe'
$pbuild  = Join-Path $binDir 'pbuild.exe'
$expOut = (& $libinfo --explain LINT-006 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or (-not $expOut.Contains('inherited Destroy'))) { throw "libinfo --explain LINT-006 failed" }
$listOut = (& $libinfo --list-errors 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or (-not $listOut.Contains('LINT-015'))) { throw "libinfo --list-errors failed" }

$pbProj = "$work\pb_rich"
New-Item -ItemType Directory -Force "$pbProj\assets" | Out-Null
[System.IO.File]::WriteAllText("$pbProj\assets\hello.txt", 'Data có dấu cách', [System.Text.UTF8Encoding]::new($false))
[System.IO.File]::WriteAllText("$pbProj\extra.rc", "101 RCDATA `"assets/hello.txt`"`n", [System.Text.UTF8Encoding]::new($false))
[System.IO.File]::WriteAllText("$pbProj\main.pas", @'
program PbRichDemo;
begin
  {$IFDEF PROF_OK}
  WriteLn('PBUILD_RICH_OK');
  {$ELSE}
  WriteLn('MISSING_PROF');
  {$ENDIF}
end.
'@, [System.Text.UTF8Encoding]::new($false))
[System.IO.File]::WriteAllText("$pbProj\project.ini", @'
[project]
name=PbRichDemo
type=console
main=main.pas
output=bin\pb_rich.exe
mode=release
rc=extra.rc

[metadata]
version=2.3.4.5
author=Nguyễn Đức Thịnh
company=Blaise Team
description=Ứng dụng thử nghiệm có dấu cách
copyright=Copyright (c) 2026 Blaise

[hooks]
copy-assets=assets\hello.txt
post-build=echo HOOK:${MODE}:${NAME}:"${BIN_DIR}":"${OUTPUT}">"${OUT_DIR}\hook_check.txt"

[fmt]
mode=off

[lint]
mode=off

[profile.release]
define=PROF_OK
'@, [System.Text.UTF8Encoding]::new($false))

$pbOut1 = (& $pbuild build "$pbProj\project.ini" 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0) { throw "pbuild build #1 failed: $pbOut1" }
if (-not (Test-Path "$pbProj\bin\pb_rich.exe") -or -not (Test-Path "$pbProj\bin\hello.txt")) { throw "pbuild copy-assets or binary missing" }
if (-not (Test-Path "$pbProj\.pbuild-cache\release\auto_version.res") -or -not (Test-Path "$pbProj\.pbuild-cache\release\rc_0_extra.res")) {
    throw "pbuild cached .res files missing"
}
if (-not $pbOut1.Contains('Building PbRichDemo (release)')) {
    throw "Section [fmt]/[lint] mode= clobbered [project] mode=release: $pbOut1"
}
$hookTxt = (Get-Content -Raw "$pbProj\bin\hook_check.txt").Trim()
if (-not $hookTxt.Contains('HOOK:release:PbRichDemo:') -or -not $hookTxt.Contains('pb_rich.exe')) {
    throw "Hook variable expansion failed: $hookTxt"
}
$relSizeBeforeDbg = (Get-Item "$pbProj\bin\pb_rich.exe").Length
$pbDbgSep = (& $pbuild build --debug "$pbProj\project.ini" 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0) { throw "pbuild build --debug failed: $pbDbgSep" }
if (-not (Test-Path "$pbProj\bin\pb_rich_dbg.exe")) { throw "Expected separate *_dbg.exe output when --debug is passed" }
if ((Get-Item "$pbProj\bin\pb_rich.exe").Length -ne $relSizeBeforeDbg) {
    throw "Debug build overwrote release output pb_rich.exe!"
}
$pbRun = (& "$pbProj\bin\pb_rich.exe" 2>&1 | Out-String).Trim()
if ($pbRun -ne 'PBUILD_RICH_OK') { throw "Profile define failed: $pbRun" }
$stamp1 = Get-Content -Raw "$pbProj\.pbuild-cache\release\build.stamp"
$pbOut2 = (& $pbuild build "$pbProj\project.ini" 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or (-not $pbOut2.Contains('Up-to-date'))) { throw "Expected Up-to-date on rebuild: $pbOut2" }

# Change define= in project.ini and make sure stamp invalidates automatically without --force
[System.IO.File]::WriteAllText("$pbProj\project.ini", ((Get-Content -Raw "$pbProj\project.ini") -replace 'define=PROF_OK', 'define=PROF_OK;EXTRA_SYM'), [System.Text.UTF8Encoding]::new($false))
$pbOut3 = (& $pbuild build "$pbProj\project.ini" 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or $pbOut3.Contains('Up-to-date')) { throw "Stamp should invalidate when define= changes: $pbOut3" }
$stamp2 = Get-Content -Raw "$pbProj\.pbuild-cache\release\build.stamp"
if ($stamp1 -eq $stamp2) { throw "Config fingerprint did not change on define= update" }
Write-Host "[PASS] libinfo --explain & pbuild rich project.ini + cached .rc/VERSIONINFO + hash stamp verified"

Write-Host "`n=== 9. Debug SDK (lib-debug\*.a), pbuild guide/explain, Docs & Examples 31-36 ==="
$sdkRootDir = Split-Path -Parent $binDir
$libDebugDir = Join-Path $sdkRootDir 'lib-debug'
if (-not (Test-Path $libDebugDir)) { throw "lib-debug directory missing: $libDebugDir" }
$expectedLibs = @('librtl_start.a', 'librtl_start_min.a', 'librtl.a', 'libstdlib.a', 'libnet_mail.a', 'libgui.a', 'libcoreui.a', 'libflatui.a', 'lib2dui.a', 'libdb.a', 'libdelphi.a')
foreach ($libName in $expectedLibs) {
    if (-not (Test-Path (Join-Path $libDebugDir $libName))) {
        throw "Missing debug library: $libDebugDir\$libName"
    }
}
$zipFile = Join-Path (Split-Path -Parent $sdkRootDir) 'pascal-win64.zip'
if (Test-Path $zipFile) {
    $zipChk = (& python -c "import sys, zipfile; z = zipfile.ZipFile(sys.argv[1]); bad = [n for n in z.namelist() if 'lib-debug' in n]; assert not bad, bad; print('ZIP_NO_DEBUG_OK')" $zipFile 2>&1 | Out-String).Trim()
    if ($LASTEXITCODE -ne 0 -or ($zipChk -ne 'ZIP_NO_DEBUG_OK')) {
        throw "pascal-win64.zip unexpectedly contains lib-debug or check failed: $zipChk"
    }
}

$expD2d = (& $pbuild explain LINT-010 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or (-not $expD2d.Contains('BeginPaint'))) {
    throw "pbuild explain LINT-010 failed: $expD2d"
}
$guideOut = (& $pbuild guide 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or (-not $guideOut.Contains('project.ini'))) {
    throw "pbuild guide failed: $guideOut"
}
$scaffoldDir = "$work\scaffold_cli"
$scafOut = (& $pbuild init-console $scaffoldDir 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or (-not $scafOut.Contains('pbuild build')) -or (-not (Test-Path "$scaffoldDir\project.ini"))) {
    throw "pbuild init-console quickstart check failed: $scafOut"
}

$dbgDiagPas = "$work\dbg_diag_probe.pas"
$dbgDiagExe = "$work\dbg_diag_probe.exe"
[System.IO.File]::WriteAllText($dbgDiagPas, @'
program DbgDiagProbe;
uses SysUtils, db.core, db.mem;
var
  DS: TMemDataset;
begin
  DS := TMemDataset.Create(nil);
  try
    DS.AddField('id', ftInteger);
    DS.Open();
    try
      WriteLn(DS.FieldByName('no_such_col').AsString);
      Halt(2);
    except
      on E: Exception do
      begin
        if (Pos('libinfo --explain EDatabaseError', E.Message) < 0) or (Pos('available=[id]', E.Message) < 0) then
        begin
          WriteLn('MISSING_DEBUG_HINT: ', E.Message);
          Halt(3);
        end;
        WriteLn('DEBUG_LIBDB_HINT_OK');
      end;
    end;
  finally
    DS.Free();
  end;
end.
'@, [System.Text.UTF8Encoding]::new($false))
& $pascal -O0 --debug --source $dbgDiagPas --output $dbgDiagExe --unit-cache $uDbg | Out-Null
if ($LASTEXITCODE -ne 0) { throw "dbg_diag_probe --debug compile failed" }
$diagOut = (& $dbgDiagExe 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or (-not $diagOut.Contains('DEBUG_LIBDB_HINT_OK')) -or $diagOut.Contains('leak')) {
    throw "dbg_diag_probe failed or leaked (auto lib-debug check): $diagOut"
}

$examplesRoot = Join-Path $sdkRootDir 'examples'
$opdfDump = Join-Path $binDir 'opdf_dump.exe'
foreach ($exName in @('30_libdb_contacts_manager', '31_stdlib_config_cli_log', '32_sync_async_concurrency', '33_gui_net_http_monitor', '34_gui_file_zip_sqlite_studio', '35_debug_workflow_showcase', '36_delphi_compat_app')) {
    $exProj = Join-Path $examplesRoot "$exName\project.ini"
    if (-not (Test-Path $exProj)) { throw "Example missing: $exProj" }

    $pbRelOut = (& $pbuild build $exProj 2>&1 | Out-String)
    if ($LASTEXITCODE -ne 0) { throw "pbuild build failed for ${exName}: $pbRelOut" }
    if ($exName -ne '35_debug_workflow_showcase') {
        $relBin = Get-ChildItem (Join-Path $examplesRoot "$exName\bin") -Filter '*.exe' | Where-Object { $_.Name -notlike '*_dbg.exe' } | Select-Object -First 1
        if ($null -eq $relBin) { throw "Missing release binary for $exName" }
        if ($relBin.Length -ge 1572864) { throw "Release binary too large ($($relBin.Length) B) for $exName" }
        $relOpdf = (& $opdfDump $relBin.FullName 2>&1 | Out-String)
        if ($relOpdf.Contains('Section size:')) { throw "Non-debug release binary unexpectedly has .opdf section: $exName" }
    }

    $pbDbgOut = (& $pbuild debug $exProj 2>&1 | Out-String)
    if ($LASTEXITCODE -ne 0) { throw "pbuild debug failed for ${exName}: $pbDbgOut" }
    if ($exName -eq '35_debug_workflow_showcase') {
        $dbgBin = Get-ChildItem (Join-Path $examplesRoot "$exName\bin") -Filter '*.exe' | Select-Object -First 1
    } else {
        $dbgBin = Get-ChildItem (Join-Path $examplesRoot "$exName\bin") -Filter '*_dbg.exe' | Select-Object -First 1
    }
    if ($null -eq $dbgBin) { throw "Missing debug binary for $exName" }
    $exOut = (& $dbgBin.FullName --test 2>&1 | Out-String)
    Write-Host $exOut.Trim()
    if ($LASTEXITCODE -ne 0 -or $exOut.Contains('leak')) {
        throw "Example $exName --debug --test failed or leaked: $exOut"
    }
    if ($exName -eq '35_debug_workflow_showcase') {
        $opdfOut = (& $opdfDump -v $dbgBin.FullName 2>&1 | Out-String)
        if ($LASTEXITCODE -ne 0 -or (-not $opdfOut.Contains('ComputeInvoiceTotal'))) {
            throw "opdf_dump missing ComputeInvoiceTotal in 35_debug_workflow_showcase"
        }
    } else {
        Remove-Item -Force $dbgBin.FullName -ErrorAction SilentlyContinue
    }
}
$docsRoot = Join-Path $sdkRootDir 'docs'
foreach ($docFile in @('html\index.html', 'html\errors.html', 'html\debug.html', 'html\delphi.html', 'api\libdelphi.md', 'api\libdb.md', 'api\ERROR_CATALOG.md')) {
    $dp = Join-Path $docsRoot $docFile
    if (-not (Test-Path $dp) -or ((Get-Item $dp).Length -eq 0)) {
        throw "Missing or empty regenerated doc: $dp"
    }
}
Write-Host "[PASS] Debug SDK (11 lib-debug\*.a), docs (errors/debug/delphi/api), opdf_dump, and Examples 30-36 OK"

Remove-Item -Recurse -Force $work
Write-Host "`n[tests] ALL LANGUAGE, STRESS, GUI & BENCHMARK SUITES PASSED!"

if (-not $SkipUpstream) {
    $upstreamRunner = Join-Path $PSScriptRoot 'run_blaise_tests.ps1'
    $blaiseMaster   = Join-Path $PSScriptRoot '..\..\..\blaise-master'
    $stampFile      = Join-Path $PSScriptRoot '.full-test.stamp'
    if ((Test-Path $upstreamRunner) -and (Test-Path $blaiseMaster)) {
        $fp = Get-RuntimeGuiFingerprint -RootDir $PSScriptRoot
        $prevFp = if (Test-Path $stampFile) { (Get-Content -Raw $stampFile).Trim() } else { '' }
        if ($Full -or ($fp -ne $prevFp)) {
            & $upstreamRunner -BlaiseRoot (Resolve-Path $blaiseMaster).Path -SkipCompiler:$SkipCompiler
            if ($LASTEXITCODE -ne 0) { throw "Upstream Blaise test suite failed (exit $LASTEXITCODE)" }
            Set-Content -Path $stampFile -Value $fp -NoNewline
        } else {
            Write-Host "`n[tests] Runtime & GUI unchanged since last full pass; skipping upstream Blaise full suite (pass -Full to force)."
        }
    } else {
        Write-Host "`n[tests] Upstream blaise-master not present; ran standalone SDK suites only."
    }
} else {
    Write-Host "`n[tests] Upstream Blaise full suite skipped (-SkipUpstream)."
}
