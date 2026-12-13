# Generate a SHA-256 manifest for the current BRQSRF working tree.
# Run from the repository root in PowerShell:
#   .\scripts\generate-manifest.ps1
# The manifest excludes itself and the .git directory.

$ErrorActionPreference = "Stop"
$Root = (Get-Location).Path
$Manifest = Join-Path $Root "MANIFEST.sha256"
$ExcludedDirectories = @(".git")
$ExcludedFiles = @("MANIFEST.sha256")

$Files = Get-ChildItem -LiteralPath $Root -File -Recurse |
    Where-Object {
        $Relative = [IO.Path]::GetRelativePath($Root, $_.FullName).Replace("\", "/")
        $Parts = $Relative.Split("/")
        ($Parts | Where-Object { $ExcludedDirectories -contains $_ }).Count -eq 0 -and
        ($ExcludedFiles -notcontains $Relative)
    } |
    Sort-Object { [IO.Path]::GetRelativePath($Root, $_.FullName).Replace("\", "/") }

$Lines = foreach ($File in $Files) {
    $Relative = [IO.Path]::GetRelativePath($Root, $File.FullName).Replace("\", "/")
    $Hash = (Get-FileHash -LiteralPath $File.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    "$Hash  $Relative"
}

$Lines | Set-Content -LiteralPath $Manifest -Encoding utf8
Write-Host "Wrote $($Lines.Count) SHA-256 entries to MANIFEST.sha256"
