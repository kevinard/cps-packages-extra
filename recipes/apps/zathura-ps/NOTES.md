# apps/zathura-ps

- Upstream: https://pwmt.org/projects/zathura-ps/ (repository: https://github.com/pwmt/zathura-ps)
- Releases: https://github.com/pwmt/zathura-ps/tags
- Source: GitHub's tag archive, which pwmt.org links for downloads.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/zathura-ps

## Build

Meson, installing the plugin into zathura's plugin directory with its
desktop file and AppStream data. PostScript through `library/libspectre` (Ghostscript).

## Tests

`meson test` validates the desktop file (`desktop-file-validate`). The
AppStream check is skipped: the tree has no `appstreamcli`.
