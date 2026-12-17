# library/luajit

- Upstream: https://luajit.org/ and https://github.com/LuaJIT/LuaJIT
- Releases: LuaJIT releases from git (https://luajit.org/download.html);
  BLFS's dated snapshots are in https://anduin.linuxfromscratch.org/BLFS/luajit/.
- Source: `anduin.linuxfromscratch.org`. The tarball is a snapshot BLFS
  makes itself; upstream publishes no release tarball.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/luajit.html#luajit

## Build

- `make amalg` builds the amalgamated core, and the static library is
  deleted after installation, as the book does.
- Two packages: `library/luajit` (library, headers, the `jit.*` Lua
  modules in `usr/share/luajit-2.1`, empty Lua module directories) and
  `devel/luajit` (the `luajit` interpreter and its manual page).

## Tests

None: the snapshot ships no test suite, and the book gives no test
target.
