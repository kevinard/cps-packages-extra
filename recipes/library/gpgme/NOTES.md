# library/gpgme

- Upstream: https://www.gnupg.org/software/gpgme/
- Releases: https://www.gnupg.org/ftp/gcrypt/gpgme/
- Source: the GnuPG project's FTP directory.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/gpgme.html#gpgme

## Build

The recipe publishes `library/gpgme` (the library, headers, `gpgme.m4`,
the Common Lisp binding and the info manual) and `devel/gpgme` (the
programs and man pages). Both need GnuPG at run time, so `devel/gpgme`
requires `apps/gnupg2`.

## Tests

`make -k check` runs the upstream suite with the tree's GnuPG.
