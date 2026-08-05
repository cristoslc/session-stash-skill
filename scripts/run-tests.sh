#!/usr/bin/env bash
# run-tests.sh — the project's test command.
# Runs the bats suite in tests/ and shellcheck on scripts/.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> bats tests"
bats "$here"/../tests/*.bats

echo "==> shellcheck"
if command -v shellcheck >/dev/null 2>&1; then
    shellcheck "$here"/../scripts/*.sh
else
    echo "shellcheck not installed; skipping."
fi

echo "==> all tests passed"
