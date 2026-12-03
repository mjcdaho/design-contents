@echo off
setlocal
title PRODUCT01 - local server
rem ==========================================================
rem  PRODUCT01 local server (Windows)
rem  Serves the project root (two folders above this one) on
rem  http://localhost:8000 and opens this product page.
rem  No internet needed. Close this window to stop the server.
rem ==========================================================
set "PORT=8000"
for %%I in ("%~dp0.") do set "PROD=%%~nxI"
for %%I in ("%~dp0..") do set "TEAM=%%~nxI"
set "URL=http://localhost:%PORT%/%TEAM%/%PROD%/"

set "PY="
python --version >nul 2>&1 && set "PY=python"
if not defined PY py -3 --version >nul 2>&1 && set "PY=py -3"
if not defined PY goto nopy

echo.
echo  [PRODUCT01] Local server started.
echo  Address: %URL%
echo  Keep this window open during the presentation.
echo.
start "" /b powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process '%URL%'"
cd /d "%~dp0..\.."
%PY% -m http.server %PORT% --bind 127.0.0.1
echo.
echo  Server stopped. If port 8000 is busy, change PORT in this file.
pause
goto :eof

:nopy
echo.
echo  Python not found. Opening the page without a server.
echo  The 3D viewer still works (embedded model).
echo.
start "" "%~dp0index.html"
timeout /t 4 >nul
