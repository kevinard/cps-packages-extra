# apps/7zip

- Upstream: https://www.7-zip.org/ (repository:
  https://github.com/ip7z/7zip)
- Releases: https://github.com/ip7z/7zip/tags
- Source: GitHub's archive of the `26.06` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/7zip.html

## Build

The script removes `-Werror` from `CPP/7zip/7zip_gcc.mak` before
building; the reason is not recorded. The programs go to
`/usr/lib/7zip`, with small `/usr/bin/7z`, `7za` and `7zr` wrapper
scripts that exec them.

## Tests

None: the package has no test suite.

## License

`DOC/License.txt`: LGPL-2.1-or-later for most code, BSD-3-Clause for the
LZFSE and Zstandard decoders, BSD-2-Clause for `C/Xxh64.c`, and the
unRAR restriction on the RAR decoder. 7-Zip ships an older unRAR license
text (`DOC/unRarLicense.txt`) that differs from SPDX's `UnRAR`, so it
stays `LicenseRef-UnRAR`. Some files are public domain.
