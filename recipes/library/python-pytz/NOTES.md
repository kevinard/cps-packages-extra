# library/python-pytz

- Upstream: https://pythonhosted.org/pytz/ (https://github.com/stub42/pytz)
- Releases: https://pypi.org/project/pytz/
- Source: PyPI
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/python-dependencies.html#pytz

## Build

The toolchain requests `library/python-setuptools`, the build backend,
which the imported recipe lacked.

## Tests

Plain pytest against the built wheel in a venv. canopa-linux's pytest
recording plugin and review script are gone.
