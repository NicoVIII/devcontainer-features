`version` selects between two channels:

| `version` | Installs |
| --- | --- |
| `latest` (default) | newest stable release from [roc-lang/roc][releases] |
| `0.1.0` | that release; 0.1.0 is the oldest supported |
| `nightly` | newest nightly from [roc-lang/nightlies][nightlies] |
| `2026-08-22-db56022` | that nightly: the release tag without its `nightly-` prefix, though the full tag works too. Nightlies older than **2026-08-06** cannot be installed. |

The alpha releases in `roc-lang/roc` come from the previous compiler and are not supported.

`latest` and `nightly` can bring a different compiler on a rebuild, and Roc's syntax is still
changing; pin a version for reproducible builds. The compiler is a single static binary
needing no extra packages, but adds 200-300 MB to the image.

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.

[releases]: https://github.com/roc-lang/roc/releases
[nightlies]: https://github.com/roc-lang/nightlies/releases
