@echo off
setlocal EnableExtensions

set "ROOT_DIR=%~dp0"
set "CLIENT_DIR=%ROOT_DIR%client"
set "RUNTIME_DIR=%ROOT_DIR%.runtime"
set "LOCAL_NODE_DIR=%RUNTIME_DIR%\node"
set "NODE_ZIP_PATH=%RUNTIME_DIR%\node-lts-win-x64.zip"
set "NPM_CACHE_DIR=%RUNTIME_DIR%\npm-cache"

set "NODE_EXE="
set "NPM_CMD="

echo.
echo ===============================================
echo   SCHOOL MANAGEMENT SYSTEM - INSTALLER
echo ===============================================
echo.
echo This script will:
echo 1) Install Node.js + npm if missing
echo 2) Install project dependencies
echo.

call :find_node_runtime
if errorlevel 1 (
  echo Node.js was not found. Installing a local Node.js runtime...
  call :install_local_node_runtime
  if errorlevel 1 (
    echo.
    echo ERROR: Failed to install Node.js runtime.
    echo Please check internet connectivity and try again.
    echo.
    pause
    exit /b 1
  )

  call :find_node_runtime
  if errorlevel 1 (
    echo.
    echo ERROR: Node.js install finished but runtime was not detected.
    echo.
    pause
    exit /b 1
  )
)

for /f "tokens=*" %%v in ('"%NODE_EXE%" --version') do set "NODE_VERSION=%%v"
for /f "tokens=*" %%v in ('"%NPM_CMD%" --version') do set "NPM_VERSION=%%v"

echo Node.js: %NODE_VERSION%
echo npm:     %NPM_VERSION%
echo.

call :install_dependencies "%ROOT_DIR%" "root project"
if errorlevel 1 (
  echo.
  echo WARNING: Could not install root project dependencies.
  echo Continuing with client dependency setup...
  echo.
)

call :install_dependencies "%CLIENT_DIR%" "client project"
if errorlevel 1 (
  echo.
  echo ERROR: Failed to install dependencies in the client project.
  echo.
  pause
  exit /b 1
)

echo.
echo DONE! - proceed with run_project.bat next.
echo.
pause
exit /b 0

:find_node_runtime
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

:install_local_node_runtime
if not exist "%RUNTIME_DIR%" mkdir "%RUNTIME_DIR%"

echo Downloading latest Node.js LTS (Windows x64 ZIP)...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop';" ^
  "$ProgressPreference='SilentlyContinue';" ^
  "$index = Invoke-RestMethod -Uri 'https://nodejs.org/dist/index.json';" ^
  "$lts = $index | Where-Object { $_.lts -and $_.files -contains 'win-x64-zip' } | Select-Object -First 1;" ^
  "if (-not $lts) { throw 'No LTS Windows x64 ZIP build found.' };" ^
  "$url = 'https://nodejs.org/dist/' + $lts.version + '/node-' + $lts.version + '-win-x64.zip';" ^
  "Write-Host ('Downloading ' + $url);" ^
  "Invoke-WebRequest -Uri $url -OutFile '%NODE_ZIP_PATH%';"
if errorlevel 1 exit /b 1

echo Extracting Node.js runtime...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop';" ^
  "$runtime = '%RUNTIME_DIR%';" ^
  "$zip = '%NODE_ZIP_PATH%';" ^
  "$target = '%LOCAL_NODE_DIR%';" ^
  "Get-ChildItem -LiteralPath $runtime -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -like 'node-v*-win-x64' } | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue;" ^
  "if (Test-Path $target) { Remove-Item -LiteralPath $target -Recurse -Force };" ^
  "Expand-Archive -LiteralPath $zip -DestinationPath $runtime -Force;" ^
  "$folder = Get-ChildItem -LiteralPath $runtime -Directory | Where-Object { $_.Name -like 'node-v*-win-x64' } | Sort-Object Name -Descending | Select-Object -First 1;" ^
  "if (-not $folder) { throw 'Extracted Node.js folder not found.' };" ^
  "Rename-Item -LiteralPath $folder.FullName -NewName 'node';"
if errorlevel 1 exit /b 1

if exist "%NODE_ZIP_PATH%" del /f /q "%NODE_ZIP_PATH%" >nul 2>&1
exit /b 0

:install_dependencies
set "TARGET_DIR=%~1"
set "TARGET_NAME=%~2"

if not exist "%TARGET_DIR%\package.json" (
  echo Skipping %TARGET_NAME%: package.json not found.
  exit /b 0
)

echo Installing dependencies in %TARGET_NAME%...
if not exist "%RUNTIME_DIR%" mkdir "%RUNTIME_DIR%"
if not exist "%NPM_CACHE_DIR%" mkdir "%NPM_CACHE_DIR%"

pushd "%TARGET_DIR%"

if exist "package-lock.json" (
  call "%NPM_CMD%" ci --cache "%NPM_CACHE_DIR%" --no-audit --no-fund --legacy-peer-deps
  if errorlevel 1 (
    echo npm ci failed in %TARGET_NAME%. Retrying with npm install...
    call "%NPM_CMD%" install --cache "%NPM_CACHE_DIR%" --no-audit --no-fund --legacy-peer-deps
  )
) else (
  call "%NPM_CMD%" install --cache "%NPM_CACHE_DIR%" --no-audit --no-fund --legacy-peer-deps
)

set "INSTALL_EXIT=%ERRORLEVEL%"
popd
exit /b %INSTALL_EXIT%
