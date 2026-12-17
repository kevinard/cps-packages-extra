# devel/intltool

- Upstream: https://launchpad.net/intltool
- Releases: https://launchpad.net/intltool/+download
- Source: Launchpad's download for the 0.51.0 release.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/intltool.html#intltool

## Build

The `sed` on `intltool-update.in` is the book's fix for a regular
expression that newer Perl warns about.

## Tests

`make check` runs the upstream suite.

## License

`intltool-update` and `intltool-merge` are GPL-2.0-only and
`intltool-extract` and `intltool.m4` GPL-2.0-or-later, all with the
Autoconf exception (Autoconf-exception-generic); `intltool-prepare` is
GPL-2.0-or-later. The installed `Makefile.in.in` carries gettext's
unrestricted-use notice, which has no SPDX identifier.
