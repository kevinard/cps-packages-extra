# library/ruby-tty-color

- Upstream: https://github.com/piotrmurach/tty-color
- Releases: https://rubygems.org/gems/tty-color
- Source: rubygems.org, and GitHub's archive of the `v0.6.0` tag for the
  specs.

Written for this tree: a dependency of `library/ruby-pastel`; no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one.
