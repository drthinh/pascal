<#
  pasfmt golden / regression suite.

  Usage:
    powershell -ExecutionPolicy Bypass -File tools\pasfmt\tests\run_pasfmt_tests.ps1
    ... -Update      regenerate cases\*.golden.pas from the current formatter (review the diff!)
    ... -Pasfmt X    test a specific pasfmt.exe  (default: tools\pasfmt\bin\pasfmt_dev.exe,
                     else build\release\pascal-win64\bin\pasfmt.exe)
    ... -NoCompile   skip the pascal.exe --check step on golden files

  Per case (cases\<name>.in.pas -> cases\<name>.golden.pas):
    1. pasfmt --stdout <in> is byte-identical to <golden>
    2. pasfmt --check <golden> exits 0  (idempotency)
    3. pascal.exe --check <golden> exits 0 (formatting never breaks compilation)
  Plus behavioural tests: --stdin, BOM/CRLF input, atomic -w, read-only failure (exit 2),
  tab preservation inside strings, pasfmt:off/on, .dpr/.lpr/.dpk discovery.
#>
param(
  [string]$Pasfmt = '',
  [string]$Pascal = '',
  [switch]$Update,
  [switch]$NoCompile
)

$ErrorActionPreference = 'Continue'
$here = $PSScriptRoot
$root = (Resolve-Path (Join-Path $here '..\..\..')).Path
if (-not $Pasfmt) {
  $cand = @((Join-Path $root 'tools\pasfmt\bin\pasfmt_dev.exe'), (Join-Path $root 'build\release\pascal-win64\bin\pasfmt.exe'))
  foreach ($c in $cand) { if (Test-Path $c) { $Pasfmt = $c; break } }
}
if (-not $Pascal) { $Pascal = Join-Path $root 'build\release\pascal-win64\bin\pascal.exe' }
if (-not (Test-Path $Pasfmt)) { throw "pasfmt.exe not found: $Pasfmt" }
$canCompile = (-not $NoCompile) -and (Test-Path $Pascal)

