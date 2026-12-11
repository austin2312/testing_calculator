@echo off
setlocal
cd /d "%~dp0"

if not exist out\ (
  call build.cmd
  if errorlevel 1 exit /b 1
)

robot --pythonpath remoteswinglibrary-2.3.2_modified.jar %* tests

call cleanup.cmd keep_html
endlocal