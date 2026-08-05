---
slug: "agent-session-resume"
relates-to: "session-resume-skills"
relevance: "The most rigorous cross-agent session-resume skill found — a direct comparator to session-stash with test fixtures and benchmarks"
selected-because: "Demonstrates the 'resume-from-any-harness' end of the design space with real engineering rigor (CI, fixtures, token benchmarks)"
aspects-covered:
  - "Cross-platform resume (Claude Code, Codex, Cursor, Antigravity, opencode, GitHub Copilot)"
  - "Resume report shape (context summary, task status DONE/PARTIALLY DONE/NOT DONE, next action)"
  - "Evidence-based task classification with file:line refs"
  - "Transcript discovery from harness-native stores (~/.claude, ~/.codex, etc.)"
  - "Token-efficient reading strategies (projected vs digest) with benchmark numbers"
  - "Digest sidecar caching with append-only incremental updates"
  - "Handoff file template and redaction rules"
  - "Preservation of parked/deferred scope"
gaps:
  - "Consumes the harness's own native session stores — no durable stash capture of uncommitted work or reference files"
  - "No encryption at rest — reads existing plaintext transcripts"
  - "No git-versioned capture artifact; the transcript store is the source of truth"
  - "No progressive-disclosure tiers sized to the resuming agent's context window"
  - "Resume-oriented only; does not define a stash/pop lifecycle or operator-initiated stash trigger"
---

This is the strongest engineering comparator to session-stash. Key contrasts:

- **Resume-from-native-store vs stash-and-pop**: agent-session-resume discovers and reads the harness's own session stores (JSONL transcripts, exports); session-stash creates a self-contained, git-versioned capture that travels with the project (`docs/session-stash/<name>/`) and does not depend on any harness's storage layout.
- **Plaintext vs encrypted**: it operates on whatever transcripts exist, typically plaintext; session-stash's core invariant is full-stash encryption at rest with only the scrubbed AGENTS.md in plaintext.
- **Reading strategy**: agent-session-resume's digest/projection approach is a well-benchmarked answer to "how much of a large transcript must be loaded" (31% of raw bytes); session-stash's answer is a progressive-disclosure stack sized to the resuming agent's context window (32k/64k/128k/200k/500k/1M tiers) with state in sidecars.
- **Evidence discipline**: its DONE/PARTIALLY DONE/NOT DONE classification with mandatory evidence refs and its "never resume from a summary when a full transcript is available" rule are strong patterns session-stash's pop protocol could adopt.
- **No capture semantics**: it has no notion of operator-initiated stash, replayable pops, or off-ramp backlog — it resumes whatever already exists.

Shared conventions with session-stash: operator-in-the-loop prompts, references-not-copies, redaction of secrets, preservation of parked scope, and cross-harness portability intent.
