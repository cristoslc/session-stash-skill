# Session Stash: session-resume-trove

A session about researching whether well-known LLM educators ship a skill comparable to this project's session-stash skill, and building a research trove of the comparators.

## Files in this stash

| File | What it is |
|------|-----------|
| `AGENTS.md` | This router (plaintext, scrubbed) |
| `resume.md.age` | Disclosure stack — summarized context, tiered by line range |
| `transcript.md.age` | Full normalized session transcript |
| `file-map.md.age` | Session-relevant file map (state sidecar) |
| `git-tag.txt.age` | Commit the session was anchored to (state sidecar) |
| `patch.diff.age` | Session-relevant uncommitted diff (state sidecar) |
| `refs/` | Reference files: raw snapshot evidence + metadata ledger (encrypted) |

## Disclosure tiers — read by your context window

Tiers are additive. Decrypt the file first, then read the line ranges below.

| Tier | Context window | Read |
|------|----------------|------|
| 1 | ≤ 32k | `resume.md` lines 1-40 |
| 2 | 64k | `resume.md` lines 1-120 |
| 3 | 128k | `resume.md` lines 1-250 + `file-map.md` |
| 4 | 200k | `resume.md` full + `git-tag.txt` + `file-map.md` |
| 5 | 500k | + `transcript.md` lines 1-200 |
| 6 | 1M | + `transcript.md` full |

## Decryption

All files except `AGENTS.md` are age-encrypted with the project's per-project age key. The public key and confirmed retrieval source are recorded in `docs/session-stash/settings.yaml`. Retrieve the private key from the confirmed source, then decrypt with `age -d`.

## Next action

The research trove is complete and pushed. The next action is in the transcript: optionally extend the trove with other educators' skills or run a live resume evaluation.
