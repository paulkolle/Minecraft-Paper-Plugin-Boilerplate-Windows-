@echo off
echo === COPYING PLUGIN ===

cd /d "%~dp0"

if exist .env (
    for /f "tokens=1* delims==" %%a in ('type .env') do set "%%a=%%b"
)

if "%SERVER_PLUGINS_DIR%"=="" (
    echo [ERROR] SERVER_PLUGINS_DIR is not set in .env
    pause
    exit /b
)

REM newest jar suchen
for /f "delims=" %%f in ('dir /b /od "target\*.jar"') do set "LATEST=%%f"

echo Found: %LATEST%
copy /Y "target\%LATEST%" "%SERVER_PLUGINS_DIR%"

echo === COPY DONE ===
pause
