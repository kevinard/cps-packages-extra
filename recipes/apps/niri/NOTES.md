# apps/niri

- Upstream: https://github.com/niri-wm/niri
- Releases: https://github.com/niri-wm/niri/releases
- Source: GitHub's archive of the `v26.04` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/niri

## Build

The crates come from `niri-26.04-vendor.tar.gz`, which `sources.sh`
writes with `tools/cargo-vendor.sh`. Upstream's default features (`dbus`,
`systemd`, `xdp-gnome-screencast`), as Arch builds. The screencast feature
links PipeWire through bindings generated with Canopa's Clang and its
resource headers. The Cargo source replacement also maps the exact
Smithay revision in the lockfile to the same vendored directory. Arch sets
`NIRI_BUILD_COMMIT` from the tarball's commit id with git; without it the
version string carries no commit.

The layout is Arch's: `niri` and `niri-session`, the user units, the
session file, the portal preferences (`niri-portals.conf`), the default
configuration and README as documentation, and the completions from
`niri completions`.

Arch's run-time dependency on an `xdg-desktop-portal-impl` is left to the
image; `xdg-desktop-portal-gnome` (gtk group) is the one screencasting
needs, and `apps/xwayland-satellite` runs X11 clients.

## Tests

`cargo test --workspace --exclude niri-visual-tests`, as Arch runs it, with
a private `XDG_RUNTIME_DIR` and `RAYON_NUM_THREADS=1`.
`niri-visual-tests` is a GTK 4 viewer for manual checks, not a suite.

The tests compile an XKB keymap from the rules in `/usr/share/X11/xkb`,
so `system/xkeyboard-config` is in the toolchain; without it every test
that starts a compositor fails with `BadKeymap`.

## License

niri is GPL-3.0-or-later. The script installs the license files of the
vendored crates built into the binary under
`usr/share/licenses/niri/vendor/`. The expression is the AND of the
crates' licenses, with MIT chosen where a crate offers it.
