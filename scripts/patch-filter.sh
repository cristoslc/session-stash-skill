#!/usr/bin/env bash
# patch-filter.sh — emit `git diff` filtered to a file map.
# Usage: patch-filter.sh <git-tag-or-head> <file-map-file>
#
# The file map is a sidecar listing session-relevant paths (one per line).
# Only those paths are included in the diff, so parallel sessions' unrelated
# uncommitted work is excluded.
set -euo pipefail

base="${1:?usage: patch-filter.sh <git-tag-or-head> <file-map-file>}"
mapfile="${2:?usage: patch-filter.sh <git-tag-or-head> <file-map-file>}"

if [[ ! -f "$mapfile" ]]; then
    printf 'patch-filter: file map not found: %s\n' "$mapfile" >&2
    exit 1
fi

# Build a pathspec list from the map (strip comments and blanks).
tmpfile="$(mktemp)"
trap 'rm -f "$tmpfile"' EXIT
grep -v '^\s*#' "$mapfile" | grep -v '^\s*$' > "$tmpfile" || true

if [[ ! -s "$tmpfile" ]]; then
    printf 'patch-filter: file map is empty; nothing to diff.\n' >&2
    exit 0
fi

# Read pathspecs into an array.
paths=()
while IFS= read -r line; do
    paths+=("$line")
done < "$tmpfile"

# Uncommitted diff against the given base, restricted to mapped paths.
git diff --no-color "$base" -- "${paths[@]}"
