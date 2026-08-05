#!/usr/bin/env bash
# check-scrubbed.sh — validate that a stash AGENTS.md passes the scrubbing contract.
# Usage: check-scrubbed.sh <agents-file>
#
# Exit 0 if the file passes the contract; exit 1 with a list of findings otherwise.
# This is a best-effort static heuristic — it catches the obvious leak classes.
set -euo pipefail

file="${1:?usage: check-scrubbed.sh <agents-file>}"
[[ -f "$file" ]] || { printf 'check-scrubbed: not a file: %s\n' "$file" >&2; exit 1; }

fail=0
report() { printf '  - %s\n' "$1" >&2; fail=1; }

# 1. Must contain the router markers.
grep -qi 'context window' "$file" || report "missing context-window routing (disclosure stack reference)"
grep -qi 'key' "$file" || report "missing encryption-key reference"

# 2. Forbidden patterns — verbatim secrets and identity leaks.
forbidden=(
    'AKIA[0-9A-Z]{16}'          # AWS access key id
    'sk-[A-Za-z0-9]{16,}'       # OpenAI-style keys
    'ghp_[A-Za-z0-9]{30,}'      # GitHub personal access token
    'BEGIN RSA PRIVATE KEY'     # PEM private key
    'BEGIN OPENSSH PRIVATE KEY'
    'age1[0-9a-z]{50,}'         # age private key material (public keys are OK in settings, not here)
    'password[[:space:]]*='      # assignment-shaped secrets
    'token[[:space:]]*='         # assignment-shaped tokens
    'secret[[:space:]]*='
)
for pat in "${forbidden[@]}"; do
    if grep -qEi "$pat" "$file"; then
        report "forbidden pattern matched: $pat"
    fi
done

# 3. Must not contain long verbatim content lines (a scrubbed router is terse).
long_lines=0
while IFS= read -r line; do
    if (( ${#line} > 500 )); then
        long_lines=$((long_lines + 1))
    fi
done < "$file"
if (( long_lines > 0 )); then
    report "$long_lines line(s) exceed 500 chars (possible verbatim content)"
fi

if (( fail == 0 )); then
    printf 'check-scrubbed: OK\n'
    exit 0
fi
printf 'check-scrubbed: FAIL\n' >&2
exit 1
