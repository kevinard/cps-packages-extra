# library/gtkmm3

- Upstream: https://gitlab.gnome.org/GNOME/gtkmm
- Releases: https://download.gnome.org/sources/gtkmm/ (3.24)
- Source: GNOME's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gtkmm3

The `gtkmm-3.0` API on glibmm-2.4, cairomm-1.0, pangomm-1.4 and atkmm-1.6.
`library/gtkmm-4.0` is the GTK 4 API.

## Build

Built from the release tarball, which carries the generated sources, so
maintainer mode (mm-common) and the Doxygen reference are off. The demo
program is not built (`-D build-demos=false`; Arch does not ship it). Meson still reads the
demo's build file, which looks up `glib-compile-resources`, so `apps/glib`
is in the toolchain, and it generates the demo's resources whenever epoxy is
found: their PNGs go through gdk-pixbuf, which needs a MIME cache.
Toolchains run no triggers, so the script builds a private one from
`system/shared-mime-info`.

## Tests

`meson test` runs upstream's test programs on GTK's Broadway backend:
the script starts `broadwayd` (from `apps/gtk3`) with a private runtime
directory, since the sandbox has no display. broadwayd also opens a
loopback HTTP port, so the sandbox allows inet sockets.
