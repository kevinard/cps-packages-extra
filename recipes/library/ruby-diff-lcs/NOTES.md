# library/ruby-diff-lcs

- Upstream: https://github.com/halostatue/diff-lcs
- Releases: https://rubygems.org/gems/diff-lcs
- Source: rubygems.org

Written for this tree as a dependency of `library/ruby-rspec`; no book
page. RSpec 3.13 requires diff-lcs below 2.0, so this is the 1.6 series.

## Tests

The gem ships its specs, and they run with `rspec` in a copy of the
installed gem (RSpec puts its `lib/` first on the load path).
`library/ruby-rspec` needs this gem, so it is a bootstrap request, and a
build without it runs no specs; `--bump-stale` rebuilds it once RSpec is
published.

## License

MIT, the Perl Artistic license, or GPL-2.0-or-later, at the user's
choice (`LICENCE.md`); the package ships all three texts.
