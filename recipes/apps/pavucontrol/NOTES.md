# apps/pavucontrol

- Upstream: https://gitlab.freedesktop.org/pulseaudio/pavucontrol
- Releases: https://freedesktop.org/software/pulseaudio/pavucontrol/
- Source: the release tarball from freedesktop.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/pavucontrol

## Build

Meson with gtkmm 4, libpulse, json-glib (the PulseAudio message API) and
libcanberra for audio feedback, as Arch. lynx is not in the tree, so the
plain-text README is not generated; the HTML README is installed.
`apps/glib` provides `glib-compile-resources`, which gio-2.0 names.

## Tests

`meson test` checks the HTML README with tidy.

## Workarounds

None.
