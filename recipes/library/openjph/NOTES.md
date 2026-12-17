# library/openjph

- Upstream: https://github.com/aous72/OpenJPH
- Releases: https://github.com/aous72/OpenJPH/releases
- Source: GitHub's archive of the `0.33.0` tag. The tests fetch
  googletest 1.14.0 and the `jp2k_test_codestreams` repository with
  FetchContent; the recipe downloads both as sources instead (the
  codestreams at the `main` commit from before the release) and points
  `FETCHCONTENT_SOURCE_DIR_*` at them.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/openjph

## Build

CMake defaults, with TIFF support (`library/tiff`) in the tools, without
the Doxygen docs Arch puts in `openjph-doc`. The recipe publishes
`library/openjph` and `apps/openjph` (`ojph_compress`, `ojph_expand`).

## Tests

`ctest` runs the whole suite (`-DOJPH_BUILD_TESTS=ON`), as Arch does.
The tests read the codestreams relative to their working directory, so
the script copies them into `build/tests/`.
