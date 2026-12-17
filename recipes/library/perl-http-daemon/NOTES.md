# library/perl-http-daemon

- Upstream: https://github.com/libwww-perl/HTTP-Daemon
- Releases: https://metacpan.org/dist/HTTP-Daemon
- Source: CPAN, the author's directory `authors/id/O/OA/OALDERS/` on
  `www.cpan.org`.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/perl-modules.html#perl-http-daemon

## Build

Module::Build::Tiny names manual pages with Perl's own `man3ext` and
ignores `--config man3ext=3pm`, so the script renames them to `*.3pm` in
`blib` before installing. That keeps them distinct from the `*.3` pages of
Perl's core modules, which a dual-life module would otherwise collide with.

It builds with `Build.PL`, which uses Module::Build::Tiny, so the
toolchain requests `perl-module-build-tiny`.

The installer writes `.packlist` entries with the `$DESTDIR` prefix. A
Python step rewrites them to the installed paths and checks that each
listed file is in the payload, which is why the toolchain requests
`devel/python`.

## Tests

The tests run an HTTP::Daemon on the IPv4 and IPv6 loopback addresses,
so the recipe allows `socket:inet` and `socket:inet6`. The toolchain
requests `perl-test-needs`, an upstream test requirement. A scan of the
perl drafts' tests for socket use and missing dependencies added both.
