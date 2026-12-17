# library/libxcomposite

- Upstream: https://gitlab.freedesktop.org/xorg/lib/libxcomposite
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's archive on xorg.freedesktop.org. `www.x.org/pub`
  redirects to plain HTTP, which CPS refuses (docs/blfs-migration.md).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/x7lib.html

## Build

The script sources `/etc/profile.d/xorg.sh` from
`devel/xorg-build-config` for the book's `XORG_CONFIG` options.

## Tests

`make check` runs, but the release declares no tests.

## License

`COPYING` has Keith Packard's notice (`HPND-sell-variant`) and Oracle's
MIT notice.
