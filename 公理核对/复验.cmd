@echo off
setlocal
chcp 65001 >nul
pushd "%~dp0"
if errorlevel 1 exit /b 1
set "PATH=%USERPROFILE%\.elan\bin;%USERPROFILE%\.local\bin;%PATH%"
set "PYTHONUTF8=1"
set "MODE="
set "QUIET="
:next
if "%~1"=="" goto run
if /I "%~1"=="--no-pause" set "QUIET=yes"
if /I "%~1"=="--quick" set "MODE=%MODE% --quick"
if /I "%~1"=="--whole" set "MODE=%MODE% --whole"
if /I "%~1"=="--rebuild-library" set "MODE=%MODE% --rebuild-library"
shift
goto next
:run
where.exe uv >nul 2>nul
if errorlevel 1 goto plain
uv run --offline --no-project --python 3.12 python -c "import sys;sys.exit(0)" >nul 2>nul
if errorlevel 1 goto plain
uv run --offline --no-project --python 3.12 python "%~dp0verify.py" %MODE%
goto done
:plain
python "%~dp0verify.py" %MODE%
:done
set "RESULT=%ERRORLEVEL%"
if "%RESULT%"=="0" echo PASS
if not "%RESULT%"=="0" echo ERROR %RESULT%
popd
if not defined QUIET pause
exit /b %RESULT%
