# Disclosure Tiers

The light resume is **context-only** and comes in a **progressive-disclosure stack**. The resuming agent's context window selects how much of the stack to load. The stash's AGENTS.md routes this by **line ranges** (or file names) per tier.

The principle: lower-context agents get enough to be *useful* while still leaving room to think and generate. Higher-context agents get progressively more of the story.

## Tier table

| Tier | Context window (approx) | What the agent reads | Approx tokens |
|------|--------------------------|----------------------|---------------|
| 1 | ≤ 32k | `resume.md` lines 1-40 (headline only) | ~600 |
| 2 | 64k | `resume.md` lines 1-120 | ~1,500 |
| 3 | 128k | `resume.md` lines 1-250 + `file-map.md` | ~4,000 |
| 4 | 200k | `resume.md` full + `git-tag.txt` + `file-map.md` | ~8,000 |
| 5 | 500k | + `transcript.md` lines 1-200 (early/mid story) | ~30,000 |
| 6 | 1M | + `transcript.md` full (audit-grade) | full |

Tiers are **additive** — each tier includes everything below it. The AGENTS.md routes by saying, e.g.:

> If your context window is ≤ 32k, read `resume.md` lines 1-40 and stop.
> If ≤ 64k, read `resume.md` lines 1-120.
> If ≤ 128k, read all of `resume.md` and `file-map.md`.
> If you have a very large window (≥ 500k), read `transcript.md` in full.

## resume.md structure

`resume.md` is the only file with tiers defined by line range. Its structure (top-down, so lower tiers read the most important lines first):

1. **Headline block** (lines 1-20) — what the session was about, current state, next action, key decisions. No secrets.
2. **Story summary** (lines 21-120) — narrative: what happened, what was tried, what failed, what was learned. Chronological, dense, skimmable.
3. **Detail expansion** (lines 121-250) — deeper per-topic detail for larger windows.
4. **Appendix** (lines 251+) — optional background, glossary, references to transcript line anchors.

## Notes

- The disclosure stack is always **context** — never raw tool output, never verbatim secrets. Verbatim content belongs only in the encrypted `transcript.md`.
- Line numbers shift as the file is edited. The stash AGENTS.md routing should be regenerated (or checked) at stash time so the ranges are accurate.
- Sidecars (`file-map.md`, `git-tag.txt`, `patch.diff`, `refs/`) are **state**, not context — the resuming agent pulls them only when it needs to reconstruct or act on state. They are NOT part of the disclosure stack.
- The stash AGENTS.md route table lives in the plaintext AGENTS.md; it can reference encrypted files by name (filenames are not secrets per the scrubbing contract).
