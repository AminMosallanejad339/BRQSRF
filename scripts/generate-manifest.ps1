# Generate a SHA-256 manifest for the current BRQSRF working tree.
# Run from the repository root in PowerShell:
#   .\scripts\generate-manifest.ps1
# Compatible with Windows PowerShell 5.1 and PowerShell 7+.
# The manifest excludes itself and the .git directory.

$ErrorActionPreference = "Stop"
$Root = (Get-Location).Path.TrimEnd("\", "/")
$Manifest = Join-Path $Root "MANIFEST.sha256"
$ExcludedDirectories = @(".git")
$ExcludedFiles = @("MANIFEST.sha256")

function Get-RelativePath {
    param([string]$FullName)
    return $FullName.Substring($Root.Length).TrimStart("\", "/").Replace("\", "/")
}

$Files = Get-ChildItem -LiteralPath $Root -File -Recurse -Force |
    Where-Object {
        $Relative = Get-RelativePath $_.FullName
        $Parts = $Relative.Split("/")
        ($Parts | Where-Object { $ExcludedDirectories -contains $_ }).Count -eq 0 -and
        ($ExcludedFiles -notcontains $Relative) -and
        -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint)
    } |
    Sort-Object { Get-RelativePath $_.FullName }

$Lines = foreach ($File in $Files) {
    $Relative = Get-RelativePath $File.FullName
    $Hash = (Get-FileHash -LiteralPath $File.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    "$Hash  $Relative"
}

$Lines | Set-Content -LiteralPath $Manifest -Encoding utf8
Write-Host "Wrote $($Lines.Count) SHA-256 entries to MANIFEST.sha256"
