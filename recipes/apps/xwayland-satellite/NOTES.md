# apps/xwayland-satellite

- Upstream: https://github.com/Supreeeme/xwayland-satellite
- Releases: https://github.com/Supreeeme/xwayland-satellite/releases
- Source: GitHub's archive of the `v0.8.3` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/xwayland-satellite

## Build

The crates come from `xwayland-satellite-0.8.3-vendor.tar.gz`, which
`sources.sh` writes with `tools/cargo-vendor.sh`. Built with the `systemd`
feature (readiness notification), as Arch does; `xcb-util-cursor-sys`
generates its bindings with bindgen (`devel/llvm`), and
`BINDGEN_EXTRA_CLANG_ARGS` points libclang at Clang's resource headers
(`stddef.h`), which it does not find on its own. The user unit's
`/usr/local` path is fixed with sed, as Arch does. The man page ships in
the source; Arch does not install it.

The package requires `apps/xwayland`, the server it runs.

## Tests

`cargo test` runs the unit tests and the integration tests, which start
Xwayland (`apps/xwayland` is in the toolchain) against the `testwl`
compositor, with a private `XDG_RUNTIME_DIR`.

## License

xwayland-satellite is MPL-2.0. The script installs the license files of
the vendored crates built into the binary under
`usr/share/licenses/xwayland-satellite/vendor/`. The expression is the
AND of the crates' licenses, with MIT chosen where a crate offers it.
