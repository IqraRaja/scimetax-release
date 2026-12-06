# Start SciMetaX (Windows, PowerShell). Advanced alternative to start.bat.
#   .\start.ps1                 start the application
#   .\start.ps1 -WithOllama     also start Ollama in a container (slower; CPU only)
param([switch]$WithOllama)
$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

# 1. Is Docker installed?
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
  Write-Error "Docker is not installed. Install Docker Desktop for Windows first, then run .\start.ps1 again. See https://docs.docker.com/get-docker/"
  exit 1
}

# 2. Is Docker running?
docker info *> $null
if ($LASTEXITCODE -ne 0) {
  Write-Error "Docker is installed but not running. Start Docker Desktop, wait until it reports running, then try again."
  exit 1
}

# 3. Is the Docker Compose v2 plugin available?
docker compose version *> $null
if ($LASTEXITCODE -ne 0) {
  Write-Error "The Docker Compose plugin (the 'docker compose' command) was not found. Update Docker Desktop for Windows."
  exit 1
}

# 4. First-run settings file.
if (-not (Test-Path ".env")) { Copy-Item ".env.example" ".env"; Write-Host "Created .env from .env.example." }

# Which image version this package uses (matches the images in images\).
$version = (Select-String -Path ".env" -Pattern '^SMS_VERSION=(.*)$').Matches.Groups[1].Value.Trim()
if (-not $version) { $version = "1.0.0" }

# 5. Load the bundled images on the first run (only if not already loaded).
docker image inspect "scimetax-backend:$version" *> $null
if ($LASTEXITCODE -ne 0) {
  $tars = Get-ChildItem -Path "images" -Filter *.tar -ErrorAction SilentlyContinue
  if (-not $tars) {
    Write-Error "No application images found in the images\ folder. Make sure you unpacked the complete package for your computer."
    exit 1
  }
  $tars | ForEach-Object { Write-Host "Loading $($_.FullName) ..."; docker load -i $_.FullName }
}

# 6. Start.
Write-Host "Starting SciMetaX ..."
if ($WithOllama) { docker compose --profile ollama up -d } else { docker compose up -d }

$port = $env:SMS_PORT
if (-not $port) { $port = (Select-String -Path ".env" -Pattern '^SMS_PORT=(.*)$').Matches.Groups[1].Value.Trim() }
if (-not $port) { $port = "3000" }
if ($WithOllama) {
  Write-Host "Pulling the model into the Ollama container (first run only; this can take a while) ..."
  docker compose exec -T ollama ollama pull qwen2.5:3b
}

$url = "http://127.0.0.1:$port"
Write-Host ""
Write-Host "SciMetaX is starting at:  $url"
Write-Host "It may take a few seconds to become ready. Open that address in your browser."
Write-Host "Stop it with:  .\stop.ps1"
Start-Process $url
