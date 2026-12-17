# apps/rustup

- Upstream: https://github.com/rust-lang/rustup
- Releases: https://github.com/rust-lang/rustup/releases
- Source: GitHub's archive of the `1.29.3` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/rustup

## Build

The crates come from `rustup-1.29.3-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. Built as Arch does: only
`rustup-init`, with rustls (`reqwest-rustls-tls`) and `no-self-update`,
and the system zstd. The binary is installed as `/usr/bin/rustup`.

rustup dispatches on the name it runs as. Arch links `cargo`, `rustc`,
`rustdoc`, `rustfmt` and the other proxies into `/usr/bin` and conflicts
with its `rust` package. Here `devel/rust` owns those names in
`/usr/bin`, so the proxies go to `/usr/lib/rustup/bin` (where Arch keeps
`rust-analyzer`); a user who wants rustup's toolchains puts that
directory first on `PATH`. Arch's `/etc/profile.d/rustup.sh` is left out
(no `/etc`). Mediating the proxies against `devel/rust` would need a
change to `devel/rust`.

The completions come from `rustup completions`; the cargo completions
are left to `devel/rust`.

## Tests

`cargo test` with the `test` feature runs the unit tests and the
integration suite, which installs toolchains from a mock distribution
server on the local file system. Arch runs no tests.

The tests run with `reqwest-rustls-tls` but without `no-self-update`:
the integration suite tests `rustup self update` and `rustup self
uninstall`, and upstream's CI never runs it with self-update compiled out.
The test run comes first, because it rewrites `target/release/rustup-init`
with self-update enabled; the `cargo build` after it writes the installed
binary. `apps/curl` is in the toolchain for `rustup_init_sh_help_flag`:
`rustup-init.sh` checks for curl or wget before printing its help.

The reqwest download tests serve HTTP on loopback, so the recipe allows
`socket:inet` and `socket:inet6`. Skipped:

- `download::tests::reqwest::socks_proxy_request` builds a reqwest client
  without installing a rustls crypto provider, which only works when the
  `reqwest-native-tls` feature supplies the TLS backend, as upstream's
  default features and CI do.
- `static_roots::store_static_roots` connects to static.rust-lang.org.

## License

rustup is `MIT OR Apache-2.0`. The script installs the license files of
the vendored crates built into the binary under
`usr/share/licenses/rustup/vendor/`. The expression is the AND of the
crates' licenses, with MIT chosen where a crate offers it (aws-lc adds
ISC, Apache-2.0 and BSD-3-Clause).
