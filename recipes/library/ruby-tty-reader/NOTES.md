# library/ruby-tty-reader

- Upstream: https://github.com/piotrmurach/tty-reader
- Releases: https://rubygems.org/gems/tty-reader
- Source: rubygems.org, and GitHub's archive of the `v0.9.0` tag for the
  specs.

Written for this tree: a dependency of `library/ruby-tty-prompt`; no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one. The toolchain requests the gem's runtime
dependencies for them.

The spec helper sets up Bundler, which would need every gem of the
Gemfile (coverage and benchmark tools); the script deletes that line.
