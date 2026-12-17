# apps/thunderbird

- Upstream: https://www.thunderbird.net/
- Releases: https://archive.mozilla.org/pub/thunderbird/releases/
- Source: Mozilla's release archive with the mail and Gecko sources.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/xsoft/thunderbird.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/thunderbird

## Build

The Mozilla build uses Clang, the release's vendored Rust crates, and the
same system codec libraries as Firefox. It retains the release's default
branding and ICU version. CPS handles updates. Like BLFS, this build
omits the additional WASM library isolation that needs a WASI toolchain.

## Tests

Run the staged launcher to check the packaged version. The mail
automation suite needs a separate test build and harness.
