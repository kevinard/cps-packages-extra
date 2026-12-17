# library/libxt

- Upstream: https://gitlab.freedesktop.org/xorg/lib/libxt
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's release archive on `xorg.freedesktop.org`.
  `https://www.x.org/pub/` redirects to plain HTTP, which CPS refuses
  (docs/blfs-migration.md).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/x7lib.html#xorg7-lib

## Build

- `--with-appdefaultdir=/etc/X11/app-defaults`, as the book configures
  libXt.
- The toolchain requests GLib (`library/glib`, `apps/glib`), a build
  requirement canopa-linux recorded; upstream's unit tests are built
  with it.

## Tests

`make check` runs upstream's tests.

## License

`COPYING` has Thomas Dickey's and Oracle's MIT notices, Keith
Packard's (`HPND-sell-variant`), Digital's (`HPND`), The Open Group's
(`MIT-open-group`) and the X Consortium's (`X11`).
