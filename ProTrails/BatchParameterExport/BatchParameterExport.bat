@echo off
setlocal

set "CreoCmd=C:\EngApps\PTC\Creo 7.0.0.0\Parametric\bin\parametric.bat"

"%ProTrailDirectory%\ProTrail.exe" -cmd "%CreoCmd%" -v creo4 -models -workdir -parexp

pause
