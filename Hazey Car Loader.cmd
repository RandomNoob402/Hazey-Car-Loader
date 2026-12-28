@echo off
title Hazey Car Loader
echo Hazey Car Loader is open. Keep this window open while you use it.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files\loader.ps1"
if errorlevel 1 pause
