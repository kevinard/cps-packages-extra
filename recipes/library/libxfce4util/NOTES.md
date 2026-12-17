# library/libxfce4util

- Upstream: https://gitlab.xfce.org/xfce/libxfce4util
- Releases: https://archive.xfce.org/src/xfce/libxfce4util/
- Source: the release tarball from archive.xfce.org (configure is generated,
  so xfce4-dev-tools is not needed).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libxfce4util

## Build

Autotools with GObject introspection and Vala bindings, as Arch. gtk-doc is
not in the tree, so the reference manual is not regenerated; the HTML that
ships in the tarball is installed. `xfce4-kiosk-query` goes to `/usr/bin`
and into `apps/libxfce4util-tools`.

## Tests

None: `make check` runs no tests (kept so a future suite runs).

## Workarounds

None.
