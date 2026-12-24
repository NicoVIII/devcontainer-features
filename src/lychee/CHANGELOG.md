# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog],
and this project adheres to [Semantic Versioning].

## [Unreleased]

### Changed

- `latest` no longer installs `curl` and `jq` into the image

### Fixed

- `latest` no longer fails when the GitHub API rate limit is used up, e.g. on CI runners or behind a shared IP address

## [0.1.0] - 2026-12-24

Initial release - installs lychee 0.24.1 or newer, verified against the release's checksum, and supports the version property including "latest"

<!-- Links -->
[keep a changelog]: https://keepachangelog.com/en/1.1.0/
[semantic versioning]: https://semver.org/spec/v2.0.0.html

<!-- Versions -->
[Unreleased]: https://github.com/NicoVIII/devcontainer-features/compare/lychee-v0.1.0...HEAD
[0.1.0]: https://github.com/NicoVIII/devcontainer-features/releases/tag/lychee-v0.1.0
