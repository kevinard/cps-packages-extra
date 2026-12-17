# library/openal

- Upstream: https://openal-soft.org/ (repository: https://github.com/kcat/openal-soft)
- Releases: https://github.com/kcat/openal-soft/releases
- Source: GitHub's archive of the `1.25.2` tag; the release assets are
  Windows binaries.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/openal

## Build

Upstream's defaults, as Arch builds them, with only the dependencies the
tree has: the ALSA backend (required, so it cannot drop out silently),
OSS and the wave writer, and libsndfile for the examples that use it.
Backends are loaded with `dlopen` at run time, so only their headers are
needed at build time. Not built yet:

- the PipeWire, PulseAudio and JACK backends: those packages come from
  the audio group and are not published yet. Rebuild with
  `library/pipewire` (and `library/libpulse`, JACK) in the toolchain once
  they are, so OpenAL plays through PipeWire.
- `makemhr` (needs libmysofa), `alsoft-config` (Qt), and the SDL3 and
  FFmpeg examples (`alffplay`): not in the tree or would make a cycle.

`-DALSOFT_UPDATE_BUILD_VERSION=OFF`: the tag archive is not a git checkout.
`-DALSOFT_ENABLE_MODULES=OFF -DCMAKE_CXX_SCAN_FOR_MODULES=OFF`: otherwise
CMake scans GCC 16's `std` module sources with OpenAL's `-Werror=undef`,
which fails on undefined feature-test macros there.
The recipe publishes `library/openal` (library, headers, HRTF and AmbDec
presets in `/usr/share/openal`, docs) and `apps/openal` (`openal-info` and
the example programs Arch ships as `openal-examples`).

## Tests

None run. Upstream's only test, `ALSOFT_TESTS`, is an example GoogleTest
program that fetches googletest from GitHub at configure time.
