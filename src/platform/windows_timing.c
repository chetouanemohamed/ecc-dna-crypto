#ifdef _WIN32
#include <windows.h>
#include "windows_port.h"

int windows_get_random_bytes(unsigned char* buffer, size_t size) {
    HCRYPTPROV hProv = 0;
    if (!CryptAcquireContext(&hProv, NULL, NULL, PROV_RSA_FULL, CRYPT_VERIFYCONTEXT)) {
        return 0;
    }
    
    if (!CryptGenRandom(hProv, (DWORD)size, buffer)) {
        CryptReleaseContext(hProv, 0);
        return 0;
    }
    
    CryptReleaseContext(hProv, 0);
    return 1;
}

void windows_secure_erase(void* ptr, size_t size) {
    SecureZeroMemory(ptr, size);
}
#endif