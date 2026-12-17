# library/girara

- Upstream: https://pwmt.org/projects/girara/ (repository: https://github.com/pwmt/girara)
- Releases: https://github.com/pwmt/girara/tags
- Source: GitHub's tag archive, which pwmt.org links for downloads.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/girara

## Build

Meson; since 2026 girara needs only GLib (the GTK parts moved into
zathura). Doxygen docs are off.

## Tests

`meson test` runs the data structure, template and utility tests.
