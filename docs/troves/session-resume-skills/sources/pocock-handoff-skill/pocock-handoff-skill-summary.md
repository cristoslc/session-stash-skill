---
slug: "pocock-handoff-skill"
relates-to: "session-resume-skills"
relevance: "Primary source for Matt Pocock's /handoff — the most prominent LLM-influencer skill for session continuation"
selected-because: "Directly answers the question 'does Matt Pocock have a similar skill' — his handoff skill is the closest analog to session-stash"
aspects-covered:
  - "Handoff document compaction model"
  - "References-not-copies principle"
  - "Save location (OS temp dir, not workspace)"
  - "Suggested skills handoff"
  - "Redaction of secrets/PII"
  - "Invocation model (user-invoked, disable-model-invocation)"
gaps:
  - "Does not cover encryption at rest"
  - "Does not cover session-relevant uncommitted work/patch capture"
  - "Does not cover git-versioned durable storage or cross-time resume"
  - "Does not mention stash/pop semantics or replayability"
---

Pocock's `/handoff` is the closest mainstream analog to session-stash. Key contrast points:

- **Transient vs durable**: handoff writes to the OS temp directory and is intended for the next session immediately; session-stash stores durably in `docs/session-stash/<name>/`, git-versioned, for resume across time/harnesses.
- **Conversation-only vs full capture**: handoff carries only the live thread (conversation core) plus references to existing artifacts; session-stash captures normalized transcript + session-relevant uncommitted work + reference files.
- **Plaintext vs encrypted**: handoff redacts secrets but the doc is plaintext; session-stash is full-stash encrypted at rest with progressive disclosure tiers sized to the resuming agent's context window.
- **One-shot vs replayable**: handoff is written once for one continuation; session-stash pops are replayable (popping never destroys the stash) and off-ramp via a backlog subdirectory.
- **Harness-agnostic**: handoff is a single SKILL.md for SKILL.md-supporting harnesses; session-stash is explicitly harness-agnostic (Claude, opencode, fresh model, human).
- **Shared DNA**: both reference existing artifacts instead of copying them; both strip sensitive data; both are operator-initiated.

In the skills repo, `/handoff` sits in `skills/productivity/handoff` and is marked `disable-model-invocation: true` (user-invoked only). There is also an in-progress variant `claude-handoff` that launches a background agent seeded with the summary via `claude --bg` instead of saving a file.
