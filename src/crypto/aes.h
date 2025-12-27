#ifndef AES_H
#define AES_H

#ifdef __cplusplus
extern "C" {
#endif

void aes_init(void);
void aes_encrypt(const unsigned char* key, const unsigned char* input, unsigned char* output);
void aes_decrypt(const unsigned char* key, const unsigned char* input, unsigned char* output);

#ifdef __cplusplus
}
#endif

#endif