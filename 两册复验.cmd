@echo off
setlocal
chcp 65001 >nul
pushd "%~dp0"
if errorlevel 1 exit /b 1
echo [1/2] Logos
call ".\一键复验.cmd" --no-pause
set "FIRST=%ERRORLEVEL%"
echo [2/2] Arche and separate comparison
call ".\从存在出发\一键复验.cmd" --no-pause
set "SECOND=%ERRORLEVEL%"
popd
set "RC=0"
if not "%FIRST%"=="0" set "RC=1"
if not "%SECOND%"=="0" set "RC=1"
if "%RC%"=="0" (echo Both checks PASSED.) else (echo Check exit codes: Logos %FIRST% / Arche %SECOND%.)
if /I not "%~1"=="--no-pause" pause
endlocal & exit /b %RC%
