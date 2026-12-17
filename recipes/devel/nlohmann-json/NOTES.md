# devel/nlohmann-json

- Upstream: https://json.nlohmann.me/ (repository: https://github.com/nlohmann/json)
- Releases: https://github.com/nlohmann/json/tags
- Sources:
  - GitHub's archive of the `v3.12.0` tag.
  - `nlohmann/json_test_data` at commit `a1375cea09d2`, a GitHub commit
    archive of the test data, passed through `JSON_TestDataDirectory`.
- Book: https://www.linuxfromscratch.org/blfs/view/13.1-systemd/general/nlohmann-json.html#nlohmann-json

## Tests

The upstream CTest suite runs. Four CMake integration tests clone the
local source as a Git repository, so the script commits the unpacked
release into a throwaway repository first, with fixed dates and no
system or global Git config. That is why the toolchain requests
`devel/git`. No source file changes.
