#include <stdio.h>
#include <stdint.h>
#include "crypto/ecc.h"

int main() {
    printf("Test ECC Crypto sur Windows 10\n");
    printf("Code::Blocks 25.03\n");
    printf("Git %s\n", "2.52.0");
    printf("Python 3.14.2\n");
    
    // Test minimal
    uint8_t priv[32] = {0};
    uint8_t pub[64] = {0};
    
    printf("Génération de clés...\n");
    // ecc_generate_keypair(priv, pub);
    printf("Test réussi (simulé)\n");
    
    return 0;
}