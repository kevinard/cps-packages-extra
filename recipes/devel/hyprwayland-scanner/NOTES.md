# devel/hyprwayland-scanner

- Upstream: https://github.com/hyprwm/hyprwayland-scanner
- Releases: https://github.com/hyprwm/hyprwayland-scanner/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hyprwayland-scanner

## Build

A build tool (aquamarine and hyprtoolkit generate their protocol code with
it), so it is a single `devel/` package with its CMake and pkg-config files.
It needs `library/pugixml`, which this group added.

## Tests

Upstream has no test suite.
