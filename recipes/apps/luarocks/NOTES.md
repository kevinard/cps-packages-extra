# apps/luarocks

- Upstream: https://luarocks.org/ (repository: https://github.com/luarocks/luarocks)
- Releases: https://luarocks.org/releases/
- Source: the release tarball from luarocks.org.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/luarocks

## Build

As Arch's `luarocks` and `lua-luarocks`: the `luarocks` and
`luarocks-admin` commands run on Lua 5.5 (`devel/lua`) with their modules
in `/usr/share/lua/5.5/luarocks`. `/etc/luarocks/config-5.5.lua` and
`config-5.1.lua` (for `--lua-version 5.1`, pointing at `lua5.1` and
`/usr/include/lua5.1`) are preserved configuration: LuaRocks reads its
system configuration only from its `SYSCONFDIR`. Arch's 5.2 to 5.4
configurations, its pacman hooks and its shell completion files are not
packaged.

The rockspec line deleted by `sed` pins the 3.12.2 tag (Arch does the
same; https://github.com/luarocks/luarocks/issues/1851).

At run time LuaRocks downloads with `curl`, packs rocks with `zip` and
unpacks them with `unzip`; the package requires all three. `configure`
fails without `unzip`, so the toolchain requests `apps/unzip` too.

## Tests

None run: upstream's `spec/` suite needs busted and network access to
luarocks.org.
