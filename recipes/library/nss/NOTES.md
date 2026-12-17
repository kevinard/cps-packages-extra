# library/nss

- Upstream: https://firefox-source-docs.mozilla.org/security/nss/
- Releases: https://archive.mozilla.org/pub/security/nss/releases/
- Source: Mozilla's release archive.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/nss.html#nss

## Patches

- `0001-nss-standalone-1.patch`: BLFS's patch. Generates `nss.pc` and
  `nss-config` and lets NSS build against a system NSPR instead of one in
  the source tree. Not applicable upstream. Rebased onto the released
  source after the import so it applies with `--fuzz=0`
  (docs/blfs-migration.md).

## Build

- The book's `make` options: optimized build, system NSPR, zlib and
  SQLite, `-Werror` off, 64-bit. NSS has no install target, so the script
  copies the libraries, `.chk` files, headers, `certutil`, `pk12util`,
  `nss-config` and `nss.pc` out of `dist/` by hand.
- The `mozpkix` headers are left out, as Arch does: NSS doesn't install
  the static library behind them, and Firefox and Thunderbird build their
  own copy, whose headers these would shadow.
- The book replaces `libnssckbi.so` with a link to p11-kit's trust module.
  `system/p11-kit` already ships that link, and CPS allows one owner per
  file, so the script checks the link in the toolchain and removes NSS's
  own `libnssckbi.so`.
- Two packages: `library/nss` (libraries, headers, `nss.pc`) and
  `apps/nss` (`certutil`, `pk12util`, `nss-config`).

## Tests

Not run. The book discouraged the suite because it can hang; the
development book now documents it (`cd tests && HOST=localhost
DOMSUF=localdomain ./all.sh`), but it runs for hours and starts local TLS
servers.
