# apps/rofimoji

- Upstream: https://github.com/fdw/rofimoji
- Releases: https://github.com/fdw/rofimoji/releases
- Source: GitHub's archive of the tag.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/rofimoji

## Build

A hatchling wheel installed with pip. As Arch, the script deletes the
`include` list from `pyproject.toml` first: with it, the wheel holds only
the data files and not the `picker` modules. The man page is installed
from `src/picker/docs`.

At run time rofimoji calls a selector (`apps/rofi`), a clipboard tool
(`apps/wl-clipboard`) and a typer (`apps/wtype`); like Arch, the package
does not require them, since any of several tools will do.

## Tests

None: the repository has no test suite.
