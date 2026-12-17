# library/libxi

- Upstream: https://gitlab.freedesktop.org/xorg/lib/libxi
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's release archive on `xorg.freedesktop.org`.
  `https://www.x.org/pub/` redirects to plain HTTP, which CPS refuses
  (docs/blfs-migration.md).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/x7lib.html#xorg7-lib

## Tests

`make check` runs, but this release has no test programs.

## License

`COPYING` has The Open Group's and Peter Hutterer's notices
(`MIT-open-group`), Hewlett-Packard's (`HPND`) and Red Hat's MIT notice.
