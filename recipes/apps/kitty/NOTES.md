# apps/kitty

- Upstream: https://sw.kovidgoyal.net/kitty/
- Releases: https://github.com/kovidgoyal/kitty/releases
- Source: upstream's release archive and the Go modules pinned in its
  `go.mod` and `go.sum`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/kitty

## Build

Build both the Wayland and X11 backends using upstream's Linux packaging
target. The Slang compiler generates the bundled shaders. Runtime users
who compile their own shaders can install `devel/shader-slang`. CPS
handles updates and stripping. `kitten` uses external linking for a GNU
build ID. Its vendored modules' notices are installed with the license.

The package links to the installed Symbols Nerd Font Mono. The private
shell-integration files live with Kitty. A remote host can install just
`apps/kitty-terminfo`.

## Tests

Check the installed launchers and run the upstream terminal parser and
Go CLI tests. The parser suite is temporarily copied into the launcher's
private Python directory. The full suite includes tests that start graphical sessions
or need extra shells and system services.
