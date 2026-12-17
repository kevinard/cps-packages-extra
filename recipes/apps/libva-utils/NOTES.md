# apps/libva-utils

- Upstream: https://github.com/intel/libva-utils
- Releases: https://github.com/intel/libva-utils/releases
- Source: GitHub's archive of the `2.24.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libva-utils

## Build

Meson defaults, as Arch does, with the DRM, X11 and Wayland back ends
required rather than probed.

## Tests

Not built. Upstream's `-Dtests=true` suite (googletest) opens a VA
display on a real GPU through DRM, which the sandbox does not have; Arch
does not run it either.

## Wayland-only

Built Wayland/DRM-only (`-Dx11=false -Dwayland=true`); dropped `library/libx11`.
