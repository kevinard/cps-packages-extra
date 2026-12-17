# apps/wayfire-plugins-extra

- Upstream: https://github.com/WayfireWM/wayfire-plugins-extra
- Releases: https://github.com/WayfireWM/wayfire-plugins-extra/releases
- Source: the project's GitHub release asset.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/wayfire-plugins-extra.html

## Build

canopa-linux built this through a VM build helper and applied
`glib-main-loop-borrowed-reference.patch`, which existed only in its
VM. The recipe uses plain Meson commands and builds without that patch
(`docs/blfs-migration.md`).

The `autorotate-iio` and `glib-main-loop` plugins are built only when
`giomm-2.4` (`library/glibmm`) is found, so the script checks that they
were installed. The translations are compiled with `msgfmt`, so the
toolchain requests `devel/gettext`. The optional `wayfire_shadows`,
`focus_request`, `pixdecor` and `filters` subprojects are off (their
wraps download from git).

## Tests

None: the release declares no Meson tests.
