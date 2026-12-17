# apps/tree

- Upstream: https://oldmanprogrammer.net/source.php?dir=projects/tree
  (repository: https://gitlab.com/OldManProgrammer/unix-tree)
- Releases: https://gitlab.com/OldManProgrammer/unix-tree/-/tags
- Source: GitLab's archive of the `2.3.2` tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/tree.html

## Build

The makefile's `DESTDIR` is the final binary directory, not a staging
root, so the install passes `DESTDIR=$DESTDIR/usr/bin` and
`MANDIR=$DESTDIR/usr/share/man`.

## Tests

None: the package has no test suite.
