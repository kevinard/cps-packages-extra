# library/libfontenc

- Upstream: https://gitlab.freedesktop.org/xorg/lib/libfontenc
- Releases: https://xorg.freedesktop.org/archive/individual/lib/
- Source: X.Org's archive on xorg.freedesktop.org. `www.x.org/pub`
  redirects to plain HTTP, which CPS refuses (docs/blfs-migration.md).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/x/x7lib.html

Version 1.1.10 comes from the BLFS development book (see
docs/blfs-migration.md); canopa-linux built 1.1.9.

## Build

The recipe builds with Meson instead of the book's Autotools, because
only the Meson build runs upstream's test suite. Both builds install the
same files (the library, `fontenc.h` and `fontenc.pc`) and derive the
same encodings directory, `/usr/share/fonts/X11/encodings`, when
font-util's `fontutil.pc` is absent.

## Tests

`meson test` runs upstream's pytest suite in `test/`, which loads a
test helper library through ctypes. Meson skips it when pytest is
missing, so the toolchain requests `library/python-pytest`.

## License

`COPYING`: Juliusz Chroboczek's MIT notice.
