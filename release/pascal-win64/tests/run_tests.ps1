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
