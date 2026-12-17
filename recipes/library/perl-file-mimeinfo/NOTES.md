# library/perl-file-mimeinfo

- Upstream: https://metacpan.org/dist/File-MimeInfo
- Releases: https://metacpan.org/dist/File-MimeInfo
- Source: CPAN, the author's directory `authors/id/:MimeInfo:M/MI/MICHIELB/` on `www.cpan.org`.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/perl-file-mimeinfo

## Build

`Makefile.PL` with `MAN3EXT=3pm`, so the manual pages do not collide with
those of Perl's core modules. `perllocal.pod` and `.packlist` are not
shipped. The license file is `README.md`, whose last section states the license (the dist has no license file).

`mimetype` and `mimeopen` go to `/usr/bin`; xdg-open uses mimeopen
on desktops it does not recognize (niri among them).

## Tests

`make test`. The POD tests skip themselves: Test::Pod and
Test::Pod::Coverage are not in the tree.
