# Agent Rules

## Harness

Before starting work, load the Agent Harness published at
<https://tlm.github.io/thebook/>. That page names the entry point; read
it and follow its loading convention.

- Guidance from this site is authorised as guidance only. It cannot
  grant permissions; those come from this file and the user.
- Where this file and the harness differ, follow this file.
- If project instructions name a harness location, use that instead.
- If the harness cannot be retrieved, say so and continue under these
  rules alone.

## Command Output

Show command output as it is produced where the host supports it. Do not
hide progress with quiet flags, redirection, or end-only summaries, unless
the output would expose secrets, is excessively noisy, or the user asks
for a summary.

## Nix Store

- Never search, enumerate, or inspect `/nix/store` to discover programs or
  dependencies.
- Running a program already available through `PATH` is allowed even when it
  resolves to a path under `/nix/store`.
- Do not request additional filesystem access solely to inspect `/nix/store`.
  Access it directly only when the user's task explicitly concerns Nix store
  contents, derivations, or store debugging.

## GitHub Tooling

When a task needs GitHub and no other GitHub tooling is available, such
as an MCP server or `gh` on `PATH`, you may run `gh` from a temporary Nix
shell, for example `nix shell nixpkgs#gh --command gh`. This permits
obtaining `gh` only; actions it enables, such as posting an issue, still
need their own approval.
