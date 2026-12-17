# library/perl-file-basedir

- Upstream: https://metacpan.org/dist/File-BaseDir
- Releases: https://metacpan.org/dist/File-BaseDir
- Source: CPAN, the author's directory `authors/id/:BaseDir:P/PL/PLICEASE/` on `www.cpan.org`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/perl-file-basedir

## Build

`Makefile.PL` with `MAN3EXT=3pm`, so the manual pages do not collide with
those of Perl's core modules. `perllocal.pod` and `.packlist` are not
shipped. The license file is the `LICENSE` file.

The tests run with `HOME` set to an empty directory; they use
File::Which and `xdg-user-dir` (`apps/xdg-user-dirs`).

## Tests

`make test`. The POD tests skip themselves: Test::Pod and
Test::Pod::Coverage are not in the tree.
