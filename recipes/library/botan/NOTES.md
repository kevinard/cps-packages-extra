# library/botan

- Upstream: https://botan.randombit.net/ (repository: https://github.com/randombit/botan)
- Releases: https://botan.randombit.net/releases/
- Source: upstream's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/botan

## Build

Configured as Arch does: bzip2, lzma, zlib, sqlite3 and Boost (for the
`botan` CLI's TLS server), `getrandom`. Publishes `library/botan`
(`libbotan-3`, headers, the `botan3` Python module and the handbook) and
`apps/botan` (the `botan` command). KeePassXC links it.

`--system-cert-bundle=/etc/pki/tls/certs/ca-bundle.crt` names the bundle
`system/ca-certificates` ships, which the toolchain requests:
`configure.py` builds the system certificate store only when the bundle is
readable at configure time, and without it `Certificate_Store_System`
throws "No system certificate store available in this build" (which
failed `tls_stream_integration`).

## Tests

`botan-test`, upstream's whole suite, with 4 threads. The recipe allows
`socket:inet`: `tls_stream_integration` runs a TLS server and client on
127.0.0.1:8082.
