$ErrorActionPreference = "Stop"
$serverDir = Join-Path $PSScriptRoot "server"
$file = "fabric-server-mc.26.2-loader.0.20.1-launcher.1.1.2.jar"
$jar = Join-Path $serverDir $file
$eula = Join-Path $serverDir "eula.txt"
if (-not (Test-Path $jar)) {
  Write-Host "Server JAR not found. Run .\download-server.ps1 first."
  exit 1
}
if (-not (Test-Path $eula) -or (Get-Content $eula -Raw) -notmatch '(?m)^eula=true\s*$') {
  Write-Host "Read the Minecraft EULA at https://aka.ms/MinecraftEULA."
  Write-Host "If you agree, create server\eula.txt containing exactly: eula=true"
  exit 1
}
Set-Location $serverDir
java -Xms1G -Xmx2G -jar $file nogui
