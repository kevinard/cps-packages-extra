# library/ruby-tty-editor

- Upstream: https://github.com/piotrmurach/tty-editor
- Releases: https://rubygems.org/gems/tty-editor
- Source: rubygems.org, and GitHub's archive of the `v0.7.0` tag for the
  specs.

Written for this tree: required by the regression tests of `library/tidy-html5` (`regression_testing/test.rb`); no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one. The toolchain requests the gem's runtime
dependencies for them.
