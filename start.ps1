# Start Scientific Metadata Studio (Windows, PowerShell).
#   .\start.ps1                 start the application
#   .\start.ps1 -WithOllama     also start Ollama in a container (slower; CPU only)
param([switch]$WithOllama)
$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

docker info *> $null
if ($LASTEXITCODE -ne 0) {
  Write-Error "Docker is not running. Start Docker Desktop and try again."
  exit 1
}

if (-not (Test-Path ".env")) { Copy-Item ".env.example" ".env"; Write-Host "Created .env from .env.example." }

docker image inspect scientific-metadata-studio-backend:1.0.0 *> $null
if ($LASTEXITCODE -ne 0) {
  Get-ChildItem -Path "images" -Filter *.tar -ErrorAction SilentlyContinue | ForEach-Object {
    Write-Host "Loading $($_.FullName) ..."; docker load -i $_.FullName
  }
}

Write-Host "Starting ..."
if ($WithOllama) { docker compose --profile ollama up -d } else { docker compose up -d }

$port = $env:SMS_PORT
if (-not $port) { $port = (Select-String -Path ".env" -Pattern '^SMS_PORT=(.*)$').Matches.Groups[1].Value.Trim() }
if (-not $port) { $port = "3000" }
if ($WithOllama) {
  Write-Host "Pulling the model into the Ollama container (first run only) ..."
  docker compose exec -T ollama ollama pull qwen2.5:3b
}
Write-Host ""
Write-Host "Scientific Metadata Studio is starting at:  http://127.0.0.1:$port"
Write-Host "Stop it with:  .\stop.ps1"
