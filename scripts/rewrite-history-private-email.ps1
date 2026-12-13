# Rewrite Git commit author/committer email metadata before public release.
# Run this script from PowerShell after saving it locally.
# It creates a mirror backup bundle before rewriting and verifies the result.
# It force-pushes rewritten branch and tag refs. Coordinate with anyone using clones.

$ErrorActionPreference = "Stop"

$RepoUrl = "https://github.com/AminMosallanejad339/BRQSRF.git"
$NewEmail = "AminMosallanejad339@users.noreply.github.com"

$OldEmail = Read-Host "Enter the old email address to replace (the one found in the repository audit)"
if ([string]::IsNullOrWhiteSpace($OldEmail) -or $OldEmail -notmatch '^[^@\s]+@[^@\s]+\.[^@\s]+$') {
    throw "A valid old email address is required."
}

if ($OldEmail -ieq $NewEmail) {
    throw "The old and replacement addresses are identical; no rewrite is needed."
}

$Git = Get-Command git -ErrorAction SilentlyContinue
if (-not $Git) { throw "Git is not installed or is not on PATH." }

$FilterRepo = git filter-repo --version 2>$null
if ($LASTEXITCODE -ne 0) {
    throw "git-filter-repo is required. Install it first (for example: py -m pip install git-filter-repo), then reopen PowerShell."
}

$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$WorkRoot = Join-Path $HOME "BRQSRF-history-cleanup-$Stamp"
$Mirror = Join-Path $WorkRoot "BRQSRF.git"
$Backup = Join-Path $WorkRoot "BRQSRF-before-rewrite.bundle"

New-Item -ItemType Directory -Path $WorkRoot | Out-Null

Write-Host "Cloning repository refs into a separate mirror..."
git clone --mirror $RepoUrl $Mirror
if ($LASTEXITCODE -ne 0) { throw "Mirror clone failed." }

Write-Host "Creating a full pre-rewrite backup bundle..."
git -C $Mirror bundle create $Backup --all
if ($LASTEXITCODE -ne 0) { throw "Backup bundle creation failed." }

# Validate the old email before embedding it in the filter expression.
$EscapedOld = $OldEmail.Replace("\", "\\").Replace("'", "\'")
$Callback = "return b'$NewEmail' if email.lower() == b'$($EscapedOld.ToLowerInvariant())' else email"

Write-Host "Rewriting author and committer email metadata..."
git -C $Mirror filter-repo --force --email-callback $Callback
if ($LASTEXITCODE -ne 0) { throw "git-filter-repo failed. The original remote repository has not been force-pushed." }

$Remaining = git -C $Mirror log --all --format="%ae%n%ce" |
    Where-Object { $_ -ieq $OldEmail }

if ($Remaining) {
    throw "The old address still appears in reachable commit metadata. Do not push; inspect the mirror and backup."
}

$Remotes = git -C $Mirror remote
if ($Remotes -contains "origin") {
    git -C $Mirror remote set-url origin $RepoUrl
} else {
    git -C $Mirror remote add origin $RepoUrl
}
if ($LASTEXITCODE -ne 0) { throw "Could not configure origin." }

Write-Host "Verification passed. The script is now ready to force-push rewritten refs."
$Confirm = Read-Host "Type PUSH to replace remote branch and tag history"
if ($Confirm -cne "PUSH") {
    Write-Host "Stopped safely. Rewritten mirror and backup remain at: $WorkRoot"
    exit 0
}

git -C $Mirror push --force --all origin
if ($LASTEXITCODE -ne 0) { throw "Branch push failed. Keep the backup and inspect remote refs." }

git -C $Mirror push --force --tags origin
if ($LASTEXITCODE -ne 0) { throw "Tag push failed. Keep the backup and inspect remote refs." }

Write-Host ""
Write-Host "History rewrite and force-push completed."
Write-Host "Backup bundle: $Backup"
Write-Host "Rewritten mirror: $Mirror"
Write-Host "All collaborators should discard old clones and re-clone the repository."
