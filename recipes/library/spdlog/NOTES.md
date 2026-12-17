# library/spdlog

- Upstream: https://github.com/gabime/spdlog
- Releases: https://github.com/gabime/spdlog/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/spdlog

## Patches

`0001-fmt-external.patch` (Arch's `spdlog-fmt-external.patch`) turns on
`SPDLOG_FMT_EXTERNAL` in `tweakme.h`, so every user of the installed
headers takes `library/fmt` instead of the bundled fmt. Not upstream: it
is a packaging choice upstream leaves to the switch.

## Build

CMake with Arch's options: the compiled shared library, system fmt, no
benchmarks.

## Tests

`ctest` runs the Catch2 suite (`devel/catch2`).
