# apps/imv

- Upstream: https://sr.ht/~exec64/imv/ (repository: https://git.sr.ht/~exec64/imv)
- Releases: https://git.sr.ht/~exec64/imv/refs
- Source: sourcehut's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/imv

## Build

Meson with both window systems (`imv-wayland`, `imv-x11` and the `imv`
launcher that picks one) and Arch's backends: TIFF, PNG, JPEG, SVG
(librsvg), HEIF/AVIF (`library/libheif`, media group), JPEG XL, WebP and
QOI (`library/qoi`, media group; header-only). Arch's GIF and BMP backends
need NetSurf's libnsgif and libnsbmp, which are in no group's list, so
they are off. The `sed` from Arch links `icu-uc` instead of `icu-io`.
Man pages come from AsciiDoc (`devel/asciidoc`): a2x runs xsltproc with
the DocBook stylesheets, found through `XML_CATALOG_FILES` because build
toolchains do not run docbook-xml's catalog trigger.

`/etc/imv_config` is a sample that restates the built-in key bindings;
imv runs without it, so it goes to `/usr/share/doc/imv`.

## Tests

`meson test` runs upstream's cmocka unit tests (Arch runs none); `xxd`
(`apps/vim`) embeds their sample images.

## Wayland-only

Built Wayland-only (`-Dwindows=wayland`); dropped `library/libx11` and `library/libxcb`.
