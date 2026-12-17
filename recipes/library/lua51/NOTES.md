# library/lua51

- Upstream: https://www.lua.org/
- Releases: https://www.lua.org/ftp/ (5.1.5 is the last 5.1 release)
- Source: lua.org's release tarball.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/lua51

Lua 5.1 beside `library/lua` (5.5), for programs and modules written for
the 5.1 ABI, which LuaJIT also implements.

## Patches

The three patches of Arch's `lua51`, with headers added:

- `CVE-2014-5461.patch`: stack overflow in vararg functions (Debian's
  fix of a bug upstream lists for 5.1.5).
- `0001-shared-library.patch` (its Makefile hunk rebased onto 5.1.5's
  `$(LUA_A)` rule): builds `liblua.so` and sets the module
  root to `/usr`.
- `0002-cflags.patch`: lets `CFLAGS` replace the Makefile default.

## Build

As Arch: everything gets a 5.1 suffix (`lua5.1`, `luac5.1`,
`liblua5.1.so`, headers in `/usr/include/lua5.1`, `lua51.pc` with the
`lua5.1.pc` and `lua-5.1.pc` aliases), so it never collides with
`library/lua`. Arch's `liblua.so.5.1` compatibility links are left out:
nothing in the tree links against that name. The build runs with
`make -j1`, as Arch's `!makeflags` does. `CFLAGS` supplies `-fPIC` because
the recursive Linux target sets `MYCFLAGS` itself.

## Tests

`make test` runs `test/hello.lua`; 5.1 has no other suite.
