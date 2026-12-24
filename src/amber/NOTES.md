The install adds the apt packages `bc`, `ca-certificates`, `wget` and `xz-utils`, with their
dependencies, where the image lacks them, and leaves them there. Scripts compiled by Amber can
need `bc` at runtime.
