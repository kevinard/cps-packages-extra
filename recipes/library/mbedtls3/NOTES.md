# library/mbedtls3

- Upstream: https://www.trustedfirmware.org/projects/mbed-tls/ (repository: https://github.com/Mbed-TLS/mbedtls)
- Releases: https://github.com/Mbed-TLS/mbedtls/releases (the 3.6 LTS branch)
- Source: the GitHub release tarball, which includes the `framework`
  submodule.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/mbedtls3

## Build

Arch's `config.py` settings (`MBEDTLS_HAVE_SSE2`, `MBEDTLS_THREADING_C`,
`MBEDTLS_THREADING_PTHREAD`), shared libraries only. librist needs the 3.x
API, which 4.x dropped.

Unlike Arch, which also packages Mbed TLS 4, the libraries and headers go
in the default places (`/usr/lib`, `/usr/include/mbedtls`): the tree has no
other Mbed TLS. A future `library/mbedtls` 4 would have to move this one
aside as Arch does (`include/mbedtls3`, `lib/mbedtls3`).

`make install` still installs `libeverest.a` and `libp256m.a`, the
helper archives a static `libmbedcrypto.a` links in; with no static
libraries built they are unused, and the script deletes them.

`-DENABLE_PROGRAMS=OFF`: the sample programs Arch installs as
`mbedtls3_*` are demos and test helpers, not tools.

## Tests

`ctest` runs every `test_suite_*` program. Nothing is skipped.

The suites run one at a time. The PSA suites keep persistent keys as
`*.psa_its` files in the shared working directory `build/tests`, and the
two `psa_crypto_storage_format` suites save the same key IDs, so in
parallel they overwrote and deleted each other's keys
(`PSA_ERROR_ALREADY_EXISTS`, `DOES_NOT_EXIST`, `DATA_INVALID`).
