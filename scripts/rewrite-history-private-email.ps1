# Rewrite old author and committer email metadata in fetched branches and tags.
# Requires Git and git-filter-repo. Run in PowerShell 5.1+.
# GitHub pull-request refs, cached views, forks, and Actions logs require separate review.
$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/AminMosallanejad339/BRQSRF.git"
$OldEmail = "mosallanejadamin1400@gmail.com"
$NewEmail = "AminMosallanejad339@users.noreply.github.com"
function RunGit([string]$Dir,[string[]]$Args) { & git -C $Dir @Args; if ($LASTEXITCODE -ne 0) { throw "Git failed: $($Args -join ' ')" } }
function GetGit([string]$Dir,[string[]]$Args) { $x = & git -C $Dir @Args 2>&1; if ($LASTEXITCODE -ne 0) { throw "$x" }; return ($x -join [Environment]::NewLine) }
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "Git is required." }
if (-not (Get-Command git-filter-repo -ErrorAction SilentlyContinue)) { throw "Install git-filter-repo: py -m pip install --user git-filter-repo" }
$Root = Join-Path $HOME ("BRQSRF-history-cleanup-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
$Mirror = Join-Path $Root "BRQSRF.git"
$Bundle = Join-Path $Root "BRQSRF-before-rewrite.bundle"
New-Item -ItemType Directory -Path $Root | Out-Null
if ((Read-Host "Type BACKUP-AND-REWRITE to continue") -cne "BACKUP-AND-REWRITE") { throw "Cancelled." }
& git clone --mirror $RepoUrl $Mirror
if ($LASTEXITCODE -ne 0) { throw "Mirror clone failed." }
RunGit $Mirror @("bundle","create",$Bundle,"--all")
& git bundle verify $Bundle
if ($LASTEXITCODE -ne 0) { throw "Backup verification failed." }
$Callback = "return b'$NewEmail' if email.lower() == b'$($OldEmail.ToLowerInvariant())' else email"
RunGit $Mirror @("filter-repo","--email-callback",$Callback,"--force")
$Log = GetGit $Mirror @("log","--all","--format=%an <%ae>%n%cn <%ce>")
if ($Log -match [regex]::Escape($OldEmail)) { throw "Old email remains; no push performed." }
& git --git-dir="$Mirror" show-ref --verify --quiet "refs/heads/main"
if ($LASTEXITCODE -ne 0) { throw "main branch missing." }
& git --git-dir="$Mirror" remote add origin $RepoUrl 2>$null
if ($LASTEXITCODE -ne 0) { & git --git-dir="$Mirror" remote set-url origin $RepoUrl; if ($LASTEXITCODE -ne 0) { throw "Could not restore origin." } }
Write-Host "Verified rewritten history. Backup: $Bundle" -ForegroundColor Green
if ((Read-Host "Type PUSH to replace remote branch and tag history") -cne "PUSH") { throw "Push cancelled. Mirror and backup retained at $Root" }
RunGit $Mirror @("push","--force","origin","--all")
RunGit $Mirror @("push","--force","origin","--tags")
RunGit $Mirror @("fetch","origin","+refs/heads/*:refs/remotes/origin/*","+refs/tags/*:refs/tags/*")
$RemoteLog = GetGit $Mirror @("log","--all","--format=%an <%ae>%n%cn <%ce>")
if ($RemoteLog -match [regex]::Escape($OldEmail)) { throw "Old email remains reachable after fetch. Keep repository private." }
Write-Host "Branch/tag history rewritten and verified. Backup: $Bundle" -ForegroundColor Green
Write-Host "Review GitHub PR refs, forks, cached pages, Actions logs and releases separately."
