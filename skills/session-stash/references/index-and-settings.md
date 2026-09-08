# Index and Settings

Two project-level files make many stashes navigable and key retrieval repeatable.

## Index: `docs/session-stash/README.md`

The active-stash index. Plaintext, scrubbed. Lists every active stash with one line each so the operator and agents can find the right one.

```markdown
# Session Stashes

Active stashes (N). Backlog stashes are in `backlog/`, consumed (popped) stashes are in `consumed/`.

| Stash | Date | Topic (one line) | Status |
|-------|------|------------------|--------|
| 2026-08-04_14-30-debug-backup-pipeline | 2026-08-04 | Debugging a scheduled backup failure | active |
| 2026-08-05_09-00-deploy-rollout | 2026-08-05 | Rolling out the deploy pipeline | consumed @ 2026-08-06 |

Consumed stashes are popped single-use: they leave the active index but their folder stays in `consumed/` (readable) and carries a `consumed.md` tombstone. A pop is a move, never a delete.

## Off-ramp
When the active count exceeds the threshold in `settings.yaml`, propose archiving some stashes to `backlog/`.
```

Topic lines follow the scrubbing contract — generic, no secrets.

## Settings: `docs/session-stash/settings.yaml`

Plaintext, scrubbed. Holds:

- `stash_count_threshold` — off-ramp threshold (default 8).
- `stashes` — list of `{name, mode, unencrypted_confirmed_on?}` entries; `mode` is `encrypted` (default) or `unencrypted` (operator opt-out, committed only after operator confirmation).
- `keys` — list of `{public_key, confirmed_source, confirmed_on}` entries from first-use-per-key confirmation.

See `encryption-and-keys.md` for the schema and the rule that this file never holds private material.

## Stash folder layout

```
docs/session-stash/
├── README.md            # index (plaintext, scrubbed)
├── settings.yaml        # keys + threshold (plaintext, scrubbed)
├── backlog/             # archived stashes (never deleted)
├── consumed/            # popped stashes (moved here, never deleted)
└── YYYY-MM-DD_HH-MM-<slug>/
    ├── AGENTS.md        # plaintext, scrubbed — the router
    ├── resume.md.age    # disclosure stack, encrypted (encrypted stashes)
    ├── transcript.md.age# full session, encrypted (encrypted stashes)
    ├── file-map.md.age  # state sidecar, encrypted (encrypted stashes)
    ├── git-tag.txt.age  # state sidecar, encrypted (encrypted stashes)
    ├── patch.diff.age   # state sidecar, encrypted (encrypted stashes)
    └── refs/            # reference files, encrypted (encrypted stashes)
```

In an `unencrypted` stash (operator opt-out, committed only after operator confirmation), the same files exist without the `.age` suffix and are scrubbed per the scrubbing contract. The index row should carry the mode, e.g. `| 2026-08-04_14-30-debug | 2026-08-04 | … | active (unencrypted) |`.

Naming convention: `YYYY-MM-DD_HH-MM-<slug>` (e.g. `2026-08-04_14-30-debug-backup-pipeline`).
