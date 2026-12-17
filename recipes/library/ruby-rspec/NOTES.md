# library/ruby-rspec

- Upstream: https://rspec.info/ (repository: https://github.com/rspec/rspec)
- Releases: https://rubygems.org/gems/rspec
- Source: the five gems from rubygems.org, and GitHub's archive of the
  `rspec-core-v3.13.7` tag of the monorepo for the specs.

Written for this tree as the test framework of the Ruby gem recipes and of
`devel/ruby`'s `test-syntax-suggest`; no book page.

## Build

One package holds RSpec's five gems: `rspec` 3.13.2 (the version of the
recipe), `rspec-core` 3.13.7, `rspec-expectations` 3.13.6, `rspec-mocks`
3.13.9 and `rspec-support` 3.13.8, the latest of each. They are released
together from one repository, and the `rspec-core-v3.13.7` tag holds all
five at those versions. A new release of any of them bumps the revision.
Each gem's license goes to `/usr/share/licenses/ruby-rspec/GEM/`.

## Tests

The gems do not ship their specs, so they run from the tag's tree. The
script first checks that each gem's `lib/` there is identical to the
installed one, then runs the specs of `rspec-support`,
`rspec-expectations`, `rspec-mocks` and `rspec-core` as upstream's CI
does: with the tree's `exe/rspec` and every gem's `lib/` on the load
path, where the CallerFilter specs look for them.

The toolchain adds `devel/git`: each gem's library-wide check lists its
files with `git ls-files`, so the script indexes the tree in a new
repository. `library/ruby-coderay` is there for the syntax highlighting
the formatter specs check. The DRb and bisect specs serve on loopback, so
the sandbox allows inet sockets.

Not run, and deleted from the tree, since each gem's library-wide check
loads every spec file:

- The specs that use Aruba: `rspec-core`'s `spec/integration` specs
  that run `rspec` in a subprocess, `spec/rspec/core_spec.rb`, and
  `rspec-mocks`'s `spec/rspec/mocks_spec.rb` and
  `spec/integration/rails_support_spec.rb`, with
  `spec/support/aruba_support.rb`, which `rspec-core`'s spec helper
  loads. Aruba comes with Cucumber, which the tree does not package.
- The Cucumber features (`features/`), for the same reason.

`library/ruby-thread-order` is a bootstrap request (its own specs run
with RSpec); a build without it also deletes the two specs that use it
(`rspec-core`'s `memoized_helpers_spec.rb` and `rspec-support`'s
`reentrant_mutex_spec.rb`).
