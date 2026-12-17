# library/tree-sitter-vim

- Upstream: https://github.com/tree-sitter-grammars/tree-sitter-vim
- Releases: https://github.com/tree-sitter-grammars/tree-sitter-vim/tags
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/tree-sitter-vim

## Build

The archive carries the generated `src/parser.c`, so no tree-sitter CLI
is needed. Arch regenerates it from `src/grammar.json` with
`tree-sitter generate`; the shipped file is what that produces for the
tag. Upstream ships no Makefile at this tag (Arch runs `tree-sitter build`), so
the script compiles `src/parser.c` and `src/scanner.c` into
`libtree-sitter-vim.so` with `cc -O2 -std=c11 -fPIC`, as `tree-sitter
build` does, and installs the highlight, fold and injection queries to
`/usr/share/tree-sitter/queries/vim` as Arch does.

Parsers are loaded by language name from `/usr/lib/tree_sitter/LANG.so`,
a link to the versioned library (Arch's layout; `apps/neovim` points its
`parser` runtime directory there).

## Tests

None run: the corpus tests need the tree-sitter CLI (`tree-sitter test`),
a Rust program the tree does not have in the toolchain of a C library.
