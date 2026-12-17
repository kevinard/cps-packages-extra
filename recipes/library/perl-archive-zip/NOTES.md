# library/perl-archive-zip

- Upstream: https://metacpan.org/dist/Archive-Zip
- Releases: https://metacpan.org/dist/Archive-Zip
- Source: CPAN (`www.cpan.org`).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/perl-modules.html#perl-archive-zip

## Build

`Makefile.PL` runs with `MAN3EXT=3pm`, so the manual pages are `*.3pm`,
distinct from the `*.3` pages of Perl's core modules, which a dual-life
module would otherwise collide with.

- The toolchain requests libarchive's tools: the tests check the
  archives they write with `unzip -t`, and `apps/libarchive-tools` ships
  `unzip` as a link to `bsdunzip`. Without it those checks skip. The
  module itself does not need them at run time.
- MakeMaker writes `$DESTDIR` into the `.packlist`; an inline Python
  script (hence `devel/python` in the toolchain) strips the prefix and
  checks every entry against the staged files.

## Tests

`make test TEST_VERBOSE=1` runs the module's suite.
