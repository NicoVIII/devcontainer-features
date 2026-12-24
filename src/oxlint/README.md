
# Oxlint (via GitHub Releases) (oxlint)

Oxlint is a high-performance linter for JavaScript and TypeScript built on the Oxc compiler stack.

## Example Usage

```json
"features": {
    "ghcr.io/NicoVIII/devcontainer-features/oxlint:0": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | The version of Oxlint to install. Installing 'latest' is not supported yet. | string | 1.68.0 |

## Customizations

### VS Code Extensions

- `oxc.oxc-vscode`

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
