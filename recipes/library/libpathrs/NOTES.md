# library/libpathrs

- Upstream: https://github.com/cyphar/libpathrs
- Releases: https://github.com/cyphar/libpathrs/releases
- Source: the `libpathrs-0.2.7.tar.xz` release asset (signed upstream).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libpathrs

Written for this tree because runc 1.6 builds with the `libpathrs` tag by
default.

## Patches

- `0001-crate-type.patch`: Arch's `crate-type.patch`. The crate is an
  `rlib` upstream; the patch builds the shared and static C libraries that
  `install.sh` installs. Not upstream.

## Build

The crates come from `libpathrs-0.2.7-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. `--features capi` with
`-C panic=abort`, as Arch builds. `install.sh` installs `libpathrs.so`,
the header and the pkg-config file; `--disable-static` leaves out the
static library, which Arch keeps (`staticlibs`) and nothing here links.

## Tests

`cargo test --features capi` runs the tests that need no privileges; the
root-only ones are behind the `_test_as_root` feature and not built.

- `procpid1_readlink_pid1_nomount` (11 variants) is skipped: unprivileged,
  it expects `readlink /proc/1/cwd` to fail with `EACCES`, but in the
  sandbox's PID namespace pid 1 is the build's own process.

## License

libpathrs is `MPL-2.0 OR LGPL-3.0-or-later`. The library links the
vendored crates statically: the script installs their license files under
`usr/share/licenses/libpathrs/vendor/`, and the expression adds their
licenses, with MIT chosen where a crate offers it.
