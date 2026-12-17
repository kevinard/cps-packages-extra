# library/libvterm

- Upstream: https://www.leonerd.org.uk/code/libvterm/ (repository: https://github.com/neovim/libvterm mirrors it)
- Releases: https://launchpad.net/libvterm/+download
- Source: the release tarball on Launchpad, where upstream publishes.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libvterm

## Build

Upstream's Makefile builds through `libtool`, so the toolchain requests
`devel/libtool`; `CFLAGS=-O2` replaces its empty default. The static
library and `.la` file are removed. Two packages: `library/libvterm` and
`apps/libvterm-tools` (`unterm`, `vterm-ctrl`, `vterm-dump`).

## Tests

`make test` runs the `t/*.test` scripts with `t/run-test.pl` (Perl);
Arch runs none.
