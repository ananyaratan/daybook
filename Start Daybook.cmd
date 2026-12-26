@echo off
setlocal
cd /d "%~dp0"
title Daybook - Student Task Tracker
where node >nul 2>nul
if errorlevel 1 goto neednode
where npm.cmd >nul 2>nul
if errorlevel 1 goto neednode
node -e "const [major,minor]=process.versions.node.split('.').map(Number);process.exit(major>22 || (major===22 && minor>=14) ? 0 : 1)"
if errorlevel 1 goto neednode
if not exist "node_modules\express\package.json" goto install
if not exist "node_modules\mongoose\package.json" goto install
goto launch

:install
echo Installing dependencies for the first launch. Please stay online.
call npm.cmd ci --ignore-scripts --no-audit --no-fund
if errorlevel 1 goto failed

:launch
call npm.cmd run open
if errorlevel 1 goto failed
exit /b 0

:neednode
echo Install Node.js 24 with npm from https://nodejs.org/ and reopen this file.
pause
exit /b 1

:failed
echo Daybook could not start. Read the message above or see README.md.
pause
exit /b 1
