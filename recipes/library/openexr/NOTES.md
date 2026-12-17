# library/openexr

- Upstream: https://github.com/AcademySoftwareFoundation/openexr
- Releases: https://github.com/AcademySoftwareFoundation/openexr/releases
- Source: GitHub's archive of the `v3.5.5` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/openexr

## Build

CMake against the tree's Imath, libdeflate, OpenJPH and zstd (no internal
copies). Arch also builds the Python bindings; they need pybind11, which
the tree does not have, so `OPENEXR_BUILD_PYTHON=OFF`. Examples are not
built. The recipe publishes `library/openexr` (OpenEXR, OpenEXRCore,
OpenEXRUtil, Iex, IlmThread) and `apps/openexr` (the `exr*` tools).

## Tests

`ctest` runs the library, core, util and tool tests (the tool tests use
Python and the images in `src/test/bin/test_images`). Arch runs none.

## Workarounds

The test programs make their scratch directories under a hardcoded
`/var/tmp/`, which does not exist in the build sandbox; the script points
them at `/tmp/` instead.
