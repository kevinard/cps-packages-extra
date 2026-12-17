# library/libopenmpt

- Upstream: https://lib.openmpt.org/libopenmpt/
- Releases: https://lib.openmpt.org/libopenmpt/download/
- Source: the project's release server (the `+release.autotools`
  tarball).
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libopenmpt

## Build

The tarball's own `configure` with `--disable-static`, and without:

- mpg123 (`--without-mpg123`): MP3-compressed samples in modules are not
  decoded. mpg123 comes from the audio group; rebuild with
  `library/mpg123` once it is published.
- PortAudio and PulseAudio (`--without-pulseaudio`, which configure
  otherwise requires): `openmpt123` has no live audio output yet and
  renders to files (libsndfile, FLAC) or stdout. libpulse comes from the
  audio group; PortAudio is in no one's list.
- Doxygen (not in the tree): no API reference.

The recipe publishes `library/libopenmpt` and `apps/libopenmpt-tools`
(`openmpt123`).

## Tests

`make check` runs `libopenmpttest` on the bundled test modules. Nothing is
skipped.
