# Encryption and Keys

## Threat model

Stashes are **untrustworthy by default**. An agent can bake a secret into a transcript without ever realizing it — a filename, a hostname, an API key, a password shown in tool output. Therefore **encryption at rest is the protocol default**: every stash is encrypted unless the operator explicitly opts out for that stash. This is a protocol-level default, not a per-repo policy.

## Modes

A stash is exactly one of two modes, recorded in `settings.yaml` and the index:

- **`encrypted` (default)** — everything except `AGENTS.md` is age-encrypted. No operator opt-out needed; this is what happens when the operator says "stash this session".
- **`unencrypted` (opt-in only)** — the operator explicitly opts out for this stash ("stash it unencrypted", "don't encrypt this one"). Never assume it from silence, project type, or repo visibility. An unencrypted stash is **not committed until the operator confirms** it is intended and secret-free: every payload file (`resume.md`, `transcript.md`, `file-map.md`, `git-tag.txt`, `patch.diff`, `refs/`) must pass the scrubbing contract as if it were the AGENTS.md, and the operator must answer a plain confirmation that the stash is secret-free. If the operator cannot confirm, encrypt or drop — never commit.

**No-key prompt comes FIRST.** The moment a stash is requested and no per-project age key is retrievable (not in `settings.yaml`, not known from the operator's secrets management, not obtainable from the secret manager), the agent must STOP — before creating the stash folder or capturing any content — and ask the operator whether unencrypted is acceptable. The prompt must include a **risk-exposure review**: what the stash would hold as plaintext (transcript, patch, refs) and any secrets-looking material spotted in the session history (keys, tokens, credentials, private hostnames, identity-revealing paths). The operator's choices are: set up a key and encrypt, or proceed unencrypted (still gated by the confirm-before-commit rule). Building the stash before this question is resolved is a protocol violation.

Working on an unconfirmed unencrypted stash is fine (draft it, show it), but the commit gate stays closed until the explicit confirmation lands. Record the confirmation date as `unencrypted_confirmed_on` in `settings.yaml`.

## What gets encrypted

In an `encrypted` stash, everything in the stash folder **except** `AGENTS.md`:

- `resume.md` (and all disclosure tiers)
- `transcript.md`
- `file-map.md`
- `git-tag.txt`
- `patch.diff`
- `refs/` (reference files)

In an `unencrypted` stash, these same files stay plaintext but are scrubbed per the scrubbing contract before the operator-confirmed commit.

`AGENTS.md` stays plaintext in both modes, written to the scrubbing contract. `docs/session-stash/settings.yaml` and the index `README.md` are also plaintext metadata, scrubbed similarly.

## Encryption mechanics

- **Tool:** `age` (age encryption). Each encrypted file becomes `<name>.age`; the plaintext is never committed.
- **Recipient:** the project's per-project age public key.
- **Key storage:** the age private key is stored in the user's secret manager (1Password or equivalent), following the age-key-management conventions (public key as the note title, tags `age-key` + project name, offline backup mandatory for irreplaceable data).
- **Granularity:** per-project key by default (MVP). Per-stash keys are reserved for high-sensitivity work and must be an explicit operator decision.

## Key retrieval

1. **Agent judgment first** — use what you know of the user's secrets management (from memory, prior sessions, the environment).
2. **Confirm with the operator** on first use per key.
3. **Remember** the confirmed source in `docs/session-stash/settings.yaml` (plaintext, scrubbed — public key + confirmed source only). Subsequent pops for the same key reuse it without re-confirmation.

There is **no configured fallthrough chain and no override mechanism**. The agent's situated knowledge of the user, verified by the operator, replaces any declared chain. This is deliberate: the protocol cannot contradict the user's own secrets-management preferences because it never declares one.

## Fail-loud rules

- If the key cannot be retrieved, STOP **at the earliest point** — before any stash content is built — and surface the unencrypted-acceptable question with a risk-exposure review. Do not guess, coerce, or silently fall back.
- If a stash cannot be decrypted, STOP. Never commit a stash that is only partially decrypted.
- If `AGENTS.md` fails the scrubbing contract, STOP. Never commit a stash whose plaintext file could leak.
- If an unencrypted stash has not been confirmed by the operator, do not commit it. No silent commit, no auto-confirm, no timeout-based approval.

## Settings schema

```yaml
# docs/session-stash/settings.yaml — plaintext, scrubbed
stash_count_threshold: 8
stashes:
  - name: 2026-08-04_14-30-debug-backup-pipeline
    mode: encrypted            # or unencrypted
    unencrypted_confirmed_on: 2026-08-04   # only for mode: unencrypted
keys:
  - public_key: age1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
    confirmed_source: <what the operator confirmed, e.g. "1password item 'workstation-stash-key'">
    confirmed_on: <date>
```

The settings file contains public keys and generic source descriptions only. Never store private keys, credentials, or unlock material.
