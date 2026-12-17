# library/python-shtab

- Upstream: https://github.com/iterative/shtab
- Releases: https://pypi.org/project/shtab/
- Source: the PyPI sdist, which carries the tests.
- Arch: https://gitlab.archlinux.org/archlinux/packaging/packages/python-shtab

## Build

setuptools with setuptools-scm (version from `PKG-INFO`). As Arch does,
the script generates shtab's own bash and zsh completions with the
installed module.

## Tests

`pytest -o addopts=`: upstream's `addopts` need pytest-cov. The shell
tests run `bash` and `zsh` (`system/bash`, `apps/zsh`); `tests/test_click.py`
imports click, which the tree does not package, and is ignored.
The Zsh tests wait for the prompt after `compinit` completes before
sending their completion requests. The patch also keeps the PTY's command
echo from matching the prompt marker.
