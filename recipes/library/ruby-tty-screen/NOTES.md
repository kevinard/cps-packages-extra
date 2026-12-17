# library/ruby-tty-screen

- Upstream: https://github.com/piotrmurach/tty-screen
- Releases: https://rubygems.org/gems/tty-screen
- Source: rubygems.org, and GitHub's archive of the `v0.8.2` tag for the
  specs.

Written for this tree: a dependency of `library/ruby-tty-reader`; no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one.

The script runs `spec/unit`, as upstream's `spec` task does. The
performance specs in `spec/perf` need rspec-benchmark, which the tree
does not package, and upstream runs them separately.
