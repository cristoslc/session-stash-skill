# Session Resume Skills — Synthesis

**Trove:** session-resume-skills
**Created:** 2026-08-05
**Context:** Comparative scan of existing "resume a session / hand off / stash" skills and patterns, run to answer: *does Matt Pocock or any other LLM influencer/thought leader have a similar skill to session-stash that we should compare and contrast with?*

Related troves: [ai-agent-instruction-routing-patterns](https://github.com/cristos/session-stash-skill) (context-engineering, progressive-disclosure — includes the Matt Pocock token-cost data) and `agents-md-best-practices` (context-engineering, hub-and-spoke). This trove is the session-continuity/handoff slice; those cover instruction loading.

## The short answer

Yes — Matt Pocock's `/handoff` skill is the closest mainstream analog, and it is already a first-class pattern in the Claude community. A second, more rigorous comparator is `hacktivist123/agent-session-resume`, which is a fully engineered cross-harness resume skill. Both are **resume/continuation** tools, not **durable encrypted stash** tools. session-stash's differentiators — durable git-versioned capture, full-stash encryption at rest, consumptive pops, progressive-disclosure context tiers, operator-initiated stash — are absent from every comparator found.

## Key findings by theme

### Theme 1 — The handoff pattern (Pocock et al.) is the dominant mainstream approach

- **Matt Pocock's `/handoff`** (`skills/productivity/handoff`) compacts the current conversation into a handoff document — "the live thread", suggested skills, references-not-copies to specs/ADRs/issues/diffs, and redacted secrets. Saved to the OS temp directory, not the workspace. User-invoked only (`disable-model-invocation: true`). Sources: pocock-handoff-skill, pocock-claude-handoff, pocock-skills-guide.
- **Pocock's in-progress `claude-handoff`** goes further: instead of saving a file, it launches a background agent seeded with the summary as its prompt (`claude --bg --name "<name>" "<summary>"`). Claude-Code-specific; explicitly in-progress.
- Community framing (r/ClaudeAI): "Handoffs are becoming a first-class pattern in Claude workflows… compress what matters, start a fresh agent, keep going." Handoff quality is described as the thing that "gets you" in multi-agent PM workflows; the persistent + ephemeral split ("continue here" vs "remember this later") is the discipline that prevents handoff-file rot.
- Independent guide (pocock-skills-guide) positions handoff in the Operations bucket as the "when context should be compressed" skill, inside the main flow `grill-with-docs → to-spec → to-tickets → implement → code-review`.

### Theme 2 — The engineered resume approach (hacktivist123/agent-session-resume)

- A reusable skill for continuing work from a prior session across Claude Code, Codex, Cursor, Antigravity, opencode, and GitHub Copilot, **without losing context, duplicating completed work, or overwriting unrelated changes**.
- Core workflow: provenance self-check → identify source → locate transcript (prefer full transcripts over summaries, workspace-local over global) → read full record before acting → reconstruct context with **evidence refs on every claim** → extract tasks with DONE/PARTIALLY DONE/NOT DONE classification → validate against git state → continue from the first unfinished step.
- Ships a **benchmarked reading strategy**: `raw` vs `projected` vs `digest`; digest loads ~31% of raw bytes (raw ~3123 tokens → digest ~965 tokens on fixtures), with sidecar caching and append-only incremental updates. Real transcripts run 1–70 MB, so real-world reduction is much larger.
- Ships a **handoff file template** (Goal / Completed / In Progress / Deferred-Parked / Not Done / Files Changed / Commands Run / Verification / Exact Stopping Point / Next Action) and redaction rules.
- Strong guardrails worth adopting: never resume from a summary when a full transcript is available; never pick the newest global session if it belongs to another repo; never mark planned work DONE from a plan alone; never edit before the checkpoint; never unpark deferred scope from a vague "proceed".

### Theme 3 — Harness-native baseline (Claude Code sessions)

- Claude Code natively supports `--continue`, `--resume`/`/resume`, `--from-pr`, session naming, `/branch`/`--fork-session`, `/clear`, `/compact`, `/context`, and `/export`.
- Transcripts are JSONL at `~/.claude/projects/<project>/<session-id>.jsonl` — plaintext, subject to 30-day `cleanupPeriodDays` retention, and the format is **explicitly internal/unstable across versions**.
- Resume-from-summary is a binary choice (full history vs one `/compact` summary) triggered at >100k tokens after ~1h inactivity; the summary drops whatever it leaves out from context.
- Native resume restores conversation state only — no packaged uncommitted work or reference files, no cross-harness, no encryption, no context-window sizing.

### Theme 4 — Practitioner pattern (Artem Zhutov's session file + dashboard)

- A markdown session file (goal, background context, definition of done) updated as you work, plus an Obsidian dashboard with embedded Datacore/Dataview/Bases queries giving live project state; CLAUDE.md stays static (preferences) while dashboards carry dynamic state.
- Articulates the "dumb zone": past ~200k tokens (150k for software engineering) Claude "starts cutting corners, becomes lazy, becomes forgetful"; his rule is to transfer to a fresh window at the 200k soft limit.
- Critiques `/compact`: can't capture learnings, not prompt-flexible. Uses a handoff prompt + retrospective before closing, and "handoff park" to persist state for resuming even a week later.
- Manual, plaintext, Obsidian/Claude-Code-bound — the no-skill end of the design space.

## Points of agreement across sources

1. **References-not-copies**: don't restate settled detail that lives in specs/ADRs/issues/diffs — point at them (Pocock, agent-session-resume, Zhutov).
2. **Redact secrets/PII** in anything handed between sessions/agents (Pocock, agent-session-resume).
3. **Operator-initiated / user-invoked**: the agent won't reach for handoff on its own (Pocock), and resume is driven by an explicit user prompt (agent-session-resume, Zhutov).
4. **Context fills and degrades**: all sources motivate resume with context-window pressure and the "dumb zone" (>200k tokens) / >100k-token summary threshold.
5. **Fresh-window continuation is the goal**: compress what matters, start fresh, keep going (Pocock, Zhutov, agent-session-resume, Claude native resume-from-summary).
6. **Evidence discipline**: every work-state claim should be traceable — file:line refs (agent-session-resume), paths/URLs (Pocock).

## Points of disagreement / divergence

1. **Where the resumable state lives**: harness-native store (`~/.claude/projects/`), a handoff file in the OS temp dir, a background agent, an Obsidian vault, a git-versioned `docs/session-stash/` folder. No consensus; session-stash's "durable artifact inside the project, git-versioned" is the only git-versioned option.
2. **Transient vs durable**: Pocock saves to temp dir for immediate next-session use; Zhutov's session file is durable but manual; agent-session-resume treats the existing store as truth. session-stash is the only durable, encrypted, automatically-built capture.
3. **Same-harness vs cross-harness**: Claude native and Pocock's claude-handoff are Claude-only; agent-session-resume and session-stash are explicitly cross-harness.
4. **Summary vs full capture**: resume-from-summary (Claude, handoff) drops detail; agent-session-resume insists on reading the full transcript when available. session-stash preserves the full normalized transcript encrypted, with light-resume tiers for small windows.

## Gaps in the comparators (where session-stash differentiates)

- **Encryption at rest**: none of the comparators encrypt; transcripts/handoffs/vault files are plaintext. session-stash's invariant (full-stash encryption; only the scrubbed AGENTS.md plaintext) is unique here.
- **Consumptive pops** *(design changed 2026-08-12: originally "replayable pops")*: no comparator has a stash/pop lifecycle at all, let alone a consumptive pop (logical destruction + move to `consumed/`, never deleted) or an off-ramp/backlog past a threshold.
- **Progressive-disclosure context tiers**: no comparator sizes a resume to the resuming agent's actual context window (32k/64k/128k/200k/500k/1M tiers with state in sidecars). Claude's binary summary-vs-full and agent-session-resume's digest are the nearest but not tiered.
- **Capture of session-relevant uncommitted work + reference files**: agent-session-resume reads existing stores but doesn't package work; session-stash captures transcript + uncommitted work + references as the stash.
- **Git tagging/versioning**: Claude transcripts live outside git and rot; the stash is a versioned artifact with a git tag.
- **Harness-agnostic self-orientation**: the stash folder's own AGENTS.md tells the resuming agent what to read for its window — no comparator has a self-describing resume artifact.

## What session-stash could borrow from the comparators

1. **agent-session-resume's resume report shape** (brief context summary → task status DONE/PARTIALLY DONE/NOT DONE with evidence refs → clear next action) as the pop-protocol response contract.
2. **Its guardrails**: never edit before the checkpoint; never mark DONE from a plan alone; preserve parked/deferred scope with an explicit reopen rule.
3. **Pocock's suggested-skills handoff section**: the stash AGENTS.md could suggest skills the resuming agent should invoke.
4. **The "dumb zone" / 200k-soft-limit heuristic** as practical guidance for when to stash.
5. **Handoff-file template headings** (Goal / Completed / In Progress / Deferred / Not Done / Files Changed / Commands Run / Verification / Stopping Point / Next Action) — the pop protocol's context summary should cover these.

## Snapshot fidelity audit note (2026-08-05)

`audit-snapshot-fidelity.sh` (LLM judge, deepseek-v4-flash) passes 2/6 snapshots: `pocock-handoff-skill` and `pocock-claude-handoff` (both under the 8000-char judge window). The other four snapshots — `agent-session-resume` (14465 chars), `claude-native-sessions` (18507), `pocock-skills-guide` (15336), `artem-session-file` (9192) — are faithful verbatim reproductions but exceed the audit's 8000-char truncation; the judge rejects any text ending in `...[truncated]` by construction. This is a known limitation of the audit tool for large verbatim sources, not a fidelity defect. Raw snapshots for all six sources are preserved under `.agents/search-snapshots/raw/` and logged in `.agents/search-snapshots/metadata.jsonl`.

## Gaps in this trove (future collection)

- No primary source on other thought-leader skills beyond Pocock (e.g. Swyx/Smol AI, Jesse Vincent's, Simon Willison's, or cursor/windsurf-specific continuation skills) — only the hacktivist123 repo found via search.
- No measurement of whether handoff/resume documents actually preserve task state across a real resume (agent-session-resume has fixtures but no live eval).
- No source on the encryption tooling angle (age keys, 1Password) that session-stash's keys design references.
- The Reddit r/ClaudeAI thread could not be fetched verbatim; only search-snippet framing was captured.
