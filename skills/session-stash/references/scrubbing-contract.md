# Scrubbing Contract

The stash's `AGENTS.md` is the **only** plaintext file in a stash folder. Everything else is encrypted. It must be written so that a completely cold agent — one with zero prior context about the project, the operator, or the session — can read it safely and act correctly, without the file leaking anything.

## Purpose

The AGENTS.md is the **bootstrap router**. It must tell a resuming agent:

1. What this stash is (one line).
2. What files exist in the folder and what each is for.
3. Which file(s) to read for the agent's context window, and by line range.
4. Where the encryption key is (public key reference) and how retrieval was confirmed.
5. What the "next action" is, so a fresh agent can resume without re-deriving it.

It is NOT a summary of the session. Summaries live in the encrypted `resume.md`/tiers.

## MUST NOT contain

- Any verbatim content from the session — messages, tool output, code, file contents, quotes.
- Secrets, tokens, API keys, passwords, private keys, URIs with credentials.
- Usernames, hostnames, full paths that reveal identity or infrastructure, real email addresses, machine identifiers, internal IPs.
- Anything the operator wouldn't post publicly to their own blog.
- Real filenames that embed secrets or sensitive project names.
- Raw tool-call output or error text.

## SHOULD contain

- The stash name, date, and a one-line topic (e.g. "session about debugging the backup pipeline").
- A file inventory with one-line descriptions.
- The disclosure-tier routing table (see `disclosure-tiers.md`).
- The age public key reference (public keys are safe to expose) and the confirmed retrieval source.
- The next-action statement, phrased generically ("the session was debugging a scheduled backup failure; the next action is in the transcript").
- Instructions to decrypt and load the appropriate tiers.

## How to scrub

Write the AGENTS.md from the *structure* of the session, not its content. If you find yourself quoting, paraphrasing verbatim content, or naming a specific secret-bearing path, stop and abstract one level up. When in doubt, leave it out — an encrypted file being slightly harder to find is acceptable; a leaked plaintext secret is not.

## Validation

Before committing, re-read the stash AGENTS.md cold: imagine a stranger opens the repo. If anything in the file would tell them something you wouldn't publish, scrub it. The scrubbing check is a gate — a stash whose AGENTS.md fails this contract MUST NOT be committed with that file plaintext.
