# library/perl-http-message

- Upstream: https://github.com/libwww-perl/HTTP-Message
- Releases: https://metacpan.org/dist/HTTP-Message
- Source: CPAN, the author's directory `authors/id/O/OA/OALDERS/` on
  `cpan.metacpan.org`.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/perl-deps.html#perl-http-message

## Build

`MAN3EXT=3pm` keeps the module's manual pages distinct from those of the
dual-life modules in Perl's core. `make install` sets `SITEARCHEXP`
inside `$DESTDIR`, so MakeMaker reads earlier installation records only
from the fresh staging tree.

The installer writes `.packlist` entries with the `$DESTDIR` prefix. A
Python step rewrites them to the installed paths and checks that each
listed file is in the payload, which is why the toolchain requests
`devel/python`.

## Tests

The toolchain requests `perl-test-needs` and `perl-try-tiny`, upstream
test requirements.
