@echo off
setlocal
chcp 65001 >nul
pushd "%~dp0"
set "PYTHONUTF8=1"
set "PYTHONIOENCODING=utf-8"
set "PATH=%USERPROFILE%\.elan\bin;%USERPROFILE%\.local\bin;%PATH%"
where lake >nul 2>nul
if errorlevel 1 goto :lean_missing
where uv >nul 2>nul
if errorlevel 1 goto :python
uv run --offline --no-project --python 3.12 python -c "import sys" >nul 2>nul
if errorlevel 1 goto :python
uv run --offline --no-project --python 3.12 tools\verify.py
goto :done
:python
py -3 -c "import sys;assert sys.version_info>=(3,10)" >nul 2>nul
if errorlevel 1 goto :checkpython
py -3 tools\verify.py
goto :done
:checkpython
python -c "import sys;assert sys.version_info>=(3,10)" >nul 2>nul
if errorlevel 1 goto :python_missing
python tools\verify.py
goto :done
:lean_missing
echo Lean 4.14.0 and Lake are required. See README.md.
set "RC=2"
goto :finish
:python_missing
echo Python 3.10 or later is required. See README.md.
set "RC=3"
goto :finish
:done
set "RC=%ERRORLEVEL%"
:finish
popd
echo.
if "%RC%"=="0" (echo PASS - see verification\result.json) else (echo FAILED - read the messages above.)
if /I not "%1"=="--no-pause" pause
endlocal & exit /b %RC%
