# library/ruby-tty-prompt

- Upstream: https://github.com/piotrmurach/tty-prompt
- Releases: https://rubygems.org/gems/tty-prompt
- Source: rubygems.org, and GitHub's archive of the `v0.23.1` tag for the
  specs.

Written for this tree: a dependency of `library/ruby-tty-editor`; no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one. The toolchain requests the gem's runtime
dependencies for them.
