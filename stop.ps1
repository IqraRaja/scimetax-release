# Stop Scientific Metadata Studio (Windows, PowerShell).
#   .\stop.ps1            stop the application (your stored documents and results are kept)
#   .\stop.ps1 -Clean     stop and delete all stored data and downloaded models
param([switch]$Clean)
$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

if ($Clean) {
  Write-Host "Stopping and deleting all stored data and models ..."
  docker compose --profile ollama down -v
} else {
  Write-Host "Stopping (stored data is kept) ..."
  docker compose --profile ollama down
}
Write-Host "Stopped."
