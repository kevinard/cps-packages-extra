# apps/yazi

- Upstream: https://github.com/sxyazi/yazi
- Releases: https://github.com/sxyazi/yazi/releases
- Source: GitHub's archive of the `v26.9.1` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/yazi

## Build

The crates come from `yazi-26.9.1-vendor.tar.gz`, which `sources.sh` writes
with `tools/cargo-vendor.sh`. `RUSTONIG_DYNAMIC_LIBONIG=1` links the system
Oniguruma, as Arch does.

yazi patches `ratatui-core` to a branch of its fork,
`yazi-rs/ratatui` `fix_buffer_diff_wide_cells`, which the archive vendors
with the crates.io crates. The script adds the Cargo source replacement
for that branch, as `apps/niri` does for Smithay: the archive's
`config.toml` only covers crates.io, because `cargo vendor --quiet` in
`tools/cargo-vendor.sh` prints no configuration for git sources to keep.

Arch drops the `vendored-lua` feature and links its system Lua; yazi
26.9 needs Lua 5.5 (`mlua/lua55`) and the tree's Lua is 5.4, so the
default features stay and mlua builds its vendored Lua 5.5 statically.
`YAZI_GEN_COMPLETIONS=true` makes the build write the completions of
`yazi` and `ya`. Arch resizes `assets/logo.png` into the hicolor theme
with ImageMagick; the recipe installs the logo once as
`/usr/share/pixmaps/yazi.png`, which the desktop file's `Icon=yazi`
finds.

The optional previewers Arch lists (ffmpeg, 7zip, jq, poppler, fd,
ripgrep, fzf...) are run-time lookups and not dependencies.

## Tests

`cargo test --workspace`.

## License

yazi is MIT (icons: `LICENSE-ICONS`). The script installs the license
files of the vendored crates built into the binaries under
`usr/share/licenses/yazi/vendor/`. The expression is the AND of the
crates' licenses, with MIT chosen where a crate offers it; the vendored
Lua is MIT.
