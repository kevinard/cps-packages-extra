# library/ruby-wisper

- Upstream: https://github.com/krisleech/wisper
- Releases: https://rubygems.org/gems/wisper
- Source: rubygems.org, and GitHub's archive of the `v2.0.1` tag for the
  specs.

Written for this tree: a dependency of `library/ruby-tty-reader`; no book page.

## Build

The gemspec takes its file list from `git ls-files`, so the repository's
`bin/console` and `bin/setup` helpers became gem executables; the
script removes their `/usr/bin` wrappers.

## Tests

The gem ships its specs, but they run from the tag's tree like the
other gems', after a check that its `lib/` is identical to the installed
one. RSpec comes from `library/ruby-rspec`.

The spec helper reports coverage to Coveralls, which the tree does not
package; the script deletes those lines.

## License

The gem ships no license file; its README.md carries the MIT notice, which
the script installs as `LICENSE`.
