<#
  Sync helper for the blaise-master upstream submodule (https://github.com/graemeg/blaise).

  Usage:
    # Preview incoming upstream commits without changing anything (default):
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -DryRun

    # Fetch and merge upstream/master into win64-opt:
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -Apply

    # Fetch and rebase win64-opt on top of upstream/master:
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -Apply -Rebase
#>
param(
  [string]$UpstreamRemote = 'upstream',
  [string]$UpstreamBranch = 'master',
  [switch]$DryRun,
  [switch]$Apply,
  [switch]$Rebase
)

$ErrorActionPreference = 'Stop'
$Workspace = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$SubmoduleDir = Join-Path $Workspace 'blaise-master'

if (-not (Test-Path (Join-Path $SubmoduleDir '.git'))) {
  throw "blaise-master is not initialized as a git repository/submodule at: $SubmoduleDir"
}

if (-not $Apply) {
  $DryRun = $true
}

# Verify upstream remote exists
$remotes = @(git -C $SubmoduleDir remote)
if ($remotes -notcontains $UpstreamRemote) {
  throw "Remote '$UpstreamRemote' not found in blaise-master. Add it via: git -C blaise-master remote add $UpstreamRemote https://github.com/graemeg/blaise.git"
}

# Ensure rerere is enabled so repeated conflict resolutions are remembered
git -C $SubmoduleDir config rerere.enabled true | Out-Null

Write-Host "=== Fetching $UpstreamRemote/$UpstreamBranch in blaise-master ==="
git -C $SubmoduleDir fetch $UpstreamRemote $UpstreamBranch
if ($LASTEXITCODE -ne 0) { throw "git fetch failed ($LASTEXITCODE)" }

$ref = "$UpstreamRemote/$UpstreamBranch"
$curBranch = (git -C $SubmoduleDir rev-parse --abbrev-ref HEAD).Trim()
$aheadCount = [int](git -C $SubmoduleDir rev-list --count "HEAD..$ref").Trim()
$localCount = [int](git -C $SubmoduleDir rev-list --count "$ref..HEAD").Trim()

Write-Host "Branch: $curBranch | Local commits ahead: $localCount | Incoming from ${ref}: $aheadCount"

if ($aheadCount -eq 0) {
  Write-Host "Already up to date with $ref."
  exit 0
}

Write-Host "`n=== Incoming commits from $ref (up to 30) ==="
git -C $SubmoduleDir log --oneline -n 30 "HEAD..$ref"

if ($DryRun) {
  Write-Host "`n[DryRun] No changes applied."
  Write-Host "To merge:  powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -Apply"
  Write-Host "To rebase: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\sync-upstream-blaise.ps1 -Apply -Rebase"
  if ($remotes -notcontains 'origin') {
    Write-Host "`nTip: Connect your personal GitHub fork as 'origin':"
    Write-Host "  git -C blaise-master remote add origin <your-fork-url>"
    Write-Host "  git -C blaise-master push -u origin $curBranch"
  }
  exit 0
}

$dirty = @(git -C $SubmoduleDir status --porcelain)
if ($dirty.Count -gt 0) {
  throw "blaise-master has uncommitted changes. Commit or stash them before running -Apply."
}

if ($Rebase) {
  Write-Host "`n=== Rebasing $curBranch onto $ref ==="
  git -C $SubmoduleDir rebase $ref
  if ($LASTEXITCODE -ne 0) {
    Write-Host "Rebase stopped on conflicts. Resolve them, run 'git -C blaise-master rebase --continue' (or '--abort')." -ForegroundColor Yellow
    exit $LASTEXITCODE
  }
} else {
  Write-Host "`n=== Merging $ref into $curBranch ==="
  git -C $SubmoduleDir merge --no-ff $ref -m "chore: merge $ref into $curBranch"
  if ($LASTEXITCODE -ne 0) {
    Write-Host "Merge stopped on conflicts. Resolve them, stage files, and run 'git -C blaise-master commit' (or 'git -C blaise-master merge --abort')." -ForegroundColor Yellow
    exit $LASTEXITCODE
  }
}

Write-Host "`n=== Sync complete ==="
Write-Host "Next steps:"
Write-Host "  1. Rebuild & verify: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\win64\build-release.ps1"
Write-Host "  2. Run tests:        powershell -NoProfile -ExecutionPolicy Bypass -File .\sdk\tests\run_tests.ps1"
Write-Host "  3. Record pointer:   git add blaise-master; git commit -m 'chore(compiler): sync upstream blaise fixes'"
if ($remotes -notcontains 'origin') {
  Write-Host "  4. Push fork (optional): git -C blaise-master remote add origin <your-fork-url>; git -C blaise-master push -u origin $curBranch"
}
