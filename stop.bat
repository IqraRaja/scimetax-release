@echo off
REM Stop SciMetaX on Windows. Double-click this file, or run it from a terminal.
REM
REM   stop.bat            stop the application (your stored documents and results are kept)
REM   stop.bat --clean    stop and delete all stored data and any downloaded model
setlocal
cd /d "%~dp0"

where docker >nul 2>&1
if errorlevel 1 (
  echo Docker is not installed, so there is nothing to stop.
  echo.
  pause
  exit /b 0
)

if "%~1"=="--clean" (
  echo Stopping and deleting all stored data and models ...
  docker compose --profile ollama down -v
) else (
  echo Stopping ^(your stored documents and results are kept^) ...
  docker compose --profile ollama down
)
echo Stopped.
echo.
pause
endlocal
