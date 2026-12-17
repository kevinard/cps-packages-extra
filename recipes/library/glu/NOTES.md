# library/glu

- Upstream: https://gitlab.freedesktop.org/mesa/glu
- Releases: https://archive.mesa3d.org/glu/
- Source: Mesa's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/x/glu.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/glu

## Build

`-Ddefault_library=shared`, as Arch and the book do. `-Dgl_provider=gl`: GLU's
default looks for libglvnd's `opengl.pc`, and the tree's Mesa is built
without libglvnd, so its libGL comes with `gl.pc`. The sources have no
license file, so the script writes the SPDX expression to
`usr/share/licenses/glu/LICENSE` as Arch does.

## Tests

Upstream has none (Arch's `meson test` finds no tests).
