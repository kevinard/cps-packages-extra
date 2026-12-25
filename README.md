# Canopa OS extra packages

Build recipes for third-party software outside the core OS and Canopa Desktop
repositories, published under the `canopa-extra` publisher with
[CPS](https://github.com/kevinard/cps).

Core OS packages live in [cps-packages](https://github.com/kevinard/cps-packages)
(`canopa`) and first-party desktop packages live in
[cps-packages-desktop](https://github.com/kevinard/cps-packages-desktop)
(`canopa-desktop`). This repository is configured declaratively by
[repo.kdl](repo.kdl) and managed with
[canopa-tools](https://github.com/kevinard/canopa-tools).

## Layout

| Path | What it holds |
| --- | --- |
| `repo.kdl` | Declarative tree configuration (`publisher`, `worker-environment`, `upstream`, `forbid-prefix`). |
| `cps.pin` | Exact CPS commit this tree is written for. |
| `canopa-tools.pin` | Commit of canopa-tools that runs this tree. |
| `recipes/CATEGORY/NAME/` | One recipe: `build.kdl`, manifest templates, `NOTES.md`, and checked-in sources/patches. |
| `tools/` | `canopa-tools.sh` (run the pinned canopa-tools), `cps.sh` (locate/build pinned `cps`), `bump-cps.sh`, and `cargo-vendor.sh` / `go-vendor.sh` for `sources.sh`. |
| `docs/` | [Release tracks](docs/tracks.md) and [accounts that own packaged files](docs/accounts.md). |
| `.cache/` | Build outputs, keys, distfiles, and local repository. Git-ignored. |

## Quickstart

Requires an x86_64 Linux host with Bubblewrap, unprivileged user namespaces,
and a built `canopa` repository under `../cps-packages/.cache` (override with
`--upstream canopa=DIR` or `CPS_TREE_UPSTREAM_CANOPA`):

```sh
tools/canopa-tools.sh check               # pins, build order, and manifest rules
tools/canopa-tools.sh try apps/example    # build and sign one recipe without publishing
tools/canopa-tools.sh build --keep-going  # build and publish new or changed recipes
tools/canopa-tools.sh image apps/example  # install into a scratch image and verify
```

## Day-to-day

```sh
tools/canopa-tools.sh bump recipes/apps/example  # bump revision before editing a published version
$EDITOR recipes/apps/example/build.kdl
tools/canopa-tools.sh update-pins recipes/apps/example
tools/canopa-tools.sh try apps/example
tools/canopa-tools.sh build apps/example
tools/canopa-tools.sh check
```

Override the local cache directory with `--cache DIR` or `CPS_TREE_CACHE`, and
the signing key with `--key PATH` or `CPS_TREE_KEY`.

`main` is rolling (`canopa-extra` `rolling`). Supported releases follow
matching [release tracks](docs/tracks.md) on `release/NAME` branches.

See [CONTRIBUTING.md](CONTRIBUTING.md) for recipe conventions.
