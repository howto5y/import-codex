@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
node "%SCRIPT_DIR%gui.js" %*
exit /b %ERRORLEVEL%
