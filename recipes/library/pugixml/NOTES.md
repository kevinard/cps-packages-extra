# library/pugixml

- Upstream: https://pugixml.org/ (repository: https://github.com/zeux/pugixml)
- Releases: https://github.com/zeux/pugixml/releases
- Source: GitHub's archive of the `v1.16` tag. The release tarball
  leaves out `tests/`, so the test suite could not be built from it.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/pugixml

## Build

Shared library (`BUILD_SHARED_LIBS=ON`). Not in any group's list:
`devel/hyprwayland-scanner` requires it.

## Tests

`PUGIXML_BUILD_TESTS=ON`, run with ctest. They need the tag archive (see
Source).
