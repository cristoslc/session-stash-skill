# Session Stash Skill — Documentation

This repo's docs tree splits into technical and domain surfaces plus cross-cutting docs. Read the hub first, then drill into spokes.

**Technical architecture** — how the system is built:
- `ARCHITECTURE.md` → C4 model (context/container/component), data flow, security posture, tech stack

**Domain architecture** — what the system means:
- `DOMAIN-MODEL-L1.md` — L1 prose glossary of domain terms

**Cross-cutting**:
- `AGENTS.md` (project root) → `docs/agents-detail/` for agent-specific guidance
- `docs/plans/` — implementation plans
- `docs/musings/` — pre-artifact thought capture
- `docs/adr/` — architecture decision records
- `docs/retros/` — post-session reflections
- `docs/tech-debt/` — pre-existing LSP/lint errors

The **primary artifact** of this project is the skill itself at `skills/session-stash/` — its `SKILL.md` and `references/` hold the operative protocol.
