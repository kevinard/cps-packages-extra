# apps/unzip

- Upstream: https://infozip.sourceforge.net/UnZip.html (inactive since 2009)
- Releases: https://sourceforge.net/projects/infozip/files/
- Source: Info-ZIP's SourceForge downloads, as Arch.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/unzip

## Patches

Info-ZIP has released nothing since 6.0, so every distribution carries
the same fixes. The recipe applies Arch's series in Arch's order: 29
patches from Fedora's package (https://src.fedoraproject.org/rpms/unzip)
and two of Arch's own (`CVE-2021-4217.patch`, and `CVE-2022-0529.patch`,
which also fixes CVE-2022-0530). They were applied in sequence and
regenerated as plain diffs, so each applies with `--fuzz=0` (Arch applies
the last one with `-F3`); each file's header names the original.

- `0001`-`0008`: non-executable stack, file descriptor leaks, overflow and
  symlink fixes, `-Wformat-security`, Valgrind errors, the `-X` option.
- `CVE-2014-8139`, `-8140`, `-8141`, `0012`, `0013`: overflows in
  extra-field and size handling.
- `0014`, `0015`: convert non-UTF-8 file names with iconv (ALT Linux).
- `CVE-2016-9844`, `0017` (timestamps), `CVE-2018-1000035`,
  `CVE-2018-18384`, `0020` (unterminated string).
- `0021`-`0029`: zip bomb detection (CVE-2019-13232) and the switch to
  turn it off.
- `CVE-2021-4217`, `CVE-2022-0529`.

## Build

`unix/Makefile` with Arch's defines (Unicode, large files, bzip2 through
`library/bzip2`); man pages go to `/usr/share/man`.

## Tests

`make -f unix/Makefile check` extracts and tests `testmake.zip`.
The build accepts a toolchain that leaves its compiler and linker flags unset.
