# library/ddcutil

- Upstream: https://www.ddcutil.com/
- Releases: https://github.com/rockowitz/ddcutil/releases
- Source: GitHub tag archive (the release tarball links point back to it).
- Book: not in BLFS.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ddcutil

## Build

`autogen.sh` (the tag archive has no generated `configure`, hence
`build/autotools`) then Arch's configure (all optional features on: udev, USB,
systemd, D-Bus, DRM, X11). Two packages: `library/ddcutil` (libddcutil and
its headers, pkg-config and CMake files) and
`apps/ddcutil` (the CLI, man page, `i2c-dev` modules-load.d entry, the
`uaccess` udev rule for monitor I2C buses, and the sample rules and configs
under `/usr/share/ddcutil/data`).

## Tests

None upstream.
