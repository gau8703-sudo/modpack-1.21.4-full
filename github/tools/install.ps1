param([string]$Destination = (Join-Path $PSScriptRoot '..\Aether Rift — Modpack'))
$ErrorActionPreference='Stop'
$root=(Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifest=Get-Content (Join-Path $root 'manifest.json') -Raw | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path (Join-Path $Destination 'mods'),(Join-Path $Destination 'config'),(Join-Path $Destination 'resourcepacks'),(Join-Path $Destination 'shaderpacks') | Out-Null
$downloads=Get-Content (Join-Path $root 'downloads.json') -Raw | ConvertFrom-Json
foreach($d in $downloads){$out=Join-Path $Destination ('mods\'+$d.file); Invoke-WebRequest $d.url -OutFile $out; $hash=(Get-FileHash $out -Algorithm SHA256).Hash; if($hash -ne $d.sha256){throw "Hash mismatch: $($d.file)"}}
Write-Host "Downloaded verified official files. Copy remaining manifest entries from their official author pages; do not use Forge/NeoForge files."

