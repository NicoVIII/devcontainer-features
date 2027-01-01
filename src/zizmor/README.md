
# zizmor (via GitHub Releases) (zizmor)

zizmor is a static analysis tool that finds security issues in GitHub Actions workflows.

## Example Usage

```json
"features": {
    "ghcr.io/NicoVIII/devcontainer-features/zizmor:0": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | The version of zizmor to install. Use 'latest' to install the latest version. | string | latest |

The image needs glibc 2.34 or newer (checked for zizmor 1.34.0), so Debian 12 or Ubuntu 22.04 at
least. On an older one the install fails.

The download is not verified against a checksum, because upstream publishes no checksum file.

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
