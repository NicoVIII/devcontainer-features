# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog],
and this project adheres to [Semantic Versioning].

## [Unreleased]

### Changed

- `latest` no longer installs `curl` and `jq` into the image

### Fixed

- `latest` no longer fails when the GitHub API rate limit is used up, e.g. on CI runners or behind a shared IP address

## [0.1.2] - 2026-12-12

### Changed

- Propose `0.6.0-alpha` instead of the outdated `0.5.1-alpha` for the `version` option

### Fixed

- `latest` now fails with a clear error when the GitHub API lookup fails (e.g. rate limiting) instead of trying to download a version named "null"

## [0.1.1] - 2026-04-05

### Changed

- Customization now includes `amber-lsp-publisher.amber-lsp` extension instead of `ph0enixkm.amber-language`

## [0.1.0] - 2026-04-04

Initial release - supports version property including "latest"

<!-- Links -->
[keep a changelog]: https://keepachangelog.com/en/1.1.0/
[semantic versioning]: https://semver.org/spec/v2.0.0.html

<!-- Versions -->
[Unreleased]: https://github.com/NicoVIII/devcontainer-features/compare/amber-v0.1.2...HEAD
[0.1.2]: https://github.com/NicoVIII/devcontainer-features/compare/amber-v0.1.1...amber-v0.1.2
[0.1.1]: https://github.com/NicoVIII/devcontainer-features/compare/amber-v0.1.0...amber-v0.1.1
[0.1.0]: https://github.com/NicoVIII/devcontainer-features/releases/tag/amber-v0.1.0
