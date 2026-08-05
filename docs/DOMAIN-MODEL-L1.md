# Session Stash — Domain Model L1

Prose glossary of the session-stash domain, for anyone — human or agent — working with the skill.

## Stash

A durable, git-versioned, encrypted capture of an in-flight agent session, stored at `docs/session-stash/<name>/` in a consumer project. It is the **unit of portability**: a complete capsule of what a session was doing, what it learned, and what state it left behind, readable by any harness.

## Pop

The act of resuming a stash. Popping **never destroys** the stash — a stash is replayable and can be popped into multiple harnesses concurrently. Popping is self-orienting: the resuming agent reads the stash's own AGENTS.md, which routes it to the right content for its context window.

## File map

The set of files a session touched, read, wrote, or referenced. It is **reconstructed at stash time** by the agent reviewing its own history — never inferred from mtime, because parallel agents share the filespace. It defines which uncommitted work belongs to this session.

## Sidecar

A state payload beside the disclosure stack: `file-map.md`, `git-tag.txt`, `patch.diff`, `refs/`. Sidecars are pulled on demand by the resuming agent; they are not part of the context stack.

## Disclosure stack

The light resume: context-only, progressive-disclosure summaries sized to the resuming agent's context window (32k → 1M tiers). The stash AGENTS.md routes tiers by line range.

## Scrubbing contract

The rule set governing the single plaintext file in a stash (AGENTS.md): it may contain only structural, non-secret information. Verbatim session content, secrets, and identity-revealing details are forbidden.

## Conversion

Closing a stash by handing its outcome to another lifecycle — sashay, musing, Jira — based on the agent's judgment (not mechanical template). Conversion archives the stash to `backlog/`.

## Backlog

The archive subdirectory of `docs/session-stash/`. Stashes are moved here on conversion or off-ramp; they are **never deleted**.
