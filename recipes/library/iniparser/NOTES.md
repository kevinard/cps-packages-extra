# library/iniparser

- Upstream: https://github.com/ndevilla/iniparser
- Releases: https://github.com/ndevilla/iniparser/tags
- Source: GitHub's archive of the release tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/iniparser

## Build

Shared library only (`BUILD_STATIC_LIBS=OFF`), no Doxygen docs or examples.

## Tests

The suite uses the Unity test framework, which `test/CMakeLists.txt` clones
with FetchContent. The recipe downloads Unity 2.6.1 (the tag upstream pins)
as a second source from ThrowTheSwitch's GitHub and points
`FETCHCONTENT_SOURCE_DIR_UNITY` at it. Unity's runner generator is a Ruby
script, so `devel/ruby` is requested.

The tests are built with AddressSanitizer. Its leak checker stops the
process with ptrace, so the recipe allows `syscall:ptrace`.
