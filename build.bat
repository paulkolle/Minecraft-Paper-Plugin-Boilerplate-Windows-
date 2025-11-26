@echo off
cd /d "%~dp0"

if exist .env (
    for /f "tokens=1* delims==" %%a in ('type .env') do set "%%a=%%b"
)

if "%MAVEN_PATH%"=="" set "MAVEN_PATH=mvn"

echo === Building Minecraft Plugin ===
echo Using Maven: %MAVEN_PATH%

"%MAVEN_PATH%" clean package

echo Maven finished, continuing...

