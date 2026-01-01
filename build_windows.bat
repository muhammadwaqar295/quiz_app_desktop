@echo off
REM Build script for Windows Desktop Flutter App
REM This script builds the quiz app for Windows desktop

echo.
echo ========================================
echo QuizMaster - Windows Desktop Build
echo ========================================
echo.

REM Set CMake generator for Visual Studio 2026
set CMAKE_GENERATOR=Visual Studio 18 2025

REM Clean previous builds
echo Cleaning previous builds...
flutter clean
echo Dart tool cleaned.

REM Get dependencies
echo.
echo Fetching dependencies...
flutter pub get

REM Build the Windows application
echo.
echo Building Windows desktop application...
echo This may take several minutes on first build...
echo.

flutter build windows --release

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Build completed successfully!
    echo ========================================
    echo.
    echo The Windows app is ready in: build\windows\runner\Release
    echo To run the app: flutter run -d windows
    echo.
) else (
    echo.
    echo ========================================
    echo Build failed. Check errors above.
    echo ========================================
    echo.
)

pause
