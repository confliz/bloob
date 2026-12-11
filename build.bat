@echo off
:: Double-click to build the installer. First build takes ~10 minutes.
cd /d "%~dp0"
call rustup default stable
call npm install || goto :err
call npx tauri build || goto :err
start "" "src-tauri\target\release\bundle\nsis"
echo Built. Run the installer that just opened.
pause & exit /b 0
:err
echo Build failed. Copy the error text above and send it to Claude.
pause
