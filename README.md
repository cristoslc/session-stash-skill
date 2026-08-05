# session-stash-skill

A skill that makes in-flight agent sessions portable across harnesses, context windows, and time.

## What it does

- **Stash** — capture the current agent session as an encrypted, git-versioned capsule: normalized transcript, session-relevant uncommitted work, reference files, and a scrubbed AGENTS.md that self-orients any future agent.
- **Pop** — resume a stash from any harness (Claude, opencode, a fresh model) by pointing at the stash folder. The stash's own AGENTS.md routes the resuming agent to exactly what it needs for its context window.
- **Convert** — hand the stash's outcome to another lifecycle (sashay, musing, Jira), closing the stash.

## Why

Native session resume (`claude --resume`, opencode's session store) binds sessions to one harness and one context budget. A stash is plain files in the repo — readable by any agent, sized to any window, safe to store because it is encrypted by default.

## Install

Ship `skills/session-stash/` into a project's `.agents/` folder (the shared agents distribution). The skill is loaded like any skill; popping needs no framework — the stash folder self-orients.

## Design

Settled by a 19-tension parley. See `AGENTS.md` for the invariant list and `skills/session-stash/references/` for the full protocol.
