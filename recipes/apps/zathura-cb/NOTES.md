# apps/zathura-cb

- Upstream: https://pwmt.org/projects/zathura-cb/ (repository: https://github.com/pwmt/zathura-cb)
- Releases: https://github.com/pwmt/zathura-cb/tags
- Source: GitHub's tag archive, which pwmt.org links for downloads.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/zathura-cb

## Build

Meson, installing the plugin into zathura's plugin directory with its
desktop file and AppStream data. Comic book archives (CBZ, CBR, CB7, CBT) through libarchive.

## Tests

`meson test` validates the desktop file (`desktop-file-validate`). The
AppStream check is skipped: the tree has no `appstreamcli`.
