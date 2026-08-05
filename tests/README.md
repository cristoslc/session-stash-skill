# Tests

This project's test suite is a bats suite plus shellcheck, run by `./scripts/run-tests.sh`.

## Layout

- `stash-name.bats` — slug/stamp naming for stash folders
- `patch-filter.bats` — git diff filtered to a session file map
- `check-scrubbed.bats` — scrubbing-contract validation for stash AGENTS.md

## Running

```bash
./scripts/run-tests.sh
```

## Coverage matrix

| Script | Happy | Sad | Edge |
|--------|-------|-----|------|
| `stash-name.sh` | valid slug | no arg → non-zero | punctuation/lowercase cleanup |
| `patch-filter.sh` | filtered diff | missing map → non-zero | empty map → no-op exit 0 |
| `check-scrubbed.sh` | clean router → 0 | secret → non-zero | missing file → non-zero |
