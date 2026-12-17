# library/wildmidi

- Upstream: https://github.com/Mindwerks/wildmidi
- Releases: https://github.com/Mindwerks/wildmidi/releases
- Source: the release asset on GitHub.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/wildmidi

## Build

The player uses ALSA; OSS is turned off. The library (LGPL-3.0) goes to
`library/wildmidi`, the `wildmidi` player (GPL-3.0) to `apps/wildmidi`.
Like Arch, the recipe adds a `WildMIDI.pc` link to `wildmidi.pc`. No
`wildmidi.cfg` is installed: it names a set of patches the system would
have to ship (Arch ships none either).

## Tests

Upstream has no test suite.
