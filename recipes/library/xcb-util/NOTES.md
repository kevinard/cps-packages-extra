# library/xcb-util

- Upstream: https://xcb.freedesktop.org/ and
  https://gitlab.freedesktop.org/xorg/lib/libxcb-util
- Releases: https://xcb.freedesktop.org/dist/
- Source: xcb.freedesktop.org, XCB's release directory. The host once
  timed out, and an x.org fallback URL was added; it was removed again
  under the rule that recipes download from upstream's official location
  (revision 0.4.1-2).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/xcb-util.html#xcb-util

## Build

`configure` takes `$XORG_CONFIG` from `/etc/profile.d/xorg.sh`, which
`devel/xorg-build-config` provides.

## Tests

`make check` runs, but upstream declares no executable tests.

## License

`COPYING` and the source headers are the X11 license (MIT with the
no-advertising clause). Fedora labels the xcb-util family
X11-distribute-modifications-variant, but these texts lack that
variant's "distribute with modifications" grant.
