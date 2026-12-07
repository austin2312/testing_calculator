@echo off
setlocal
cd /d "%~dp0"

if not exist out\ (
  call build.cmd
  if errorlevel 1 exit /b 1
)

if "%~1"=="" (
  java -cp out calculator.Main swing
) else (
  java -cp out calculator.Main %*
)
endlocal