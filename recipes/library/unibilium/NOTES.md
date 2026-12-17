# library/unibilium

- Upstream: https://github.com/neovim/unibilium
- Releases: https://github.com/neovim/unibilium/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/unibilium

## Build

The tag archive has only `configure.ac`, so the script runs
`autoreconf -fi` as Arch does. `devel/perl` provides `pod2man` for the
section 3 man pages and `prove` for the tests.

## Tests

`make test` runs the `t/` programs under `prove`.
