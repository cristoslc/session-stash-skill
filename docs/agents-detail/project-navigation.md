# Project Navigation

## Starting points

- `PURPOSE.md` — one-paragraph outcome
- `README.md` — user-facing landing page
- `AGENTS.md` — this file, plus `docs/agents-detail/` for agent-specific guidance

## Hubs and spokes

The `docs/` tree splits into two architectural surfaces plus cross-cutting hubs:

Technical architecture (how the system is built):
- `docs/ARCHITECTURE.md` — C4 model, data flow, security posture, tech stack

Domain architecture (what the system means):
- `docs/DOMAIN-MODEL-L1.md` — L1 prose glossary (at the surface, no hub above it)

Cross-cutting:
- `AGENTS.md` → `docs/agents-detail/`
- `docs/plans/` — implementation plans
- `docs/musings/` — pre-artifact thought capture
- `docs/adr/` — numbered decision records
- `docs/retros/` — post-session reflections
- `docs/tech-debt/` — pre-existing errors

## The primary artifact

This is a **skill repo**. The operative protocol is in `skills/session-stash/`:

- `SKILL.md` — the skill definition (stash/pop/convert instructions + invariants)
- `references/` — scrubbing contract, disclosure tiers, transcript format, encryption/keys, index/settings
- `scripts/` — helper scripts (`stash-name.sh`, `patch-filter.sh`, `check-scrubbed.sh`, `run-tests.sh`)
- `tests/` — bats suites for the scripts

When entering this repo to work on the skill, the `skills/session-stash/` directory is the source of truth. The docs tree describes and rationalizes it.

## Test command

`./scripts/run-tests.sh` — bats tests + shellcheck.
