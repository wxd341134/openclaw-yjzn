@echo off
setlocal

set "MYSQL_EXE_PATH=C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe"
if not exist "%MYSQL_EXE_PATH%" set "MYSQL_EXE_PATH=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
if not exist "%MYSQL_EXE_PATH%" set "MYSQL_EXE_PATH=C:\Program Files\MySQL\MySQL Server 9.0\bin\mysql.exe"
if not exist "%MYSQL_EXE_PATH%" (
  for /f "delims=" %%P in ('where mysql 2^>nul') do (
    set "MYSQL_EXE_PATH=%%P"
    goto :mysql_found
  )
)
:mysql_found
if not exist "%MYSQL_EXE_PATH%" (
  echo [ERROR] mysql.exe not found.
  echo Please install MySQL client and update MYSQL_EXE_PATH in this script.
  echo.
  pause
  exit /b 1
)
set "ALARM_DB_HOST=192.168.2.29"
set "ALARM_DB_PORT=3306"
set "ALARM_DB_NAME=videopool"
set "ALARM_DB_USER=alarm_readonly"
set "ALARM_DB_PASSWORD=Huaiye@2020**"
set "ALARM_DB_TABLE=vp_ai_device_alarm_202407051317_bak"

echo Starting alarm summary server...
echo Script: %~dp0..\yjzn_ui\alarm-summary-server.mjs
echo MySQL: %MYSQL_EXE_PATH%
echo API: http://127.0.0.1:18810/alarm/summary?range=today
echo.

node "%~dp0..\yjzn_ui\alarm-summary-server.mjs"
