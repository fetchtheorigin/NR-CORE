@echo off
rem Launches the NR client in the AIR runtime that ships with the AIR SDK.
rem The client connects to http://localhost:8080 (start NR-CORE's server.exe and wServer.exe first).
set AIR_SDK=%~dp0..\SDK\AIRSDK_51.5.1
start "" "%AIR_SDK%\bin\adl64.exe" "%~dp0bin-debug\NRClient-app.xml" "%~dp0bin-debug"
