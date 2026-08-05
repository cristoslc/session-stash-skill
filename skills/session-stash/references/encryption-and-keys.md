# Encryption and Keys

## Threat model

Stashes are **untrustworthy by default**. An agent can bake a secret into a transcript without ever realizing it — a filename, a hostname, an API key, a password shown in tool output. Therefore **every stash in every project is encrypted at rest**. This is a protocol-level default, not a per-repo policy.

## What gets encrypted

Everything in a stash folder **except** `AGENTS.md`:

- `resume.md` (and all disclosure tiers)
- `transcript.md`
- `file-map.md`
- `git-tag.txt`
- `patch.diff`
- `refs/` (reference files)

`AGENTS.md` stays plaintext, written to the scrubbing contract. `docs/session-stash/settings.yaml` and the index `README.md` are also plaintext metadata, scrubbed similarly.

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

- If the key cannot be retrieved, STOP and tell the operator. Do not guess, coerce, or silently fall back.
- If a stash cannot be decrypted, STOP. Never commit a stash that is only partially decrypted.
- If `AGENTS.md` fails the scrubbing contract, STOP. Never commit a stash whose plaintext file could leak.

## Settings schema

```yaml
# docs/session-stash/settings.yaml — plaintext, scrubbed
stash_count_threshold: 8
keys:
  - public_key: age1xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
    confirmed_source: <what the operator confirmed, e.g. "1password item 'workstation-stash-key'">
    confirmed_on: <date>
```

The settings file contains public keys and generic source descriptions only. Never store private keys, credentials, or unlock material.
