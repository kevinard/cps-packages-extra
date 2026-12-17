# library/msgpack-c

- Upstream: https://github.com/msgpack/msgpack-c (the `c_master` branch)
- Releases: https://github.com/msgpack/msgpack-c/releases (`c-X.Y.Z` tags)
- Source: GitHub's archive of the `c-7.0.2` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/msgpack-c

## Build

CMake with Arch's options: shared library only, no examples. Doxygen is
not in the tree, so the API documentation is not built.

## Tests

`ctest` runs the GoogleTest suite (`-DMSGPACK_BUILD_TESTS=ON`), which
also links zlib.
