Write-Host "=======================================" -ForegroundColor Cyan
Write-Host "   ECC DNA Crypto - Cleanup" -ForegroundColor Cyan
Write-Host "=======================================" -ForegroundColor Cyan

# Aller à la racine du projet
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

Write-Host "Recherche des fichiers à nettoyer..." -ForegroundColor Yellow

# Liste des éléments à supprimer
$itemsToDelete = @(
    # Dossiers CMake
    "build",
    "CMakeFiles",
    "cmake-build-debug",
    "cmake-build-release",
    
    # Fichiers CMake
    "CMakeCache.txt",
    "cmake_install.cmake",
    "Makefile",
    "compile_commands.json",
    
    # Fichiers de compilation
    "*.sln",
    "*.vcxproj*",
    "*.cbp",
    "*.layout",
    "*.depend",
    
    # Exécutables et objets
    "*.exe",
    "*.obj",
    "*.o",
    "*.a",
    "*.lib",
    "*.dll",
    "*.so",
    "*.pdb",
    "*.ilk",
    "*.exp",
    "*.manifest"
)

$deletedCount = 0

foreach ($pattern in $itemsToDelete) {
    # Pour les dossiers
    if ($pattern -notmatch "\*") {
        if (Test-Path $pattern) {
            Remove-Item -Path $pattern -Recurse -Force -ErrorAction SilentlyContinue
            Write-Host "  ✓ Dossier: $pattern" -ForegroundColor Green
            $deletedCount++
        }
    } 
    # Pour les fichiers avec wildcards
    else {
        Get-ChildItem -Path . -Include $pattern -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
            Remove-Item -Path $_.FullName -Force -ErrorAction SilentlyContinue
            Write-Host "  ✓ Fichier: $($_.Name)" -ForegroundColor Green
            $deletedCount++
        }
    }
}

# Nettoyer les dossiers bin et obj
$binDirs = Get-ChildItem -Path . -Directory -Filter "bin" -Recurse -ErrorAction SilentlyContinue
$objDirs = Get-ChildItem -Path . -Directory -Filter "obj" -Recurse -ErrorAction SilentlyContinue

foreach ($dir in ($binDirs + $objDirs)) {
    Remove-Item -Path $dir.FullName -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "  ✓ Dossier: $($dir.FullName)" -ForegroundColor Green
    $deletedCount++
}

if ($deletedCount -eq 0) {
    Write-Host "`n✅ Rien à nettoyer - projet déjà propre !" -ForegroundColor Green
} else {
    Write-Host "`n✅ Nettoyage terminé !" -ForegroundColor Green
    Write-Host "   $deletedCount éléments supprimés" -ForegroundColor Cyan
}

Write-Host "`nPour recompiler : .\scripts\run.ps1" -ForegroundColor Yellow
"