#!/usr/bin/env bash
# stash-name.sh — generate a stash folder name from the current time and a slug.
# Usage: stash-name.sh "<slug>"
set -euo pipefail

slug="${1:?usage: stash-name.sh \"<slug>\"}"
# slug: lowercase, spaces->dashes, strip non-alphanumeric-dash
clean="$(printf '%s' "$slug" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9-' '-')"
clean="${clean#-}"
clean="${clean%-}"
stamp="$(date +%Y-%m-%d_%H-%M)"
printf '%s-%s\n' "$stamp" "$clean"
