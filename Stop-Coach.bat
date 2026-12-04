@echo off
setlocal
title Fitness Coach - shutting down
echo Shutting down the Fitness Coach...

rem --- stop the little web server ---
powershell -NoProfile -Command "$f=Join-Path $env:TEMP 'coach-server.pid'; if(Test-Path $f){ $p=[int](Get-Content $f); Stop-Process -Id $p -Force -ErrorAction SilentlyContinue; Remove-Item $f -Force }"
rem --- stop the local AI and free its memory ---
taskkill /F /IM "ollama app.exe" >nul 2>&1
taskkill /F /IM ollama.exe >nul 2>&1
taskkill /F /IM ollama_llama_server.exe >nul 2>&1

echo.
echo Everything is stopped. Your saved profile and check-ins stay in your browser until you press "Delete all my data" in the app.
echo.
choice /C YN /M "Also delete the AI program's own log files now?"
if errorlevel 2 goto done
del /q "%LOCALAPPDATA%\Ollama\*.log" >nul 2>&1
echo Log files deleted.
:done
timeout /t 4 >nul
