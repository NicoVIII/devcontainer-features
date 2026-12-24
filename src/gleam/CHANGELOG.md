# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog],
and this project adheres to [Semantic Versioning].

## [Unreleased]

### Changed

- `latest` no longer installs `curl` and `jq` into the image

### Fixed

- `latest` no longer fails when the GitHub API rate limit is used up, e.g. on CI runners or behind a shared IP address

## [0.2.1] - 2026-12-12

### Fixed

- `latest` now fails with a clear error when the GitHub API lookup fails (e.g. rate limiting) instead of trying to download a version named "null"

## [0.2.0] - 2026-04-04

### Added

- Customization for using "gleam.gleam" as extension in VS Code

## [0.1.0] - 2026-03-27

Initial release - supports version property including "latest"

<!-- Links -->
[keep a changelog]: https://keepachangelog.com/en/1.1.0/
[semantic versioning]: https://semver.org/spec/v2.0.0.html

<!-- Versions -->
[Unreleased]: https://github.com/NicoVIII/devcontainer-features/compare/gleam-v0.2.1...HEAD
[0.2.1]: https://github.com/NicoVIII/devcontainer-features/compare/gleam-v0.2.0...gleam-v0.2.1
[0.2.0]: https://github.com/NicoVIII/devcontainer-features/compare/gleam-v0.1.0...gleam-v0.2.0
[0.1.0]: https://github.com/NicoVIII/devcontainer-features/releases/tag/gleam-v0.1.0
