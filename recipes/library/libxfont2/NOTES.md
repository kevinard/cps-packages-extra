# library/libxfont2

- Upstream: https://gitlab.freedesktop.org/xorg/lib/libxfont2
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's release archive on `xorg.freedesktop.org`.
  `https://www.x.org/pub/` redirects to plain HTTP, which CPS refuses
  (docs/blfs-migration.md).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/x7lib.html#xorg7-lib

## Build

`--disable-devel-docs`, as the book configures libXfont2.

## Tests

`make check` runs upstream's tests.

## License

`COPYING` has MIT notices (Red Hat, Oracle, the X-TrueType authors),
The Open Group's (`MIT-open-group`), XFree86's (`X11`), Digital's
(`HPND`), SuSE's, NCD's and Keith Packard's (`HPND-sell-variant`), the
University of California's four-clause BSD license (`BSD-4-Clause-UC`)
and a two-clause BSD license (`BSD-2-Clause`).
