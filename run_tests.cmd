@echo off
setlocal
cd /d "%~dp0"

if not exist out\ (
  call build.cmd
  if errorlevel 1 exit /b 1
)

robot --pythonpath tests\02_swing\lib\remoteswinglibrary-2.3.3.jar --outputdir tests\results %* tests

call cleanup.cmd keep_html
endlocal
