@echo off
REM ============================================================
REM  Watch as You Scroll - live photo site updater
REM  Double-click this after dropping new photos into the folder.
REM  It re-scans everything and rebuilds _site automatically.
REM ============================================================
setlocal
chcp 65001 >nul

REM ---- this batch file sits at the catalogue root ----
set "CATALOGUE=%~dp0"
set "TOOLS=%CATALOGUE%_tools"

echo.
echo  Scanning and rebuilding the photo site...
echo  Catalogue: %CATALOGUE%
echo.

python -I "%TOOLS%update_site.py" "%CATALOGUE%"

echo.
echo  Done! Open _site\index.html to view the updated site.
echo.
pause
endlocal
