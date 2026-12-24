param(
  [Parameter(Mandatory=$true)][string]$Destination
)
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifest = Get-Content -LiteralPath (Join-Path $repo 'manifest.json') -Raw | ConvertFrom-Json
$downloads = Get-Content -LiteralPath (Join-Path $repo 'downloads.json') -Raw | ConvertFrom-Json
$assets = Get-Content -LiteralPath (Join-Path $repo 'assets.json') -Raw | ConvertFrom-Json
if ($manifest.Count -ne 61 -or $downloads.Count -ne 60) { throw 'Incomplete download manifest.' }
if (Test-Path -LiteralPath $Destination) {
  if (@(Get-ChildItem -LiteralPath $Destination -Force).Count -ne 0) { throw 'Destination must be empty.' }
} else { New-Item -ItemType Directory -Path $Destination -Force | Out-Null }

function Check-Hash([string]$Path, [string]$Expected) {
  if ((Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ne $Expected) {
    throw "SHA-256 mismatch: $Path"
  }
}
function Download-Verified([string]$Url, [string]$Path, [string]$Hash) {
  if (-not $Url.StartsWith('https://cdn.modrinth.com/')) { throw "Unapproved URL: $Url" }
  New-Item -ItemType Directory -Path (Split-Path $Path) -Force | Out-Null
  $partial = "$Path.partial"
  try {
    Invoke-WebRequest -Uri $Url -OutFile $partial -MaximumRedirection 5
    Check-Hash $partial $Hash
    Move-Item -LiteralPath $partial -Destination $Path -Force
  } finally { Remove-Item -LiteralPath $partial -ErrorAction SilentlyContinue }
}

$mods = Join-Path $Destination 'mods'
New-Item -ItemType Directory -Path $mods -Force | Out-Null
foreach ($entry in $downloads) {
  $expected = $manifest | Where-Object file -eq $entry.file | Select-Object -First 1
  if (-not $expected -or $expected.sha256 -ne $entry.sha256) { throw "Manifest mismatch: $($entry.file)" }
  Download-Verified $entry.url (Join-Path $mods $entry.file) $entry.sha256
  Write-Host "Verified: $($entry.file)"
}
$aether = $manifest | Where-Object id -eq 'aether_rift' | Select-Object -First 1
$source = Join-Path $repo $aether.file
Check-Hash $source $aether.sha256
Copy-Item -LiteralPath $source -Destination (Join-Path $mods $aether.file)
Copy-Item -LiteralPath (Join-Path $repo 'config') -Destination $Destination -Recurse
foreach ($asset in $assets) {
  $relative = $asset.path.Replace('/', [IO.Path]::DirectorySeparatorChar)
  Download-Verified $asset.url (Join-Path $Destination $relative) $asset.sha256
}
foreach ($entry in $manifest) { Check-Hash (Join-Path $mods $entry.file) $entry.sha256 }
Write-Host "Installed $($manifest.Count) verified JAR files in $Destination"
