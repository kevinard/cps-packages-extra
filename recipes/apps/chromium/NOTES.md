# apps/chromium

The recipe builds Chromium from its lite source release. It builds GN
from the revision in Chromium's dependency list and pins Chromium's
matching Clang, Rust, libclang, TypeScript and esbuild as build inputs.
Node.js, Go, Python and the desktop libraries come from Canopa.
[Chromium source releases](https://commondatastorage.googleapis.com/chromium-browser-official/) · [Arch recipe](https://gitlab.archlinux.org/archlinux/packaging/packages/chromium)

The GN bootstrap unsets `build/sandbox`'s `CFLAGS`, `CXXFLAGS` and `LDFLAGS`
and passes `--allow-warnings` to `build/gen.py`: GN is an unshipped build
tool whose own flags append `-Werror` and `-Wno-format` (conflicting with
`-Werror=format-security` and GCC 16's `-Wcomment`). Because
`use_sysroot = false`, the toolchain also includes `library/mitkrb`
(`<gssapi.h>`), `library/curl` (Crashpad's `<curl/curl.h>`), `library/libcap`
and the X11 extension headers Chromium probes directly.

The patches carried by Arch accept the system Node.js version, use
Canopa's Python for GN actions and adapt Chromium to current glibc
seccomp and terminal headers. The browser uses GTK and enables PipeWire
screen sharing. The recipe uses an unprofiled release build without
ThinLTO, CFI or Widevine. It ships Chromium's sandbox helper and checks
the staged launcher's version.
