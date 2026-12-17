# library/vpl-gpu-rt

- Upstream: https://github.com/intel/vpl-gpu-rt
- Releases: https://github.com/intel/vpl-gpu-rt/releases
- Source: GitHub's archive of the `intel-onevpl-26.3.5` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/vpl-gpu-rt

## Build

Configured as Arch does (`MFX_ENABLE_AENC=ON`, `-DNDEBUG`), without
Arch's patch that only turns off verbose Makefiles (the script uses
Ninja). The runtime (`libmfx-gen`) is what `library/libvpl` dispatches
to on this hardware; it drives the GPU through libva and so requires
`library/intel-media-driver`, as Arch's package does. The runtime does
not link libvpl: it carries its own copy of the API headers.

## Tests

None. The release has no test suite (`BUILD_TESTS` builds nothing that
registers with ctest), and Arch builds with `BUILD_TESTS=OFF`.
