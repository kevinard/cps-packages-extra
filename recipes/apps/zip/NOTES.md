# apps/zip

- Upstream: https://infozip.sourceforge.net/Zip.html
- Releases: https://sourceforge.net/projects/infozip/files/
- Source: SourceForge's download mirrors, through the full
  `/project/...` path. The short `downloads.sourceforge.net/NAME/` form
  served an HTML page while CPS sent a `Referer` header on redirects.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/zip.html

## Build

Built with `make -f unix/Makefile generic CC='gcc -std=gnu89'`, from
canopa-linux's recorded commands. The install overrides `prefix` and
`MANDIR` because the makefile has no `DESTDIR`.

## Tests

None: the package has no test suite.
