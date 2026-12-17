# library/sdbus-cpp

- Upstream: https://github.com/Kistler-Group/sdbus-cpp
- Releases: https://github.com/Kistler-Group/sdbus-cpp/releases
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/sdbus-cpp

## Build

Not in any group's list: `apps/hyprpolkitagent` requires it. Built without
the `sdbus-c++-xml2cpp` code generator (Arch builds it; nothing here uses
it, and it would need expat). The Markdown docs go in the `doc` facet.

## Tests

The tests install themselves (and a D-Bus system policy under `/etc`), so
they are built in a second tree, `build-tests`, and only the unit tests
run. The integration tests need a system bus that accepts the
`org.sdbuscpp.integrationtests` policy, which the sandbox does not have.
