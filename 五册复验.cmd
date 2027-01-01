@echo off
setlocal
chcp 65001 >nul
pushd "%~dp0"
if errorlevel 1 exit /b 1
echo [Guide] Checking the classroom examples and 48 standalone results
set "PATH=%USERPROFILE%\.elan\bin;%PATH%"
lean -DwarningAsError=true "output\pdf\导读证明.lean"
set "GUIDE=%ERRORLEVEL%"
echo [1/5] Logos
call ".\一键复验.cmd" --no-pause
set "FIRST=%ERRORLEVEL%"
echo [2/5] Arche and separate comparison
call ".\从存在出发\一键复验.cmd" --no-pause
set "SECOND=%ERRORLEVEL%"
echo [3/5] Eidos and separate comparison
call ".\存在的内在结构\一键复验.cmd" --no-pause
set "THIRD=%ERRORLEVEL%"
echo [4/5] Canon and all of its imported modules
call ".\少量公理与教义\一键复验.cmd" --no-pause
set "FOURTH=%ERRORLEVEL%"
echo [5/5] Basis with title, witness and return checks
call ".\认出基督\一键复验.cmd" --no-pause
set "FIFTH=%ERRORLEVEL%"
popd
set "RC=0"
if not "%GUIDE%"=="0" set "RC=1"
if not "%FIRST%"=="0" set "RC=1"
if not "%SECOND%"=="0" set "RC=1"
if not "%THIRD%"=="0" set "RC=1"
if not "%FOURTH%"=="0" set "RC=1"
if not "%FIFTH%"=="0" set "RC=1"
if "%RC%"=="0" (echo Guide and all five projects PASSED.) else (echo Check exit codes: Guide %GUIDE% / Logos %FIRST% / Arche %SECOND% / Eidos %THIRD% / Canon %FOURTH% / Basis %FIFTH%.)
if /I not "%~1"=="--no-pause" pause
endlocal & exit /b %RC%
