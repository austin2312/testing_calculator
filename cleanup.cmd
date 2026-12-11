@ECHO OFF
REM Deletes robot framework output files from tests\results.
REM Usage: cleanup.cmd [keep_html]

set TARGET=tests\results
if not exist "%TARGET%\" exit /b 0

del "%TARGET%\*.log" 2>nul
del "%TARGET%\*.out" 2>nul
del "%TARGET%\*.err" 2>nul
del "%TARGET%\output.xml" 2>nul

if not "%~1"=="keep_html" (
  del "%TARGET%\*.html" 2>nul
)
exit /b 0
