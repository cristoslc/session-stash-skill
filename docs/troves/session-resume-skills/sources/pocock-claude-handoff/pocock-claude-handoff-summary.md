---
slug: "pocock-claude-handoff"
relates-to: "session-resume-skills"
relevance: "Pocock's experimental variant of handoff — shows the evolution toward background-agent continuation"
selected-because: "Captures the direction-of-travel in the handoff space: from a file the next agent reads, to a background agent launched immediately"
aspects-covered:
  - "Background agent launch via claude --bg"
  - "Handoff summary as the seed prompt"
  - "Same references-not-copies and redaction rules as /handoff"
  - "Claude-Code-specific mechanics (claude agents, session picker)"
gaps:
  - "In-progress, not promoted to the shipped skill set"
  - "Binds to Claude Code only (claude CLI), not harness-agnostic"
  - "No durability/encryption/versioning"
---

This is Pocock's in-progress sibling to `/handoff`: instead of writing a document the next agent reads later, it immediately launches a background agent (`claude --bg`) seeded with the handoff summary as its prompt. It is explicitly marked in-progress in the repo (not in the promoted engineering/productivity buckets, no docs page).

Contrast with session-stash: claude-handoff is immediate-continuation within the same harness; session-stash is durable, cross-harness, cross-time resume. claude-handoff reinforces the operator-initiated and references-not-copies conventions that session-stash shares, but adds nothing about encryption, replayability, or progressive-disclosure context sizing.
