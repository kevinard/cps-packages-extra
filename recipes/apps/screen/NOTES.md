# apps/screen

- Upstream: https://www.gnu.org/software/screen/
- Releases: https://ftp.gnu.org/gnu/screen/
- Source: GNU's FTP server, with ftpmirror.gnu.org as a second URL.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/screen.html

## Build

Configured with canopa-linux's recorded options, among them
`--enable-socket-dir=/run/screen` and `--disable-pam`.

The BLFS development book no longer installs `screen` setuid root, so
the script clears the setuid bit. Without it, `screen` cannot create its
socket directory, so the package ships a tmpfiles.d entry that creates
`/run/screen` as a root-owned mode 1777 directory, which `screen`
accepts.

## Tests

The book says there is no test suite, but the release has a real
`check` target, and `make check` runs it with `SCREENDIR` pointing at a
private socket directory in the build tree.
