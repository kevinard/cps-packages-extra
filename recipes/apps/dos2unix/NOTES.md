# apps/dos2unix

- Upstream: https://waterlan.home.xs4all.nl/dos2unix.html
- Releases: https://sourceforge.net/projects/dos2unix/files/dos2unix/
- Source: SourceForge's download mirrors, through the full
  `/project/...` path. The short `downloads.sourceforge.net/NAME/` form
  served an HTML page while CPS sent a `Referer` header on redirects.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/dos2unix.html

## Build

The toolchain requests `devel/gettext`: the build runs `msgfmt`.

## Tests

`make check` runs the upstream suite.
