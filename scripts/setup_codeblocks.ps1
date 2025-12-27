# Script pour configurer Code::Blocks
Write-Host "Configuration du projet ECC Crypto pour Code::Blocks" -ForegroundColor Green

# Vérifier les outils
Write-Host "Vérification des outils..." -ForegroundColor Yellow
Write-Host "Windows 10: $(Get-WmiObject -Class Win32_OperatingSystem).Caption"
Write-Host "Git: $(git --version 2>&1)"
Write-Host "Python: $(python --version 2>&1)"

# Créer le projet Code::Blocks
$cbpContent = @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<CodeBlocks_project_file>
    <FileVersion major="1" minor="6"/>
    <Project>
        <Option title="ECC DNA Crypto"/>
        <Option compiler="gcc"/>
        <Build>
            <Target title="Debug">
                <Option output="bin/Debug/ecc_dna_crypto"/>
                <Option type="1"/>
                <Compiler>
                    <Add option="-g"/>
                    <Add option="-DWINDOWS_PLATFORM"/>
                </Compiler>
            </Target>
        </Build>
        <Unit filename="src/crypto/ecc.c"/>
        <Unit filename="src/crypto/ecc.h"/>
        <Unit filename="src/tests/test_ecc.c"/>
    </Project>
</CodeBlocks_project_file>
"@

$cbpContent 
Write-Host "Fichier .cbp créé" -ForegroundColor Green

# .gitignore pour Windows
$gitignore = @"
# Code::Blocks
*.cbp
*.layout
*.depend

# Exécutables
*.exe
*.dll
*.so
*.dylib

# Fichiers temporaires
*.o
*.obj
*.a
*.lib

# Build
build/
bin/
obj/

# IDE
.vscode/
.idea/
*.swp
*.swo
"@

$gitignore 

Write-Host "Configuration terminée!" -ForegroundColor Green
Write-Host "Ouvrez ecc_dna_crypto.cbp avec Code::Blocks" -ForegroundColor Cyan