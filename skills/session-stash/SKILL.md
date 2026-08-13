---
name: session-stash
description: >
  Stash and pop portable agent sessions. A session stash is a durable, git-versioned,
  encrypted capture of an in-flight session (normalized transcript + session-relevant
  uncommitted work + reference files) stored at `docs/session-stash/<name>/`. Stash an
  active session to resume it later in a different harness (Claude, opencode), a different
  context window, or a fresh model. Pop a stash to have the resuming agent self-orient from
  the stash folder's own AGENTS.md. Convert a stash to a sashay, musing, or Jira ticket.
  Use when the operator says "stash this session", "pop session @docs/session-stash/...",
  "resume the stashed session", or "convert stash to ...". Do NOT use for in-session
  compression or for sessions you intend to resume in the same harness the same way.
license: MIT
compatibility: any-agent
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Grep
  - Glob
  - AskUserQuestion
---

# Session Stash

You make in-flight agent sessions portable across harnesses, context windows, and time. A **stash** captures a session as an encrypted, git-versioned folder in the project at `docs/session-stash/<name>/`. A **pop** is the opposite: any agent — in any harness — enters the stash folder and its own AGENTS.md tells it how to resume.

## The invariants (MUST NOT violate)

1. **Consumptive pops** — popping consumes the stash: it is logically destroyed (leaves the active index, like `git stash drop`) but **never physically deleted**. The folder moves to `consumed/` and stays readable so the resuming agent can keep referencing its contents. A stash can be popped into only one session.
2. **Full-stash encryption at rest** — transcripts are untrustworthy by default. Only the stash's `AGENTS.md` is plaintext, and only if it passes the scrubbing contract.
3. **Light resume is context-only** — the disclosure stack is summarized context; all state (patch, file map, git tag) lives in sidecars the resuming agent pulls on demand.
4. **Operator-initiated** — you stash only when the operator asks. Never auto-stash.
5. **Fail loud** — if a stash is missing, unreadable, un-decryptable, or its AGENTS.md violates the scrubbing contract, STOP and tell the operator. Never silently degrade, coerce, or fall back.

## When the operator says "stash this session"

1. **Create the folder** at `docs/session-stash/YYYY-MM-DD_HH-MM-<slug>/` (slug = 2-5 word topic).
2. **Build the file map** — review your own session history (transcript/tool calls). Identify every file the session touched, read, wrote, or referenced. Do NOT use mtime heuristics (parallel agents share the filespace). Write `file-map.md` (a sidecar).
3. **Capture the state sidecars**:
   - `git-tag.txt` — the commit the session is anchored to (`git rev-parse HEAD`).
   - `patch.diff` — `git diff` filtered to the file map only (session-relevant uncommitted work, NOT all uncommitted work).
   - `refs/` — reference files (images, logs, artifacts) the session produced or dropped.
4. **Capture the normalized transcript** as `transcript.md` (full session) — harness-agnostic markdown: the story of the session with messages, tool calls, results, decisions. See `references/transcript-format.md`.
5. **Write the disclosure stack** — `resume.md` (context-only, summarized) plus tiered summary files per `references/disclosure-tiers.md`. The stack summarizes, never includes verbatim secrets.
6. **Write the stash AGENTS.md** — plaintext, scrubbed per `references/scrubbing-contract.md`. It is the router: it maps context-window tiers to files/line-ranges and tells the resuming agent where the key is.
7. **Encrypt everything except AGENTS.md** — age-encrypt `resume.md`, `transcript.md`, `file-map.md`, `git-tag.txt`, `patch.diff`, and `refs/` using the project's per-project age key. Confirm key retrieval with the operator on first use per key (see Key retrieval).
8. **Update the index and settings** — add the stash to `docs/session-stash/README.md` (index) and ensure `docs/session-stash/settings.yaml` records the public key + confirmed retrieval source.
9. **Commit** the stash folder to the project repo.

## When the operator says "pop session @docs/session-stash/<name>/"

The pop is **not in the skill** — it's the stash folder's own AGENTS.md doing the work. The skill's job is to ensure that AGENTS.md is correct and complete so any harness can self-orient. When you or another agent pop:

1. Read the stash's `AGENTS.md` first — it routes what to load for your context window.
2. Pull sidecars (patch, file map, git tag) only as needed.
3. Decrypt transcript/resume with the referenced key.
4. Resume.
5. **Consume the stash** — once resumed, move the folder from `docs/session-stash/<name>/` to `docs/session-stash/consumed/<name>/`, drop it from the active index (`README.md`), and write a `consumed.md` tombstone inside it recording the pop date and the resumed session's outcome. This is a **move, never an `rm`** — the folder stays readable so you (or a future operator) can reference its contents after popping. A pop is single-use: the same stash cannot be popped into two sessions.

## Key retrieval

- Use what you know of the user's secrets management first; **confirm that choice with the operator** on first use per key.
- Remember the confirmed source in `docs/session-stash/settings.yaml` (plaintext, scrubbed — public key + confirmed source only). Subsequent pops for the same key reuse it without re-confirmation.
- If you cannot determine retrieval, or confirmation is wrong, STOP and fail loudly. Never guess silently.

## Conversion

When the operator says "convert stash to ...", the stash closes:

- **→ sashay** — read the stash, write a fresh plan under `docs/plans/` (judgment, not template), then archive the stash to `docs/session-stash/backlog/` with a cross-reference. The plan becomes the source of truth.
- **→ musing** — distill the stash's outcome into a musing under `docs/musings/`, then archive the stash.
- **→ Jira** (or other external tracker) — summarize into a ticket, then archive the stash.

Conversion always closes the stash: it moves to `backlog/` (archive, never delete).

## Off-ramp

When the active stash count exceeds a threshold (default 8, configurable in `settings.yaml`), surface to the operator the option to move some stashes to `backlog/`. Never move stashes without operator approval.

## Reference documents

- `references/scrubbing-contract.md` — what the stash AGENTS.md may/may not contain; the plaintext-safe contract.
- `references/disclosure-tiers.md` — the progressive-disclosure stack and per-window line routing.
- `references/transcript-format.md` — the normalized, harness-agnostic transcript schema.
- `references/encryption-and-keys.md` — age encryption, per-project keys, retrieval confirmation.
- `references/index-and-settings.md` — index README + settings.yaml schema.
