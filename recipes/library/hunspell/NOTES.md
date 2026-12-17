# library/hunspell

- Upstream: https://hunspell.github.io/ (repository: https://github.com/hunspell/hunspell)
- Releases: https://github.com/hunspell/hunspell/releases
- Source: the release asset of the `v1.7.6` tag (`configure` generated).
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/hunspell.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hunspell

## Build

Configured as Arch does (the curses UI, readline). The recipe publishes
`library/hunspell` (libhunspell-1.7, plus the unversioned
`libhunspell.so` link Arch adds) and `apps/hunspell` (hunspell, the
affix and dictionary tools, their man pages and translations; the
ispellaff2myspell script needs Perl, which is not required). Dictionaries
are separate packages (`apps/hunspell-en`, `apps/hunspell-fr`) and install
into `/usr/share/hunspell`.

## Tests

`make check` runs the suite in `tests/`.
