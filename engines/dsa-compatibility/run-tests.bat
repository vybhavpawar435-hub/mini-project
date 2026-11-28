@echo off
echo ========================================================
echo   HEMOSYNC - ENGINE 02: DSA UNIT TEST RUNNER
echo ========================================================
echo Compiling test suite...
g++ -std=c++17 -Iinclude ..\..\tests\test_dsa_engine.cpp src\compatibility.cpp -o ..\..\tests\test_dsa_engine.exe
if %ERRORLEVEL% equ 0 (
    echo Compilation successful! Running unit tests...
    echo.
    ..\..\tests\test_dsa_engine.exe
) else (
    echo [ERROR] Test compilation failed. Please ensure MinGW g++ is in your PATH.
)
echo.
pause
