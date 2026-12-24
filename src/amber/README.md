
# Amber (via GitHub Releases) (amber)

A language compiled to Bash. A modern, type-safe programming language that catches bugs and errors at compile time.

## Example Usage

```json
"features": {
    "ghcr.io/NicoVIII/devcontainer-features/amber:0": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | The version of Amber to install. Use 'latest' to install the latest version. | string | latest |

## Customizations

### VS Code Extensions

- `amber-lsp-publisher.amber-lsp`

The install adds the apt packages `bc`, `ca-certificates`, `wget` and `xz-utils`, with their
dependencies, where the image lacks them, and leaves them there. Scripts compiled by Amber can
need `bc` at runtime.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
