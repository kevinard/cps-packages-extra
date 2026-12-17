# library/libxtst

- Upstream: https://gitlab.freedesktop.org/xorg/lib/libxtst
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's release archive on `xorg.freedesktop.org`.
  `https://www.x.org/pub/` redirects to plain HTTP, which CPS refuses
  (docs/blfs-migration.md).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/x7lib.html#xorg7-lib

## Tests

`make check` runs, but this release has no test programs.

## License

`COPYING` has The Open Group/UniSoft notice (`MIT-open-group`), NCD's
and Red Hat's (`HPND-sell-variant`), the X Consortium's (`X11`), and
UniSoft's and NCD's documentation notices (`HPND-doc`, `HPND-doc-sell`)
for the installed specifications.
