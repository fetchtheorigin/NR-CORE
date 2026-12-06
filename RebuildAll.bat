@echo off
rem Rebuilds the servers (server.sln) and both game clients (browser and desktop SWFs).
rem
rem server.exe and wServer.exe lock their DLLs, so any of them running from this repo's bin\
rem is closed first and started again afterwards. Servers that were not running stay closed.
rem
rem Options (any order):  start    start both servers after the build, even if they were closed
rem                       nopause  don't wait for a key press at the end (for scripts)
rem The browser front end (node web\server.mjs) and the desktop client are left alone: the
rem web server picks up the new SWF on the next page load, and Play.bat runs the new desktop one.
setlocal
set "ROOT=%~dp0"
set "BIN=%ROOT%bin"
set "START_ALL=0"
set "NOPAUSE=0"
for %%A in (%*) do (
  if /i "%%~A"=="start" set "START_ALL=1"
  if /i "%%~A"=="nopause" set "NOPAUSE=1"
)

call :isRunning server
set "RUN_SERVER=%ERRORLEVEL%"
call :isRunning wServer
set "RUN_WSERVER=%ERRORLEVEL%"
if "%START_ALL%"=="1" (
  set "RUN_SERVER=1"
  set "RUN_WSERVER=1"
)

call :stop server
call :stop wServer

echo.
echo === Building servers ===
call "%ROOT%Build.bat"
if errorlevel 1 (
  set "FAILED=servers"
  goto restart
)

echo.
echo === Building browser client ===
call "%ROOT%NR-27.7.X13\BuildWeb.bat"
if errorlevel 1 (
  set "FAILED=browser client"
  goto restart
)

echo.
echo === Building desktop client ===
call "%ROOT%NR-27.7.X13\BuildDesktop.bat"
if errorlevel 1 set "FAILED=desktop client"

:restart
echo.
if "%RUN_SERVER%"=="1" (
  echo Starting server.exe
  start "NR server" /d "%BIN%" "%BIN%\server.exe"
)
if "%RUN_WSERVER%"=="1" (
  echo Starting wServer.exe
  start "NR wServer" /d "%BIN%" "%BIN%\wServer.exe"
)
echo.
if defined FAILED (
  echo BUILD FAILED: %FAILED%. See the errors above.
  if "%NOPAUSE%"=="0" pause
  exit /b 1
)
echo Build succeeded.
if "%NOPAUSE%"=="0" timeout /t 5
exit /b 0

rem Exit code 1 if bin\<name>.exe from this repo is running, else 0.
:isRunning
powershell -NoProfile -Command "if (Get-Process -Name '%~1' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq '%BIN%\%~1.exe' }) { exit 1 } else { exit 0 }"
if errorlevel 1 (
  echo %~1.exe is running; it will be closed for the build and started again.
  exit /b 1
)
exit /b 0

rem Closes bin\<name>.exe from this repo and waits until it has exited.
:stop
powershell -NoProfile -Command "$p = Get-Process -Name '%~1' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq '%BIN%\%~1.exe' }; if ($p) { $p | Stop-Process -Force; $p | Wait-Process -Timeout 15 -ErrorAction SilentlyContinue; Write-Host 'Closed %~1.exe' }"
exit /b 0
