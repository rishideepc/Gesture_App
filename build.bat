@echo off
echo ================================================
echo   Gesture Volume Control - Build Script
echo ================================================
echo.

echo [1/3] Installing dependencies...
pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo [2/3] Building executable with PyInstaller...
pyinstaller --clean GestureApp.spec
if errorlevel 1 (
    echo ERROR: PyInstaller build failed
    pause
    exit /b 1
)

echo.
echo [3/3] Build complete!
echo.
echo The executable is located at: dist\GestureVolumeControl.exe
echo.
pause
