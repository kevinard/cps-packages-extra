# Accounts that own packaged files

Manifests name the owner and group of a file, `root` unless stated otherwise.
Any account that owns or groups a packaged file must be created by a
`sysusers.d` file in the same package or in a required package (including
`canopa` packages).

`tools/lint.sh` rejects a manifest that names an account missing from the table
below.

## Accounts

The table is parsed by `tools/lint.sh`: the first column is the account name.

| Name | Created by | Owns packaged files in | Notes |
| --- | --- | --- | --- |
| root | every image | every package | ID 0 |

## Adding an account

1. Ship a `usr/lib/sysusers.d/NAME.conf` (or require the `canopa` package that
   creates it) and declare `sysusers "NAME.conf"` in the manifest if owned here.
2. Name it in the manifest action as `owner="NAME"` or `group="NAME"`.
3. Add a row to the table above in the same commit.
