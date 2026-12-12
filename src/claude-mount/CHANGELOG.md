# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog],
and this project adheres to [Semantic Versioning].

## [Unreleased]

## [0.1.1] - 2026-12-12

### Fixed

- Fail the install when `~/.claude` already exists as a real directory or file instead of silently creating the link inside it

## [0.1.0] - 2026-07-18

Initial release - bind-mounts the host's ~/.claude into the container and links it into the
remote user's home.

<!-- Links -->
[keep a changelog]: https://keepachangelog.com/en/1.1.0/
[semantic versioning]: https://semver.org/spec/v2.0.0.html

<!-- Versions -->
[Unreleased]: https://github.com/NicoVIII/devcontainer-features/compare/claude-mount-v0.1.1...HEAD
[0.1.1]: https://github.com/NicoVIII/devcontainer-features/compare/claude-mount-v0.1.0...claude-mount-v0.1.1
[0.1.0]: https://github.com/NicoVIII/devcontainer-features/releases/tag/claude-mount-v0.1.0
