# Working in cps-packages-extra

Extra package recipes for Canopa OS, published under the `canopa-extra`
publisher with [CPS](https://github.com/kevinard/cps). Read
[README.md](README.md) for the layout and [CONTRIBUTING.md](CONTRIBUTING.md)
for recipe rules.

This repository is configured by [repo.kdl](repo.kdl) and managed with
[canopa-tools](https://github.com/kevinard/canopa-tools), run with
`tools/canopa-tools.sh`. It uses the CPS commit from `cps.pin`.

## Before changing a recipe

- Read its `NOTES.md` first and update it in the same change.
- Every byte of `build.kdl`, its manifests, and its pinned patches hashes into
  the build attestation. `NOTES.md` is not hashed.
- Recipes build against upstream caches declared in `repo.kdl` (override with
  `--upstream PUBLISHER=CACHE_DIR` or `CPS_TREE_UPSTREAM_<PUBLISHER>`).

## Published versions are immutable

A published version (listed in `.cache/rolling/published.tsv`, or
`.cache/tracks/NAME/published.tsv` on a release branch) cannot change. Before
editing `build.kdl`, a manifest, or a patch of a published version, bump its
revision once:

```sh
tools/canopa-tools.sh bump recipes/CATEGORY/NAME
```

An unpublished version needs no bump.

A checkout with a `TRACK` file is a release branch ([docs/tracks.md](docs/tracks.md)):
`canopa-tools bump` adds the `.NAME.N` suffix there, builds use `.cache/tracks/NAME/`
against upstream matching `NAME` track repositories, and a worktree shares the
main checkout's cache through `CPS_TREE_CACHE` (or `--cache`). A fix lands on
`main` first.

## Pins and sources

- Never edit digests by hand. After changing a manifest, patch, or source URL,
  run `tools/canopa-tools.sh update-pins recipes/CATEGORY/NAME`.
- Downloads are cached by file name in `.cache/distfiles`. Replace a stale file
  if a fetch fails with a length or digest mismatch.

## Commands

| Command | What it does |
| --- | --- |
| `tools/canopa-tools.sh check [--distfiles]` | Pins, build order, and manifest rules. Run before handing work back. |
| `tools/canopa-tools.sh lint` | Manifest publisher, forbidden prefixes, placeholders, and track suffixes. |
| `tools/canopa-tools.sh bump RECIPE...` | Bumps recipe revision for `main` or active `TRACK`. |
| `tools/canopa-tools.sh update-pins [PATH...]` | Downloads missing sources and repins manifests/sources. |
| `tools/canopa-tools.sh try CATEGORY/NAME` | Builds and signs one recipe without publishing. Log is `.cache/try/CATEGORY-NAME/build.log`. `canopa-tools build` adopts the bundle if unchanged. |
| `tools/canopa-tools.sh build [--keep-going] [CATEGORY/NAME...]` | Builds and publishes new or changed recipes into `canopa-extra`. |
| `tools/canopa-tools.sh image [--root DIR] [PACKAGE...]` | Smoke-tests published packages in a scratch image. |
| `tools/canopa-tools.sh mint-track NAME` | Starts numeric release track `NAME` from rolling. Only when asked. |
| `tools/bump-cps.sh COMMIT` | Moves `cps.pin` to another CPS commit. |

Test a recipe change with `canopa-tools try` and `canopa-tools check` before handing
work back. Run full builds detached with `setsid -f` (never `nohup`, which
passes ignored SIGHUP into the sandbox).

## The build sandbox

- Offline, UNIX sockets only unless `sandbox { allow ... }` lifts what tests
  need (e.g. `"socket:inet"` `"socket:inet6"` for loopback).
- Read-only root, unprivileged `builder`, no writes under `/usr`, `/etc`, or
  `/var`.
- CPS exports `DESTDIR`; test suites that run their own install step need
  `env -u DESTDIR`.
- Build toolchains do not run triggers; recipes that need schemas/catalogs
  build a private copy.
- Python recipes pass `--ignore-installed` to `pip3 install --root`.

## Git

Commit and push only when the maintainer asks.
