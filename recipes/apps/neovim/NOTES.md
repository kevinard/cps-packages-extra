# apps/neovim

- Upstream: https://neovim.io/ (repository: https://github.com/neovim/neovim)
- Releases: https://github.com/neovim/neovim/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/neovim

## Build

CMake with Arch's options: `-DUSE_BUNDLED=OFF` (every dependency from the
tree: libuv, LuaJIT, LPeg for 5.1, libluv, unibilium, libvterm,
msgpack-c, utf8proc, tree-sitter), translations on. The desktop file,
AppStream data and icon are installed as Arch does.

Arch's six bundled-language parsers are separate recipes
(`library/tree-sitter-{c,lua,markdown,query,vim,vimdoc}`, the same tag
archives `cmake.deps/deps.txt` pins). They install to
`/usr/lib/tree_sitter`, and `usr/share/nvim/runtime/parser` links there,
as in Arch. Arch also writes an `/etc/xdg/nvim/sysinit.vim` that adds
`/usr/share/vim/vimfiles` to the runtime path, for Vim plugins from Arch
packages; no package in this tree installs there, so it is left out.

## Tests

Arch's check only: `nvim --version` and a headless start and quit. The
unit and functional suites need busted, luassert and other rocks that
the build downloads from luarocks.org.
