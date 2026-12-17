# library/ruby-rspec-its

- Upstream: https://github.com/rspec/rspec-its
- Releases: https://rubygems.org/gems/rspec-its
- Source: rubygems.org

Written for this tree as a test dependency of `library/ruby-addressable`;
no book page.

## Tests

The gem ships its specs, and they run with `rspec` in a copy of the
installed gem. The Cucumber feature (`features/its.feature`) does not
run: the tree does not package Cucumber.
