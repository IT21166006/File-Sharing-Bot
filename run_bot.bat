@echo off
setlocal
cd /d "%~dp0"

set "PYTHON=.venv\Scripts\python.exe"
if not exist "%PYTHON%" (
    echo Virtual environment not found: %PYTHON%
    echo Create it with: py -m venv .venv
    pause
    exit /b 1
)

"%PYTHON%" main.py
set "EXIT_CODE=%ERRORLEVEL%"
if not "%EXIT_CODE%"=="0" echo Bot exited with code %EXIT_CODE%.
pause
exit /b %EXIT_CODE%
