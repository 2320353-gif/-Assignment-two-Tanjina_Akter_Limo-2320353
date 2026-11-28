@echo off
title Student Study App Launcher
echo ==============================================
echo   Student Study App - Tanjina Akter Limo
echo   Starting on Google Chrome...
echo ==============================================
set PATH=%PATH%;C:\src\flutter\bin
cd /d "%~dp0"
call flutter run -d chrome
pause
