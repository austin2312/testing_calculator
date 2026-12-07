@echo off
setlocal
cd /d "%~dp0"

set OUT=out
if exist "%OUT%" rmdir /s /q "%OUT%"
mkdir "%OUT%"

dir /s /b src\main\java\*.java > sources.txt
javac -d "%OUT%" @sources.txt
if errorlevel 1 exit /b 1

robocopy src\main\resources "%OUT%" /e /nfl /ndl /njh /njs >nul
if errorlevel 8 exit /b 1

del sources.txt
echo Build complete: %OUT%
endlocal