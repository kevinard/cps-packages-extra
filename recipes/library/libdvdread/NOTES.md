# library/libdvdread

- Upstream: https://www.videolan.org/developers/libdvdnav.html (VideoLAN's
  page for libdvdnav and libdvdread)
- Releases: https://get.videolan.org/libdvdread/
- Source: VideoLAN's download server.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/libdvdread.html

## Build

As the book does, the script adds the version to the documentation
directory in `meson.build`. The toolchain requests `library/libdvdcss`,
which libdvdread uses to read encrypted discs.

## Tests

None run: the package has no test suite.
