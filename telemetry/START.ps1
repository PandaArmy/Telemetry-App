$host.UI.RawUI.WindowTitle = "SimConnect Telemetry Bridge"

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  FLIGHT DISPATCHER - SimConnect Telemetry Bridge" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Live App: " -NoNewline
Write-Host "https://dispatcher-52ld.onrender.com" -ForegroundColor Yellow
Write-Host ""

# Check .NET 6
$dotnet = Get-Command dotnet -ErrorAction SilentlyContinue
if (-not $dotnet) {
    Write-Host "[ERROR] .NET 6 Runtime not found." -ForegroundColor Red
    Write-Host "Download from: https://dotnet.microsoft.com/en-us/download/dotnet/6.0" -ForegroundColor Yellow
    Write-Host ""
    Pause
    exit 1
}

$runtimes = & dotnet --list-runtimes 2>&1 | Where-Object { $_ -match "Microsoft.NETCore.App 6" }
if (-not $runtimes) {
    Write-Host "[ERROR] .NET 6 Runtime not installed (dotnet found but not .NET 6)." -ForegroundColor Red
    Write-Host "Download from: https://dotnet.microsoft.com/en-us/download/dotnet/6.0" -ForegroundColor Yellow
    Write-Host ""
    Pause
    exit 1
}

Write-Host "[OK] .NET 6 found." -ForegroundColor Green
Write-Host ""
Write-Host "Starting bridge... (close this window to stop)" -ForegroundColor Cyan
Write-Host ""

Set-Location $PSScriptRoot
& "$PSScriptRoot\SimConnectBridge.exe"
