# apps/dash

- Upstream: https://gondor.apana.org.au/~herbert/dash/ (git:
  https://git.kernel.org/pub/scm/utils/dash/dash.git)
- Releases: http://gondor.apana.org.au/~herbert/dash/files/ (plain HTTP
  only)
- Source: the BLFS conglomeration directory on ftp2.osuosl.org. Upstream
  serves its tarballs over plain HTTP only, and CPS requires HTTPS.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/dash.html

## Build

Configured with `--bindir=/bin` as the book does; the script then moves
`dash` to `/usr/bin` for the merged `/usr`. The book's optional step
that makes `dash` `/bin/sh` is not taken. `/etc/shells` is not written
here: `system/login-shells` owns it for every alternative login shell.

## Tests

None: the package has no test suite.
