@echo off
rem One-click launcher: starts OmniRoute silently if not running, then launches Ultron.
cd /d "%~dp0"
netstat -ano | findstr ":20128 " >nul 2>&1
if errorlevel 1 (
    start /b "" cmd /c "set OMNIROUTE_SERVER_HOST=127.0.0.1&& omniroute --no-open >nul 2>&1"
    timeout /t 3 /nobreak >nul
)
start "" ".venv\Scripts\pythonw.exe" -m ultron.jarvis_desktop --open
