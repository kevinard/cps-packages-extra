# devel/yasm

- Upstream: https://yasm.tortall.net/
- Releases: https://www.tortall.net/projects/yasm/releases/
- Source: the project's release directory.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/yasm.html#yasm

## Build

Both `sed`s are the book's. The one on `libyasm/bitvect.h` stops it from
defining its own `bool` in C23, where `bool` is a keyword. The one on
`Makefile.in` skips building `vsyasm` and `ytasm`, which are only useful
on Windows.

## Tests

`make check` runs with `-j1`. The test scripts share one `results/`
directory and collide when run in parallel, which made a test fail
intermittently.
