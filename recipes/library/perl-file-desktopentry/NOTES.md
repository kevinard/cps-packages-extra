# library/perl-file-desktopentry

- Upstream: https://metacpan.org/dist/File-DesktopEntry
- Releases: https://metacpan.org/dist/File-DesktopEntry
- Source: CPAN, the author's directory `authors/id/:DesktopEntry:M/MI/MICHIELB/` on `www.cpan.org`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/perl-file-desktopentry

## Build

`Makefile.PL` with `MAN3EXT=3pm`, so the manual pages do not collide with
those of Perl's core modules. `perllocal.pod` and `.packlist` are not
shipped. The license file is `README.md`, whose last section states the license (the dist has no license file).

## Tests

`make test`. The POD tests skip themselves: Test::Pod and
Test::Pod::Coverage are not in the tree.
