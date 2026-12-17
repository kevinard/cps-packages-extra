# library/argon2

- Upstream: https://github.com/P-H-C/phc-winner-argon2
- Releases: https://github.com/P-H-C/phc-winner-argon2/tags (20190702 is the last release)
- Source: GitHub's archive of the `20190702` tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/argon2

## Build

`make` with Arch's variables: `OPTTARGET=none` (no `-march=native`),
`LIBRARY_REL=lib`. The static archive is removed. `library/argon2` holds
the library; `apps/argon2` the `argon2` tool.

## Tests

`make test` runs the test vectors.
