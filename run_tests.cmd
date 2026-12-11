@echo off
setlocal
cd /d "%~dp0"

if not exist out\ (
  call build.cmd
  if errorlevel 1 exit /b 1
)

REM The RemoteSwingLibrary jar ships generated keyword documentation containing
REM invalid escape sequences (\`, \$), which triggers SyntaxWarnings on import.
REM Ignore exactly that warning message; all other warnings stay visible.
set PYTHONWARNINGS=%PYTHONWARNINGS%;ignore:invalid escape:SyntaxWarning
if "%PYTHONWARNINGS:~0,6%"=="ignore" set PYTHONWARNINGS=%PYTHONWARNINGS:~1%

robot --pythonpath tests\swing\lib\remoteswinglibrary-2.3.3.jar --outputdir tests\results %* tests

call cleanup.cmd keep_html
endlocal
