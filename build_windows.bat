@echo off
echo ========================================
echo Building create_big_txt for Windows
echo ========================================
echo.

REM Check if Rust is installed
where cargo >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Rust/Cargo is not installed or not in PATH!
    echo.
    echo Please install Rust first:
    echo 1. Go to https://www.rust-lang.org/tools/install
    echo 2. Download and run rustup-init.exe
    echo 3. Restart this batch file after installation
    echo.
    pause
    exit /b 1
)

echo Rust is installed. Building project...
echo.

REM Build the release version
cargo build --release

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo The executable is located at:
    echo   target\release\create_big_txt.exe
    echo.
    echo To test it, try:
    echo   target\release\create_big_txt.exe --size 1024 --output test.txt
    echo.
    echo To see all options:
    echo   target\release\create_big_txt.exe --help
    echo.
) else (
    echo.
    echo ========================================
    echo BUILD FAILED!
    echo ========================================
    echo Please check the error messages above.
    echo.
)

pause
