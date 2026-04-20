FLIGHT DISPATCHER - Telemetry Bridge
=====================================

Live App URL:
  https://dispatcher-52ld.onrender.com

-------------------- WHAT THIS DOES ----------------------------

This folder contains a small bridge program (SimConnectBridge.exe)
that connects to Microsoft Flight Simulator running on your PC
and streams live telemetry data (position, altitude, speed, fuel,
etc.) to the dispatcher app running in the cloud.

You do NOT need to host anything locally. All you need is this
folder and MSFS.

-------------------- REQUIREMENTS ------------------------------

1. Microsoft Flight Simulator 2024 (PC version)
2. .NET 6 Desktop Runtime for Windows (x64)
   Download: https://dotnet.microsoft.com/en-us/download/dotnet/6.0
   (look for ".NET Desktop Runtime 6.x" for Windows x64)

-------------------- HOW TO USE --------------------------------

Step 1 - Install .NET 6 runtime (first time only, see above)
Step 2 - Start Microsoft Flight Simulator and load a flight
Step 3 - Double-click START.bat in this folder
Step 4 - Open the live app in your browser:
           https://dispatcher-52ld.onrender.com
Step 5 - Sign in and open the Telemetry window

The bridge window must stay open while flying. Close it to stop
streaming.

-------------------- TROUBLESHOOTING ---------------------------

"SimConnect error" or no data in app:
  - Make sure MSFS is running AND a flight is loaded (not just
    the main menu) before starting the bridge.

"Application failed to start" / .NET error:
  - Install .NET 6 runtime (see REQUIREMENTS above).

Bridge starts but app shows no telemetry:
  - Refresh the browser page after the bridge is already running.
  - Check that you are signed in to the app.
