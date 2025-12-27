# test_all.ps1 - Test complet de tous les exÃ©cutables
Write-Host "=======================================" -ForegroundColor Cyan
Write-Host "   ECC DNA Crypto - Full Test Suite" -ForegroundColor Cyan
Write-Host "=======================================" -ForegroundColor Cyan

cd ..

if (-not (Test-Path "build")) {
    Write-Host "âŒ Dossier 'build' non trouvÃ©" -ForegroundColor Red
    Write-Host "ExÃ©cutez d'abord: .\scripts\build.ps1" -ForegroundColor Yellow
    exit 1
}

cd build

$tests = @(
    @{Name="Programme Principal"; File="ecc_dna_crypto.exe"},
    @{Name="Tests ECC"; File="test_ecc.exe"},
    @{Name="Tests SHA256"; File="test_sha256.exe"}
)

$successCount = 0
$totalCount = $tests.Count

foreach ($test in $tests) {
    Write-Host "`n[$($successCount+1)/$totalCount] $($test.Name)..." -ForegroundColor Yellow
    
    if (Test-Path $test.File) {
        Write-Host "  ExÃ©cution: $($test.File)" -ForegroundColor Gray
        Write-Host ("  " + "-"*40) -ForegroundColor DarkGray
        
        try {
            & ".\$($test.File)"
            Write-Host "  âœ… SuccÃ¨s" -ForegroundColor Green
            $successCount++
        } catch {
            Write-Host "  âŒ Erreur d'exÃ©cution" -ForegroundColor Red
        }
        
        Write-Host ("  " + "-"*40) -ForegroundColor DarkGray
    } else {
        Write-Host "  âš ï¸  Fichier non trouvÃ©: $($test.File)" -ForegroundColor Yellow
    }
}

Write-Host "`n" + ("="*50) -ForegroundColor Cyan
Write-Host "RÃ‰SULTATS FINAUX : $successCount/$totalCount tests rÃ©ussis" -ForegroundColor $(if ($successCount -eq $totalCount) { "Green" } else { "Yellow" })

if ($successCount -eq $totalCount) {
    Write-Host "ðŸŽ‰ TOUT FONCTIONNE PARFAITEMENT !" -ForegroundColor Green
    Write-Host "Votre projet ECC Crypto est opÃ©rationnel." -ForegroundColor Cyan
} else {
    Write-Host "Certains tests ont Ã©chouÃ©." -ForegroundColor Red
}

cd ..
