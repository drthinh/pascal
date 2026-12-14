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
}
$badLint = "$work\bad_lint.pas"
$badLintSrc = @'
unit bad_lint;
interface
uses Classes, SysUtils, ClassicPascalTypes;
type
  TNotifyEv = procedure(Sender: TObject) of object;
  badWidget = class
  private
    FOwner: TStringList;
    FRadius: Int32;
    FOnChange: TNotifyEv;
    LegacyInt: Integer;
  public
    ExposedVal: Int32;
    destructor Destroy; override;
    procedure DoPaint;
    property Radius: Int32 read FRadius write FRadius;
    property ChangeEvent: TNotifyEv read FOnChange write FOnChange;
  end;
implementation
procedure badWidget.DoPaint; begin end;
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
& $pascal --check --lint-strict --source $badLint --unit-cache $uDbg 2>$null | Out-Null
$rcStrict = $LASTEXITCODE
$ErrorActionPreference = 'Stop'

if ($rcConsole -ne 0 -or $rcJson -ne 0) { throw "pascal --lint non-strict exited non-zero" }
if ($rcStrict -eq 0) { throw "pascal --lint-strict should fail on violations" }
if (-not (Test-Path $lintTxt) -or -not (Test-Path $lintJson)) { throw "--lint-out report files missing" }
$repTxt = Get-Content -Raw $lintTxt
$repJson = Get-Content -Raw $lintJson
foreach ($code in @('LINT-001', 'LINT-003', 'LINT-004', 'LINT-005', 'LINT-006', 'LINT-007')) {
    if (-not $consoleLintOut.Contains($code)) { throw "Console lint output missing $code" }
    if (-not $repTxt.Contains($code)) { throw "Text lint report missing $code" }
    if (-not $jsonLintOut.Contains($code) -or -not $repJson.Contains($code)) { throw "JSON lint output missing $code" }
}
Write-Host "[PASS] AST lint (--lint console + --lint-out txt/json + --lint-strict) verified"

Write-Host "`n=== 7. Wave 1 & libdb --debug 0-leak Verification ==="
foreach ($tsrc in @('test_gui_wave1_ext.pas', 'test_db.pas')) {
    $tpath = Join-Path $PSScriptRoot $tsrc
    $texe = "$work\$([System.IO.Path]::GetFileNameWithoutExtension($tsrc))_dbg.exe"
    & $pascal -O0 --debug --source $tpath --output $texe --unit-cache $uDbg
    if ($LASTEXITCODE -ne 0) { throw "$tsrc --debug compile failed" }
    $tout = & $texe 2>&1 | Out-String
    Write-Host $tout.Trim()
    if ($LASTEXITCODE -ne 0 -or $tout.Contains('leak')) { throw "$tsrc --debug failed or leaked!" }
}
Write-Host "[PASS] Wave 1 GUI + libdb --debug: 0 leaks"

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
