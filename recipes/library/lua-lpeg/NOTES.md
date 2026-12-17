# library/lua-lpeg

- Upstream: https://www.inf.puc-rio.br/~roberto/lpeg/
- Releases: the same page lists the current tarball
- Source: the author's release tarball. Arch installs the luarocks
  `.src.rock`, which wraps the same tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/lpeg

## Build

The module is built twice with upstream's makefile, against the Lua 5.5
headers (`library/lua-lpeg`, `/usr/lib/lua/5.5/lpeg.so`) and the 5.1
headers (`library/lua51-lpeg`, `/usr/lib/lua/5.1/lpeg.so`). The 5.1 build
is the one LuaJIT loads; Neovim's build finds it there. Each package also
carries `re.lua`. Arch's 5.2, 5.3 and 5.4 builds are not packaged.

The tarball has no license file; the MIT license is the last section of
`lpeg.html`, which is installed as the license.

## Tests

`test.lua` runs with `lua` and with `lua5.1` against each build.
