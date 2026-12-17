# library/srt

- Upstream: https://github.com/Haivision/srt
- Releases: https://github.com/Haivision/srt/releases
- Source: GitHub's archive of the `v1.5.7` tag; the release assets are
  Windows installers only.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/srt

## Build

Arch's options: `-DENABLE_STATIC=OFF`, OpenSSL for encryption, and
`-DENABLE_TESTING=ON` for the test programs. The recipe publishes
`library/srt` and `apps/srt` (`srt-live-transmit`, `srt-file-transmit`,
`srt-tunnel`, and the `srt-ffplay` Bash script).

## Tests

`uriparser-test` and `utility-test`, as Arch runs. The GoogleTest suite
(`-DENABLE_UNITTESTS=ON`) is not built: its CMake accepts only GoogleTest
1.10 to 1.12 and otherwise clones googletest from GitHub, and the tree's
`devel/googletest` is newer.
