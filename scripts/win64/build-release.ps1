param(
  [string]$SeedCompiler = '',
  [string]$OutRoot = '',
  [switch]$SkipTests
)

$ErrorActionPreference = 'Stop'
$Workspace = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
if ([string]::IsNullOrWhiteSpace($SeedCompiler)) {
  $SeedCompiler = Join-Path $Workspace 'build\seed\pascal.exe'
  if (-not (Test-Path $SeedCompiler)) {
    $SeedCompiler = Join-Path $Workspace 'build\release\pascal-win64\bin\pascal.exe'
  }
}
if ([string]::IsNullOrWhiteSpace($OutRoot)) {
  $OutRoot = Join-Path $Workspace 'build\release\pascal-win64'
}
$BlaiseRoot = Join-Path $Workspace 'blaise-master'
$RtlSrc = Join-Path $BlaiseRoot 'compiler\src\main\pascal'
$StdSrc = Join-Path $BlaiseRoot 'stdlib\src\main\pascal'
$StdExtRoot = Join-Path $Workspace 'libs\stdlib_ext'
$GuiRoot = Join-Path $Workspace 'libs\gui'
$ToolsRoot = Join-Path $Workspace 'tools'
$DbgRoot = Join-Path $Workspace 'tools\opdebugger-master'
$IdeDir = Join-Path $Workspace 'tools\ide\pascal_ide'
$WsciteDir = Join-Path $Workspace 'tools\ide\wscite'
$AssetsDir = Join-Path $Workspace 'packaging\assets'
$RcDir = Join-Path $AssetsDir 'rc'
$LicensesDir = Join-Path $Workspace 'packaging\LICENSES'
$SdkCanonical = Join-Path $Workspace 'sdk'
$ExclFile = Join-Path $PSScriptRoot 'win64-excluded-units.txt'

if (-not (Test-Path $SeedCompiler)) { throw "SeedCompiler not found: $SeedCompiler" }
if (-not (Test-Path $ExclFile)) { throw "Excluded units list not found: $ExclFile" }
$Excluded = @(Get-Content $ExclFile | ForEach-Object { $_.Trim() } | Where-Object { $_ -and -not $_.StartsWith('#') })

$W = Join-Path $env:TEMP ('win64_release_' + [System.Diagnostics.Process]::GetCurrentProcess().Id)
if (Test-Path $W) { Remove-Item -Recurse -Force $W }
New-Item -ItemType Directory -Force "$W\seed","$W\s1","$W\u_s1","$W\u_s1\rtl","$W\u_s2","$W\u_s2\rtl","$W\u_tools","$W\u_libinfo","$W\u_guard","$W\u_migrate","$W\u_opdbg","$W\res","$W\stash","$W\base_src" | Out-Null

$BinDir = Join-Path $OutRoot 'bin'
$LibDir = Join-Path $OutRoot 'lib'
$RelRoot = Split-Path -Parent $OutRoot
New-Item -ItemType Directory -Force $BinDir, $LibDir, "$BinDir\assets", "$OutRoot\LICENSES", "$OutRoot\build" | Out-Null

