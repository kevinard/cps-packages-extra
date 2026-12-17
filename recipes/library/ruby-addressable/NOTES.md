# library/ruby-addressable

- Upstream: https://github.com/sporkmonger/addressable
- Releases: https://rubygems.org/gems/addressable
- Source: rubygems.org, and GitHub's archive of the `addressable-2.10.0`
  tag for the specs.

Written for this tree as a dependency of `library/ruby-webmock`; no book
page.

## Tests

The gem does not ship its specs, so they run from the tag's tree, after a
check that its `lib/` is identical to the installed one. They need
`library/ruby-rspec-its`. The spec helper sets up Bundler, which would
need every gem of the Gemfile (coverage and documentation tools); the
script deletes that line. The Net::HTTP compatibility spec serves on
loopback, so the sandbox allows inet sockets.

The tree does not package `idn-ruby`, so Addressable uses its pure-Ruby
IDNA code, and the specs of the libidn-based implementation skip
themselves.
