# library/libspectre

- Upstream: https://www.freedesktop.org/wiki/Software/libspectre (repository: https://gitlab.freedesktop.org/libspectre/libspectre)
- Releases: https://libspectre.freedesktop.org/releases/
- Source: freedesktop.org's release server.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libspectre

## Build

`./configure --disable-static`, linking `libgs` from `library/ghostscript`.

## Tests

None run: `test/` holds interactive rendering programs (built only with
Cairo) and no suite.
