param(
    [string]$Generator = "CodeBlocks - MinGW Makefiles",
    [switch]$Clean
)

Write-Host "ECC DNA Crypto - Build System" -ForegroundColor Cyan
Write-Host "===============================" -ForegroundColor Cyan

# Nettoyage
if ($Clean -or (Test-Path "build")) {
    Write-Host "Nettoyage de l'ancien build..." -ForegroundColor Yellow
    Remove-Item -Path "build" -Recurse -Force -ErrorAction SilentlyContinue
}

# Création du dossier build
mkdir build -Force
cd build

# Configuration CMake
Write-Host "Configuration CMake avec $Generator..." -ForegroundColor Yellow
cmake -G $Generator ..

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Erreur CMake" -ForegroundColor Red
    exit 1
}

# Compilation
Write-Host "Compilation..." -ForegroundColor Yellow
mingw32-make

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ BUILD RÉUSSI !" -ForegroundColor Green
    
    # Liste des exécutables
    $exes = Get-ChildItem "*.exe"
    Write-Host "Exécutables créés :" -ForegroundColor Cyan
    foreach ($exe in $exes) {
        Write-Host "  - $($exe.Name)" -ForegroundColor White
    }
    
    # Lancer le programme principal
    if (Test-Path "ecc_dna_crypto.exe") {
        Write-Host "`nLancement du programme..." -ForegroundColor Yellow
        .\ecc_dna_crypto.exe
    }
} else {
    Write-Host "`n❌ Erreur de compilation" -ForegroundColor Red
}

cd ..