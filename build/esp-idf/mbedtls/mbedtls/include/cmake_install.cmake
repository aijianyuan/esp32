# Install script for directory: D:/code/esp/esp-idf/components/mbedtls/mbedtls/include

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "C:/Program Files (x86)/05_WiFi_UDP")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "TRUE")
endif()

# Set path to fallback-tool for dependency-resolution.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "D:/code/esp/tool/tools/xtensa-esp-elf/esp-14.2.0_20241119/xtensa-esp-elf/bin/xtensa-esp32s3-elf-objdump.exe")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/mbedtls" TYPE FILE PERMISSIONS OWNER_READ OWNER_WRITE GROUP_READ WORLD_READ FILES
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/aes.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/aria.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/asn1.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/asn1write.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/base64.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/bignum.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/block_cipher.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/build_info.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/camellia.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ccm.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/chacha20.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/chachapoly.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/check_config.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/cipher.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/cmac.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/compat-2.x.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/config_adjust_legacy_crypto.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/config_adjust_legacy_from_psa.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/config_adjust_psa_from_legacy.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/config_adjust_psa_superset_legacy.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/config_adjust_ssl.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/config_adjust_x509.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/config_psa.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/constant_time.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ctr_drbg.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/debug.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/des.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/dhm.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ecdh.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ecdsa.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ecjpake.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ecp.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/entropy.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/error.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/gcm.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/hkdf.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/hmac_drbg.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/lms.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/mbedtls_config.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/md.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/md5.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/memory_buffer_alloc.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/net_sockets.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/nist_kw.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/oid.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/pem.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/pk.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/pkcs12.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/pkcs5.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/pkcs7.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/platform.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/platform_time.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/platform_util.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/poly1305.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/private_access.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/psa_util.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ripemd160.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/rsa.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/sha1.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/sha256.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/sha3.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/sha512.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ssl.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ssl_cache.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ssl_ciphersuites.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ssl_cookie.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/ssl_ticket.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/threading.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/timing.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/version.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/x509.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/x509_crl.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/x509_crt.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/mbedtls/x509_csr.h"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/psa" TYPE FILE PERMISSIONS OWNER_READ OWNER_WRITE GROUP_READ WORLD_READ FILES
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/build_info.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_adjust_auto_enabled.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_adjust_config_dependencies.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_adjust_config_key_pair_types.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_adjust_config_synonyms.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_builtin_composites.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_builtin_key_derivation.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_builtin_primitives.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_compat.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_config.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_driver_common.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_driver_contexts_composites.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_driver_contexts_key_derivation.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_driver_contexts_primitives.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_extra.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_legacy.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_platform.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_se_driver.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_sizes.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_struct.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_types.h"
    "D:/code/esp/esp-idf/components/mbedtls/mbedtls/include/psa/crypto_values.h"
    )
endif()

