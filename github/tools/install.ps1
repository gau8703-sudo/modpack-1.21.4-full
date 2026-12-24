param([Parameter(Mandatory=$true)][string]$Destination)
& (Join-Path $PSScriptRoot '..\..\tools\install.ps1') -Destination $Destination

