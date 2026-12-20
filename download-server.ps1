# Downloads the official Fabric server launcher for this repository's pinned versions.
$ErrorActionPreference = "Stop"
$serverDir = Join-Path $PSScriptRoot "server"
New-Item -ItemType Directory -Force -Path $serverDir | Out-Null
$url = "https://meta.fabricmc.net/v2/versions/loader/26.2/0.20.1/1.1.2/server/jar"
$file = "fabric-server-mc.26.2-loader.0.20.1-launcher.1.1.2.jar"
$destination = Join-Path $serverDir $file
Write-Host "Downloading official Fabric server launcher..."
Invoke-WebRequest -Uri $url -OutFile $destination
if (-not (Test-Path $destination) -or (Get-Item $destination).Length -eq 0) {
  throw "Download failed: server launcher file is missing or empty."
}
Write-Host "Downloaded: $destination"
Write-Host "Next: review the Minecraft EULA, then follow README.md before starting the server."
