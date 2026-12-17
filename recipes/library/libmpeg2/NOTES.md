# library/libmpeg2

- Upstream: https://libmpeg2.sourceforge.net/
- Releases: https://download.videolan.org/contrib/libmpeg2/
- Source: VideoLAN's `contrib` directory, which keeps the third-party
  tarballs VLC builds with. The project's download page links
  `https://libmpeg2.sourceforge.io/files/libmpeg2-0.5.1.tar.gz`, which
  returns 404 (checked 2026-12-02), and its SourceForge file area holds
  only old releases. VideoLAN hosts libmpeg2's repository (the site's
  source browser is trac.videolan.org), so its copy is the closest to
  upstream.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/libmpeg2.html

## Build

As the book does, the script turns the `static const` tables in
`libmpeg2/idct_mmx.c` into plain `static`. It then makes every installed
directory mode 755; the reason is not recorded.

The recipe publishes `library/libmpeg2` (the libraries, headers and
documentation) and `apps/libmpeg2-tools` (`mpeg2dec`, `extract_mpeg2`,
`corrupt_mpeg2` and the man pages).

## Tests

`make check` runs. canopa-linux's Python guard that hashed the test inputs
before and after the run was removed, and with it the `devel/python`
request.
