# Transcript Format

The **full session** is a normalized, harness-agnostic transcript: the story of the session in a form any agent or human can read, and any harness can ingest. It is encrypted at rest.

This is NOT the harness's native session export (opencode store, Claude JSONL). Harness-native exports are lossless but not portable. The normalized transcript trades raw fidelity for cross-harness readability. If the operator wants the lossless raw export, it goes in `refs/` as an encrypted fallback — it is not "the full session".

## Structure

```markdown
# Transcript: <stash name>

## Metadata
- Stash: <name>
- Date: <YYYY-MM-DD HH:MM>
- Harness: <claude | opencode | other>
- Repo commit at stash time: <sha>

## Summary
<3-5 sentence overview>

## Timeline
### Phase 1: <label>
- **Intent** — what the phase set out to do
- **Actions** — what was done (tool calls, decisions, in order)
- **Findings** — what was learned, what failed, what was resolved
- **Decisions** — durable decisions taken in this phase

### Phase 2: <label>
...

## Decisions log
| # | Decision | Rationale | Reversible? |
|---|----------|-----------|-------------|
| 1 | ... | ... | yes/no |

## File-touch map
<!-- derived from agent history at stash time -->
| File | Why touched | Read/Wrote/Referenced |
|------|-------------|------------------------|
| ...  | ...         | ...                   |

## Open questions / blockers
- ...

## Next action
<the single most important thing a resuming agent should do>
```

## Rules

- **Chronological phases**, not raw message-by-message. Group the session into coherent phases and narrate each.
- **Decisions are first-class.** Every durable decision gets logged with rationale.
- **File-touch map is mandatory** — it's the source of truth for the patch filter (see SKILL.md step 2).
- **Summarize tool output.** Never include full raw tool output; summarize what it did and any error.
- **No verbatim secrets.** Same rule as the scrubbing contract, applied to the transcript body. (It's encrypted, but scrubbing keeps the blast radius smaller if the key leaks.)
- Length scales with session size. A long session produces a longer transcript — the disclosure tiers handle the loading, not the transcript itself.

## Why normalized and not raw

A resuming agent in a different harness cannot read the source harness's native format, and raw exports carry far more surface area (every token, every tool result) than a resuming agent needs. The normalized transcript is the portable middle ground: readable by any harness, sized by the disclosure stack, and encrypted by default.
