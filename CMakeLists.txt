cmake_minimum_required(VERSION 3.10)
project(ecc_dna_crypto VERSION 1.0.0 LANGUAGES C)

# Configuration
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)

# Pour Windows - Application console
if(WIN32)
    add_definitions(-D_CONSOLE -DWINDOWS_PLATFORM)
    set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -mconsole")
endif()

# Chemins d'inclusion
include_directories(src/crypto)
include_directories(src/platform)
include_directories(src)

# Sources principales
set(CRYPTO_SOURCES
    src/crypto/ecc.c
    src/crypto/sha256.c
    src/crypto/aes.c
)

# Sources plateforme Windows
set(PLATFORM_SOURCES
    src/platform/windows_timing.c
)

# Exécutable principal
add_executable(ecc_dna_crypto 
    app/main.c
    ${CRYPTO_SOURCES}
    ${PLATFORM_SOURCES}
)

# Liens pour Windows
if(WIN32)
    target_link_libraries(ecc_dna_crypto crypt32 advapi32)
    set_target_properties(ecc_dna_crypto PROPERTIES WIN32_EXECUTABLE FALSE)
endif()

# Tests
add_executable(test_ecc src/tests/test_ecc.c ${CRYPTO_SOURCES})
add_executable(test_sha256 src/tests/test_sha256.c ${CRYPTO_SOURCES})