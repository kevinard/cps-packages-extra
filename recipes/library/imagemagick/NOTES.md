# library/imagemagick

- Upstream: https://imagemagick.org/ (repository: https://github.com/ImageMagick/ImageMagick)
- Releases: https://github.com/ImageMagick/ImageMagick/tags
- Source: GitHub's tag archive (upstream's release tarballs are no longer
  served from imagemagick.org; the archive ships a generated `configure`).
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/imagemagick.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/imagemagick

## Build

Q16 HDRI with loadable coder modules, as Arch configures it, with FFTW,
JPEG XL, liquid rescale, OpenEXR, OpenJPEG, librsvg, WebP, libxml2, HEIF,
libraw, raqm, Pango and Cairo. Ghostscript is the PostScript and PDF
delegate (`gs`), not linked (`--without-gslib`). Left out, as their
libraries are not in the tree: DjVu, WMF, OpenRaster (libzip), JBIG
(jbigkit), UltraHDR, OpenCL. PerlMagick is not built.

Arch removes `type-apple.xml`, `type-urw-base35.xml` and
`type-windows.xml` (font maps for fonts not installed); so does this
recipe. Arch ships the configuration XML in `/etc/ImageMagick-7`;
ImageMagick searches `/usr/share/ImageMagick-7` first, so the files are
moved there and nothing is installed in `/etc`.

The recipe publishes `library/imagemagick` (the three libraries, coder and
filter modules, headers, `*-config` scripts in `devel`, configuration)
and `apps/imagemagick` (`magick` and its compatibility links, man pages,
HTML docs).

## Tests

`make check` runs the MagickCore, Magick++ and utility tests with the
open-file limit raised to 4096, as Arch does. It needs the DejaVu and URW
fonts and `gs`, hence `apps/dejavu-fonts`, `apps/gsfonts` and
`apps/ghostscript` in the toolchain.
