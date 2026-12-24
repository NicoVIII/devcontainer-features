
# Gleam (via GitHub Releases) (gleam)

Gleam is a friendly language for building type-safe systems that scale!

## Example Usage

```json
"features": {
    "ghcr.io/NicoVIII/devcontainer-features/gleam:0": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | The version of Gleam to install. Use 'latest' to install the latest version. | string | latest |

## Customizations

### VS Code Extensions

- `gleam.gleam`

Gleam needs Erlang at runtime, which this feature does not install. Install it
separately — through another feature or by hand: https://gleam.run/install/ubuntu-linux/erlang/

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
