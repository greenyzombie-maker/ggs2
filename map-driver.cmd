@echo off
rem Map RobRun.sys into the kernel with kdmapper, then start the overlay.
setlocal
cd /d "%~dp0"

if not exist "RobRunMapper.exe" (
    echo RobRunMapper.exe is missing next to this launcher.
    pause
    exit /b 1
)
if not exist "RobRun.sys" (
    echo RobRun.sys is missing next to this launcher.
    pause
    exit /b 1
)

rem Mapping an unsigned driver requires admin.
net session >nul 2>&1
if errorlevel 1 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~dp0map-driver.cmd' -Verb RunAs"
    exit /b 0
)

echo Mapping RobRun.sys ...
"RobRunMapper.exe" "RobRun.sys"
if errorlevel 1 (
    echo Mapping failed. Close the game, then retry.
    pause
    exit /b 1
)

echo Driver mapped.
if exist "RobRun.exe" (
    call "%~dp0run.cmd"
)
exit /b 0
