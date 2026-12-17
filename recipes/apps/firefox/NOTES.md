# apps/firefox

- Upstream: https://www.firefox.com/
- Releases: https://archive.mozilla.org/pub/firefox/releases/
- Source: Mozilla's release archive.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/xsoft/firefox.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/firefox

## Build

Build the release with Clang and system libraries, using BLFS's offline
configuration. Use Mozilla's unofficial branding and the release source's
vendored Rust crates. The build skips PGO, the crash reporter, the internal
updater and Wi-Fi geolocation. CPS handles updates. Like BLFS, this build
omits the additional WASM library isolation that needs a WASI toolchain.

## Tests

Check the staged version and render a blank page headlessly to a PNG.
The nested content sandbox is disabled for this build-time test because
the CPS sandbox already restricts user namespaces. The packaged browser
keeps its normal sandbox defaults. The upstream browser automation suite
requires a separate test build and harness.
