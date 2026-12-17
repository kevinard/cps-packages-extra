# library/ruby-pastel

- Upstream: https://github.com/piotrmurach/pastel
- Releases: https://rubygems.org/gems/pastel
- Source: rubygems.org, and GitHub's archive of the `v0.8.0` tag for the
  specs.

Written for this tree: a dependency of `library/ruby-tty-prompt`; no book page.

## Tests

The gem does not ship its specs, so they run from the tag's tree with
`rspec` (`library/ruby-rspec`), after a check that its `lib/` is
identical to the installed one. The toolchain requests the gem's runtime
dependencies for them.

Three `ColorParser` specs build their input with `Pastel.new`, which
enables colors only when standard output is a color terminal. The specs
run under `script` (from `system/util-linux`) with `TERM=xterm`.
