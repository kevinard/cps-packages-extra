# library/gnustep-base

The GNUstep Foundation library uses the Clang and libobjc2 runtime
configured by `devel/gnustep-make`. The source tarball matches Arch's
SHA-512 pin. The build runs the upstream tests with `make check`,
pointed at the staged Foundation resources for tests that read the
property-list DTD or time zone data. The socket tests use loopback.
The host lookup batch omits assertions against public DNS.
The HTTP connection and URL callback tests use a loopback fixture. The
connection test omits its request to Google's HTTPS server. The
independent TLS tests still run.
The installation rules use `which` to locate the man-page compressor.
`GSTLSCredentials +selfSigned:` runs GnuTLS's `certtool`, so the toolchain
(for `base/GSTLS/basic.m`) and the package both require `apps/gnutls`.
[GNUstep Base release](https://github.com/gnustep/libs-base/releases/tag/base-1_32_0) · [Arch recipe](https://gitlab.archlinux.org/archlinux/packaging/packages/gnustep-base)
