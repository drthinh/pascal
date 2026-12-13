param(
    [string]$BlaiseRoot = '',
    [switch]$SkipCompiler
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($BlaiseRoot)) {
    $candidate = Join-Path $PSScriptRoot '..\..\..\blaise-master'
    if (Test-Path $candidate) {
        $BlaiseRoot = (Resolve-Path $candidate).Path
    }
}

if ([string]::IsNullOrWhiteSpace($BlaiseRoot) -or -not (Test-Path $BlaiseRoot)) {
    Write-Host "[blaise-tests] Upstream blaise-master not found; skipping upstream Blaise suites."
    exit 0
}

$binDir = Join-Path $PSScriptRoot '..\bin'
$pascal = Join-Path $binDir 'pascal.exe'
$work   = Join-Path $PSScriptRoot '.blaise-test-work'
if (Test-Path $work) { Remove-Item -Recurse -Force $work }
New-Item -ItemType Directory -Path "$work\u_rt" | Out-Null
New-Item -ItemType Directory -Path "$work\u_std" | Out-Null
New-Item -ItemType Directory -Path "$work\u_it" | Out-Null

try {
    # =========================================================================
    # 1. Blaise Runtime (librtl.a) punit Suites
    # =========================================================================
    Write-Host "`n=== [Upstream 1/4] Blaise Runtime Suites (librtl.a / punit) ==="
    $rtTestDir = Join-Path $BlaiseRoot 'runtime\src\test\pascal'

    foreach ($rtFile in @('test_blaise_mem.pas', 'test_blaise_math.pas', 'test_blaise_strtod.pas')) {
        $base = [IO.Path]::GetFileNameWithoutExtension($rtFile)
        $uDir = Join-Path $work "u_rt\$base"
        New-Item -ItemType Directory -Force -Path $uDir | Out-Null
        $exe = Join-Path $work "$base.exe"
        & $pascal --source (Join-Path $rtTestDir $rtFile) --unit-path $rtTestDir --output $exe --unit-cache $uDir | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Runtime test compile failed: $rtFile" }
        $out = & $exe 2>&1 | Out-String
        if ($LASTEXITCODE -ne 0) {
            Write-Host $out
            throw "Runtime test failed: $rtFile (exit $LASTEXITCODE)"
        }
        $summary = ($out.Trim().Split("`n") | Select-Object -Last 1).Trim()
        Write-Host "[PASS] $rtFile -> $summary"
    }

    # Multithreaded allocator tests (9 Windows-compatible MT tests; excludes POSIX pthread_create zero-alloc LiveCounter_DecrementAtDrain)
    $uMt = Join-Path $work 'u_rt\mt'
    New-Item -ItemType Directory -Force -Path $uMt | Out-Null
    $mtExe = Join-Path $work 'test_blaise_mem_mt.exe'
    & $pascal --source (Join-Path $rtTestDir 'test_blaise_mem_mt.pas') --unit-path $rtTestDir --output $mtExe --unit-cache $uMt | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "test_blaise_mem_mt compile failed" }
    $mtTests = @(
        'CrossThread_SmallFree',
        'CrossThread_LargeFree',
        'Stress_Bounded',
        'Registry_WorkerExitReclaim',
        'LargeCache_UnmappedAtWorkerExit',
        'LargeCache_DoesNotKeepBigBlocks',
        'LargeCache_IsBoundedInBytes',
        'Abandoned_AdoptAndReclaim',
        'Stress_WorkerChurn'
    )
    foreach ($tName in $mtTests) {
        $mtOut = & $mtExe -t "blaise_mem_mt.$tName" 2>&1 | Out-String
        if ($LASTEXITCODE -ne 0) {
            Write-Host $mtOut
            throw "test_blaise_mem_mt.$tName failed (exit $LASTEXITCODE)"
        }
    }
    Write-Host "[PASS] test_blaise_mem_mt.pas -> $($mtTests.Count)/$($mtTests.Count) MT allocator tests passed"

    # =========================================================================
    # 2. Blaise Stdlib (libstdlib.a) Unified Win64 Suite
    # =========================================================================
    Write-Host "`n=== [Upstream 2/4] Blaise Stdlib Suite (libstdlib.a, 49 suites) ==="
    $stdTestDir = Join-Path $BlaiseRoot 'stdlib\src\test\pascal'
    $stdSuites = @(
        'Testing.Tests', 'Json.Tests', 'Toml.Tests', 'Functional.Tests', 'ListOps.Tests',
        'Collections.Tests', 'Xml.Tests', 'Classes.Tests', 'Contnrs.Tests', 'Base64.Tests',
        'Utf16.Tests', 'PlatformInfo.Tests', 'Crypto.Tests', 'Compression.Tests', 'Gzip.Tests',
        'Zip.Tests', 'Sockets.Tests', 'Thread.Tests', 'WebSockets.Tests', 'HttpServer.Tests',
        'NetTcp.Tests', 'HttpFiber.Tests', 'Uuid.Tests', 'StrUtils.Tests', 'Scheduler.Tests',
        'Reactor.Tests', 'FiberHost.Tests', 'AsyncIo.Tests', 'Deque.Tests', 'SchedulerMc.Tests',
        'AsyncSync.Tests', 'TaskGroup.Tests', 'AsyncStress.Tests', 'Uri.Tests', 'HttpClient.Tests',
        'TcpDial.Tests', 'WebSocketServer.Tests', 'WebSocketClient.Tests', 'Smtp.Tests', 'Pop3.Tests',
        'Imap.Tests', 'Ftp.Tests', 'Nntp.Tests', 'Regex.Tests', 'IOProcess.Tests',
        'IOWatch.Tests', 'ClassicPascalTypes.Tests', 'SysUtils.Tests', 'Math.Tests'
    )
    $usesList = ($stdSuites -join ",`n  ")
    $stdRunnerPas = Join-Path $work 'stdlib_win64_runner.pas'
    $stdRunnerExe = Join-Path $work 'stdlib_win64_runner.exe'
    $runnerSrc = @"
