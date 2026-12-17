# library/gtkmm-4.0

- Upstream: https://gitlab.gnome.org/GNOME/gtkmm
- Releases: https://download.gnome.org/sources/gtkmm/ (4.x)
- Source: GNOME's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gtkmm-4.0

The `gtkmm-4.0` API on glibmm-2.68, cairomm-1.16 and pangomm-2.48.
`library/gtkmm3` is the GTK 3 API.

## Build

Built from the release tarball, which carries the generated sources, so
maintainer mode (mm-common) and the Doxygen reference are off. The demo
program is not built (`-D build-demos=false`; Arch does not ship it). Meson still reads the
demo's build file, which looks up `glib-compile-resources`, so `apps/glib`
is in the toolchain.

## Tests

`meson test` runs upstream's test programs on GTK's Broadway backend:
the script starts `gtk4-broadwayd` (from `apps/gtk4`) with a private runtime
directory, since the sandbox has no display. broadwayd also opens a
loopback HTTP port, so the sandbox allows inet sockets.
