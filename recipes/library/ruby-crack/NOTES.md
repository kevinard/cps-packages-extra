# library/ruby-crack

- Upstream: https://github.com/jnunemaker/crack
- Releases: https://rubygems.org/gems/crack
- Source: rubygems.org, and GitHub's archive of the `v1.0.1` tag for the
  tests.

Written for this tree as a dependency of `library/ruby-webmock`; no book
page. Its dependencies, `bigdecimal` and `rexml`, are bundled gems of
`devel/ruby`.

## Tests

The gem does not ship its tests, so they run from the tag's tree, after a
check that its `lib/` is identical to the installed one. The script loads
each `test/**/*_test.rb`, as upstream's Rake test task does, without Rake
and Bundler.
