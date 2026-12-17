# apps/git-delta

- Upstream: https://github.com/dandavison/delta
- Releases: https://github.com/dandavison/delta/releases
- Source: GitHub's archive of the `0.23.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/git-delta

## Build

The crates come from `git-delta-0.23.0-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. `--all-features`, as Arch builds.
`RUSTONIG_DYNAMIC_LIBONIG=1` links the system Oniguruma. Arch links the
system libgit2 (`LIBGIT2_NO_VENDOR=1`); the tree has no libgit2, so
`libgit2-sys` builds its bundled copy statically, against the system zlib.
The completions come from `delta --generate-completion`; `themes.gitconfig`
goes to `/usr/share/git-delta`, as in Arch.

## Tests

`cargo test --all-features` runs the unit tests. `devel/git` is in the
toolchain: `subcommand_git_cat_file` runs `git rev-parse`, and outside a
repository it takes its own skip path on git's exit status 128.

## License

delta is MIT. The script installs the license files of the vendored
crates built into the binary under `usr/share/licenses/git-delta/vendor/`.
The expression is the AND of the crates' licenses, with MIT chosen where a
crate offers it, plus the bundled libgit2's GPL-2.0 with the linking
exception.
