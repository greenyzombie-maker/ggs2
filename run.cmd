@echo off
rem Launch RobRun from the folder it was deployed to.
setlocal
cd /d "%~dp0"

if not exist "RobRun.exe" (
    echo RobRun.exe is missing next to this launcher.
    pause
    exit /b 1
)

rem The overlay needs admin to open the game process and talk to the driver.
net session >nul 2>&1
if errorlevel 1 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~dp0RobRun.exe' -WorkingDirectory '%~dp0' -Verb RunAs"
    exit /b 0
)

start "" "RobRun.exe"
exit /b 0
