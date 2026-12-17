# apps/hunspell-fr

- Upstream: https://grammalecte.net/ (dictionaries: https://grammalecte.net/home.php?prj=fr)
- Releases: https://www.grammalecte.net/dic/
- Source: Grammalecte's dictionary download directory, as Arch.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hunspell-fr

## Build

The "réforme 1990" variant, Arch's `hunspell-fr-revised` (the one in use),
installed as `fr_FR` and linked for fr_BE, fr_CA, fr_CH and fr_LU. Arch's
classical and comprehensive variants, QtWebEngine `.bdic` files and
myspell links are not shipped. The MPL-2.0 text is in
`/usr/share/doc/hunspell-fr/README_dict_fr.txt`, as in the zip.

## Tests

None: the zip holds data files only.
