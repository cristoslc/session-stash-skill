# Purpose

A skill that makes in-flight agent sessions portable across harnesses. A session stash is a durable, git-versioned, encrypted capture of a session — transcript, session-relevant uncommitted work, and reference files — stored in a project's `docs/session-stash/`. Any agent (Claude, opencode, a fresh model, a human) can pop a stash and resume the session where it left off, because the stash folder's own AGENTS.md tells the resuming agent exactly what to read for its context window. Cross-harness, cross-window, cross-time.