$work = Join-Path ([IO.Path]::GetTempPath()) ('pasfmt_tests_' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force $work | Out-Null
$script:fail = 0
$script:pass = 0

function Ok($msg)   { $script:pass++; Write-Host "[PASS] $msg" }
function Bad($msg)  { $script:fail++; Write-Host "[FAIL] $msg" -ForegroundColor Red }
function Same([byte[]]$a, [byte[]]$b) {
  if ($a.Length -ne $b.Length) { return $false }
  for ($i = 0; $i -lt $a.Length; $i++) { if ($a[$i] -ne $b[$i]) { return $false } }
  return $true
}
# Run pasfmt with raw-byte stdout capture (no PowerShell re-encoding).
function RunRaw([string]$argLine, [string]$outFile, [string]$inFile = '') {
  $cmd = "`"$Pasfmt`" $argLine"
  if ($inFile) { $cmd += " < `"$inFile`"" }
  $cmd += " > `"$outFile`" 2> `"$outFile.err`""
  & cmd.exe /c "`"$cmd`"" | Out-Null
  return $LASTEXITCODE
}

Write-Host "pasfmt: $Pasfmt"
Write-Host "work  : $work"

try {
  $cases = Get-ChildItem (Join-Path $here 'cases') -Filter '*.in.pas' | Sort-Object Name
  foreach ($c in $cases) {
    $name = $c.Name -replace '\.in\.pas$', ''
    $golden = Join-Path $here "cases\$name.golden.pas"
    $out = Join-Path $work "$name.out.pas"
    $rc = RunRaw "--stdout `"$($c.FullName)`"" $out
    if ($rc -ne 0) { Bad "$name : pasfmt --stdout exit $rc"; continue }
    if ($Update) {
      Copy-Item -Force $out $golden
      Write-Host "[UPDATE] $name"
      continue
    }
    if (-not (Test-Path $golden)) { Bad "$name : missing golden (run with -Update)"; continue }
    if (Same ([IO.File]::ReadAllBytes($out)) ([IO.File]::ReadAllBytes($golden))) { Ok "$name : output == golden" }
    else { Bad "$name : output differs from golden ($out)"; continue }

    & $Pasfmt --check $golden | Out-Null
    if ($LASTEXITCODE -eq 0) { Ok "$name : idempotent (--check golden)" } else { Bad "$name : golden not idempotent" }

    if ($canCompile) {
      $o = & $Pascal --check --source $golden 2>&1
      if ($LASTEXITCODE -eq 0) { Ok "$name : pascal --check golden" }
      else { Bad "$name : pascal --check failed: $(($o | Select-Object -First 2) -join ' | ')" }
    }
  }
  if ($Update) { return }

  # ---- behavioural tests ----
  $inNested = Join-Path $here 'cases\nested_routines.in.pas'
  $goldNested = Join-Path $here 'cases\nested_routines.golden.pas'

  # --stdin == --stdout(file)
  $o1 = Join-Path $work 'stdin.out'
  $rc = RunRaw '--stdin' $o1 $inNested
  if (($rc -eq 0) -and (Same ([IO.File]::ReadAllBytes($o1)) ([IO.File]::ReadAllBytes($goldNested)))) { Ok '--stdin output == golden' }
  else { Bad "--stdin mismatch (exit $rc)" }

  # '-' alias
  $rc = RunRaw '-' $o1 $inNested
  if (($rc -eq 0) -and (Same ([IO.File]::ReadAllBytes($o1)) ([IO.File]::ReadAllBytes($goldNested)))) { Ok "'-' reads stdin" }
  else { Bad "'-' alias mismatch (exit $rc)" }

  # BOM + CRLF input -> clean LF output, same as LF input
  $bomFile = Join-Path $work 'bom_crlf.pas'
  $txt = [IO.File]::ReadAllText($inNested).Replace("`r`n", "`n").Replace("`n", "`r`n")
  $bytes = [Text.Encoding]::UTF8.GetPreamble() + [Text.Encoding]::UTF8.GetBytes($txt)
  [IO.File]::WriteAllBytes($bomFile, $bytes)
  $rc = RunRaw "--stdout `"$bomFile`"" $o1
  if (($rc -eq 0) -and (Same ([IO.File]::ReadAllBytes($o1)) ([IO.File]::ReadAllBytes($goldNested)))) { Ok 'BOM + CRLF normalised to LF, no BOM' }
  else { Bad "BOM/CRLF handling mismatch (exit $rc)" }

  # --check exit codes
  & $Pasfmt --check $inNested | Out-Null
  if ($LASTEXITCODE -eq 1) { Ok '--check exits 1 on unformatted input' } else { Bad "--check exit $LASTEXITCODE (expected 1)" }

  # atomic -w
  $wdir = Join-Path $work 'w'
  New-Item -ItemType Directory $wdir | Out-Null
  $wf = Join-Path $wdir 'nested.pas'
  Copy-Item $inNested $wf
  & $Pasfmt -w $wf | Out-Null
  $tmpLeft = @(Get-ChildItem $wdir -Filter '*.pasfmt.tmp').Count
  if (($LASTEXITCODE -eq 0) -and ($tmpLeft -eq 0) -and (Same ([IO.File]::ReadAllBytes($wf)) ([IO.File]::ReadAllBytes($goldNested)))) { Ok '-w atomic replace (no .tmp left)' }
  else { Bad "-w result mismatch (exit $LASTEXITCODE tmp=$tmpLeft)" }
  $before = [IO.File]::ReadAllBytes($wf)
  $line = (& $Pasfmt -w $wf | Select-Object -Last 1)
  if ($line -match 'fixable=0') { Ok '-w second run is a no-op' } else { Bad "-w second run not idempotent: $line" }

  # read-only target: exit 2, original untouched, no tmp left
  $rf = Join-Path $wdir 'ro.pas'
  Copy-Item $inNested $rf
  $orig = [IO.File]::ReadAllBytes($rf)
  Set-ItemProperty $rf -Name IsReadOnly -Value $true
  & $Pasfmt -w $rf 2>&1 | Out-Null
  $rc = $LASTEXITCODE
  Set-ItemProperty $rf -Name IsReadOnly -Value $false
  $tmpLeft = @(Get-ChildItem $wdir -Filter 'ro.pas.pasfmt.tmp').Count
  if (($rc -eq 2) -and ($tmpLeft -eq 0) -and (Same $orig ([IO.File]::ReadAllBytes($rf)))) { Ok 'read-only target: exit 2, file intact, tmp cleaned' }
  else { Bad "read-only handling wrong (exit $rc tmp=$tmpLeft)" }

  # tabs inside strings preserved byte-for-byte
  $tabOut = Join-Path $here 'cases\strings_tabs.golden.pas'
  $tabTxt = [IO.File]::ReadAllText($tabOut)
  if ($tabTxt.Contains("'a`tb'") -and $tabTxt.Contains("'c1`tc2`tc3'") -and $tabTxt.Contains("'it''s`there'")) { Ok 'tabs inside string literals preserved' }
  else { Bad 'tabs inside string literals were altered' }
  if (-not ($tabTxt -match "(?m)^`t") ) { Ok 'leading tabs converted to spaces' } else { Bad 'leading tab remained' }

  # pasfmt:off without closing marker keeps the rest of the file verbatim
  $offFile = Join-Path $work 'off_unclosed.pas'
  $offSrc = "program P;`nbegin`n// pasfmt:off`n  X   :=   1;`n      Y:=2;`nend.`n"
  [IO.File]::WriteAllText($offFile, $offSrc)
  $rc = RunRaw "--stdout `"$offFile`"" $o1
  if (($rc -eq 0) -and ([IO.File]::ReadAllText($o1) -eq $offSrc)) { Ok 'unclosed pasfmt:off keeps remainder verbatim' }
  else { Bad "unclosed pasfmt:off altered code (exit $rc)" }

  # project extensions
  $edir = Join-Path $work 'ext'
  New-Item -ItemType Directory $edir | Out-Null
  foreach ($e in 'a.dpr', 'b.lpr', 'c.dpk', 'd.pas', 'e.txt') { [IO.File]::WriteAllText((Join-Path $edir $e), "program X;`nbegin`n  Y:=1;`nend.`n") }
  $listed = @(& $Pasfmt -l $edir)
  if ($listed.Count -eq 4) { Ok '.dpr/.lpr/.dpk/.pas collected (4), .txt ignored' } else { Bad "extension discovery listed $($listed.Count) files" }

  # --no-verify accepted
  & $Pasfmt --no-verify --check $goldNested | Out-Null
  if ($LASTEXITCODE -eq 0) { Ok '--no-verify accepted' } else { Bad "--no-verify exit $LASTEXITCODE" }

  # token-equivalence safety net: layout-only change passes, a semantic change is caught
  $vp = & $Pasfmt --verify-pair $inNested $goldNested
  if ($LASTEXITCODE -eq 0) { Ok '--verify-pair: formatted == original (layout only)' } else { Bad "--verify-pair false mismatch: $vp" }
  $mut = Join-Path $work 'mutated.pas'
  [IO.File]::WriteAllText($mut, [IO.File]::ReadAllText($goldNested).Replace('Y * 2', 'Y * 3'))
  $null = & $Pasfmt --verify-pair $inNested $mut
  if ($LASTEXITCODE -eq 3) { Ok '--verify-pair detects a changed number token (exit 3)' } else { Bad "--verify-pair missed mutation (exit $LASTEXITCODE)" }
  $mut2 = Join-Path $work 'mutated2.pas'
  [IO.File]::WriteAllText($mut2, [IO.File]::ReadAllText((Join-Path $here 'cases\strings_tabs.in.pas')).Replace("'a`tb'", "'a  b'"))
  $null = & $Pasfmt --verify-pair (Join-Path $here 'cases\strings_tabs.in.pas') $mut2
  if ($LASTEXITCODE -eq 3) { Ok '--verify-pair detects tab->spaces change inside a string (exit 3)' } else { Bad "--verify-pair missed string mutation (exit $LASTEXITCODE)" }
}
finally {
  Remove-Item -Recurse -Force $work -ErrorAction SilentlyContinue
}

Write-Host ''
Write-Host "pasfmt tests: passed=$script:pass failed=$script:fail"
if ($script:fail -gt 0) { exit 1 }
exit 0
