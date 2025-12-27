#ifndef SHA256_H
#define SHA256_H

#include <stdint.h>  // <-- AJOUTEZ

#ifdef __cplusplus
extern "C" {
#endif

void sha256_init(void);
void sha256_hash(const uint8_t* data, uint32_t length, uint8_t hash[32]);

#ifdef __cplusplus
}
#endif

#endif // SHA256_H