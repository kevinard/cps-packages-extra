# library/ruby-coderay

- Upstream: https://github.com/rubychan/coderay
- Releases: https://rubygems.org/gems/coderay
- Source: rubygems.org, and GitHub's archive of the `v1.1.3` tag for the
  tests.

Written for this tree as a test dependency of `library/ruby-rspec`, whose
formatter specs check its syntax highlighting; no book page.

## Patches

- `0001-fix-tests-for-ruby-3-array-subclasses.patch`: upstream commit
  c1c1503474, in master but in no release. Since Ruby 3.0, `flatten` on a
  subclass of `Array` returns an `Array`, which broke two unit tests.
  It changes only the tests.

## Tests

The gem does not ship its tests, so they run from the tag's tree, after a
check that its `lib/` is identical to the installed one. The script runs
upstream's `test` task without Rake: the functional and unit suites, and
the specs. Every suite loads SimpleCov, which the tree does not package;
the script deletes those lines.

RSpec needs this gem, so it is a bootstrap request, and a build without it
skips the specs; `--bump-stale` rebuilds it once RSpec is published.

Not run: the executable tests (`test/executable`), which need
shoulda-context, a gem the tree does not package.
