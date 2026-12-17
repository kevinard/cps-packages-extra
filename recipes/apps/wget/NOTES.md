# apps/wget

- Upstream: https://www.gnu.org/software/wget/
- Releases: https://ftp.gnu.org/gnu/wget/
- Source: ftpmirror.gnu.org, GNU's mirror redirector, then ftp.gnu.org.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/basicnet/wget.html

## Build

Built with OpenSSL. The `sed` on `src/openssl.c` is the book's
adjustment for OpenSSL 4.

## Tests

`make check` runs the upstream suite, including the Perl tests, which
need `library/perl-http-daemon` and `library/perl-io-socket-ssl`.

## Workarounds

The Perl tests run HTTP and FTP servers on both loopback addresses, so
the recipe allows `socket:inet` and `socket:inet6`.
