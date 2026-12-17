# library/ruby-tty-cursor

- Upstream: https://github.com/piotrmurach/tty-cursor
- Releases: https://rubygems.org/gems/tty-cursor
- Source: rubygems.org, and GitHub's archive of the `v0.7.1` tag for the
  specs.

Written for this tree: a dependency of `library/ruby-tty-reader`; no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one.
