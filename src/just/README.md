
# Just (via GitHub Releases) (just)

just is a handy way to save and run project-specific commands.

## Example Usage

```json
"features": {
    "ghcr.io/NicoVIII/devcontainer-features/just:0": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | The version of Just to install. Use 'latest' to install the latest version. | string | latest |

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
