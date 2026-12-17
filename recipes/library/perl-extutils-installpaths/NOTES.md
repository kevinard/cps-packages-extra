# library/perl-extutils-installpaths

- Upstream: https://metacpan.org/release/ExtUtils-InstallPaths
- Releases: https://metacpan.org/dist/ExtUtils-InstallPaths
- Source: CPAN, the author's directory `authors/id/L/LE/LEONT/` on
  `cpan.metacpan.org`.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/perl-deps.html#perl-extutils-installpaths

## Build

`Makefile.PL` runs with `MAN3EXT=3pm`, so the manual pages are `*.3pm`,
distinct from the `*.3` pages of Perl's core modules, which a dual-life
module would otherwise collide with.

ExtUtils::InstallPaths loads ExtUtils::Config, both in its tests and at
runtime, so the toolchain requests `perl-extutils-config` and the
manifest requires it. The imported draft had neither, and its tests
failed on the missing module.

The installer writes `.packlist` entries with the `$DESTDIR` prefix. A
Python step rewrites them to the installed paths and checks that each
listed file is in the payload, which is why the toolchain requests
`devel/python`.
