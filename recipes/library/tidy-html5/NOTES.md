# library/tidy-html5

- Upstream: https://www.html-tidy.org/ and https://github.com/htacg/tidy-html5
- Releases: https://github.com/htacg/tidy-html5/tags
- Source: GitHub's archive of the `5.8.0` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/tidy-html5.html#tidy-html5

The recipe publishes `library/tidy-html5` (libtidy and headers) and
`apps/tidy-html5` (`tidy` and `tab2space`).

## Patches

- `0001-tidy-html5-5-8-0-cmake4-fixes-1.patch`: BLFS's patch. CMake 4
  dropped compatibility with projects that require a version below 3.5;
  the patch raises the minimum version range and fixes the custom
  commands that build the manual pages. Submitted upstream as
  https://github.com/htacg/tidy-html5/pull/1140.

## Build

`BUILD_TAB2SPACE=ON` builds `tab2space`, which the script installs by
hand; the static `libtidy.a` is removed. Both follow the book.

## Tests

Upstream's regression suite runs: `regression_testing/test.rb test`
tidies every case in the `access`, `github`, `legacy` and `xml` sets with
the freshly built `build/cmake/tidy` and compares the output, the report
and the exit status with the `-expects` directories. The book says there
is no test suite; upstream documents this one in `README/TESTING.md`.

`test.rb` is Ruby and loads `thor` and `tty-editor` through Bundler, so
the toolchain requests `devel/ruby`, `library/ruby-thor` and
`library/ruby-tty-editor`. The script deletes `Gemfile.lock`, which pins
the gem versions of 2021 (thor 1.1.0, tty-editor 0.6.0): Bundler then
resolves the Gemfile against the installed gems without a network.
It also adds `logger` to the Gemfile: `test.rb` requires it, and since
Ruby 3.5 it is a bundled gem, which Bundler loads only when the Gemfile
names it.
Result: 391 of 391 cases pass; `test.rb test` exits non-zero when any
case fails. There is no way to run the suite without Ruby: upstream replaced its
shell scripts with `test.rb`.
