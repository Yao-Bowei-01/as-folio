@echo off
setlocal
cd /d "%~dp0"
set "ASTRO_TELEMETRY_DISABLED=1"

node -e "process.exit(Number(process.versions.node.split('.')[0]) >= 24 ? 0 : 1)" >nul 2>&1
if not errorlevel 1 goto preview

set "bundledNodeDir=%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\node\bin"
if not exist "%bundledNodeDir%\node.exe" goto missingNode
set "PATH=%bundledNodeDir%;%PATH%"

:preview
node ".yarn\releases\yarn-4.13.0.cjs" preview --host 127.0.0.1 --open
if not errorlevel 1 exit /b 0
pause
exit /b 1

:missingNode
echo Node.js 24 or later is required. Install it, then reopen Preview.cmd.
pause
exit /b 1
