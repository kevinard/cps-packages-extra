# apps/mise

- Upstream: https://github.com/jdx/mise
- Releases: https://github.com/jdx/mise/releases
- Source: GitHub's archive of the `v2026.12.2` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/mise

## Patches

- `0001-raise-recursion-limit.patch` sets `#![recursion_limit = "256"]`
  in `src/main.rs`. With the tree's rustc 1.100 the release build fails
  with "queries overflow the depth limit!" computing the layout of the
  async body of `mise bootstrap`'s `run()`. Not upstream.

## Build

The crates come from `mise-2026.12.2-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. Like Arch, without the default
`self_update` feature, with `native-tls` (system OpenSSL,
`OPENSSL_NO_VENDOR`) and the system zstd (`ZSTD_SYS_USE_PKG_CONFIG`).
Arch also drops `vfox/vendored-lua` and links its system Lua 5.1; the
recipe keeps the vendored Lua 5.1 so it does not wait for one.

The build uses Cargo's `release` profile, not upstream's `serious`
profile (fat LTO, `panic=abort`): LTO over this many crates takes too
long for the shared build slots.

A dependency turns on `flate2`'s zlib-ng backend, and `libz-ng-sys`
builds the bundled zlib-ng with CMake, so `devel/cmake` is in the
toolchain. Its build script installs zlib-ng into `OUT_DIR` with CMake,
which honours the `DESTDIR` CPS exports, so cargo runs with `env -u
DESTDIR`.

The man page and the completions ship in the source.

## Tests

`cargo test` with `MISE_EXPERIMENTAL=1`, as Arch runs it; `devel/git` is
in the toolchain for the tests that create repositories, and
`system/tzdata` for the template tests that look up `UTC` (jiff reads the
system zoneinfo). The tests that use mockito serve HTTP on loopback, so
the recipe allows `socket:inet` and `socket:inet6`. Skipped:

- `backend::spm::tests::test_inline_install_command_uses_install_environment`
  runs `/bin/cp` through a symlink named `copy-probe`; the tree's
  coreutils is one multi-call binary, which exits with "unknown program"
  under that name.
- `typed_consent::tests::ownership_checks_each_directory_below_the_root`
  and `ownership_checks_the_link_and_its_target` assert that `/` belongs to
  another user; in the build sandbox it belongs to the build user.
- The `toolset::running::tests` that spawn a fixture and look for it with
  mise's `/proc` scan: `finds_a_process_through_a_symlinked_install_path`,
  `finds_a_process_by_its_executable`,
  `finds_an_interpreted_tool_by_its_command_line`,
  `keeps_every_version_a_retargeted_link_may_have_named` and
  `an_identity_layout_executable_keeps_only_its_version`.
  - `finds_a_process_by_its_executable` fails on every run. The test
    copies `/usr/bin/sleep`, which in the tree is GNU coreutils' single
    binary. That binary calls `prctl(PR_SET_NAME, argv[0])`, so the
    copy's `comm` is the first 15 bytes of its full path
    (`/tmp/.tmpXXXXXX`) and not `sleep`.
  - The other four fail on some runs only: the scan finds no process,
    while sibling tests with the same fixtures pass. A probe under
    `cps develop` with this toolchain showed `/proc/PID/exe`, `cmdline`
    and `comm` of the same fixtures (a copied `sleep` run through
    retargeted links, `sh` running a script) exactly as the scan expects.
    The race behind the missed processes was not found.
- `mise_binary_services_aube_node_gyp_bootstrap_trampoline`, the only
  integration test, downloads node-gyp from `registry.npmjs.org`; the
  sandbox has no network.

## License

mise is MIT. The script installs the license files of the vendored crates
built into the binary under `usr/share/licenses/mise/vendor/`. The
expression is the AND of the crates' licenses, with MIT chosen where a
crate offers it.
