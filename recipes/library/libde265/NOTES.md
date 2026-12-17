# library/libde265

- Upstream: https://github.com/strukturag/libde265
- Releases: https://github.com/strukturag/libde265/releases
- Source: the release tarball on GitHub.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libde265

## Build

CMake defaults with `ENABLE_SDL=OFF`, so `dec265` builds without its SDL
display (SDL2 is not published yet). Arch builds from git with
`ENABLE_ENCODER=ON`; the release tarball has no `enc265/`, and the
experimental encoder is not used by libheif or FFmpeg, so it is left out.
The recipe publishes `library/libde265` and `apps/libde265-tools`
(`dec265`).

## Tests

None: the project has no test suite.
