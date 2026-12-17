# library/hyprgraphics

- Upstream: https://github.com/hyprwm/hyprgraphics
- Releases: https://github.com/hyprwm/hyprgraphics/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hyprgraphics

## Build

With JPEG XL (`library/libjxl`). libheif (AVIF) is left out: it is in the
media group's list, and the decoder can be enabled once it is published.

## Tests

ctest runs the image, ARG, text and gatherer tests. The text test renders
with Pango, so `apps/dejavu-fonts` is in the toolchain.
