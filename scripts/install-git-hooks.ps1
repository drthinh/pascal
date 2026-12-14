$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$SrcHook = Join-Path $PSScriptRoot 'git-hooks\pre-commit'
$GitHooksDir = Join-Path $RepoRoot '.git\hooks'
if (-not (Test-Path $GitHooksDir)) { throw ".git\hooks directory not found at $GitHooksDir" }
$DstHook = Join-Path $GitHooksDir 'pre-commit'
$Raw = ([System.IO.File]::ReadAllText($SrcHook)).Replace("`r`n", "`n")
[System.IO.File]::WriteAllText($DstHook, $Raw, [System.Text.UTF8Encoding]::new($false))
Write-Host "Installed Git pre-commit hook: $DstHook"
