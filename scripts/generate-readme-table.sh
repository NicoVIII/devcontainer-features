#!/usr/bin/env bash
# Regenerates the feature table in README.md from each src/*/devcontainer-feature.json,
# so the versions listed there cannot drift from the ones published.
set -euo pipefail

readonly repo_url="https://github.com/NicoVIII/devcontainer-features"
readonly readme="README.md"
readonly start_marker="<!-- feature-table:start -->"
readonly end_marker="<!-- feature-table:end -->"

feature_row() {
  jq -r --arg repo "$repo_url" \
    '"| [\(.id)](src/\(.id)) | \(.description) | [\(.version)](\($repo)/releases/tag/\(.id)-v\(.version)) |"' \
    "$1"
}

feature_table() {
  echo "| Feature | Description | Version |"
  echo "| --- | --- | --- |"
  for metadata in src/*/devcontainer-feature.json; do
    feature_row "$metadata"
  done
}

if ! grep -qxF "$start_marker" "$readme" || ! grep -qxF "$end_marker" "$readme"; then
  echo "$readme is missing the $start_marker / $end_marker markers" >&2
  exit 1
fi

# The table goes through ENVIRON because awk -v would interpret backslashes in it.
TABLE="$(feature_table)" awk -v start="$start_marker" -v end="$end_marker" '
  $0 == start { print; print ENVIRON["TABLE"]; skipping = 1; next }
  $0 == end { skipping = 0 }
  !skipping { print }
' "$readme" > "$readme.tmp"
mv "$readme.tmp" "$readme"
