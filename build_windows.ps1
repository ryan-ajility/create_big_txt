#!/usr/bin/env pwsh
# PowerShell script to build create_big_txt on Windows

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Building create_big_txt for Windows" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Rust is installed
try {
    $rustVersion = rustc --version 2>$null
    if ($rustVersion) {
        Write-Host "✓ Rust is installed: $rustVersion" -ForegroundColor Green
        Write-Host ""
    }
} catch {
    Write-Host "✗ ERROR: Rust/Cargo is not installed or not in PATH!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Rust first:" -ForegroundColor Yellow
    Write-Host "1. Go to https://www.rust-lang.org/tools/install" -ForegroundColor Yellow
    Write-Host "2. Download and run rustup-init.exe" -ForegroundColor Yellow
    Write-Host "3. Restart PowerShell and run this script again" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

# Build the project
Write-Host "Building release version..." -ForegroundColor Yellow
Write-Host ""

$buildResult = cargo build --release 2>&1
$buildSuccess = $?

if ($buildSuccess) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "BUILD SUCCESSFUL!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "The executable is located at:" -ForegroundColor Cyan
    Write-Host "  target\release\create_big_txt.exe" -ForegroundColor White
    Write-Host ""
    Write-Host "Quick test examples:" -ForegroundColor Cyan
    Write-Host "  .\target\release\create_big_txt.exe --size 1024 --output test.txt" -ForegroundColor White
    Write-Host "  .\target\release\create_big_txt.exe --help" -ForegroundColor White
    Write-Host ""
    
    # Ask if user wants to run a test
    $response = Read-Host "Would you like to create a test file now? (y/n)"
    if ($response -eq 'y' -or $response -eq 'Y') {
        Write-Host ""
        Write-Host "Creating a 1KB test file..." -ForegroundColor Yellow
        & .\target\release\create_big_txt.exe --size 1024 --output test_1kb.txt
        if (Test-Path "test_1kb.txt") {
            $fileInfo = Get-Item "test_1kb.txt"
            Write-Host ""
            Write-Host "✓ Test file created successfully!" -ForegroundColor Green
            Write-Host "  File: test_1kb.txt" -ForegroundColor White
            Write-Host "  Size: $($fileInfo.Length) bytes" -ForegroundColor White
        }
    }
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "BUILD FAILED!" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Error output:" -ForegroundColor Yellow
    Write-Host $buildResult
    Write-Host ""
    Write-Host "Please check the error messages above." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
