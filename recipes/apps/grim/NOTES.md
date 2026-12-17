# apps/grim

- Upstream: https://gitlab.freedesktop.org/emersion/grim
- Releases: https://gitlab.freedesktop.org/emersion/grim/-/tags
- Source: GitLab's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/grim

## Build

Meson with JPEG output (`library/libjpeg`) and man pages (`devel/scdoc`). Arch also installs the bash and fish completions; grim's Meson needs bash-completion's `.pc` file for them, which the tree does not have, so they stay off (upstream's default).

## Tests

None: grim has no test suite.
