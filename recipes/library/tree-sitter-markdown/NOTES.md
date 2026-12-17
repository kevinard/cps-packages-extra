# library/tree-sitter-markdown

- Upstream: https://github.com/tree-sitter-grammars/tree-sitter-markdown
- Releases: https://github.com/tree-sitter-grammars/tree-sitter-markdown/tags
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/tree-sitter-markdown

## Build

The archive carries the generated `src/parser.c`, so no tree-sitter CLI
is needed. Arch regenerates it from `src/grammar.json` with
`tree-sitter generate`; the shipped file is what that produces for the
tag. The top-level Makefile builds both grammars, `markdown` and
`markdown_inline` (Arch uses the equivalent CMake build). Both get a link
in `/usr/lib/tree_sitter`.

Parsers are loaded by language name from `/usr/lib/tree_sitter/LANG.so`,
a link to the versioned library (Arch's layout; `apps/neovim` points its
`parser` runtime directory there).

## Tests

None run: the corpus tests need the tree-sitter CLI (`tree-sitter test`),
a Rust program the tree does not have in the toolchain of a C library.
