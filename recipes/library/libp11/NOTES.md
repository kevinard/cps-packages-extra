# library/libp11

- Upstream: https://github.com/OpenSC/libp11
- Releases: https://github.com/OpenSC/libp11/releases
- Source: the release tarball on GitHub (it ships a generated `configure`).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libp11

## Build

Not in any group's list: Nextcloud requires it (`pkg_check_modules(libp11
REQUIRED)`). Installs `libp11`, the OpenSSL `pkcs11` engine where OpenSSL
still has the engine API, and the `pkcs11prov` provider, in the directories
`libcrypto.pc` names.

## Tests

`make check`. The token tests need SoftHSM, which the tree does not have;
upstream's scripts skip them when no `libsofthsm2.so` is found.
