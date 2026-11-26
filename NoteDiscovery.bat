@echo off
cd /d "%~dp0"

for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8000" ^| findstr LISTENING') do (
    echo Oprire NoteDiscovery...
taskkill /F /IM python.exe >nul 2>&1
taskkill /F /IM pythonw.exe >nul 2>&1
    exit /b
)

echo Pornire NoteDiscovery...

powershell -WindowStyle Hidden -Command "Start-Process python -WorkingDirectory '%~dp0' -ArgumentList 'run.py' -WindowStyle Hidden"

timeout /t 10 /nobreak >nul

start "" http://localhost:8000