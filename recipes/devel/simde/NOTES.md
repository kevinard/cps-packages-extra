# devel/simde

- Upstream: https://github.com/simd-everywhere/simde
- Releases: https://github.com/simd-everywhere/simde/releases
- Source: GitHub's tag archive, as Arch uses.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/simde

## Build

Meson installs the headers and pkg-config metadata. Kitty uses these
headers to compile portable SIMD implementations.
The signed 32-bit NEON multiply-by-scalar fallback uses unsigned
multiplication and reinterprets the result to preserve wrapping semantics.

## Tests

The upstream Meson suite uses its standalone test runners with both
native instructions and portable implementations.
