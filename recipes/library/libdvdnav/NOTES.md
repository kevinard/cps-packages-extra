# library/libdvdnav

- Upstream: https://www.videolan.org/developers/libdvdnav.html
- Releases: https://get.videolan.org/libdvdnav/
- Source: VideoLAN's download server.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/multimedia/libdvdnav.html

## Build

As the book does, the script adds the version to the documentation
directory in `meson.build`. It then makes every installed directory mode
755; the reason is not recorded.

## Tests

None run: the book gives no test command and the release has no suite.
