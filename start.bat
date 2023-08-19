@echo off

echo ===-------------------------------===
echo     Creative RP 
echo     Developed by: Holly, Shawty, SummeRz
echo ===-------------------------------===

pause
start build\FXServer.exe +set onesync on +set sv_enforceGameBuild 2189 +set sv_lan 1 +set svgui_disable true +exec config/config.cfg
exit