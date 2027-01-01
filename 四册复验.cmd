@echo off
setlocal
chcp 65001 >nul
pushd "%~dp0"
if errorlevel 1 exit /b 1
echo [1/4] Logos
call ".\一键复验.cmd" --no-pause
set "FIRST=%ERRORLEVEL%"
echo [2/4] Arche and separate comparison
call ".\从存在出发\一键复验.cmd" --no-pause
set "SECOND=%ERRORLEVEL%"
echo [3/4] Eidos and separate comparison
call ".\存在的内在结构\一键复验.cmd" --no-pause
set "THIRD=%ERRORLEVEL%"
echo [4/4] Canon and all of its imported modules
call ".\少量公理与教义\一键复验.cmd" --no-pause
set "FOURTH=%ERRORLEVEL%"
popd
set "RC=0"
if not "%FIRST%"=="0" set "RC=1"
if not "%SECOND%"=="0" set "RC=1"
if not "%THIRD%"=="0" set "RC=1"
if not "%FOURTH%"=="0" set "RC=1"
if "%RC%"=="0" (echo All four checks PASSED.) else (echo Check exit codes: Logos %FIRST% / Arche %SECOND% / Eidos %THIRD% / Canon %FOURTH%.)
if /I not "%~1"=="--no-pause" pause
endlocal & exit /b %RC%
