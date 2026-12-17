# apps/rofi

- Upstream: https://github.com/davatorium/rofi
- Releases: https://github.com/davatorium/rofi/releases
- Source: the release tarball, which carries the `libgwater` and
  `libnkutils` subprojects and the generated man pages (Arch clones the
  tag and its submodules, and regenerates nothing either).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/rofi

## Build

Wayland only: `-Dxcb=disabled`. Arch builds the X11 backend as well,
which needs startup-notification, xcb-imdkit and the xcb-util libraries;
the laptop runs rofi on niri, where the Wayland backend is the one used,
so the X11 one and IMDKit (`-Dimdkit=false`, X11 only) are left out.
Arch's patch to `rofi-sensible-terminal` (look for `xfce4-terminal`
instead of `xfce4-terminal.wrapper`) is not carried: no xfce4-terminal in
the tree. The example scripts go to the `doc` facet, as Arch does.
GdkPixbuf's pkg-config file needs `system/shared-mime-info` in the toolchain.

## Tests

`meson test` runs the check-based unit tests (`-Dcheck=enabled`).
