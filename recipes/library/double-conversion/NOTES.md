# library/double-conversion

- Upstream: https://github.com/google/double-conversion
- Releases: https://github.com/google/double-conversion/tags
- Source: GitHub's archive of the `v3.4.0` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/double-conversion.html#double-conversion

## Build

`CMAKE_POLICY_VERSION_MINIMUM=3.5` lets CMake 4 configure the project,
whose `cmake_minimum_required` predates 3.5.

## Tests

`make test` runs the upstream suite (`BUILD_TESTING=ON`).
