@echo off
:: Force UTF-8 encoding to prevent crashes
chcp 65001 >nul 2>&1 || chcp 936 >nul

setlocal enabledelayedexpansion

:: Get project directory
set "PROJECT_DIR=%~dp0"
cd /d "%PROJECT_DIR%"

echo ==============================================
echo      Online Exam System - Startup Script
echo ==============================================
echo.
echo [INFO] Project Directory: %PROJECT_DIR%
echo.

:: Step 1: Check Java
echo [1/3] Checking Java environment...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Java not found!
    echo Please set JAVA_HOME and add bin to PATH.
    pause
    exit /b 1
)
echo [OK] Java environment is ready.
echo.

:: Step 2: Check Maven
echo [2/3] Checking Maven environment...
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Maven not found!
    echo Please set MAVEN_HOME and add bin to PATH.
    pause
    exit /b 1
)
echo [OK] Maven environment is ready.
echo.

:: Step 3: Start Tomcat Server
echo [3/3] Starting Tomcat server...
echo ----------------------------------------------
echo  IMPORTANT: The window will keep running.
echo  Do NOT close this window until you see:
echo  "INFO: Server startup in [xxxx] ms"
echo ----------------------------------------------
echo.

:: Set Maven options to force UTF-8
set MAVEN_OPTS=-Dfile.encoding=UTF-8 -Xmx512m

:: Run Maven with debug mode
mvn tomcat7:run-war -X -e

echo.
echo ==============================================
echo  Server process finished or crashed.
echo  Check the logs above for errors.
echo ==============================================
pause