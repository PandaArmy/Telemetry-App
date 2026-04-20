@echo off
title SimConnect Telemetry Bridge
color 0A

echo ============================================================
echo   FLIGHT DISPATCHER - SimConnect Telemetry Bridge
echo ============================================================
echo.
echo This bridge reads live data from Microsoft Flight Simulator
echo and streams it to the live dispatcher app.
echo.
echo   Live App: https://dispatcher-52ld.onrender.com
echo.
echo ---- REQUIREMENTS ------------------------------------------
echo   - .NET 6 Runtime (if not installed, see README.txt)
echo   - Microsoft Flight Simulator 2020 must be RUNNING
echo ------------------------------------------------------------
echo.
echo Starting bridge... (close this window to stop)
echo.
cd /d "%~dp0"
SimConnectBridge.exe
pause
