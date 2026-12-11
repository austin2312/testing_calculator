@ECHO OFF

del *.log
del *.out
del *.err
del output.xml

if not "%~1"=="keep_html" (
  del *.html
)