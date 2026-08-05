---
slug: "claude-native-sessions"
relates-to: "session-resume-skills"
relevance: "Harness-native baseline for session continuation — what a stash/pop skill competes with inside Claude Code"
selected-because: "Defines the built-in resume/compact/branch mechanics any portable-session skill must differentiate against"
aspects-covered:
  - "Native resume commands (--continue, --resume, /resume, --from-pr)"
  - "What a resumed session restores (history, model, agent, permission mode, goal, tasks)"
  - "Resume-from-summary dialog with /compact semantics and 100k-token threshold"
  - "Session naming and picker mechanics"
  - "Session branching (/branch, --fork-session)"
  - "Context management (/clear, /compact, /context)"
  - "Transcript storage location (~/.claude/projects/<project>/<session-id>.jsonl) and its instability across versions"
  - "Export interfaces (/export, claude -p --resume, hooks transcript_path)"
gaps:
  - "Scoped to Claude Code / same-harness resume only; no cross-harness portability"
  - "Session is tied to a project directory and its git worktrees — not portable across machines or harnesses"
  - "No durable capture of uncommitted work or reference files"
  - "Transcripts are plaintext JSONL in the user's home; no encryption-at-rest guarantee"
  - "Resume restores the same context window size; no progressive-disclosure sizing to a smaller window"
  - "JSONL format is internal and changes between versions — fragile as a durable artifact"
---

This is the harness-native baseline. session-stash competes with it on the dimensions that matter for portability:

- **Cross-harness**: native resume works only within Claude Code (and its worktrees, same machine). session-stash is explicitly harness-agnostic — any agent (Claude, opencode, a fresh model, a human) pops a stash.
- **Durability**: native transcripts live in `~/.claude/projects/`, subject to 30-day `cleanupPeriodDays` retention, and the JSONL format is explicitly unstable across versions. A stash is a git-versioned artifact inside the project that survives cleanup and format churn.
- **Encryption**: native transcripts are plaintext on disk. session-stash's core invariant is full-stash encryption at rest; only the scrubbed AGENTS.md is plaintext.
- **Context sizing**: the native resume-from-summary dialog is a binary choice (full history vs one summary) triggered at >100k tokens after ~1h inactivity. session-stash's progressive-disclosure tiers (32k/64k/128k/200k/500k/1M) give the resuming agent a stack sized to its actual context window, with state in sidecars.
- **Work capture**: native resume restores conversation state only; it does not package session-relevant uncommitted work or reference files. The stash captures transcript + uncommitted work + reference files.
- **Replayability**: native /resume consumes nothing, but it is also one-shot oriented; stash pops are explicitly replayable (popping never destroys the stash).

Native mechanics worth borrowing: `/compact`-style summary resumption, `/branch`-style forking, session naming as a resume handle, and the `claude -p --resume <id> "summarize"` programmatic interface.
