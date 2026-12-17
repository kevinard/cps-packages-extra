# devel/doctest

- Upstream: https://github.com/doctest/doctest
- Releases: https://github.com/doctest/doctest/releases
- Source: GitHub's archive of the `v2.5.3` tag; upstream publishes no
  release tarball of its own.

Wayfire's unit tests need it (`library/wayfire`).

## Build

Header-only: CMake installs `doctest/doctest.h`, the extension headers,
the CMake package files and `doctest.pc`. `CMAKE_INSTALL_LIBDIR=lib`
keeps the CMake files out of `lib64`. The `doctest_with_main` static
library is built for the tests but not installed.

## Tests

`DOCTEST_WITH_TESTS=ON` builds the tests and examples, and CTest runs
them, comparing each one's output with upstream's reference output. The
MPI example is left out because the toolchain has no MPI.
