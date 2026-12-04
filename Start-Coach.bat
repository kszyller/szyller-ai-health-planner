@echo off
setlocal
cd /d "%~dp0"
title Fitness Coach launcher
echo ================================================
echo   Fitness Coach - starting. Everything stays on this laptop.
echo ================================================

rem --- 1. Local AI (Ollama), locked to this computer only ---
set "OLLAMA_EXE=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
set "OLLAMA_HOST=127.0.0.1:11434"
rem PRIVACY LOCKDOWN: turn off Ollama cloud features and point its internet access at a dead end,
rem so the AI program cannot reach any outside server while the coach runs. Local 127.0.0.1 traffic still works.
set "OLLAMA_NO_CLOUD=1"
set "HTTP_PROXY=http://127.0.0.1:9"
set "HTTPS_PROXY=http://127.0.0.1:9"
set "NO_PROXY=127.0.0.1,localhost"
if not exist "%OLLAMA_EXE%" goto noai

rem close the Ollama tray app if it is running (we run the plain server instead, which has no updater)
taskkill /F /IM "ollama app.exe" >nul 2>&1
powershell -NoProfile -Command "if(-not (Get-NetTCPConnection -LocalPort 11434 -State Listen -ErrorAction SilentlyContinue)){ Start-Process -FilePath $env:OLLAMA_EXE -ArgumentList 'serve' -WindowStyle Hidden }"
echo Local AI: started and listening on 127.0.0.1 only.
goto server

:noai
echo Local AI: not installed. The app will still work in basic mode.

:server
rem --- 2. The tiny local web server for the page ---
start "Fitness Coach server" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0coach-server.ps1"
ping -n 4 127.0.0.1 >nul

rem --- 3. Open the page in your browser ---
start "" "http://127.0.0.1:8123/planner.html"
echo.
echo The app is open in your browser. You can close this window.
echo When you are finished, double-click Stop-Coach.bat.
ping -n 9 127.0.0.1 >nul
