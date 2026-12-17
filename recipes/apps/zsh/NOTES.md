# apps/zsh

- Upstream: https://www.zsh.org/
- Releases: https://www.zsh.org/pub/
- Source: the project's download directory.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/zsh.html

## Build

Configured as the book does, with the startup files in `/etc/zsh` (the
`sed` on `Doc/*` updates the documented paths) and capabilities, GDBM
and PCRE enabled. The HTML and plain-text manuals are built with
`makeinfo`; the PDF manual is not, since it needs TeX. `/etc/zsh/zprofile`
is the book's.

The toolchain requests `devel/groff` and `system/util-linux`, which the
build uses to generate the help pages, and `devel/texinfo` for the
manuals. `/etc/shells` is not written here: `system/login-shells` owns
it for every alternative login shell.

## Tests

`make check` runs the upstream suite.
