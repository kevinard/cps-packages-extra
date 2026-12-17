# library/libluv

- Upstream: https://github.com/luvit/luv
- Releases: https://github.com/luvit/luv/releases
- Source: the release asset `luv-1.53.0-1.tar.gz`. The version is
  `1.53.0.1` here because CPS versions have one `-`, the revision.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libluv

## Build

Only Arch's `libluv`: the shared library `libluv.so`, `luv.h` and
`libluv.pc`, built against the system LuaJIT and libuv
(`-DLUA_BUILD_TYPE=System -DWITH_SHARED_LIBUV=ON -DBUILD_MODULE=OFF`).
Neovim links it. The `require "luv"` modules Arch builds for each Lua
version (`lua-luv`, `lua51-luv`...) are not packaged; nothing in the tree
uses them.

## Tests

None: the release tarball leaves out upstream's `tests/` directory.
