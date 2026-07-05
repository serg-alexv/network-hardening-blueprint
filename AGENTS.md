# AGENTS.md

- Treat this repository as a safe Blueshoes deployment blueprint.
- Keep example configs deterministic and easy to diff.
- Do not add bypass, proxy-rotation, stealth, evasion, or credential-theft logic.
- Keep secrets, tokens, passwords, and customer data out of git.
- Preserve the `REPLACE_ME` placeholders until a human supplies real values.
- Prefer small, reviewable changes and run `scripts/validate.sh` before sharing.
- Use `Codex <codex@openai.com>` as the placeholder author unless the human replaces it.
- Keep the phase-one scope aligned with the upstream repo: rollback safety, explicit boundaries, and no autonomous mutation.
