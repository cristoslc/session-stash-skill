---
slug: "pocock-skills-guide"
relates-to: "session-resume-skills"
relevance: "Independent third-party deep dive on Pocock's skill set, confirming /handoff's role and cost guidance"
selected-because: "Provides neutral framing of where handoff sits in Pocock's flow and its token-cost guidance ('/handoff when context should be compressed')"
aspects-covered:
  - "Where /handoff fits in the skill taxonomy (Operations bucket, reach-for-it-anytime standalone)"
  - "The main flow: grill-with-docs → to-spec → to-tickets → implement → code-review"
  - "Cost guidance: handoff is the 'context should be compressed' skill"
  - "Skill design philosophy: narrow, composable process tools; not a monolith framework"
  - "Install/ecosystem: skills.sh, Claude plugin manifest, per-repo setup skill"
gaps:
  - "No detail on session durability, encryption, or cross-harness resume mechanics"
  - "Treats handoff as context compression between sessions of the same project, not portable stash capture"
  - "No progressive-disclosure or context-window-sizing discussion"
---

Third-party validation of the Pocock ecosystem. It confirms `/handoff` is positioned as a standalone operations skill — "when context should be compressed" — inside a flow whose artifacts (specs, tickets, ADRs) handoff references instead of repeating. This corroborates the pocock-handoff-skill source and adds:

- The cost philosophy: choose narrow skills; handoff is the compression tool, not a full capture.
- The repo is deliberately not a framework; skills are composable and adaptable to the user's conventions — the same ethos session-stash aims for as a harness-agnostic standalone skill.
- Distribution via skills.sh (universal installer) + Claude plugin manifest; session-stash's "shared `.agents/` folder" distribution model is the analogous low-friction path.

The guide does not surface anything like stash/pop, encryption at rest, replayable pops, or progressive-disclosure tiers — confirming that the durable, encrypted, cross-harness capture model is the gap session-stash fills relative to the whole Pocock ecosystem.
