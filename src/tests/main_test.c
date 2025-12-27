#include <stdio.h>
#include <stdlib.h>
#include "crypto/ecc.h"
#include "crypto/sha256.h"
#include "crypto/aes.h"

// Fonction main() OBLIGATOIRE pour application console
int main(int argc, char* argv[]) {
    printf("================================\n");
    printf("   ECC DNA Crypto - Windows 10\n");
    printf("================================\n\n");
    
    printf("Initialisation des modules...\n");
    ecc_init();
    sha256_init();
    aes_init();
    
    printf("\n✅ Tous les modules sont opérationnels\n");
    printf("\nAppuyez sur Entrée pour quitter...");
    getchar();
    
    return 0;
}