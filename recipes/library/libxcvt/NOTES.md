# library/libxcvt

- Upstream: https://gitlab.freedesktop.org/xorg/lib/libxcvt
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's release archive on `xorg.freedesktop.org`.
  `https://www.x.org/pub/` redirects to plain HTTP, which CPS refuses
  (docs/blfs-migration.md).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/libxcvt.html#libxcvt

## Build

Two packages: `library/libxcvt` (library, headers, `.pc` file) and
`apps/libxcvt-tools` (the `cvt` program and its manual page).

## Tests

`ninja test` runs, but this release has no test programs.

## License

`COPYING` has Luc Verhaegen's and Red Hat's MIT notices and the
Compaq/HP/Intel/Red Hat notice (`HPND-sell-variant`). `cvt.c` is MIT
only, so `apps/libxcvt-tools` is `MIT`.
