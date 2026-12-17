# apps/hunspell-en

- Upstream: http://wordlist.aspell.net/ (SCOWL; repository: https://github.com/en-wl/wordlist)
- Releases: https://sourceforge.net/projects/wordlist/files/speller/
- Source: SCOWL's SourceForge release files, as Arch.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hunspell-en

## Build

Only the US dictionary (`en_US-large`, linked as `en_US`), which is the
one in use; Arch also builds en_AU, en_CA and en_GB packages from their
own zips. Arch's QtWebEngine `.bdic` conversions and
`/usr/share/myspell/dicts` links are not shipped. bsdtar
(`apps/libarchive-tools`) extracts the zip.

## Tests

None: the zip holds data files only.
