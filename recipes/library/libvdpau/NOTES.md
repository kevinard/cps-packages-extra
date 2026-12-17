# library/libvdpau

- Upstream: https://gitlab.freedesktop.org/vdpau/libvdpau
- Releases: https://gitlab.freedesktop.org/vdpau/libvdpau/-/tags
- Source: GitLab's archive of the `1.5` tag (Arch clones the same tag).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libvdpau

## Build

Meson defaults, as Arch does, with `-Ddocumentation=false` (the tree has
no Doxygen). `/etc/vdpau_wrapper.cfg` is removed: it holds only two
quirks for Adobe's Flash plugin (`enable_flash_uv_swap`,
`disable_flash_pq_bg_color`), and the wrapper runs with its defaults when
the file is missing. Mesa provides no VDPAU driver in this tree (its
build does not enable it; Intel hardware has none), so the library is
here for programs that link it, such as ffmpeg and mpv.

## Tests

`meson test` runs upstream's `dlclose` test.
