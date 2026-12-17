# library/rav1e

- Upstream: https://github.com/xiph/rav1e
- Releases: https://github.com/xiph/rav1e/releases
- Source: GitHub's archive of the `v0.8.1` tag. Its `Cargo.lock` is
  byte-identical to the one upstream attaches to the release, which Arch
  uses.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/rav1e

## Build

The crates come from `rav1e-0.8.1-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. Features as Arch:
`binaries,asm,threading,signal_support` (no `git_version`, which needs
git2). `cargo install` builds the `rav1e` tool and `cargo cinstall` the C
library (`librav1e`, `rav1e.h`, `rav1e.pc`); the static archive is
removed. The recipe publishes `library/rav1e` and `apps/rav1e`.

## Tests

`cargo test` with the same features, as Arch does.

## License

rav1e is BSD-2-Clause with the AOMedia patent license (`PATENTS`). The
library and tool link the vendored crates statically, so the script
installs the license files of the crates built for them under
`usr/share/licenses/rav1e/vendor/CRATE/`.
