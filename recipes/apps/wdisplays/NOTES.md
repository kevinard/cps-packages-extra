# apps/wdisplays

- Upstream: https://github.com/artizirk/wdisplays
- Releases: https://github.com/artizirk/wdisplays/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/wdisplays

## Build

Meson with GTK 3 (Wayland backend) and epoxy, as Arch. `-Dkanshi=enabled`
adds saving the layout as a kanshi profile; it needs no extra library. The
GSettings schema is installed; meson skips compiling schemas under DESTDIR.

## Tests

None: wdisplays has no test suite.

## Workarounds

None.
