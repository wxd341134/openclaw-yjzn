@echo off
setlocal

set "PORT=18810"
set "FOUND=0"

for /f "tokens=5" %%P in ('netstat -ano ^| findstr /R /C:":%PORT% .*LISTENING"') do (
  set "FOUND=1"
  echo Stopping PID %%P on port %PORT%...
  taskkill /PID %%P /F >nul 2>&1
)

if "%FOUND%"=="0" (
  echo No listening process found on port %PORT%.
) else (
  echo Alarm summary server stopped.
)

echo.
pause
