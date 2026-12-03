@echo off
setlocal
rem === Honor check: are we already wearing the crown? ===
net session >nul 2>&1
if %errorlevel%==0 goto :crowned
rem === Not crowned: relaunch SELF through the official royal gate ===
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:crowned
rem === Crowned: call the beast terraformer from our own home folder ===
call "%~dp0Genesis.cmd"
exit /b