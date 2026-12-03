@echo off
rem Starts the account server (http://127.0.0.1:8080) and the game server (port 2050), each in its own window.
rem Redis must be running (it is installed as a Windows service).
cd /d "%~dp0bin"
start "NR server" server.exe
start "NR wServer" wServer.exe
