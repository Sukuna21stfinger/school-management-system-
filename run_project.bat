@echo off
setlocal EnableExtensions

set "ROOT_DIR=%~dp0"
set "CLIENT_DIR=%ROOT_DIR%client"

echo.
echo ===============================================
echo   SCHOOL MANAGEMENT SYSTEM - PROJECT LAUNCHER
echo ===============================================
echo.

if not exist "%CLIENT_DIR%\package.json" (
  echo ERROR: Could not find client\package.json
  echo Expected path: "%CLIENT_DIR%\package.json"
  echo.
  pause
  exit /b 1
)

where node >nul 2>&1
if errorlevel 1 (
  echo ERROR: Node.js is not installed or not available in PATH.
  echo Install Node.js from: https://nodejs.org/
  echo.
  pause
  exit /b 1
)

where npm >nul 2>&1
if errorlevel 1 (
  echo ERROR: npm is not installed or not available in PATH.
  echo Reinstall Node.js from: https://nodejs.org/
  echo.
  pause
  exit /b 1
)

for /f "tokens=*" %%v in ('node --version') do set "NODE_VERSION=%%v"
for /f "tokens=*" %%v in ('npm --version') do set "NPM_VERSION=%%v"

echo Node.js: %NODE_VERSION%
echo npm:     %NPM_VERSION%
echo.

pushd "%CLIENT_DIR%"

if not exist "node_modules" (
  echo client\node_modules not found. Installing dependencies...
  if exist "package-lock.json" (
    call npm ci
  ) else (
    call npm install
  )

  if errorlevel 1 (
    echo.
    echo ERROR: Dependency installation failed.
    popd
    pause
    exit /b 1
  )
) else (
  echo client\node_modules found. Skipping install.
)

echo.
echo Starting School Management System...
echo Press Ctrl+C to stop.
echo.
call npm start
set "START_EXIT=%ERRORLEVEL%"

popd

if not "%START_EXIT%"=="0" (
  echo.
  echo The project exited with code %START_EXIT%.
)

pause
exit /b %START_EXIT%
