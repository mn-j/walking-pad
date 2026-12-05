@echo off
rem Starts the small local web server (serve.ps1, this computer only) minimised and opens the app in Edge/Chrome.
start "Walking pad server" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