try {
  Write-Host "=== 1. Compiling Win32 .res resources ==="
  $RccSeed = Join-Path $Workspace 'build\seed\rcc.exe'
  if (-not (Test-Path $RccSeed)) { $RccSeed = Join-Path $BinDir 'rcc.exe' }
  if (-not (Test-Path $RccSeed)) { throw "Seed rcc.exe not found" }
  foreach ($r in @('pascal','rcc','frm2pas','libinfo','pbuild','pasfmt','pdr','pdr_dap','opdf_dump')) {
    & $RccSeed "$RcDir\$r.rc" "$W\res\$r.res"
    if ($LASTEXITCODE -ne 0) { throw "rcc failed on $r.rc" }
  }

  Write-Host "=== 2. Building Stage-1 and Stage-2 Win64-only pascal.exe (-d WIN64_ONLY -Oz) ==="
  Copy-Item $SeedCompiler "$W\seed\pascal.exe" -Force
  $ProbeAsm = "$W\seed_probe.pas"
  [System.IO.File]::WriteAllText($ProbeAsm, "unit seed_probe; interface procedure F; implementation procedure F; assembler; nostackframe; asm punpcklbw %xmm0, %xmm0`nret`nend; end.", [System.Text.UTF8Encoding]::new($false))
  $ErrorActionPreference = 'Continue'
  & "$W\seed\pascal.exe" --source $ProbeAsm --output "$W\seed_probe.o" --rtl-src $RtlSrc -Oz 2>$null | Out-Null
  $ProbeOk = ($LASTEXITCODE -eq 0)
  $ErrorActionPreference = 'Stop'
  if (-not $ProbeOk) {
    throw "SeedCompiler '$SeedCompiler' lacks SSE2 assembler support (punpcklbw). Pass -SeedCompiler build\release\pascal-win64\bin\pascal.exe."
  }

  & "$W\seed\pascal.exe" --source "$RtlSrc\Blaise.pas" --output "$W\s1\pascal.exe" -d WIN64_ONLY -Oz --rtl-src $RtlSrc --unit-path $RtlSrc --unit-path $StdSrc --unit-cache "$W\u_s1" --rtl-cache "$W\u_s1\rtl" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Stage-1 WIN64_ONLY build failed ($LASTEXITCODE)" }

  $ReleasePascal = Join-Path $BinDir 'pascal.exe'
  & "$W\s1\pascal.exe" --source "$RtlSrc\Blaise.pas" --output $ReleasePascal -d WIN64_ONLY -Oz --icon "$AssetsDir\pascal.ico" --res "$W\res\pascal.res" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-path $StdSrc --unit-cache "$W\u_s2" --rtl-cache "$W\u_s2\rtl" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Stage-2 WIN64_ONLY release pascal.exe build failed ($LASTEXITCODE)" }

  # Gate check: verify ZERO excluded non-Win64 units were compiled into Stage-2 caches
  $CompiledObjs = Get-ChildItem "$W\u_s2" -Recurse -Filter '*.o' | ForEach-Object { $_.BaseName.ToLowerInvariant() }
  $Leaked = @($Excluded | Where-Object { $CompiledObjs -contains $_.ToLowerInvariant() })
  if ($Leaked.Count -gt 0) {
    throw "WIN64_ONLY isolation violated! Non-Win64 units compiled: $($Leaked -join ', ')"
  }
  $VerOut = (& $ReleasePascal --version | Out-String)
  if ($LASTEXITCODE -ne 0 -or -not $VerOut.Contains('Pascal Compiler (Windows x86-64)')) {
    throw "Unexpected pascal.exe --version output: $VerOut"
  }
  Write-Host ("pascal.exe (WIN64_ONLY -Oz): {0} bytes | 0 non-Win64 units included" -f (Get-Item $ReleasePascal).Length)

  Write-Host "=== 3. Rebuilding 10 SDK static libraries (Release -Oz + Debug -O0/OPDF) & blaise.cfg ==="
  & powershell -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\rebuild-sdk-win64.ps1" -SdkRoot $OutRoot -WithDebugLibs -StdExtRoot $StdExtRoot -GuiRoot $GuiRoot -UiLibsRoot (Join-Path $Workspace 'libs') -DbRoot (Join-Path $Workspace 'libs\db') -DelphiRoot (Join-Path $Workspace 'libs\delphi')
  if ($LASTEXITCODE -ne 0) { throw "rebuild-sdk-win64 failed ($LASTEXITCODE)" }

  $CfgText = "rtl-lib=../lib`ndebug-lib=../lib-debug`ndocs-dir=../docs`ndocs-html=../docs/html`nlib=../lib/librtl.a`nlib=../lib/libstdlib.a`nlib=../lib/libgui.a`nlib=../lib/libcoreui.a`nlib=../lib/libflatui.a`nlib=../lib/libui2d.a`nlib=../lib/libdb.a`nlib=../lib/libdelphi.a`n"
  for ($retry = 0; $retry -lt 5; $retry++) {
    try {
      [System.IO.File]::WriteAllText("$BinDir\blaise.cfg", $CfgText, [System.Text.UTF8Encoding]::new($false))
      break
    } catch {
      if ($retry -eq 4) { throw }
      Start-Sleep -Milliseconds 150
    }
  }
  foreach ($ico in @('app_console.ico','app_gui.ico','app_default.ico','gui_app.ico')) {
    Copy-Item "$AssetsDir\$ico" "$BinDir\assets\$ico" -Force
  }

  Write-Host "=== 4. Building CLI tools (-Oz) ==="
  foreach ($n in @('rcc','frm2pas','libinfo','pbuild','pasfmt')) {
    $src = "$ToolsRoot\$n\src\$n.pas"
    if ($n -eq 'pasfmt') {
      $ico = "$AssetsDir\app_console.ico"
    } else {
      $ico = "$AssetsDir\$n.ico"
    }
    $res = "$W\res\$n.res"
    if ($n -eq 'libinfo') {
      & $ReleasePascal --source $src --output "$BinDir\$n.exe" -Oz --icon $ico --res $res --unit-path $RtlSrc --unit-path "$ToolsRoot\libinfo\src" --unit-cache "$W\u_libinfo" | Out-Null
    } else {
      & $ReleasePascal --source $src --output "$BinDir\$n.exe" -Oz --icon $ico --res $res --unit-cache "$W\u_tools" | Out-Null
    }
    if ($LASTEXITCODE -ne 0) { throw "Failed compiling tool $n ($LASTEXITCODE)" }
  }

  Write-Host "=== 4b. Building blaise-guard.exe (-Oz) ==="
  $GuardSrc = "$BlaiseRoot\tools\blaise-guard\src\main\pascal"
  & $ReleasePascal --source "$GuardSrc\BlaiseGuard.pas" --output "$BinDir\blaise-guard.exe" -Oz --icon "$AssetsDir\app_console.ico" --unit-path $GuardSrc --unit-path $RtlSrc --unit-path $StdSrc --unit-cache "$W\u_guard" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling blaise-guard.exe ($LASTEXITCODE)" }
  if (Test-Path "$Workspace\blaise-guard.json") {
    Copy-Item "$Workspace\blaise-guard.json" "$BinDir\blaise-guard.json" -Force
  }

  Write-Host "=== 4c. Building blaise-migrate.exe (-Oz) ==="
  $MigrateSrc = "$BlaiseRoot\tools\migration-analyser\src\main\pascal"
  & $ReleasePascal --source "$MigrateSrc\MigrationAnalyser.pas" --output "$BinDir\blaise-migrate.exe" -Oz --icon "$AssetsDir\app_console.ico" --unit-path $MigrateSrc --unit-path $RtlSrc --unit-path $StdSrc --unit-cache "$W\u_migrate" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling blaise-migrate.exe ($LASTEXITCODE)" }

  Write-Host "=== 5. Building OPDF debugger suite (pdr, pdr-dap, opdf_dump) (-Oz) ==="
  $OpdfLib  = "$DbgRoot\opdf-lib\src\main\pascal"
  $PdrCore  = "$DbgRoot\pdr-core\src\main\pascal"
  $PdrAdap  = "$DbgRoot\pdr-adapters\src\main\pascal"
  $PdrCli   = "$DbgRoot\pdr-cli\src\main\pascal"
  $PdrDap   = "$DbgRoot\pdr-dap\src\main\pascal"
  $OpdfTool = "$DbgRoot\tools\src\main\pascal"

  & $ReleasePascal --source "$PdrCli\pdr_main.pas" --output "$BinDir\pdr.exe" -Oz --icon "$AssetsDir\pdr.ico" --res "$W\res\pdr.res" --unit-path $OpdfLib --unit-path $PdrCore --unit-path $PdrAdap --unit-path $PdrCli --unit-cache "$W\u_opdbg" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling pdr.exe ($LASTEXITCODE)" }

  & $ReleasePascal --source "$PdrDap\pdr_dap.pas" --output "$BinDir\pdr-dap.exe" -Oz --icon "$AssetsDir\pdr_dap.ico" --res "$W\res\pdr_dap.res" --unit-path $OpdfLib --unit-path $PdrCore --unit-path $PdrAdap --unit-path $PdrDap --unit-cache "$W\u_opdbg" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling pdr-dap.exe ($LASTEXITCODE)" }

  & $ReleasePascal --source "$OpdfTool\opdf_dump.pas" --output "$BinDir\opdf_dump.exe" -Oz --icon "$AssetsDir\opdf_dump.ico" --res "$W\res\opdf_dump.res" --unit-path $OpdfLib --unit-path $PdrCore --unit-path $OpdfTool --unit-cache "$W\u_opdbg" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling opdf_dump.exe ($LASTEXITCODE)" }

  Write-Host "=== 6. Copying Scintilla/Lexilla & building pascal_ide.exe (-Oz / tiny) ==="
  foreach ($dll in @('Scintilla.dll','Lexilla.dll')) {
    Copy-Item "$WsciteDir\$dll" "$BinDir\$dll" -Force
    Copy-Item "$WsciteDir\$dll" "$IdeDir\bin\$dll" -Force
  }
  if (Test-Path "$IdeDir\.pbuild-cache") { Remove-Item -Recurse -Force "$IdeDir\.pbuild-cache" }
  if (Test-Path "$IdeDir\bin\pascal_ide.exe") { Remove-Item -Force "$IdeDir\bin\pascal_ide.exe" }
  & "$BinDir\pbuild.exe" build --tiny --force "$IdeDir\project.ini"
  if ($LASTEXITCODE -ne 0) { throw "pbuild build --tiny pascal_ide failed ($LASTEXITCODE)" }
  if (-not $SkipTests) {
    & "$BinDir\pbuild.exe" test "$IdeDir\project.ini"
    if ($LASTEXITCODE -ne 0) { throw "pbuild test pascal_ide failed ($LASTEXITCODE)" }
  }
  Copy-Item "$IdeDir\bin\pascal_ide.exe" "$BinDir\pascal_ide.exe" -Force

  Write-Host "=== 7. Syncing docs, examples, tests, licenses & packaging pascal-win64.zip ==="
  Copy-Item "$LicensesDir\Apache-2.0.txt" "$OutRoot\LICENSES\Apache-2.0.txt" -Force
  Copy-Item "$LicensesDir\BSD-3-Clause.txt" "$OutRoot\LICENSES\BSD-3-Clause.txt" -Force
  Copy-Item "$LicensesDir\Tabler-Icons-MIT.txt" "$OutRoot\LICENSES\Tabler-Icons-MIT.txt" -Force
  Copy-Item "$Workspace\tools\ide\scintilla\License.txt" "$OutRoot\LICENSES\Scintilla-Lexilla.txt" -Force
  Copy-Item "$BlaiseRoot\NOTICE" "$OutRoot\NOTICE" -Force

  if (-not (Test-Path $SdkCanonical)) { throw "Canonical sdk\ directory not found: $SdkCanonical" }
  foreach ($sub in @('docs','examples','tests')) {
    $dstSub = Join-Path $OutRoot $sub
    if (Test-Path $dstSub) { Remove-Item -Recurse -Force $dstSub }
    Copy-Item -Recurse -Force (Join-Path $SdkCanonical $sub) $dstSub
  }
  Copy-Item -Force (Join-Path $SdkCanonical 'README.md') (Join-Path $OutRoot 'README.md')
  Copy-Item -Force (Join-Path $SdkCanonical 'THIRD_PARTY_NOTICES.txt') (Join-Path $OutRoot 'THIRD_PARTY_NOTICES.txt')

  Get-ChildItem $OutRoot -Recurse -Force -ErrorAction SilentlyContinue | Where-Object {
    ($_.PSIsContainer -and $_.Name -in @('.pbuild-cache','.test-work','.blaise-test-work')) -or
    (-not $_.PSIsContainer -and ($_.Extension -in @('.o','.tmp') -or $_.Name -in @('pascal_ide.ini','.full-test.stamp')))
  } | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

  $pyZip = @'
import hashlib, os, sys, zipfile
out_root = sys.argv[1]
rel_root = os.path.dirname(out_root)
zip_path = os.path.join(rel_root, "pascal-win64.zip")
sha_path = zip_path + ".sha256"
if os.path.exists(zip_path):
    os.remove(zip_path)
count = 0
with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
    for root, dirs, files in os.walk(out_root):
        norm_root = root.replace("\\", "/")
        dirs[:] = sorted(d for d in dirs if d not in (".pbuild-cache", ".test-work", ".blaise-test-work", "lib-debug"))
        in_examples = "/examples/" in (norm_root + "/")
        if in_examples and os.path.basename(root).lower() == "bin":
            continue
        for f in sorted(files):
            low = f.lower()
            if low.endswith((".o", ".tmp", ".log")) or low in ("pascal_ide.ini", ".full-test.stamp"):
                continue
            full = os.path.join(root, f)
            arc = os.path.relpath(full, rel_root).replace("\\", "/")
            zf.write(full, arc)
            count += 1
digest = hashlib.sha256(open(zip_path, "rb").read()).hexdigest().upper()
open(sha_path, "w", encoding="utf-8", newline="\n").write(f"{digest} *pascal-win64.zip\n")
print(f"ZIP_FILES={count} ZIP_SIZE={os.path.getsize(zip_path)} SHA256={digest}")
'@
  [System.IO.File]::WriteAllText("$W\pack_zip.py", $pyZip, [System.Text.UTF8Encoding]::new($false))
  & python "$W\pack_zip.py" $OutRoot
  if ($LASTEXITCODE -ne 0) { throw "pack_zip failed" }

  Write-Host "=== Release bin sizes ==="
  Get-ChildItem $BinDir -File | Select-Object Name, Length | Sort-Object Name | Format-Table -AutoSize
  Write-Host "WIN64_RELEASE_BUILD_OK"
} finally {
  Remove-Item -Recurse -Force $W -ErrorAction SilentlyContinue
}
