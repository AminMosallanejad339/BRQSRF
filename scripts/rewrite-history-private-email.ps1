# Rewrite Git commit author/committer email metadata before public release.
# Run this script from PowerShell after saving it locally.
# It creates a mirror backup bundle before rewriting and verifies the result.
# It force-pushes rewritten branch and tag refs. Coordinate with anyone using clones.

$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/AminMosallanejad339/BRQSRF.git"
$NewEmail = Read-Host "Enter the exact GitHub noreply address shown in Settings > Emails"
if ([string]::IsNullOrWhiteSpace($NewEmail) -or $NewEmail -notmatch '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}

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
if ($LASTEXITCODE -ne 0) { throw "Mirror clone failed. Check GitHub authentication." }

Write-Host "Creating a full pre-rewrite backup bundle..."
git -C $Mirror bundle create $Backup --all
if ($LASTEXITCODE -ne 0) { throw "Backup bundle creation failed." }

# Identify addresses in reachable author/committer metadata, excluding GitHub noreply identities.
$AllEmails = @(git -C $Mirror log --all --format="%ae%n%ce" | Sort-Object -Unique)
$Candidates = @($AllEmails | Where-Object {
    $_ -and $_ -notmatch '(^noreply@github\.com$|@users\.noreply\.github\.com$)'
})

if ($Candidates.Count -eq 1) {
    $OldEmail = $Candidates[0]
    Write-Host "One non-GitHub-noreply email candidate was found in commit metadata."
} else {
    Write-Host "Multiple non-GitHub-noreply addresses were found:"
    $Candidates | ForEach-Object { Write-Host " - $_" }
    $OldEmail = Read-Host "Enter the exact address you intend to replace"
}

if ([string]::IsNullOrWhiteSpace($OldEmail) -or $OldEmail -notmatch '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') {
    throw "A valid email address is required."
}
if ($OldEmail -ieq $NewEmail) {
    throw "The old and replacement addresses are identical; no rewrite is needed."
}

$Approval = Read-Host "Replace this address in all reachable author/committer metadata with the GitHub noreply address? Type REPLACE"
if ($Approval -cne "REPLACE") {
    Write-Host "Stopped safely. No remote refs have been changed."
    Write-Host "Backup bundle: $Backup"
    exit 0
}

$Callback = "return b'$NewEmail' if email.lower() == b'$($OldEmail.ToLowerInvariant())' else email"

Write-Host "Rewriting author and committer email metadata in the mirror..."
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

Write-Host "Local verification passed. A backup bundle is available before the remote rewrite."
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
) {
    throw "A valid GitHub noreply email address is required. Copy it exactly from GitHub Settings > Emails."
}
if ($NewEmail -notmatch '@users\\.noreply\\.github\\.com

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
if ($LASTEXITCODE -ne 0) { throw "Mirror clone failed. Check GitHub authentication." }

Write-Host "Creating a full pre-rewrite backup bundle..."
git -C $Mirror bundle create $Backup --all
if ($LASTEXITCODE -ne 0) { throw "Backup bundle creation failed." }

# Identify addresses in reachable author/committer metadata, excluding GitHub noreply identities.
$AllEmails = @(git -C $Mirror log --all --format="%ae%n%ce" | Sort-Object -Unique)
$Candidates = @($AllEmails | Where-Object {
    $_ -and $_ -notmatch '(^noreply@github\.com$|@users\.noreply\.github\.com$)'
})

if ($Candidates.Count -eq 1) {
    $OldEmail = $Candidates[0]
    Write-Host "One non-GitHub-noreply email candidate was found in commit metadata."
} else {
    Write-Host "Multiple non-GitHub-noreply addresses were found:"
    $Candidates | ForEach-Object { Write-Host " - $_" }
    $OldEmail = Read-Host "Enter the exact address you intend to replace"
}

if ([string]::IsNullOrWhiteSpace($OldEmail) -or $OldEmail -notmatch '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') {
    throw "A valid email address is required."
}
if ($OldEmail -ieq $NewEmail) {
    throw "The old and replacement addresses are identical; no rewrite is needed."
}

$Approval = Read-Host "Replace this address in all reachable author/committer metadata with the GitHub noreply address? Type REPLACE"
if ($Approval -cne "REPLACE") {
    Write-Host "Stopped safely. No remote refs have been changed."
    Write-Host "Backup bundle: $Backup"
    exit 0
}

$Callback = "return b'$NewEmail' if email.lower() == b'$($OldEmail.ToLowerInvariant())' else email"

Write-Host "Rewriting author and committer email metadata in the mirror..."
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

Write-Host "Local verification passed. A backup bundle is available before the remote rewrite."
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
) {
    throw "The replacement must be the GitHub private noreply address ending in @users.noreply.github.com."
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
if ($LASTEXITCODE -ne 0) { throw "Mirror clone failed. Check GitHub authentication." }

Write-Host "Creating a full pre-rewrite backup bundle..."
git -C $Mirror bundle create $Backup --all
if ($LASTEXITCODE -ne 0) { throw "Backup bundle creation failed." }

# Identify addresses in reachable author/committer metadata, excluding GitHub noreply identities.
$AllEmails = @(git -C $Mirror log --all --format="%ae%n%ce" | Sort-Object -Unique)
$Candidates = @($AllEmails | Where-Object {
    $_ -and $_ -notmatch '(^noreply@github\.com$|@users\.noreply\.github\.com$)'
})

if ($Candidates.Count -eq 1) {
    $OldEmail = $Candidates[0]
    Write-Host "One non-GitHub-noreply email candidate was found in commit metadata."
} else {
    Write-Host "Multiple non-GitHub-noreply addresses were found:"
    $Candidates | ForEach-Object { Write-Host " - $_" }
    $OldEmail = Read-Host "Enter the exact address you intend to replace"
}

if ([string]::IsNullOrWhiteSpace($OldEmail) -or $OldEmail -notmatch '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') {
    throw "A valid email address is required."
}
if ($OldEmail -ieq $NewEmail) {
    throw "The old and replacement addresses are identical; no rewrite is needed."
}

$Approval = Read-Host "Replace this address in all reachable author/committer metadata with the GitHub noreply address? Type REPLACE"
if ($Approval -cne "REPLACE") {
    Write-Host "Stopped safely. No remote refs have been changed."
    Write-Host "Backup bundle: $Backup"
    exit 0
}

$Callback = "return b'$NewEmail' if email.lower() == b'$($OldEmail.ToLowerInvariant())' else email"

Write-Host "Rewriting author and committer email metadata in the mirror..."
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

Write-Host "Local verification passed. A backup bundle is available before the remote rewrite."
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
