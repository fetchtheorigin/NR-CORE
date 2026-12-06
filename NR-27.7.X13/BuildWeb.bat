@echo off
rem Builds the release SWF that the browser version (web\, Ruffle) loads: bin-web\WebMain.swf.
rem Sprites and XMLs are not in the SWF: the client downloads them from server.exe at startup
rem (resources\xmls\client and resources\client in the repo root).
rem Needs Java on PATH and the AIR SDK in ..\SDK\AIRSDK_51.5.1.
cd /d "%~dp0"
if not exist bin-web mkdir bin-web
rem mxmlc only finds its frameworks (and air-config.xml) through the flexlib system property.
for %%I in ("%~dp0..\SDK\AIRSDK_51.5.1") do set "AIR_SDK=%%~fI"
java -Xmx2g "-Dflexlib=%AIR_SDK%\frameworks" -jar "%AIR_SDK%\lib\mxmlc-cli.jar" ^
  -source-path+=src -library-path+=libs -target-player=14.0 -swf-version=15 -locale=en_US ^
  -use-direct-blit=true "-keep-as3-metadata+=Inject,Embed,PostConstruct,ArrayElementType" ^
  -strict=true -warnings=false -debug=false -optimize=true -compiler.float=false ^
  -output=bin-web\WebMain.swf -- src\WebMain.as || exit /b 1
