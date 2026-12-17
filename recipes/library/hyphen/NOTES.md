# library/hyphen

- Upstream: https://github.com/hunspell/hyphen
- Releases: https://github.com/hunspell/hyphen/tags
- Source: GitHub's archive of the `v2.8.10` tag, as Arch;
  `autoreconf` generates `configure`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/hyphen

## Build

The recipe publishes `library/hyphen` (libhyphen, headers and the Perl
`substrings.pl` that compiles pattern files) and `apps/hyphen-en` (the
US English patterns, linked for the other English locales as Arch does).
Arch's `/usr/share/myspell/dicts` compatibility links are not shipped.

## Tests

`make check` hyphenates the test word lists in `tests/`.
