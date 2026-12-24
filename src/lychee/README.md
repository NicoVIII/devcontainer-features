
# Lychee (via GitHub Releases) (lychee)

lychee is a fast link checker for Markdown, HTML and other text files.

## Example Usage

```json
"features": {
    "ghcr.io/NicoVIII/devcontainer-features/lychee:0": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | The version of lychee to install, 0.24.1 or newer. Use 'latest' to install the latest version. | string | latest |

Versions before 0.24.1 do not install: the download is verified against the release's checksum
file, and upstream publishes one under this name only from 0.24.1 on.

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
