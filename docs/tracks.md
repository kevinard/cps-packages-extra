# Release tracks

`main` is rolling `canopa-extra`: every change lands there and `canopa-tools build`
publishes it to `.cache/rolling/repo` against rolling `canopa`.

A release track, such as `2027`, matches the `canopa` release track of the same
name. Its recipes live on branch `release/NAME` (with a `TRACK` file containing
`NAME`), and its packages live in `.cache/tracks/NAME/repo`, built against
`canopa`'s `NAME` track repository.

A track name is numeric, so its revision suffix orders cleanly in CPS.

## Mint a track

Wait until `canopa`'s `NAME` track is minted in `cps-packages` and rolling
`canopa-extra` has published every recipe at `HEAD`:

```sh
git switch main
tools/canopa-tools.sh build --keep-going  # nothing left to build
tools/canopa-tools.sh mint-track 2027
```

`canopa-tools mint-track` checks that every recipe at `HEAD` is published in
`.cache/rolling`, branches `.cache/tracks/2027/repo` from rolling with
`cps repo branch`, hard-links bundles, tags `HEAD` as `track/2027`, and creates
`release/2027` with a `TRACK` file. It pushes nothing.

## Build a track

Build from a worktree of the release branch, sharing the main checkouts' caches:

```sh
git worktree add ../cps-packages-extra-2027 release/2027
cd ../cps-packages-extra-2027
export CPS_TREE_CACHE=$HOME/projects/cps-packages-extra/.cache
export CPS_TREE_UPSTREAM_CANOPA=$HOME/projects/cps-packages/.cache
tools/canopa-tools.sh build --keep-going
tools/canopa-tools.sh try apps/example
tools/canopa-tools.sh image
```

`canopa-tools` reads `TRACK` and automatically resolves `canopa` from
`$CPS_TREE_UPSTREAM_CANOPA/tracks/NAME/repo` (override with `--upstream canopa=DIR`).

## Change a recipe on a track

Every change on a release branch appends `.NAME.N` to the revision:

```sh
tools/canopa-tools.sh bump recipes/CATEGORY/NAME
```

As in `cps-packages`, land fixes newest-first: `canopa-tools build` checks that
rolling `canopa-extra` and every track minted after this one publish each
package at a higher version (or not at all) so hosts moving forward to rolling
or a newer track never downgrade.

## Client configuration

On a host following `canopa` track `2027`, add `canopa-extra` on the matching
track:

```sh
sudo cps publisher add https://packages.example.org/canopa-extra-2027/ --track 2027
```

When moving a host to a newer track, switch both publishers before running a
single `cps upgrade` so cross-repo ABI changes solve together:

```sh
sudo cps publisher set-track canopa 2029 --url https://packages.example.org/canopa-2029/ --tuf-root ...
sudo cps publisher set-track canopa-extra 2029 --url https://packages.example.org/canopa-extra-2029/ --tuf-root ...
sudo cps upgrade
```

## End a track

When a track's support ends, mark it end-of-life with its successor track:

```sh
repo=$EXTRA_CACHE/tracks/2027/repo
cps repo end-of-life --repo "$repo" --key "$EXTRA_CACHE/keys/canopa-extra.der" \
    --base "$(cat "$repo/current")" --successor 2029
```
