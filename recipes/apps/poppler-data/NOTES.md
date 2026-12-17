# apps/poppler-data

- Upstream: https://poppler.freedesktop.org/ (repository: https://gitlab.freedesktop.org/poppler/poppler-data)
- Releases: https://poppler.freedesktop.org/ (the "poppler-data" tarballs)
- Source: poppler's release server.
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/poppler.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/poppler-data

## Build

`make install` into `/usr/share/poppler` (CMaps, cidToUnicode, nameToUnicode,
unicodeMap) and the `poppler-data.pc` file. Arch also copies the
`Identity-*` CMaps from a Gentoo developer's distfiles and adds flat
`cMap` links so Ghostscript can use poppler's CMaps instead of its own;
this tree does neither (Ghostscript keeps its bundled CMaps, and the extra
tarball is not from upstream).

## Tests

None: the package is data only.