program stdlib_win64_runner;
uses
  blaise.testing,
  blaise.testing.runner.text,
  $usesList;
begin
  Halt(RunAll());
end.
"@
    Set-Content -Path $stdRunnerPas -Value $runnerSrc
    & $pascal --source $stdRunnerPas --unit-path $stdTestDir --output $stdRunnerExe --unit-cache "$work\u_std" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Stdlib runner compile failed" }
    $stdOut = & $stdRunnerExe 2>&1 | Out-String
    if ($LASTEXITCODE -ne 0) {
        Write-Host $stdOut
        throw "Stdlib runner failed (exit $LASTEXITCODE)"
    }
    $stdSummary = ($stdOut.Trim().Split("`n") | Select-Object -Last 1).Trim()
    Write-Host "[PASS] Stdlib Win64 Suite (49 suites) -> $stdSummary"

    # =========================================================================
    # 3. Blaise Windows Integration, Unwind, Callback, TLS & Fault Tests
    # =========================================================================
    Write-Host "`n=== [Upstream 3/4] Blaise Windows Integration, Unwind & Fault Tests ==="
    $itDir = Join-Path $BlaiseRoot 'compiler\src\it\windows'
    foreach ($itName in @('m3rtl', 'm7unwind', 'm3callback', 'm3tls')) {
        $uIt = Join-Path $work "u_it\$itName"
        New-Item -ItemType Directory -Force -Path $uIt | Out-Null
        $itExe = Join-Path $work "$itName.exe"
        & $pascal --source (Join-Path $itDir "$itName.pas") --output $itExe --unit-cache $uIt | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "IT compile failed: $itName.pas" }
        $got = ((& $itExe | ForEach-Object { $_.TrimEnd("`r") }) -join "`n")
        if ($LASTEXITCODE -ne 0) { throw "IT run failed: $itName.exe (exit $LASTEXITCODE)" }
        $exp = ([IO.File]::ReadAllText((Join-Path $itDir "$itName.expected"))).Replace("`r", "").TrimEnd("`n")
        if ($got -ne $exp) {
            Write-Host "EXPECTED:`n$exp`nGOT:`n$got"
            throw "IT output mismatch for $itName"
        }
        Write-Host "[PASS] $itName.pas matches $itName.expected"
    }

    # VEH Fault Handler & Div-by-Zero checks
    $uFault = Join-Path $work 'u_it\m3fault'
    New-Item -ItemType Directory -Force -Path $uFault | Out-Null
    $faultExe = Join-Path $work 'm3fault.exe'
    & $pascal --source (Join-Path $itDir 'm3fault.pas') --output $faultExe --unit-cache $uFault | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "m3fault.pas compile failed" }

    $prevErrPref = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    foreach ($case in @(@('nil', 'access violation', 'C0000005'), @('stack', 'stack overflow', 'C00000FD'))) {
        $fOut = & $faultExe $case[0] 2>&1 | Out-String
        $hex = '{0:X8}' -f $LASTEXITCODE
        if ($hex -ne $case[2] -or -not $fOut.Contains("Runtime error: $($case[1]) (0x$($case[2]))")) {
            $ErrorActionPreference = $prevErrPref
            throw "m3fault $($case[0]) failed: exit=0x$hex out=$fOut"
        }
        Write-Host "[PASS] m3fault $($case[0]) -> 0x$hex ($($case[1]))"
    }
    $divOut = & $faultExe 'div' 2>&1 | Out-String
    $divCode = $LASTEXITCODE
    $ErrorActionPreference = $prevErrPref
    if ($divCode -ne 200 -or -not $divOut.Contains('Runtime error 200: division by zero')) {
        throw "m3fault div failed: exit=$divCode out=$divOut"
    }
    Write-Host "[PASS] m3fault div -> exit 200 (division by zero)"

    # PE Linker missing Win32 export rejection check
    $badSrc = Join-Path $work 'badimport.pas'
    $badExe = Join-Path $work 'badimport.exe'
    Set-Content -Path $badSrc -Value ("program badimport;`nprocedure ExitProcesz(C: UInt32); " +
        "external 'kernel32' name 'ExitProcesz';`nbegin`n  ExitProcesz(0);`nend.")
    $ErrorActionPreference = 'Continue'
    $badLog = & $pascal --source $badSrc --output $badExe --unit-cache "$work\u_it" 2>&1 | Out-String
    $badRc = $LASTEXITCODE
    $ErrorActionPreference = $prevErrPref
    if ($badRc -eq 0 -or -not $badLog.Contains('not exported')) {
        throw "PE linker failed to reject missing Win32 export: rc=$badRc log=$badLog"
    }
    Write-Host "[PASS] PE linker export validation refused misspelled Win32 symbol"

    # =========================================================================
    # 4. Blaise Compiler Structural Unit Tests
    # =========================================================================
    if (-not $SkipCompiler) {
        Write-Host "`n=== [Upstream 4/4] Blaise Compiler Structural Unit Tests ==="
        $cpTest = Join-Path $BlaiseRoot 'compiler\src\test\pascal'
        $cpSrc  = Join-Path $BlaiseRoot 'compiler\src\main\pascal'
        $uCp    = Join-Path $work 'u_cp'
        New-Item -ItemType Directory -Force -Path $uCp | Out-Null
        $cpRunnerPas = Join-Path $work 'cp_unit_runner.pas'
        $cpRunnerExe = Join-Path $work 'cp_unit_runner.exe'
        $cpSrcText = @"
program cp_unit_runner;
uses
  blaise.testing,
  blaise.testing.runner.text,
  cp.test.lexer,
  cp.test.parser,
  cp.test.semantic,
  cp.test.nativeopt,
  cp.test.assembler,
  cp.test.pe;
begin
  Halt(RunAll());
end.
"@
        Set-Content -Path $cpRunnerPas -Value $cpSrcText
        & $pascal --source $cpRunnerPas --unit-path $cpTest --unit-path $cpSrc --output $cpRunnerExe --unit-cache $uCp | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Compiler unit test runner compile failed" }

        Push-Location $BlaiseRoot
        $prevProjRoot = $env:BLAISE_PROJECT_ROOT
        try {
            $env:BLAISE_PROJECT_ROOT = $BlaiseRoot
            $ErrorActionPreference = 'Continue'
            $cpOut = & $cpRunnerExe 2>&1 | Out-String
            $cpRc = $LASTEXITCODE
            $ErrorActionPreference = $prevErrPref
            if ($cpRc -ne 0) {
                Write-Host $cpOut
                throw "Compiler unit tests failed (exit $cpRc)"
            }
            $cpSummary = ($cpOut.Trim().Split("`n") | Select-Object -Last 1).Trim()
            Write-Host "[PASS] Compiler Structural Suites -> $cpSummary"
        } finally {
            $env:BLAISE_PROJECT_ROOT = $prevProjRoot
            Pop-Location
        }
    } else {
        Write-Host "`n[SKIP] Compiler Structural Unit Tests (-SkipCompiler specified)"
    }

    Write-Host "`n[blaise-tests] ALL UPSTREAM BLAISE SUITES PASSED!"
} finally {
    if (Test-Path $work) { Remove-Item -Recurse -Force $work -ErrorAction SilentlyContinue }
}
