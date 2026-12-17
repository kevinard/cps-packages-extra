# apps/zathura-pdf-mupdf

- Upstream: https://pwmt.org/projects/zathura-pdf-mupdf/ (repository: https://github.com/pwmt/zathura-pdf-mupdf)
- Releases: https://github.com/pwmt/zathura-pdf-mupdf/tags
- Source: GitHub's tag archive, which pwmt.org links for downloads.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/zathura-pdf-mupdf

## Build

Meson, installing the plugin into zathura's plugin directory with its
desktop file and AppStream data. PDF, EPUB and OpenXPS through `library/mupdf`, found through the `mupdf.pc` that recipe adds, so Arch's `0001-Remove-mupdf-linking-detection.patch` is not needed. It conflicts with a poppler PDF plugin, which the tree does not have.

## Tests

`meson test` validates the desktop file (`desktop-file-validate`). The
AppStream check is skipped: the tree has no `appstreamcli`.
