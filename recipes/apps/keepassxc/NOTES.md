# apps/keepassxc

- Upstream: https://keepassxc.org/ (repository: https://github.com/keepassxreboot/keepassxc)
- Releases: https://github.com/keepassxreboot/keepassxc/releases
- Source: the `-src` release tarball on GitHub.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/keepassxc

## Build

Arch's options (`KPXC_FEATURE_UPDATES=OFF`), plus `KPXC_FEATURE_DOCS=OFF`:
the user guide and the man pages need asciidoctor, which the tree does not
have. The bundled zxcvbn is used (no system copy exists). Hardware keys use
`library/pcsclite` (the sys group's) and libusb.

## Tests

ctest runs the unit tests offscreen. The GUI tests (`WITH_GUI_TESTS`, on in
Arch under Xvfb) are off: the tree has no Xvfb.

Blacklisted (QtTest still runs them, and ignores their failures), through a
`BLACKLIST` file next to the test binaries:

- `TestCli::testClip` runs `xclip`, which is not in the tree, and needs an X
  server. Its own skip looks for an older error message ("Unable to start
  program"), so it fails instead of skipping.
- `TestPasskeys::testLoadingECPrivateKeyFromPem` and `testGet` compare ECDSA
  signatures with fixed values, which assumes deterministic (RFC 6979)
  nonces. Botan 3.14 signs with random nonces unless deterministic
  signatures are requested (its news, GH #5489), so the values differ
  while staying valid.
