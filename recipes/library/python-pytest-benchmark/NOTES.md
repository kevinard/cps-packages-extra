# library/python-pytest-benchmark

- Upstream: https://github.com/ionelmc/pytest-benchmark
- Releases: https://pypi.org/project/pytest-benchmark/
- Source: PyPI

Written for this tree as a test dependency of
`library/python-cryptography`; no book page.

## Build

It requires `library/python-py-cpuinfo2`, the maintained py-cpuinfo fork
that pytest-benchmark depends on since 5.3.

## Tests

pytest runs `tests/` against the built wheel in a venv, with `tox.ini`'s
environment (`COLUMNS=80`, `tests/` on `PYTHONPATH`) and its test
dependencies freezegun and git. `pytest.ini`'s options are passed with
`-o addopts=` without `--nbmake`, which needs nbmake, so
`tests/test_nbmake.ipynb` is not collected. Left out:

- The weaving tests, `tests/test_with_weaver.py` and
  `test_with_testcase.py::...::test_foo2`: they need aspectlib, which the
  tree does not package.
- The tests that render histograms with pygal, which the tree does not
  package: `tests/test_stats.py` (it imports `pytest_benchmark.histogram`
  at the top), the `histogram` tests (`-k`), the `test_compare` and
  `test_compare_with_unit_scale` cases of `test_cli.py`, and
  `test_rendering`, `test_regression_checks`, `test_regression_checks_inf`,
  `test_compare_1` and `test_compare_2` in `test_storage.py`. pygal needs
  the importlib-metadata backport, and its own suite lxml, pyquery and
  CairoSVG, so it was left out.
- The Mercurial cases of `tests/test_utils.py` skip themselves without
  `hg`, and the elasticsearch tests without elasticsearch.
