# Agent guide

This repository contains [devcontainer features](https://containers.dev/implementors/features/)
whose install scripts are written in [Amber](https://amber-lang.com/) and compiled to bash.
The compiled bash is checked in and published to `ghcr.io/nicoviii/devcontainer-features/<id>`.

## Layout

- `lib/*.ab` — shared Amber modules (root check, apt handling, download, checksum
  verification, install helpers). Imported by every feature.
- `src/<id>/` — one directory per feature:
  - `install.ab` — the install script **source of truth**
  - `install.sh` — **generated** by `amber build`, do not edit by hand
  - `devcontainer-feature.json` — feature metadata and options
  - `README.md` — **generated** by `devcontainer features generate-docs`, do not edit by hand
  - `NOTES.md` — optional, hand-written; its content is included in the generated README
  - `CHANGELOG.md` — hand-written, [Keep a Changelog](https://keepachangelog.com/) format
- `test/<id>/` — test scenarios (`scenarios.json`) plus one `<scenario-name>.sh` per scenario.
- `README.md` — the feature table between the `feature-table` markers is **generated** by
  `scripts/generate-readme-table.sh` from every `devcontainer-feature.json`.

## Standards

`docs/standards/` is a submodule holding the standards this repository follows; where the folder is
empty, run `git submodule update --init`. The pin moves only together with an audit against the
version it moves to, so don't merge a Dependabot pull request for it.

- **A task usually falls under several standards, and every one whose work it includes is read
  before starting.**
- **Where the repository falls short of a standard and has not declared that as deliberate, what a
  change adds follows the standard as far as it can on its own.** Where that would take structure
  the repository lacks, or moving existing code, the change follows the repository and the session
  names the gap in its answer. The task is not widened to close it.

Read before:

- `docs/standards/code-style.md` — writing or reviewing any code
- `docs/standards/architecture.md` — designing or changing module structure, types, boundaries or
  error handling, `lib/` above all
- `docs/standards/language-choice.md` — adding a script or tool, or a language
- `docs/standards/testing.md` — writing or reviewing test scenarios, or verifying a change by hand
- `docs/standards/commit-messages.md` — writing a commit message
- `docs/standards/repo-setup.md` — changing CI, hooks, the devcontainer, dependency updates,
  releases or repository settings
- `docs/standards/documentation.md` — writing or reviewing a README, `NOTES.md`, `AGENTS.md`, a
  changelog entry or a decision record
- `docs/standards/github.md` — filing, refining, labelling or closing an issue, or scoping a
  milestone
- `docs/standards/library.md` — raising what a feature needs from its users' images, upgrading
  Amber, or cutting a release

## Critical invariants

- **Generated files must stay in sync.** After editing any `.ab` file, rebuild; after editing
  `devcontainer-feature.json` or `NOTES.md`, regenerate docs (`just build`, `just docs`).
  `just check` fails if the `install.sh` or README files differ from what a fresh
  build/generation produces.
- **`lib/` changes affect every feature.** Amber inlines imports, so editing `lib/*.ab`
  requires rebuilding *all* `src/*/install.sh` files.
- **Use Amber 0.6.0-alpha** (the version CI uses; also pinned in `.devcontainer/devcontainer.json`).
  A different compiler version produces different output and trips the CI drift check.

## Commands

Every command is a recipe in the `justfile`; `just --list` shows them, and the VS Code tasks call
them. Change a command, or add a check, there and never in a workflow or task.

```bash
just check                              # every check except the feature tests; what CI's check job runs
just build                              # rebuild all generated install.sh files
just docs                               # regenerate feature READMEs and the root README's table
just test <id> --filter <substring>     # test one feature (requires docker); --filter is optional
```

`just check` regenerates the generated files and compares them with the git index, so it fails until
regenerated files, and any hand edit to the root `README.md`, are staged.

## Amber gotchas

- Inside `$ ... $` command blocks, `{expr}` interpolates, so literal `$` and `{` must be
  escaped as `\$` and `\{`.
- Interpolated values end up **unquoted** in the compiled bash — avoid passing untrusted or
  whitespace-containing values into command blocks without quoting them in the command text.
- A trailing `?` propagates failure; `main` blocks exit on the first failed `?` call.

## Conventions

- Feature options are read as uppercase environment variables (option `version` →
  `read_param("VERSION", ...)`).
- Most features install a tool and have a `version` option; `"latest"` is resolved via the
  redirect of the GitHub release page where supported (oxlint does not support it — see issue #25).
  Don't use the GitHub API for it: its rate limit is per IP address, and shared ones run out.
  The exception is `claude-mount`, which installs no tool: it declares a bind `mounts` entry in
  its `devcontainer-feature.json` and its `install.ab` only symlinks the mount into the remote
  user's home. It has no `version` option.
- Test scenarios follow the naming `<os>-<variant>` for `debian`/`ubuntu` ×
  `default`/`latest`/`specific`. The `-specific` scenarios intentionally pin an *older*
  version than the current release so the assertion proves version selection works. `roc` adds
  `-stable`, `-nightly` and `-nightly-specific` because it installs from two channels. `lefthook`
  adds `debian-latest-no-api`, which blocks `api.github.com` and stands in for every feature,
  since they share `resolve_version`. Features without a `version` option (e.g. `claude-mount`) use plain `<os>` scenario names. `scrut`
  defaults to a pinned version and has no `-latest` scenarios because upstream's latest
  release (v0.5.1) ships no assets; restore `latest` once it does (see its `NOTES.md`).
- In test scripts, wrap piped assertions for the `check` helper in `bash -c`, e.g.
  `check "just version" bash -c "just --version | grep -F '1.50.0'"` — a bare pipe would
  apply to `check`'s output instead of the command.
- An `enhancement` issue also carries a scope label, `new_feature` or `feature` (the label
  descriptions say which); without it, the issue list cannot tell new features from
  extensions of existing ones.
- A `foundation` issue carries exactly one scope label: `tooling`, `documentation`,
  `code-quality` or `security`. This is an experiment, see NicoVIII/standards#15.

## CI and releases

- `.github/workflows/ci.yml` runs `just check`, then per-feature test jobs (via
  `reusable-feature.yml`) only for features whose paths changed.
- **Release flow:** in `src/<id>/`, bump `version` in `devcontainer-feature.json`, move the
  `Unreleased` changelog section to the new version (CI reads the changelog section for the
  release notes), commit, then push a tag named `<id>-v<version>`. CI tests, publishes the
  feature to ghcr.io, and creates a GitHub release. The publish job fails if the tag's version
  differs from the one in `devcontainer-feature.json` (`just release-version <id> <tag>`).
- Actions are pinned to commit SHAs with the version in a trailing comment; Dependabot updates
  both. Keep new actions in that form.
- Keeping an `Unreleased` section in `CHANGELOG.md` between releases is expected.

## Adding a new feature

1. Copy the structure of an existing feature under `src/<id>/` and `test/<id>/`. A
   tool-installing `install.ab` is config plus `resolve_version` (`lib/download.ab`) and
   `install_verified_release` (`lib/install.ab`); use `install_release` only when upstream
   publishes no checksum file, and say so in the feature's `NOTES.md`.
   `NOTES.md` also names the apt packages the install leaves in the image: they stay on purpose,
   so that the next feature need not install them again, but never unmentioned.
2. Add the feature to the `detect-changes` filters and add a per-feature job in `ci.yml`
   (copy an existing one), plus the picker entry in `.vscode/tasks.json`.
3. Build, regenerate docs, and add test scenarios before tagging a `<id>-v0.1.0` release.
