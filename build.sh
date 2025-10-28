#!/bin/bash

echo "================================================"
echo "  Gesture Volume Control - Build Script"
echo "================================================"
echo ""

echo "[1/3] Installing dependencies..."
pip install -r requirements.txt
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install dependencies"
    exit 1
fi

echo ""
echo "[2/3] Building executable with PyInstaller..."
pyinstaller --clean GestureApp.spec
if [ $? -ne 0 ]; then
    echo "ERROR: PyInstaller build failed"
    exit 1
fi

echo ""
echo "[3/3] Build complete!"
echo ""
echo "The executable is located at: dist/GestureVolumeControl"
echo ""
