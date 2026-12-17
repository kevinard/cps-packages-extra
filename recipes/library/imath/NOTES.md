# library/imath

- Upstream: https://github.com/AcademySoftwareFoundation/Imath
- Releases: https://github.com/AcademySoftwareFoundation/Imath/releases
- Source: GitHub's archive of the `v3.2.3` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/imath

## Build

CMake defaults. Arch also builds the Python bindings (`-DPYTHON=ON`);
they need Boost.Python and NumPy, and the tree has no python-numpy, so
`-DPYTHON=OFF`.

## Tests

`ctest` runs the C++ suite. Nothing is skipped.
