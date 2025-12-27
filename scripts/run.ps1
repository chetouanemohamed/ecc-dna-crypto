# run.ps1 - Build and run
Write-Host "ECC DNA Crypto - Build System" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

# Go to project root
cd ..

# Clean old build
if (Test-Path "build") {
    Write-Host "Cleaning old build..." -ForegroundColor Yellow
    Remove-Item -Path "build" -Recurse -Force
}

# Create build directory
mkdir build
cd build

# Configure with CMake
Write-Host "
Configuring with CMake..." -ForegroundColor Yellow
cmake -G "CodeBlocks - MinGW Makefiles" ..

if (0 -eq 0) {
    # Compile
    Write-Host "Compiling..." -ForegroundColor Yellow
    mingw32-make
    
    if (0 -eq 0) {
        # Run
        if (Test-Path "ecc_dna_crypto.exe") {
            Write-Host "
Running program..." -ForegroundColor Green
            Write-Host ("=" * 40) -ForegroundColor Gray
            .\ecc_dna_crypto.exe
            Write-Host ("=" * 40) -ForegroundColor Gray
        }
    } else {
        Write-Host "Compilation failed!" -ForegroundColor Red
    }
} else {
    Write-Host "CMake configuration failed!" -ForegroundColor Red
}

cd ..
