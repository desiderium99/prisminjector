@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Python environment missing. Running setup first...
    call setup.bat
    if errorlevel 1 exit /b 1
)

".venv\Scripts\python.exe" -m pip install --upgrade pyinstaller
if errorlevel 1 goto :fail

".venv\Scripts\python.exe" tools\make_icon.py
if errorlevel 1 goto :fail

".venv\Scripts\pyinstaller.exe" --noconfirm --clean --windowed --name PrismInjector --icon assets\PrismInjector.ico main.py
if errorlevel 1 goto :fail

echo.
echo Build complete: dist\PrismInjector\PrismInjector.exe
pause
exit /b 0

:fail
echo.
echo Build failed.
pause
exit /b 1
