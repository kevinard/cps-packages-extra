# library/ruby-webmock

- Upstream: https://github.com/bblimke/webmock
- Releases: https://rubygems.org/gems/webmock
- Source: rubygems.org, and GitHub's archive of the `v4.2.0` tag for the
  tests.

Written for this tree as a test dependency of `library/ruby-thor`; no
book page.

## Tests

The gem does not ship its tests, so they run from the tag's tree, after a
check that its `lib/` is identical to the installed one. The script runs
upstream's `test` (Test::Unit) and `minitest` Rake tasks without Rake:
it loads their test files. Both suites stub `Net::HTTP`, from the standard
library.

The RSpec suite in `spec/` does not run. Its helper loads every HTTP
client WebMock has an adapter for (httpclient, curb, em-http-request,
patron, typhoeus, excon, http, async-http) and serves on WEBrick; the
tree packages none of them.
