# apps/fzf

- Upstream: https://github.com/junegunn/fzf
- Releases: https://github.com/junegunn/fzf/releases
- Source: GitHub's archive of the `v0.75.0` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/fzf

## Build

The modules come from `fzf-0.75.0-vendor.tar.gz`, which `sources.sh`
writes with `tools/go-vendor.sh`. `go build` runs directly instead of
`make`, whose Makefile reads the version and revision from git; the
version is passed as Arch does and the revision is `tarball`. External
linking (`-linkmode=external`), as Arch patches the Makefile to do, gives
the binary the GNU build ID CPS's stripper needs. The layout is Arch's:
shell integration in `/usr/share/fzf`, the fish key bindings, and the Vim
plugin in `/usr/share/vim/vimfiles`.

## Tests

`go test ./...` runs the unit tests.

## License

fzf is MIT. Go links the vendored modules and the standard library
statically: the script installs the modules' license files under
`usr/share/licenses/fzf/vendor/`, and the expression adds their licenses
(tcell: Apache-2.0; golang.org/x and Go itself: BSD-3-Clause).
