# library/jsoncpp

- Upstream: https://github.com/open-source-parsers/jsoncpp
- Releases: https://github.com/open-source-parsers/jsoncpp/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/jsoncpp

## Build

Meson, shared library only. Arch also ships the static library and a
Doxygen API reference (`jsoncpp-doc`); the tree has no Doxygen and
nothing links JsonCpp statically. The CMake package files Meson writes
are kept (Arch deletes them).

## Tests

`meson test` runs the unit tests and the JSON conformance runner
(`devel/python`), the same suites Arch's check runs by hand.

## License

`LICENSE`: public domain where recognized, MIT otherwise.
