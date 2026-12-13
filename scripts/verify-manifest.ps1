# Verify MANIFEST.sha256 against the complete current repository working tree.
# Run from repository root in PowerShell 5.1+.
$ErrorActionPreference = "Stop"
$Root = (Get-Location).Path.TrimEnd("\","/")
$Manifest = Join-Path $Root "MANIFEST.sha256"
if (-not (Test-Path -LiteralPath $Manifest -PathType Leaf)) { throw "MANIFEST.sha256 not found." }
$Expected = @{}
foreach ($Line in [IO.File]::ReadAllLines($Manifest)) {
  if ($Line -notmatch '^([0-9a-fA-F]{64})  (.+)$') { throw "Malformed manifest line: $Line" }
  $Hash = $Matches[1].ToLowerInvariant(); $Rel = $Matches[2]
  if ($Rel.StartsWith("/") -or $Rel -match '(^|/)\.\.(/|$)' -or $Rel.Contains("\") -or $Rel.Contains(":")) { throw "Unsafe path: $Rel" }
  if ($Expected.ContainsKey($Rel)) { throw "Duplicate path: $Rel" }
  $Expected[$Rel] = $Hash
}
$Actual = New-Object "System.Collections.Generic.HashSet[string]" ([StringComparer]::Ordinal)
$Files = Get-ChildItem -LiteralPath $Root -File -Recurse -Force | Where-Object { $_.FullName -ne $Manifest -and $_.FullName -notmatch '[\\/]\.git([\\/]|$)' -and -not ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) }
foreach ($File in $Files) {
  $Rel = $File.FullName.Substring($Root.Length).TrimStart("\","/").Replace("\","/")
  [void]$Actual.Add($Rel)
  if (-not $Expected.ContainsKey($Rel)) { throw "Unlisted file: $Rel" }
  $Hash = (Get-FileHash -LiteralPath $File.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($Hash -ne $Expected[$Rel]) { throw "Hash mismatch: $Rel" }
}
foreach ($Rel in $Expected.Keys) { if (-not $Actual.Contains($Rel)) { throw "Manifest entry missing on disk: $Rel" } }
Write-Host "Manifest valid: $($Expected.Count) files checked; no missing, extra, duplicate, or mismatched entries." -ForegroundColor Green
