@echo off
setlocal
cd /d "%~dp0"

set VENV=.venv

if not exist "%VENV%" (
  where py >nul 2>nul
  if %errorlevel%==0 (
    py -3 -m venv "%VENV%"
  ) else (
    python -m venv "%VENV%"
  )
)

call "%VENV%\Scripts\activate.bat"
python -m pip install --upgrade pip
pip install -r requirements.txt

echo.
echo Virtual environment ready: %VENV%
echo Activate it with: %VENV%\Scripts\activate.bat
