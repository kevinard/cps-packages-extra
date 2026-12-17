# apps/stasis

- Upstream: https://github.com/saltnpepper97/stasis
- Releases: https://github.com/saltnpepper97/stasis/releases
- Source: GitHub's archive of the `v1.7.0` tag.
- Arch: AUR, https://aur.archlinux.org/packages/stasis (not in Arch's
  repositories; the installed laptop has the AUR package)

## Build

The crates come from `stasis-1.7.0-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. The layout is the AUR package's: the
binary, its icons, the man pages, the example configuration and the user
units. stasis talks D-Bus, Wayland and evdev in pure Rust, and
`lib_game_detector` builds its bundled SQLite. The optional helpers the
AUR lists (libnotify, `pw-dump`, `pactl`, UPower) are run-time lookups.

## Tests

`cargo test` runs the unit tests (the AUR package runs none). The game
tests copy `sleep` from `PATH` to `test-game` and run the copy; the tree's
coreutils is one multi-call binary, which exits with "unknown program"
under that name. The script compiles a standalone `sleep` into
`/build/test-bin` and puts it first on `PATH` for the tests.

## License

stasis is GPL-3.0-only (`LICENSE`), with `lib_game_detector` under
AGPL-3.0-only (`LICENSES/`, `THIRD_PARTY.md`). The script installs the
license files of the vendored crates built into the binary under
`usr/share/licenses/stasis/vendor/`. The expression is the AND of the
crates' licenses, with MIT chosen where a crate offers it.
