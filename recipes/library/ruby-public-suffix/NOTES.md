# library/ruby-public-suffix

- Upstream: https://simonecarletti.com/code/publicsuffix-ruby/ (repository:
  https://github.com/weppos/publicsuffix-ruby)
- Releases: https://rubygems.org/gems/public_suffix
- Source: rubygems.org, and GitHub's archive of the `v7.1.0` tag for the
  tests.

Written for this tree as a dependency of `library/ruby-addressable`; no
book page.

## Tests

The gem does not ship its tests, so they run from the tag's tree, after a
check that its `lib/` is identical to the installed one. The script loads
each `test/**/*_test.rb`, as upstream's Rake test task does, without Rake
and Bundler.

The test helper loads `minitest-reporters` and Mocha, which the tree does
not package and no test uses; the script deletes those lines.
