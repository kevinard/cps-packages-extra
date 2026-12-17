# library/gpgmepp

- Upstream: https://www.gnupg.org/software/gpgme/
- Releases: https://www.gnupg.org/ftp/gcrypt/gpgmepp/
- Source: the GnuPG project's FTP directory.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/gpgmepp.html#gpgmepp

The book's checksum for gpgmepp 2.2.0 repeats gpgme's MD5 sum, so the
tarball was verified by its OpenPGP signature instead
(`docs/blfs-migration.md`).

## Tests

`ctest` runs the upstream suite (`BUILD_TESTING=ON`).
