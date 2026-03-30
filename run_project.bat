@echo off
setlocal EnableExtensions

set "ROOT_DIR=%~dp0"
set "CLIENT_DIR=%ROOT_DIR%client"
set "RUNTIME_DIR=%ROOT_DIR%.runtime"
set "LOCAL_NODE_DIR=%ROOT_DIR%.runtime\node"
set "NPM_CACHE_DIR=%RUNTIME_DIR%\npm-cache"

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

call :resolve_node_runtime
if errorlevel 1 (
  echo ERROR: Node not found - run install.bat first.
  echo.
  pause
  exit /b 1
)

for /f "tokens=*" %%v in ('"%NODE_EXE%" --version') do set "NODE_VERSION=%%v"
for /f "tokens=*" %%v in ('"%NPM_CMD%" --version') do set "NPM_VERSION=%%v"

echo Node.js: %NODE_VERSION%
echo npm:     %NPM_VERSION%
echo.

pushd "%CLIENT_DIR%"

if not exist "node_modules" (
  echo client\node_modules not found. Installing dependencies...
  if not exist "%RUNTIME_DIR%" mkdir "%RUNTIME_DIR%"
  if not exist "%NPM_CACHE_DIR%" mkdir "%NPM_CACHE_DIR%"

  if exist "package-lock.json" (
    call "%NPM_CMD%" ci --cache "%NPM_CACHE_DIR%" --no-audit --no-fund --legacy-peer-deps
    if errorlevel 1 (
      echo npm ci failed. Retrying with npm install...
      call "%NPM_CMD%" install --cache "%NPM_CACHE_DIR%" --no-audit --no-fund --legacy-peer-deps
    )
  ) else (
    call "%NPM_CMD%" install --cache "%NPM_CACHE_DIR%" --no-audit --no-fund --legacy-peer-deps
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
call "%NPM_CMD%" start
set "START_EXIT=%ERRORLEVEL%"

popd

if not "%START_EXIT%"=="0" (
  echo.
  echo The project exited with code %START_EXIT%.
)

pause
exit /b %START_EXIT%

:resolve_node_runtime
set "NODE_EXE="
set "NPM_CMD="

for /f "delims=" %%F in ('where node 2^>nul') do (
  if not defined NODE_EXE set "NODE_EXE=%%F"
)
for /f "delims=" %%F in ('where npm.cmd 2^>nul') do (
  if not defined NPM_CMD set "NPM_CMD=%%F"
)

if defined NODE_EXE if defined NPM_CMD (
  call "%NPM_CMD%" --version >nul 2>&1
  if not errorlevel 1 (
    exit /b 0
  )
)

if exist "%LOCAL_NODE_DIR%\node.exe" if exist "%LOCAL_NODE_DIR%\npm.cmd" (
  set "NODE_EXE=%LOCAL_NODE_DIR%\node.exe"
  set "NPM_CMD=%LOCAL_NODE_DIR%\npm.cmd"
  exit /b 0
)

exit /b 1
