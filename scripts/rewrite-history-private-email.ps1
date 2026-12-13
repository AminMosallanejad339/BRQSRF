# Rewrite Git commit author/committer email metadata before public release.
# Run this script from PowerShell after saving it locally.
# A mirror backup bundle is created before rewriting. The remote is changed only after explicit PUSH confirmation.
# All collaborators must re-clone after a successful history rewrite.

$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/AminMosallanejad339/BRQSRF.git"

$NewEmail = Read-Host "Enter the exact GitHub noreply address shown in GitHub Settings > Emails"
if ([string]::IsNullOrWhiteSpace($NewEmail) -or $NewEmail -notmatch '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') {
    throw "Enter a valid address copied from GitHub Settings > Emails."
}
if ($NewEmail -notmatch '@users\.noreply\.github\.com$') {
    throw "The replacement must end in @users.noreply.github.com."
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git is not installed or is not on PATH."
}
git filter-repo --version 2>$null
if ($LASTEXITCODE -ne 0) {
    throw "git-filter-repo is required. Install it with: py -m pip install --user git-filter-repo"
}

$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$WorkRoot = Join-Path $HOME "BRQSRF-history-cleanup-$Stamp"
$Mirror = Join-Path $WorkRoot "BRQSRF.git"
$Backup = Join-Path $WorkRoot "BRQSRF-before-rewrite.bundle"
New-Item -ItemType Directory -Path $WorkRoot | Out-Null

Write-Host "Cloning repository refs into a separate mirror..."
git clone --mirror $RepoUrl $Mirror
if ($LASTEXITCODE -ne 0) { throw "Mirror clone failed. Check GitHub authentication." }

Write-Host "Creating a full pre-rewrite backup bundle..."
git -C $Mirror bundle create $Backup --all
if ($LASTEXITCODE -ne 0) { throw "Backup bundle creation failed." }

$AllEmails = @(git -C $Mirror log --all --format="%ae%n%ce" | Sort-Object -Unique)
$Candidates = @($AllEmails | Where-Object {
    $_ -and $_ -notmatch '(^noreply@github\.com$|@users\.noreply\.github\.com$)'
})

if ($Candidates.Count -eq 1) {
    $OldEmail = $Candidates[0]
    Write-Host "One non-GitHub-noreply address was found."
} else {
    Write-Host "Non-GitHub-noreply addresses found:"
    $Candidates | ForEach-Object { Write-Host " - $_" }
    $OldEmail = Read-Host "Enter the exact address you intend to replace"
}
if ([string]::IsNullOrWhiteSpace($OldEmail) -or $OldEmail -notmatch '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') {
    throw "A valid old email address is required."
}
if ($OldEmail -ieq $NewEmail) {
    throw "The old and replacement addresses are identical."
}

Write-Host "Backup created at: $Backup"
$Approval = Read-Host "Replace this address in all reachable author/committer metadata? Type REPLACE"
if ($Approval -cne "REPLACE") {
    Write-Host "Stopped safely. No remote refs have been changed."
    exit 0
}

$Callback = "return b'$NewEmail' if email.lower() == b'$($OldEmail.ToLowerInvariant())' else email"
Write-Host "Rewriting author and committer email metadata in the mirror..."
git -C $Mirror filter-repo --force --email-callback $Callback
if ($LASTEXITCODE -ne 0) { throw "git-filter-repo failed. The remote repository has not been force-pushed." }

$Remaining = git -C $Mirror log --all --format="%ae%n%ce" |
    Where-Object { $_ -ieq $OldEmail }
if ($Remaining) {
    throw "The old address remains in reachable commit metadata. Do not push."
}

# git-filter-repo removes the origin remote by default; add it back explicitly.
git -C $Mirror remote add origin $RepoUrl
if ($LASTEXITCODE -ne 0) { throw "Could not configure origin." }

Write-Host "Local verification passed. Backup bundle retained."
$Confirm = Read-Host "Type PUSH to replace remote branch and tag history"
if ($Confirm -cne "PUSH") {
    Write-Host "Stopped safely. Rewritten mirror and backup remain at: $WorkRoot"
    exit 0
}

git -C $Mirror push --force --all origin
if ($LASTEXITCODE -ne 0) { throw "Branch push failed. Keep the backup and inspect remote refs." }
git -C $Mirror push --force --tags origin
if ($LASTEXITCODE -ne 0) { throw "Tag push failed. Keep the backup and inspect remote refs." }

Write-Host "History rewrite and force-push completed."
Write-Host "Backup bundle: $Backup"
Write-Host "Rewritten mirror: $Mirror"
Write-Host "All collaborators must discard old clones and re-clone."
