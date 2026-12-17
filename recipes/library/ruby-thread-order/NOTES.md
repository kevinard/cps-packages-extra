# library/ruby-thread-order

- Upstream: https://github.com/JoshCheek/thread_order
- Releases: https://rubygems.org/gems/thread_order
- Source: rubygems.org

Written for this tree as a test dependency of `library/ruby-rspec`; no
book page.

## Tests

The gem ships its specs, and they run with `rspec` in a copy of the
installed gem.

`is implemented without depending on the stdlib` checks that
thread_order loads no `monitor.rb` or `thread.rb`, unless they were
loaded before it, but compares the basenames with full paths. RubyGems
loads `monitor.rb` at startup since Ruby 3.3, so the script fixes the
comparison in the spec with `sed`.
