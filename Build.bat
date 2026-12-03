@echo off
rem Restores NuGet packages and builds server.sln (Debug) into bin\.
rem Uses the .NET Framework 4.6 reference assemblies in tools\, so no targeting pack is needed.
cd /d "%~dp0"
tools\nuget.exe restore server.sln -Verbosity quiet
dotnet msbuild server.sln -p:Configuration=Debug "-p:FrameworkPathOverride=%~dp0tools\refasm-net46\build\.NETFramework\v4.6" -v:minimal -nologo
