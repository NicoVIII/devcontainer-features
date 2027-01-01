The image needs glibc 2.34 or newer (checked for zizmor 1.34.0), so Debian 12 or Ubuntu 22.04 at
least. On an older one the install fails.

The download is not verified against a checksum, because upstream publishes no checksum file.

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.
