# library/gtk-layer-shell

- Upstream: https://github.com/wmww/gtk-layer-shell
- Releases: https://github.com/wmww/gtk-layer-shell/releases
- Source: GitHub's archive of the `v0.10.1` tag, as Arch uses.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/gtk-layer-shell

## Build

Arch's configuration: tests, introspection and Vala on; the gtk-doc
reference is off. The library is LGPL-3.0-or-later; the bundled protocol
files are MIT (`LICENSE_MIT.txt`).

## Tests

`meson test` runs the integration tests: each test client talks to
upstream's mock Wayland server, so no compositor is needed. The script
gives them a private `XDG_RUNTIME_DIR` for the Wayland socket. The mock server
offers a seat, so GTK compiles a keymap and needs the XKB data
(`system/xkeyboard-config`; without it every test crashes).
`test-is-layer-window` loads an icon: toolchains run no triggers, so the
script builds a private MIME cache from `system/shared-mime-info`, which
gdk-pixbuf needs to recognize the PNG.
