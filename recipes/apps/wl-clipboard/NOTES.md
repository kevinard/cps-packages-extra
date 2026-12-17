# apps/wl-clipboard

- Upstream: https://github.com/bugaevc/wl-clipboard
- Releases: https://github.com/bugaevc/wl-clipboard/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/wl-clipboard

## Build

Meson with upstream's defaults, as Arch. The bash, zsh and fish completions are installed. `wl-copy` infers MIME types with `xdg-mime` and `wl-paste` with `/etc/mime.types` when they exist (Arch's optional xdg-utils and mailcap, from the sys group).

## Tests

None: wl-clipboard has no test suite.
