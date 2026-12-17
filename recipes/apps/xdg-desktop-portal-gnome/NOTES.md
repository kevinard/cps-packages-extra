# apps/xdg-desktop-portal-gnome

- Upstream: https://gitlab.gnome.org/GNOME/xdg-desktop-portal-gnome
- Releases: https://download.gnome.org/sources/xdg-desktop-portal-gnome/
- Source: GNOME's release server (the tarball includes the libgxdp
  subproject Arch fetches separately).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/xdg-desktop-portal-gnome

## Build

Upstream defaults with systemd user units, as Arch. It requires
apps/xdg-desktop-portal-gtk, which provides the portals this backend
delegates, as Arch's package does. Arch also depends on Nautilus, which
implements the file chooser portal for GNOME; Nautilus is not packaged in
this tree, so the FileChooser portal comes from xdg-desktop-portal-gtk.
Its `gnome.portal` says `UseIn=gnome`; other sessions (niri) choose
backends with a `portals.conf` of their own.

## Tests

`meson test` runs; upstream defines no tests.
