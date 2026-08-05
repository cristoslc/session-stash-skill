---
slug: "artem-session-file"
relates-to: "session-resume-skills"
relevance: "Practitioner pattern for session continuity outside the skills ecosystem — an Obsidian markdown session file + dashboard + handoff prompt"
selected-because: "Represents the lightweight, no-skill alternative to session-stash that many practitioners adopt, and articulates the 'dumb zone' context problem"
aspects-covered:
  - "Markdown session file (goal, background context, definition of done) spanning multiple sessions/days"
  - "Obsidian dashboard with embedded Datacore/Dataview/Bases queries for live project state"
  - "CLAUDE.md stays static (preferences); dashboards carry dynamic state"
  - "The 'dumb zone' concept (~200k token soft limit; 150k for software engineering)"
  - "Critique of /compact: cannot capture learnings, not prompt-flexible"
  - "Handoff prompt + retrospective skill before closing a session"
  - "'handoff park' to persist state for later (even a week later)"
gaps:
  - "No encryption; session files are plaintext markdown in Obsidian vault"
  - "No automatic capture of transcript or uncommitted work — relies on the user/agent to update the session file manually"
  - "Tied to Obsidian and Claude Code workflows, not harness-agnostic"
  - "No git-versioned stash artifact with tags or off-ramp backlog"
  - "No defined pop protocol or progressive-disclosure context sizing"
---

This is the "manual session file" end of the design space, popularized by a practitioner rather than shipped as a skill. Contrast with session-stash:

- **Manual vs automated capture**: Zhutov updates a markdown session file by hand (or handoff prompt) when context fills; session-stash's stash is an operator-initiated capture built by the stashing agent with a defined format (transcript + uncommitted work + references).
- **Vault vs project**: the session file lives in an Obsidian vault with a dashboard; session-stash lives at `docs/session-stash/<name>/` inside the project, git-versioned.
- **Same problem diagnosis**: Zhutov independently names the exact problem session-stash addresses — "Close a Claude Code window and the context is lost", "No way to capture the state of the work on this project" — and the "dumb zone" token limit motivates resuming in a fresh window.
- **Encryption**: the vault approach has none; session-stash encrypts the full stash at rest.
- **Replayability**: a session file is overwritten/updated as progress is captured; a stash pop never destroys the stash.

Shared ideas: capturing goal + progress + next steps in a durable note; separating stable memory (CLAUDE.md) from dynamic state; and the operator deciding when to capture ("handoff park" ~ operator-initiated stash). Zhutov's critique of /compact (can't capture learnings, not flexible) is an argument for a skill-driven capture over a harness built-in.
