#ifndef WINDOWS_PORT_H
#define WINDOWS_PORT_H

#ifdef _WIN32
    #include <windows.h>
    #include <wincrypt.h>
    
    #define SECURE_MEMORY
    
    // Fonctions Windows spécifiques
    int windows_get_random_bytes(unsigned char* buffer, size_t size);
    void windows_secure_erase(void* ptr, size_t size);
    
#endif

#endif // WINDOWS_PORT_H