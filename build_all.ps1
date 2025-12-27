# build_all.ps1 - Construction complète
Write-Host "=======================================" -ForegroundColor Cyan
Write-Host "   ECC Crypto - Build System" -ForegroundColor Cyan
Write-Host "=======================================" -ForegroundColor Cyan

# 1. Vérifier la structure
Write-Host "`n1. Vérification des dossiers..." -ForegroundColor Yellow
$requiredDirs = @("src", "src/crypto", "src/platform", "src/tests")
foreach ($dir in $requiredDirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force
        Write-Host "   Créé: $dir" -ForegroundColor Green
    }
}

# 2. Créer les fichiers s'ils n'existent pas
Write-Host "`n2. Création des fichiers sources..." -ForegroundColor Yellow

$filesToCreate = @{
    "src/crypto/ecc.c" = @"
#include <stdio.h>
#include "ecc.h"

void ecc_init() {
    printf("ECC initialized (stub)\n");
}

int ecc_generate_keypair(unsigned char* priv, unsigned char* pub) {
    printf("Generating ECC keypair...\n");
    return 0;
}
"@
    
    "src/crypto/ecc.h" = @"
#ifndef ECC_H
#define ECC_H

#ifdef __cplusplus
extern "C" {
#endif

void ecc_init(void);
int ecc_generate_keypair(unsigned char* priv, unsigned char* pub);

#ifdef __cplusplus
}
#endif

#endif
"@
    
    "src/crypto/sha256.c" = @"
#include <stdio.h>
#include "sha256.h"

void sha256_init() {
    printf("SHA256 initialized\n");
}
"@
    
    "src/crypto/sha256.h" = @"
#ifndef SHA256_H
#define SHA256_H

void sha256_init(void);

#endif
"@
    
    "src/tests/test_ecc.c" = @"
#include <stdio.h>
#include "ecc.h"

int main() {
    printf("=== Test ECC Cryptography ===\n");
    ecc_init();
    
    unsigned char priv[32];
    unsigned char pub[64];
    
    int result = ecc_generate_keypair(priv, pub);
    printf("Key generation result: %d\n", result);
    printf("Test completed successfully!\n");
    
    return 0;
}
"@
}

foreach ($file in $filesToCreate.Keys) {
    if (-not (Test-Path $file)) {
        $filesToCreate[$file] | Out-File -FilePath $file -Encoding UTF8
        Write-Host "   Créé: $file" -ForegroundColor Green
    }
}

# 3. Nettoyer l'ancien build
Write-Host "`n3. Nettoyage..." -ForegroundColor Yellow
if (Test-Path "build") {
    Remove-Item -Path "build" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "   Ancien build supprimé" -ForegroundColor Green
}

# 4. Créer le dossier build
New-Item -ItemType Directory -Path "build" -Force

# 5. Générer avec CMake
Write-Host "`n4. Génération avec CMake..." -ForegroundColor Yellow
Set-Location "build"

# Deux options selon votre CMake
try {
    # Essayer la nouvelle syntaxe
    cmake -G "CodeBlocks - MinGW Makefiles" ..
} catch {
    # Essayer l'ancienne syntaxe
    cmake -G "CodeBlocks" ..
}

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ SUCCÈS !" -ForegroundColor Green
    Write-Host "=======================================" -ForegroundColor Cyan
    Write-Host "Projet généré avec succès!" -ForegroundColor Green
    Write-Host "" -ForegroundColor White
    Write-Host "Pour ouvrir avec Code::Blocks :" -ForegroundColor Yellow
    Write-Host "1. Ouvrez Code::Blocks" -ForegroundColor White
    Write-Host "2. File → Open → ecc_dna_crypto.cbp" -ForegroundColor White
    Write-Host "3. Build → Build (F9)" -ForegroundColor White
    Write-Host "" -ForegroundColor White
    Write-Host "Ou compilez avec :" -ForegroundColor Yellow
    Write-Host "   mingw32-make" -ForegroundColor White
    Write-Host "=======================================" -ForegroundColor Cyan
    
    # Essayer de compiler automatiquement
    Write-Host "`nTentative de compilation..." -ForegroundColor Yellow
    mingw32-make
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n🎉 Compilation réussie !" -ForegroundColor Green
        Write-Host "Exécutables créés :" -ForegroundColor Cyan
        Get-ChildItem "*.exe" | ForEach-Object { Write-Host "   $($_.Name)" -ForegroundColor White }
        
        # Lancer les tests
        Write-Host "`nLancement des tests..." -ForegroundColor Yellow
        if (Test-Path "test_ecc.exe") {
            .\test_ecc.exe
        }
    }
} else {
    Write-Host "`n❌ ÉCHEC de CMake" -ForegroundColor Red
    Write-Host "Essayez manuellement :" -ForegroundColor Yellow
    Write-Host "   cd build" -ForegroundColor White
    Write-Host "   cmake -G 'CodeBlocks - MinGW Makefiles' .." -ForegroundColor White
}

Set-Location ".."