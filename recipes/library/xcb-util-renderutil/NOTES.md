# library/xcb-util-renderutil

- Upstream: https://xcb.freedesktop.org/ and
  https://gitlab.freedesktop.org/xorg/lib/libxcb-render-util
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's archive on xorg.freedesktop.org, since
  `https://www.x.org/pub/` redirects to plain HTTP (see
  `docs/blfs-migration.md`).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/xcb-utilities.html#xcb-utilities

## Build

`configure` takes `$XORG_CONFIG` from `/etc/profile.d/xorg.sh`, which
`devel/xorg-build-config` provides.

## Tests

`make check` runs, but upstream declares no executable tests.

## License

`COPYING` and the source headers are the X11 license (MIT with the
no-advertising clause). Fedora labels the xcb-util family
X11-distribute-modifications-variant, but these texts lack that
variant's "distribute with modifications" grant. `renderutil/util.c`
(Keith Packard) is HPND-sell-variant.
