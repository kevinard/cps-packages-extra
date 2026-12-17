# apps/desktop-file-utils

- Upstream: https://gitlab.freedesktop.org/xdg/desktop-file-utils
- Releases:
  https://www.freedesktop.org/software/desktop-file-utils/releases/
- Source: freedesktop.org's release directory.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/desktop-file-utils.html

## Build

The package owns the `desktop-database` trigger, which runs
`update-desktop-database` on `/usr/share/applications`. The script
creates that directory.

## Tests

`ninja test` runs the upstream Meson tests.
