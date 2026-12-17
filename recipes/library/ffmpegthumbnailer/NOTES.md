# library/ffmpegthumbnailer

- Upstream: https://github.com/dirkvdb/ffmpegthumbnailer
- Releases: https://github.com/dirkvdb/ffmpegthumbnailer/releases
- Source: GitHub's tag archive, as Arch uses.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/ffmpegthumbnailer

## Build

The shared library is used by Tumbler. The application package installs
the video and audio thumbnailer registrations and accepts GIO file URIs.

## Tests

CTest runs the C and C++ thumbnailer tests with the bundled video fixtures.
