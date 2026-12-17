# library/perl-b-cow

- Upstream: https://metacpan.org/dist/B-COW
- Releases: https://metacpan.org/dist/B-COW
- Source: CPAN (`cpan.metacpan.org`).
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/perl-deps.html#perl-b-cow

## Build

`Makefile.PL` runs with `MAN3EXT=3pm`, so the manual pages are `*.3pm`,
distinct from the `*.3` pages of Perl's core modules, which a dual-life
module would otherwise collide with.

- XS module: MakeMaker installs the `.so` read-only, and CPS strips it in
  place, so the script makes it writable (`chmod u+w`).
- MakeMaker writes `$DESTDIR` into the `.packlist`; an inline Python
  script (hence `devel/python` in the toolchain) strips the prefix and
  checks every entry against the staged files.

## Tests

`make test TEST_VERBOSE=1` runs the module's suite.
