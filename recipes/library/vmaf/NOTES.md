# library/vmaf

- Upstream: https://github.com/Netflix/vmaf
- Releases: https://github.com/Netflix/vmaf/releases
- Source: GitHub's archive of the `v3.2.1` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/vmaf

## Build

Meson on `libvmaf/`, as Arch does: `-Denable_avx512=false`, shared
library only. The models go to `/usr/share/model`, where Arch puts them
too. The recipe publishes `library/vmaf` (libvmaf and the models) and
`apps/vmaf` (the `vmaf` tool).

## Tests

`meson test` runs the libvmaf suite; `xxd` (apps/vim) embeds the test
models. Nothing is skipped.
