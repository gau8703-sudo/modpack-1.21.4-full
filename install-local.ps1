param([Parameter(Mandatory=$true)][string]$SourceMods,[Parameter(Mandatory=$true)][string]$Destination)
$ErrorActionPreference='Stop'
$repo=Split-Path -Parent $PSScriptRoot
$manifest=Get-Content (Join-Path $repo 'manifest.json') -Raw | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path (Join-Path $Destination 'mods') | Out-Null
foreach($entry in $manifest){
  $source=Join-Path $SourceMods $entry.file
  if(!(Test-Path -LiteralPath $source)){throw "Missing: $($entry.file)"}
  $actual=(Get-FileHash $source -Algorithm SHA256).Hash
  if($actual -ne $entry.sha256){throw "SHA-256 mismatch: $($entry.file)"}
  Copy-Item -LiteralPath $source -Destination (Join-Path $Destination ('mods\'+$entry.file)) -Force
}
Write-Host "Installed $($manifest.Count) verified JAR files."

