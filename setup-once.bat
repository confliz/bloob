@echo off
:: Right-click this file -> "Run as administrator". Installs everything needed to build the app. Run it once.
net session >nul 2>&1 || (echo Please right-click this file and choose "Run as administrator". & pause & exit /b 1)
winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
winget install -e --id Rustlang.Rustup --accept-package-agreements --accept-source-agreements
winget install -e --id Microsoft.VisualStudio.2022.BuildTools --accept-package-agreements --accept-source-agreements --override "--wait --quiet --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
:: lets the FPS counter run without admin each time (takes effect after you sign out and back in)
net localgroup "Performance Log Users" "%USERNAME%" /add
echo.
echo Done. Close this window, then double-click build.bat.
pause
