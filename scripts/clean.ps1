@'
# clean.ps1 - Version simplifiée
Write-Host "Nettoyage du projet..." -ForegroundColor Yellow

# Nettoyer les dossiers de build
$items = @("build", "CMakeFiles", "cmake-build-*")

foreach ($item in $items) {
    if (Test-Path $item) {
        Remove-Item -Path $item -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  Supprimé: $item" -ForegroundColor Green
    }
}

# Nettoyer les fichiers CMake
Get-ChildItem -Path . -Include "CMakeCache.txt", "cmake_install.cmake", "Makefile", "*.cbp" -ErrorAction SilentlyContinue | 
    Remove-Item -Force

# Nettoyer les exécutables
Get-ChildItem -Path . -Include "*.exe", "*.obj", "*.o" -Recurse -ErrorAction SilentlyContinue | 
    Remove-Item -Force

Write-Host "`n✅ Projet nettoyé !" -ForegroundColor Green
'@ | Out-File -FilePath "clean_simple.ps1" -Encoding UTF8