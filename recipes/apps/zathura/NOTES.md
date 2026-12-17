# apps/zathura

- Upstream: https://pwmt.org/projects/zathura/ (repository: https://github.com/pwmt/zathura)
- Releases: https://github.com/pwmt/zathura/tags
- Source: GitHub's tag archive, which pwmt.org links for downloads.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/zathura

## Build

Meson, GTK 4, with the seccomp sandbox (and Landlock, detected from the
kernel headers). Differences from Arch:

- SyncTeX is off: libsynctex comes from TeX Live, which the tree lacks.
- The man pages are off: they need Sphinx, which the tree lacks.
- The PNG icons are not rendered from the SVG (`-Dconvert-icon=disabled`);
  the SVG icon is installed.

The package holds the program, the headers and `zathura.pc` that plugins
build against (`devel`), the desktop file, AppStream data, D-Bus
interface, shell completions and translations. Document formats come from
the plugins: `apps/zathura-pdf-mupdf`, `apps/zathura-ps`, `apps/zathura-cb`.

## Tests

`meson test` runs the document, types and utils unit tests and validates
the desktop file. The X11 and Wayland session tests (`xvfb-run`,
`weston`) are disabled: there is no display server in the sandbox.
