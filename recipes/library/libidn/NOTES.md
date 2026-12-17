# library/libidn

- Upstream: https://www.gnu.org/software/libidn/
- Releases: https://ftp.gnu.org/gnu/libidn/
- Source: ftpmirror.gnu.org, GNU's mirror redirector.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/libidn.html

## Build

As the book does, the script copies the `doc` directory, minus its build
files and generated man and Texinfo sources, into
`usr/share/doc/libidn-1.44`. The recipe publishes `library/libidn` (the
library, headers, documentation, Emacs Lisp, Info manual, translations,
section 3 man pages) and `apps/libidn-tools` (`idn` and its man page).

## Tests

`make check` runs in `tests/` only; the reason is not recorded.
