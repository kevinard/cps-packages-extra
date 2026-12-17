# devel/glm

- Upstream: https://github.com/g-truc/glm
- Releases: https://github.com/g-truc/glm/tags
- Source: GitHub's archive of the `1.0.3` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/glm.html#glm

## Build

Header-only. As the book does, the script copies `glm/` to
`/usr/include` and the documentation to `/usr/share/doc`; no build system
runs.

## Tests

Upstream's CMake suite in `test/` builds with `GLM_BUILD_TESTS=ON` (the
library and install targets off) and runs under `ctest`. It needs only
the C++ compiler, so the toolchain is `build/cmake` instead of the
book's `build/minimal`; CMake plays no part in the installed headers.
