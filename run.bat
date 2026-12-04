@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\pythonw.exe" (
    echo The Python environment was not found.
    echo Run setup.bat once, then launch PRISM again.
    pause
    exit /b 1
)

start "" ".venv\Scripts\pythonw.exe" "main.py" %*
