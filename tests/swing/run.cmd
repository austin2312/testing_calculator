@echo off
setlocal
cd /d "%~dp0..\.."

if not exist out\ (
  call build.cmd
  if errorlevel 1 exit /b 1
)

set PYTHONPATH=%CD%\tests\swing\lib\remoteswinglibrary-2.3.3.jar
robot --outputdir tests\swing\results tests\swing\calculator_swing.robot
endlocal
