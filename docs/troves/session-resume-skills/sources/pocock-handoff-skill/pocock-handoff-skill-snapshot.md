---
slug: pocock-handoff-skill
title: The /handoff Skill
type: web
url: "https://www.aihero.dev/skills-handoff"
fetched: "2026-08-05T03:50:03Z"
---

{"@context":"https://schema.org","@type":"BlogPosting","headline":"The /handoff Skill","url":"https://www.aihero.dev/skills-handoff","mainEntityOfPage":{"@type":"WebPage","@id":"https://www.aihero.dev/skills-handoff"},"author":{"@type":"Person","name":"Matt Pocock","sameAs":["https://twitter.com/mattpocockuk"]},"publisher":{"@type":"Organization","name":"AI Hero","url":"https://www.aihero.dev","email":"team@aihero.dev","sameAs":["https://twitter.com/mattpocockuk"]},"image":"https://www.aihero.dev/api/og?resource=skills-handoff&updatedAt=2026-05-13T20:01:04.580Z","datePublished":"2026-05-13T20:01:04.580Z","dateModified":"2026-05-13T20:01:04.580Z","isAccessibleForFree":true,"description":"A guide to the handoff skill for compacting context so another agent or session can continue cleanly."}

16 / 21AI Skills for Real Engineers

# The /handoff Skill

A guide to the handoff skill for compacting context so another agent or session can continue cleanly.

![Matt Pocock](https://res.cloudinary.com/total-typescript/image/upload/c_limit,w_96/f_auto/q_auto/v1728059672/matt-pocock_eyjjli?_a=BAVMn6DY0)

Matt Pocock

Subscribe

[Source Code](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff)Copy pageCopy pageShare[Next page](/skills-teach)

Install this skill

$`npx skills@latest add mattpocock/skills --skill=handoff`

Then type `/handoff` in your coding agent.

Source
:   [mattpocock/skills](https://github.com/mattpocock/skills)

On this page

- [What it does](#what-it-does)
- [When to reach for it](#when-to-reach-for-it)
- [What the document carries](#what-the-document-carries)
- [Where it fits](#where-it-fits)
- [Related reading](#related-reading)

Quickstart:

```
npx skills add mattpocock/skills --skill=handoff
```

```
npx skills update handoff
```

[Source](https://github.com/mattpocock/skills/tree/main/skills/productivity/handoff)

## [What it does](#what-it-does)

`handoff` compacts the current conversation into a **handoff document** — a single write-up a fresh agent can read to pick up the work where you left off.

It does **not** re-state what already lives elsewhere. Anything captured in a spec, plan, ADR, issue, commit, or diff is referenced by path or URL, never copied. The document carries only the live thread — what you were doing, why, and what's next — and it's saved to your OS's temporary directory, not into the workspace, so it never becomes another artifact to maintain.

## [When to reach for it](#when-to-reach-for-it)

You invoke this by typing `/handoff` — the agent won't reach for it on its own. Pass a note about what the next session is for and the document is tailored to it.

Reach for this when a conversation has gone long enough that its context is at risk — you're near a context limit, wrapping for the day, or deliberately handing the work to another agent — and you want the thread preserved without dragging the whole transcript along.

## [What the document carries](#what-the-document-carries)

- **The live thread** — what's in flight and why, in the conversation's own terms, minus anything already written down elsewhere.
- **Suggested skills** — a pointer to the skills the next agent should reach for to continue.
- **References, not copies** — links and paths to the specs, plans, ADRs, issues, and diffs that hold the settled detail.
- **Redacted secrets** — API keys, passwords, and PII stripped before the document is written.

The idea to hold onto is **compaction**: a handoff is the conversation squeezed down to just its resumable core, so a fresh agent inherits the momentum, not the noise.

## [Where it fits](#where-it-fits)

`handoff` is a reach-for-it-anytime standalone — it sits at the seam between two sessions rather than inside a build chain. It pairs naturally with the artifact-producing skills whose output it points at: [to-spec](https://aihero.dev/skills-to-spec), because a finished spec is exactly the kind of settled detail a handoff references instead of repeating. When you're unsure which skill fits the moment, [ask-matt](https://aihero.dev/skills-ask-matt) routes you.

AI Hero · Free email course

### Let the next agent resume the work, not reconstruct it.

One command installs all 22 skills, /handoff included. Seven free lessons use it to move a hard question through a prototype and back into a reviewed workflow.

On this page

- [What it does](#what-it-does)
- [When to reach for it](#when-to-reach-for-it)
- [What the document carries](#what-the-document-carries)
- [Where it fits](#where-it-fits)
- [Related reading](#related-reading)

Where this fits

1. [Getting Started](/skills-setup-matt-pocock-skills)
2. [The Main Flow](/skills-grill-with-docs)
3. [Shaping](/skills-wayfinder)
4. [Upkeep](/skills-improve-codebase-architecture)
5. [Productivity Skills](/skills-grill-me)
6. [Reference Skills](/skills-codebase-design)

Share

[Share on X](https://x.com/intent/tweet?text=The%20%2Fhandoff%20Skill%20by%20%40mattpocockuk%0A%0Ahttps%3A%2F%2Fwww.aihero.dev%2Fskills-handoff "Share on X")[Share on Bluesky](https://bsky.app/intent/compose?text=The%20%2Fhandoff%20Skill%20by%20%40mattpocock.com%0A%0Ahttps%3A%2F%2Fwww.aihero.dev%2Fskills-handoff "Share on Bluesky")[Share on LinkedIn](https://linkedin.com/shareArticle?mini=true&url=https%3A%2F%2Fwww.aihero.dev%2Fskills-handoff&title=The%20%2Fhandoff%20Skill "Share on LinkedIn")Copy URL

Skill actions

## Install the skills

[![Live Skills.sh install count](https://www.skills.sh/b/mattpocock/skills)](https://www.skills.sh/mattpocock/skills)

All agentsClaude Code

$`npx skills@latest add mattpocock/skills`

Installs the whole set. Then type `/handoff` in your coding agent.

Update with npx skills update[Skills.sh](https://www.skills.sh/mattpocock/skills)

[Previous skill

/grill-meThe /grill-me Skill](/skills-grill-me)

You are here

/handoffThe /handoff Skill

[Next skill

/teachThe /teach Skill](/skills-teach)

Share

[Share on X](https://x.com/intent/tweet?text=The%20%2Fhandoff%20Skill%20by%20%40mattpocockuk%0A%0Ahttps%3A%2F%2Fwww.aihero.dev%2Fskills-handoff "Share on X")[Share on Bluesky](https://bsky.app/intent/compose?text=The%20%2Fhandoff%20Skill%20by%20%40mattpocock.com%0A%0Ahttps%3A%2F%2Fwww.aihero.dev%2Fskills-handoff "Share on Bluesky")[Share on LinkedIn](https://linkedin.com/shareArticle?mini=true&url=https%3A%2F%2Fwww.aihero.dev%2Fskills-handoff&title=The%20%2Fhandoff%20Skill "Share on LinkedIn")Copy URL

## Related reading

- [Video9 Things People Get Wrong With /grill-me and /grill-with-docs](/things-people-get-wrong-with-grill-me-and-grill-with-docs)
- [Videogrill-with-docs: Align Before You Build](/grill-with-docs)

Copy install command
