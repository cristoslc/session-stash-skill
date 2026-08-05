---
slug: "agent-session-resume"
title: "GitHub - hacktivist123/agent-session-resume: Cross-agent session resume skill for Claude Code, Codex, Antigravity, and OpenCode"
type: repository
url: "https://github.com/hacktivist123/agent-session-resume"
fetched: 2026-08-05T03:48:15Z
author: "hacktivist123"
highlights:
  - "README.md"
  - "skills/agent-session-resume/SKILL.md"
  - "docs/Cookbook.md"
  - "docs/Benchmarking.md"
---

> [!TIP]
> Heads up: the more agents you run, the more this skill is doing on hard mode —
> rebuilding context from transcripts every time. [Kontinuo](https://kontinuo.dev)
> is where this idea went next: checkpoints the next agent just reads. Same author,
> built from everything this skill taught me.

# agent-session-resume

`agent-session-resume` is a reusable skill for continuing work from a prior AI coding-agent session without losing context, duplicating completed work, or overwriting unrelated changes.

It is designed for handoffs between tools such as Claude Code, Codex, Cursor, Antigravity, OpenCode, and GitHub Copilot.

Instead of asking the next agent to guess what happened, the skill makes it produce a handoff checkpoint first: the prior goal, what is already done, what is still open, and the next action to take before editing.

## What It Does

The skill gives an agent a disciplined resume workflow:

- locate the most relevant prior transcript, export, artifact, or session summary
- read the full available context before taking action
- reconstruct the original goal, completed work, decisions, and stopping point
- extract explicit and implicit tasks
- classify each task as `DONE`, `PARTIALLY DONE`, or `NOT DONE`
- continue from the first unfinished step without repeating completed work

## Repository Layout

```text
.claude-plugin/
  marketplace.json
  plugin.json
skills/
  agent-session-resume/
    SKILL.md
    agents/
      openai.yaml
    references/
      antigravity.md
      claude-code.md
      codex.md
      cursor.md
      github-copilot.md
      opencode.md
    scripts/
      session-candidates.py
      session-digest.py
      session-events.py
      skill-provenance.py
```

The runtime helper scripts live inside the skill folder so they ship with every install (for example `~/.claude/skills/agent-session-resume/scripts/`). They are python3-stdlib-only and runnable from any working directory; see the [cookbook](docs/Cookbook.md) for usage, including session candidate time-window/cwd filters and digest sidecar caching. Repo-root `scripts/` holds the CI-only validators.

## Install

The quickest way to install is the [`skills`](https://github.com/vercel-labs/skills) CLI (`npx skills`). It reads the canonical `skills/agent-session-resume` folder from this repo and installs it for whichever agent you target — no manual cloning or copying.

Install (interactive — choose which agents to install into):

```bash
npx skills add hacktivist123/agent-session-resume
```

Install for specific agents without prompts:

```bash
npx skills add hacktivist123/agent-session-resume -a claude-code -a codex -a cursor -a opencode -y
```

Install globally (user-level instead of the current project) with `-g`:

```bash
npx skills add hacktivist123/agent-session-resume -g
```

Update to the latest version:

```bash
npx skills update agent-session-resume
```

`npx skills update` with no name updates every installed skill. List or remove the skill with `npx skills list` and `npx skills remove agent-session-resume`.

After installing or updating, restart the agent (or start a new session) so it loads the current instructions.

### Claude Code plugin (alternative)

If you prefer a Claude Code plugin with a namespaced command instead of the `npx skills` flow, add the marketplace and install the plugin:

```text
/plugin marketplace add hacktivist123/agent-session-resume
/plugin install agent-session-resume@hacktivist123
/reload-plugins
```

CLI equivalent:

```bash
claude plugin marketplace add hacktivist123/agent-session-resume
claude plugin install agent-session-resume@hacktivist123
```

This gives the namespaced command `/agent-session-resume:agent-session-resume`. The marketplace id is `hacktivist123` (defined in `.claude-plugin/marketplace.json`), so the install reference is `agent-session-resume@hacktivist123`. Restart Claude Code or run `/reload-plugins` after installing.

### Other Agents

`npx skills` supports 70+ agents; pass `-a <agent>` to target one (for example `-a github-copilot`, `-a windsurf`, or `-a cline`). For an agent the CLI does not cover, load `skills/agent-session-resume/SKILL.md` as the main instruction document and use the relevant platform file from `skills/agent-session-resume/references/`.

## Usage

Short prompts should be enough; the skill carries the platform-specific discovery rules.

For more examples, see the [cookbook](docs/Cookbook.md).

For benchmark areas, fixture expectations, and issue/PR evaluation fields, see [Benchmarking](docs/Benchmarking.md).

Continue the most recent Codex session for the current repository:

```text
/agent-session-resume:agent-session-resume

Continue the most recent Codex session for this repository.
```

Continue from a specific handoff file:

```text
/agent-session-resume:agent-session-resume

Continue from ./handoff.md.
```

Expected first response shape:

```text
Brief context summary
Loaded skill: path=<loaded SKILL.md path or unknown>; source/version=<marker or unknown>
Task status breakdown
User deferrals
Clear next action
```

After that checkpoint, the agent should continue from the first unfinished step without redoing completed work.

## Skill Source And Deferrals

Resume reports should identify the loaded skill path and source/version marker when available, and should say `unknown` when the runtime does not expose them. Useful markers include the Claude plugin manifest version, marketplace package version, git commit, tag, package source, or a checksum of the loaded `SKILL.md`.

When comparing Codex and Claude Code behavior, compare the known install paths before concluding that the same skill version ran:

```text
${CODEX_HOME:-$HOME/.codex}/skills/agent-session-resume/SKILL.md
$HOME/.claude/skills/agent-session-resume/SKILL.md
```

Explicit user deferrals such as "skip", "park", "leave out", or "not now" should be preserved in resume context. A vague prompt such as "Proceed" should not unpark that scope without confirmation.

## Claude Code Notes

Recommended plugin install gives the namespaced command:

```text
/agent-session-resume:agent-session-resume
```

Alternative standalone install gives the shorter skill command:

```text
/agent-session-resume
```

If the plugin command does not appear after installation, run `/reload-plugins` and check the marketplace/plugin manifests with:

```bash
claude plugin validate .
claude plugin validate .claude-plugin/plugin.json
claude plugin validate .claude-plugin/marketplace.json
```

## Checks

Run the package and fixture validators:

```bash
python3 scripts/validate-skill-package.py
python3 scripts/validate-fixtures.py
python3 scripts/validate-trigger-matrix.py
python3 scripts/validate-session-events.py
python3 scripts/validate-session-digest.py
python3 scripts/validate-session-candidates.py
claude plugin validate .
claude plugin validate .claude-plugin/plugin.json
claude plugin validate .claude-plugin/marketplace.json
```

The standalone skill under `skills/agent-session-resume` is the source of truth. The optional Claude plugin wrapper uses the repo root as its source, so it shares that canonical skill folder instead of maintaining a second copy. The fixtures in `tests/fixtures/` cover Claude Code, Codex, Cursor, Antigravity, OpenCode, and GitHub Copilot handoff shapes. Each scenario pairs sample session material with the expected context summary, task status breakdown, and next action. `tests/trigger-matrix.json` tracks prompt coverage for manual or automated trigger testing.

Use [docs/Benchmarking.md](docs/Benchmarking.md) when proposing improvements so PRs explain what behavior changed, how it was measured, and what a good result looks like.

## License

MIT

---
The next version of this idea lives here: [kontinuo.dev](https://kontinuo.dev)

---

# Skill: SKILL.md (verbatim)

```markdown
---
name: agent-session-resume
description: Use when continuing, resuming, locating, reading, inspecting, auditing, or reviewing a previous AI coding-agent session, handoff transcript, chat log, exported conversation, saved artifact set, or session summary, on any platform (Claude Code, Codex, Cursor, Antigravity, OpenCode) or across several platforms in one ask, such as reviewing threads across Claude and Codex.
---

# Agent Session Resume

## Purpose

Resume or audit prior coding-agent work with continuity. Reconstruct what happened before acting, then continue from the real stopping point.

## Core Workflow

1. Run a provenance self-check.
   - Run `python3 skills/agent-session-resume/scripts/skill-provenance.py` when available.
   - Otherwise compare the loaded SKILL.md path and size against the known install paths under `$HOME/.claude` and `${CODEX_HOME:-$HOME/.codex}`.
   - Report staleness on the `Loaded skill` line of the resume report. Details: `references/evidence-and-provenance.md`.

2. Identify the source. If the user names a platform, read the matching file in `references/`; if the ask spans platforms, read `references/cross-platform.md`. Otherwise inspect the workspace for session folders, exports, summaries, and artifacts. When a session title is given, prefer exact or fuzzy title matches over recency.

3. Locate the transcript or best substitute. Prefer full transcripts over summaries, workspace-local session data over global history, and explicit user-provided paths over discovered paths.

4. Read the full available session record before acting. For large transcripts, inventory files, event types, and timestamps first, then read the evidence-bearing slices until the record is accounted for. Full coverage means no relevant evidence skipped; bounded searches and slices are fine for giant records, but say so and name the file/event. Do not edit files or repeat prior work before this pass is complete.

5. Record loaded-skill provenance in the report: path and source/version marker, or `unknown`, never a guess. Details: `references/evidence-and-provenance.md`.

6. Reconstruct context. Summarize the goal, decisions, constraints, and preferences; identify completed work, changed files, commands and tests run; pin the exact stopping point. Every work-state claim carries an evidence ref (`src/file.ts:L20-L35`, transcript lines, command output, or explicit "not checked yet"). Prior resume reports, summaries, and handoffs are claims, not primary evidence: re-verify against transcripts, files, git state, or command output, or label them unverified. Preserve explicit user deferrals ("skip", "park", "not now", "hold") with evidence, scope, and reopen condition.

7. Extract tasks. Capture explicit TODOs, plans, and open questions; infer implicit tasks from failing tests, unfinished edits, and "next step" language. Keep specific unfinished tasks specific. Track deferred work separately from `NOT DONE`. Classify: `DONE` (completed and verified, or no longer needed), `PARTIALLY DONE` (started but missing implementation, tests, review, commit, push, or confirmation), `NOT DONE` (not started or only discussed).

8. Validate against the workspace. Inspect git status before editing and mention it in the checkpoint; read files the prior session touched. Preserve unrelated user changes in a dirty worktree; use a separate worktree or ask before colliding work. If transcript claims conflict with current files, trust current files and report the mismatch.

9. Continue from the first unfinished step. Do not repeat completed work; follow the established approach and style unless clearly broken. Ask the user only when blocked by missing information or an unsafe choice.

## Resume Modes

Decide from the user's prompt how far to go after the checkpoint:

- `Report-only`: the ask is what happened, done versus pending, or to check/audit/review a prior session without edits. Stop after the resume report and clear next action.
- `Continue-edit`: the ask is to continue, fix, implement, open a PR, or run tests. Report first, then continue from the first unfinished safe step.
- `Quick resume`: status report or task breakdown. Prefer a compact source inventory, task classification, and next action.
- `Deep resume`: implementation continues, the source is ambiguous, or files may have drifted. Read the full record and current git state, then continue.

## Platform References

- Claude Code: `references/claude-code.md`
- Codex: `references/codex.md`
- Cursor: `references/cursor.md`
- Antigravity: `references/antigravity.md`
- OpenCode: `references/opencode.md`
- GitHub Copilot: `references/github-copilot.md`
- Cross-platform / multi-agent asks: `references/cross-platform.md`

## Required Response Shape

Before continuing execution, report:

```markdown
## Brief context summary

- Goal: <prior session goal>
- Loaded skill: path=<loaded SKILL.md path or "unknown">; source/version=<version marker or "unknown">
- Source reviewed: <transcript/export/artifact refs>
- Current workspace check: <git status summary and touched-file refs, or why not checked>
- Transcript/current repo mismatches: <none found | claim, transcript ref, current-repo ref, action>
- User deferrals: <none found | deferred scope, user wording, evidence ref, reopen condition>
- Stopping point: <last command, edit, failure, or user pause instruction with evidence>

## Task status breakdown

- DONE: <task> - evidence: <implementation refs>; verification: <test/tool refs or "not recorded">.
- PARTIALLY DONE: <task> - evidence: <started-work refs>; missing: <remaining gap refs>.
- NOT DONE: <task> - evidence: <TODO, failing test, absent artifact, or transcript gap refs>.

## Clear next action

- Next: <first unfinished step to take now>
- Blocked: <no | yes - reason and evidence>
```

Then continue immediately unless blocked. Evidence rules and the static idempotency contract: `references/evidence-and-provenance.md`.

## Guardrails

- Never assume the newest file is the right transcript when the user supplied a title or path.
- Never summarize from filenames alone or treat a compact summary as equivalent to an available full transcript.
- Never reset, revert, or discard existing changes unless the user explicitly asks.
- Never mark a task `DONE` or `PARTIALLY DONE` from a plan alone; status requires evidence of completion or started work.
- Never omit transcript/current-repo mismatches when the transcript and checked files disagree.
- Never unpark deferred scope from a vague "proceed" or "continue"; confirm the user wants that parked work reopened.
```
