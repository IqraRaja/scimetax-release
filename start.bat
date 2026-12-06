@echo off
REM Start SciMetaX on Windows. Double-click this file, or run it from a terminal.
REM
REM   start.bat                 start the application
REM   start.bat --with-ollama   also start Ollama in a container (slower; CPU only)
REM
REM This script checks Docker, loads the application images that ship in this package,
REM starts SciMetaX and prints the address to open in your browser. You do not need to
REM choose or load any image files yourself.
setlocal enabledelayedexpansion
cd /d "%~dp0"

REM 1. Is Docker installed?
where docker >nul 2>&1
if errorlevel 1 (
  echo Docker is not installed.
  echo Install Docker Desktop for Windows first, then run start.bat again.
  echo See QUICK_START.md or https://docs.docker.com/get-docker/
  echo.
  pause
  exit /b 1
)

REM 2. Is Docker running?
docker info >nul 2>&1
if errorlevel 1 (
  echo Docker is installed but not running.
  echo Start Docker Desktop and wait until it reports that it is running,
  echo then run start.bat again.
  echo.
  pause
  exit /b 1
)

REM 3. Is the Docker Compose v2 plugin available?
docker compose version >nul 2>&1
if errorlevel 1 (
  echo The Docker Compose plugin ^(the "docker compose" command^) was not found.
  echo Update Docker Desktop for Windows.
  echo.
  pause
  exit /b 1
)

REM 4. First-run settings file.
if not exist ".env" (
  copy /y ".env.example" ".env" >nul
  echo Created .env from .env.example.
)

REM Which image version this package uses (matches the images in images\).
set "VERSION=1.0.0"
for /f "usebackq tokens=1,* delims==" %%A in (".env") do (
  if "%%A"=="SMS_VERSION" set "VERSION=%%B"
)
set "VERSION=%VERSION: =%"

REM 5. Load the bundled images on the first run (only if not already loaded).
docker image inspect scimetax-backend:%VERSION% >nul 2>&1
if errorlevel 1 (
  if not exist "images\*.tar" (
    echo No application images found in the images\ folder.
    echo Make sure you unpacked the complete package for your computer.
    echo.
    pause
    exit /b 1
  )
  for %%T in (images\*.tar) do (
    echo Loading %%T ...
    docker load -i "%%T"
  )
)

REM 6. Start.
echo Starting SciMetaX ...
if "%~1"=="--with-ollama" (
  docker compose --profile ollama up -d
) else (
  docker compose up -d
)

REM Read the port from .env (default 3000).
set "PORT=3000"
for /f "usebackq tokens=1,* delims==" %%A in (".env") do (
  if "%%A"=="SMS_PORT" set "PORT=%%B"
)
set "PORT=%PORT: =%"

if "%~1"=="--with-ollama" (
  echo Pulling the model into the Ollama container ^(first run only; this can take a while^) ...
  docker compose exec -T ollama ollama pull qwen2.5:3b
)

set "URL=http://127.0.0.1:%PORT%"
echo.
echo SciMetaX is starting at:  %URL%
echo It may take a few seconds to become ready.
echo Stop it with:  stop.bat
echo.

REM 7. Best-effort: open the browser.
start "" "%URL%"

pause
endlocal
