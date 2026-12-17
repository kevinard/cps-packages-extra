# library/aquamarine

- Upstream: https://github.com/hyprwm/aquamarine
- Releases: https://github.com/hyprwm/aquamarine/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/aquamarine

## Build

`system/hwdata` provides the `hwdata.pc` that the build asks for.

## Tests

The `tests/` programs open a real DRM or Wayland backend and are not run.
