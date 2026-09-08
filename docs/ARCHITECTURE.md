# Session Stash — Technical Architecture

The session-stash system is a **protocol** expressed as a skill — the "system" is the set of rules, formats, and scripts that make sessions portable. It has no servers or containers; it runs inside whatever harness executes the skill.

## C4 model

### L1 — System context

```mermaid
flowchart LR
    Operator["Operator"]
    Agent["Agent in a harness<br/>(Claude, opencode, ...)"]
    StashSkill["session-stash skill"]
    Project["Consumer project repo<br/>docs/session-stash/"]
    SecretManager["Secret manager<br/>(1Password or equivalent)"]

    Operator -->|"stash / pop / convert"| Agent
    Agent -->|"loads"| StashSkill
    StashSkill -->|"creates / reads"| Project
    Agent -->|"retrieves age key"| SecretManager
```

### L2 — Containers (none)

There are no runtime containers. The "containers" are artifacts:

| Container | Description |
|-----------|-------------|
| Stash folder | `docs/session-stash/<name>/` — AGENTS.md (plaintext router) + encrypted payloads (plaintext payloads only for operator-opted-out unencrypted stashes, confirmed before commit); consumed stashes move to `consumed/` |
| Index + settings | `docs/session-stash/README.md` + `settings.yaml` (plaintext metadata) |
| Skill files | `skills/session-stash/` — SKILL.md + references + scripts |
| Test suite | `tests/` — bats suites for the scripts |

### L3 — Components

- **Capture flow** — folder creation, file-map reconstruction, transcript normalization, disclosure-stack authoring, scrubbing, encryption (or operator-opted-out plaintext mode with confirmed scrubbing), index update.
- **Pop flow** — self-orienting: the stash AGENTS.md routes the resuming agent; state sidecars pulled on demand. After resume, the stash is consumed (moved to `consumed/`, dropped from the index, tombstoned).
- **Conversion flow** — stash → sashay/musing/Jira, closing the stash to backlog.
- **Off-ramp** — threshold-based proposal to archive to `backlog/`.
- **Key retrieval** — agent judgment + operator confirmation, remembered in `settings.yaml`.

## Data flow

```mermaid
sequenceDiagram
    participant Op as Operator
    participant Ag as Agent (any harness)
    participant St as Stash folder
    participant SM as Secret manager

    Op->>Ag: stash this session
    Ag->>Ag: build file map from history
    Ag->>Ag: capture sidecars + transcript + disclosure stack
    Ag->>SM: retrieve per-project age key (confirm w/ Op first use)
    SM-->>Ag: key
    Ag->>St: write AGENTS.md (scrubbed), encrypt rest
    Ag->>St: update index + settings

    Note over Ag,St: later, different harness
    Op->>Ag: pop session @docs/session-stash/...
    Ag->>St: read AGENTS.md (router)
    Ag->>SM: retrieve key (remembered)
    Ag->>St: decrypt resume/transcript per window tier
    Ag->>St: resume, then consume (move to consumed/, drop from index, tombstone)
```

## Security posture

- Full-stash encryption at rest by default; transcripts untrustworthy by default.
- Unencrypted stashes only by explicit operator opt-out, and never committed until the operator confirms they are intended and secret-free.
- Only the scrubbed AGENTS.md is plaintext by default; in confirmed unencrypted stashes, payload files are scrubbed too.
- Per-project age keys; retrieval confirmed by operator on first use per key.
- Fail loud: missing/unreadable/undecryptable stashes stop the flow, never degrade.

## Tech stack

- Bash (scripts), bats (tests), age (encryption), git (versioning). No runtime dependencies beyond the harness.
