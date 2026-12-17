# system/jfsutils

- Upstream: https://jfs.sourceforge.net/
- Releases: https://jfs.sourceforge.net/project/pub/ (no development
  since 2011)
- Source: the project's download directory on jfs.sourceforge.net.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/postlfs/jfsutils.html#jfsutils

## Patches

- `0001-jfsutils-1-1-15-gcc10-fix-1.patch`: BLFS's patch, adapted from
  openSUSE. It fixes the build with GCC 10 (for example by making
  `xchklog_buffer` static). Upstream status unknown: there has been no
  development since 2011.

## Build

As the book does, two `sed` edits add the `sys/types.h` and
`sys/sysmacros.h` includes that newer glibc no longer pulls in. The
install puts the tools in `/sbin`; the script moves them to `/usr/sbin`,
which the merged-`/usr` step folds into `/usr/bin`.

## Tests

None: the book prescribes no upstream test target.
