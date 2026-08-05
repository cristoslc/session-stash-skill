# Index and Settings

Two project-level files make many stashes navigable and key retrieval repeatable.

## Index: `docs/session-stash/README.md`

The active-stash index. Plaintext, scrubbed. Lists every active stash with one line each so the operator and agents can find the right one.

```markdown
# Session Stashes

Active stashes (N). Backlog stashes are in `backlog/`.

| Stash | Date | Topic (one line) | Status |
|-------|------|------------------|--------|
| 2026-08-04_14-30-debug-backup-pipeline | 2026-08-04 | Debugging a scheduled backup failure | active |

## Off-ramp
When the active count exceeds the threshold in `settings.yaml`, propose archiving some stashes to `backlog/`.
```

Topic lines follow the scrubbing contract — generic, no secrets.

## Settings: `docs/session-stash/settings.yaml`

Plaintext, scrubbed. Holds:

- `stash_count_threshold` — off-ramp threshold (default 8).
- `keys` — list of `{public_key, confirmed_source, confirmed_on}` entries from first-use-per-key confirmation.

See `encryption-and-keys.md` for the schema and the rule that this file never holds private material.

## Stash folder layout

```
docs/session-stash/
├── README.md            # index (plaintext, scrubbed)
├── settings.yaml        # keys + threshold (plaintext, scrubbed)
├── backlog/             # archived stashes (never deleted)
└── YYYY-MM-DD_HH-MM-<slug>/
    ├── AGENTS.md        # plaintext, scrubbed — the router
    ├── resume.md.age    # disclosure stack, encrypted
    ├── transcript.md.age# full session, encrypted
    ├── file-map.md.age  # state sidecar, encrypted
    ├── git-tag.txt.age  # state sidecar, encrypted
    ├── patch.diff.age   # state sidecar, encrypted
    └── refs/            # reference files, encrypted
```

Naming convention: `YYYY-MM-DD_HH-MM-<slug>` (e.g. `2026-08-04_14-30-debug-backup-pipeline`).
