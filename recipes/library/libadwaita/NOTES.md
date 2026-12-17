# library/libadwaita

- Upstream: https://gitlab.gnome.org/GNOME/libadwaita
- Releases: https://download.gnome.org/sources/libadwaita/
- Source: GNOME's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libadwaita

## Build

Upstream defaults with introspection and Vala; the gi-docgen reference is
off. The release tarball ships the compiled stylesheets, so sassc is not
needed, and the ministream subproject, which libadwaita links statically
by default (Arch builds ministream as its own shared library; no other
package here needs it). The recipe publishes `library/libadwaita` and
`apps/libadwaita-demos` (`adwaita-1-demo`).

## Tests

`meson test` runs the widget tests on GTK's Broadway backend: the script
starts `gtk4-broadwayd` (from `apps/gtk4`) on a private runtime directory,
since the sandbox has no Wayland or X server (Arch uses a headless
Weston). broadwayd also listens on a loopback HTTP port, so the sandbox
allows inet sockets.
GTK reads its settings through GSettings and aborts the tests when no
schemas are compiled (a trigger's job on installed systems), so the script
compiles the toolchain's schemas into a private `GSETTINGS_SCHEMA_DIR`.
