# library/ruby-thor

- Upstream: https://github.com/rails/thor
- Releases: https://rubygems.org/gems/thor
- Source: rubygems.org, and GitHub's archive of the `v1.5.0` tag for the
  specs.

Written for this tree: required by the regression tests of `library/tidy-html5` (`regression_testing/test.rb`); no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one.

The spec helper measures coverage with SimpleCov and Coveralls, which
the tree does not package; the script deletes those lines. WebMock
(`library/ruby-webmock`) stubs the downloads that the `get` action
specs make.

The quality specs list the files with `git ls-files`, so the toolchain
adds `devel/git` and the script indexes the tree in a new repository.
