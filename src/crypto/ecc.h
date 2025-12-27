#ifndef ECC_H
#define ECC_H

#include <stdint.h>  // <-- IMPORTANT pour uint8_t

#ifdef __cplusplus
extern "C" {
#endif

void ecc_init(void);
int ecc_generate_keypair(uint8_t private_key[32], uint8_t public_key[64]);

#ifdef __cplusplus
}
#endif

#endif // ECC_H