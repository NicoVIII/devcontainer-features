Versions before 0.24.1 do not install: the download is verified against the release's checksum
file, and upstream publishes one under this name only from 0.24.1 on.

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.
