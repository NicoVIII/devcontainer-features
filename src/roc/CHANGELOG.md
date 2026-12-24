# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog],
and this project adheres to [Semantic Versioning].

## [Unreleased]

### Changed

- `latest` and `nightly` no longer install `curl` and `jq` into the image

### Fixed

- `latest` and `nightly` no longer fail when the GitHub API rate limit is used up, e.g. on CI runners or behind a shared IP address

## [0.2.0] - 2026-12-13

### Added

- Stable Roc releases can be installed, e.g. `"version": "0.1.0"`
- `"version": "nightly"` installs the newest nightly

### Changed

- **Breaking:** `latest`, which is also the default, now installs the newest stable release instead of the newest nightly

### Migration

- To stay on the newest nightly, set `"version": "nightly"`. Pinned nightlies need no change.

## [0.1.1] - 2026-12-12

### Fixed

- `latest` now fails with a clear error when the GitHub API lookup fails (e.g. rate limiting) instead of trying to download a version named "null"

## [0.1.0] - 2026-08-23

Initial release - installs the Roc nightly compiler, supports the version property including
"latest".

<!-- Links -->
[keep a changelog]: https://keepachangelog.com/en/1.1.0/
[semantic versioning]: https://semver.org/spec/v2.0.0.html

<!-- Versions -->
[Unreleased]: https://github.com/NicoVIII/devcontainer-features/compare/roc-v0.2.0...HEAD
[0.2.0]: https://github.com/NicoVIII/devcontainer-features/compare/roc-v0.1.1...roc-v0.2.0
[0.1.1]: https://github.com/NicoVIII/devcontainer-features/compare/roc-v0.1.0...roc-v0.1.1
[0.1.0]: https://github.com/NicoVIII/devcontainer-features/releases/tag/roc-v0.1.0
