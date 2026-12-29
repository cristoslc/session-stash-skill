# Session Stash Skill — Agent Guidance

This file is this project's agent charter, the per-project twin of the global agents constitution; the two-layer naming is ruled 2026-12-29 (`dl-20261229T155736-2563`) and defined in `~/.agents/agents-md-detail/new-project-scaffolding.md`.

## Purpose

See `PURPOSE.md` — one-paragraph outcome.

## Project structure

- `skills/session-stash/SKILL.md` — the skill definition (primary artifact)
- `skills/session-stash/references/` — stash format spec, scrubbing contract, disclosure tiers, pop protocol
- `docs/` — architecture, domain model, developer workflows, plans
- `scripts/` — stash/pop/index helper scripts
- `tests/` — behavioral and adversarial tests

## Domain concept

The session stash is an **independent, harness-agnostic concept** — it is not tied to any agent framework, ritual, or swain-v2. It ships as a standalone skill so every project can consume it via the shared `.agents/` folder.

Key invariants:

- **Consumptive pops** — popping consumes a stash: it leaves the active index (logical destruction, like `git stash drop`) but is **never physically deleted** — the folder moves to `consumed/` and stays readable for post-pop reference.
- **Full-stash encryption at rest** — transcripts are untrustworthy by default; only the stash's own `AGENTS.md` is plaintext, written to a scrubbing contract.
- **Light resume is context-only** — a progressive-disclosure stack sized to the resuming agent's context window; state lives in sidecars.
- **Operator-initiated** — stashing happens only when the operator asks.

## Hubs and spokes

See `docs/agents-detail/project-navigation.md` for the full directory map.

## Test command

```bash
./scripts/run-tests.sh
```

Runs the bats test suite in `tests/` plus any static validation scripts. Run this after any change to validate.

## Design decisions

The design was settled by a 19-tension parley recorded at
`docs/musings/parleys/2026-08-04-session-stash.md` in the workstation repo
(`~/Documents/202604-workstation`). Summary:

1. Stash = durable, git-versioned, harness-agnostic capture at `docs/session-stash/<name>/`.
2. Consumptive pops; off-ramp via a backlog subdirectory past a threshold count.
3. Conversion (→ sashay/musing/Jira) is judgment-based and closes the stash.
4. Full session = normalized transcript + git tag + session-relevant patch (file map built from agent history at stash time).
5. Light resume = context-only progressive-disclosure stack (32k/64k/128k/200k/500k/1M tiers); state in sidecars.
6. Full-stash encryption; only the scrubbed stash AGENTS.md is plaintext.
7. Keys per-project, 1Password or equivalent; agent uses what it knows, confirmed by operator first-use-per-key, remembered in `docs/session-stash/settings.yaml`.
8. Operator-initiated trigger for MVP.
9. Fully skill-only — nothing added to global agents.
