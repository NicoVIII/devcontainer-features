Gleam needs Erlang at runtime, which this feature does not install. Install it
separately — through another feature or by hand: https://gleam.run/install/ubuntu-linux/erlang/

The install adds the apt packages `ca-certificates` and `wget`, with their dependencies, where
the image lacks them, and leaves them there.
