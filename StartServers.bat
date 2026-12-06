@echo off
rem Starts, each in its own window:
rem   - the account server (http://127.0.0.1:8080)
rem   - the game server (port 2050)
rem   - the browser front end (http://127.0.0.1:8000), if Node.js and web\node_modules are present
rem Redis must be running (it is installed as a Windows service).
cd /d "%~dp0bin"
start "NR server" server.exe
start "NR wServer" wServer.exe
if exist "%~dp0web\node_modules\ws" (
  start "NR web" /d "%~dp0web" node server.mjs
) else (
  echo Browser front end not started: run "npm install" in the web folder first.
)
