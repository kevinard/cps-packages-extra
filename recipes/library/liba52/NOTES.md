# library/liba52

- Upstream: https://git.adelielinux.org/community/a52dec (a52dec, the
  project that ships liba52)
- Releases: https://distfiles.adelielinux.org/source/a52dec/
- Source: Adélie Linux's distfiles server. VideoLAN took over a52dec but
  publishes no 0.8.0 tarball; https://code.videolan.org/videolan/liba52
  has the tag.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/liba52.html

## Build

As the book does, the library is built with `-fPIC` and the script also
installs the internal header `a52_internal.h` and `doc/liba52.txt`. It
then makes every installed directory mode 755; the reason is not
recorded.

The recipe publishes `library/liba52` (the library, headers and
documentation) and `apps/liba52-tools` (`a52dec`, `extract_a52` and their
man pages).

## Tests

`make check` runs. canopa-linux's Python guard that hashed the test inputs
before and after the run was removed, and with it the `devel/python`
request.
