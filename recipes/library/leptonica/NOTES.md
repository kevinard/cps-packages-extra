# library/leptonica

- Upstream: http://www.leptonica.org/ (repository: https://github.com/DanBloomberg/leptonica). The manifest homepage is the repository: leptonica.org serves no HTTPS.
- Releases: https://github.com/DanBloomberg/leptonica/releases
- Source: the project's GitHub release asset (ships a generated `configure`).
- Book: https://www.linuxfromscratch.org/blfs/view/systemd/general/leptonica.html
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/leptonica

## Build

`./configure --disable-static` with GIF, JPEG, PNG, TIFF, WebP, JPEG 2000
and zlib, as Arch has them. The recipe publishes `library/leptonica`
(`libleptonica`, headers, `lept.pc`, CMake config) and `apps/leptonica`
(the `convertfiles*`, `convertformat`, `fileinfo` and similar programs
upstream installs).

## Tests

`make check` runs the automatic regression programs in `prog/` through
`reg_wrapper.sh`.
