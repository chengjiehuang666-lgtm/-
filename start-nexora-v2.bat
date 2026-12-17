@echo off
chcp 65001 >nul
title NEXORA Website Launcher v2
cd /d %~dp0

rem --- Find the HTML file in this folder automatically ---
set "HTML="
for %%F in (*.html) do if not defined HTML set "HTML=%%F"
if not defined HTML (
  echo [ERROR] No .html file found in this folder.
  echo Put the website HTML file next to this script, then run again.
  pause
  exit /b 1
)

rem --- Find Python ---
where python >nul 2>nul
if %errorlevel%==0 (
  set "PY=python"
) else (
  where py >nul 2>nul
  if %errorlevel%==0 (
    set "PY=py"
  ) else (
    echo [ERROR] Python not found. Please install Python first: https://www.python.org/downloads/
    pause
    exit /b 1
  )
)

set "PORT=8123"
echo ============================================
echo  NEXORA website launcher v2
echo  File : %HTML%
echo  URL  : http://127.0.0.1:%PORT%/%HTML%
echo ============================================
echo Starting server... close the minimized server window to stop it.

start "NEXORA Server v2" /min %PY% -m http.server %PORT% --bind 127.0.0.1
timeout /t 1 /nobreak >nul
start http://127.0.0.1:%PORT%/%HTML%?v=%RANDOM%
pause
