# Tools

This guidance applies when a program or integration the task needs is
not available.

- Prefer what the agent already has. Use an existing integration for the
  service, such as an MCP server, before a command-line program.
- Otherwise discover programs through `PATH` and the project's
  development shell.
- Agents MUST NOT install a missing program persistently unless the user
  asks for it.
- Where the user's or host's instructions permit it, agents MAY run a
  missing program from a temporary environment that leaves nothing
  installed, such as `nix shell nixpkgs#gh --command gh`. This guidance
  describes that option; it does not grant the permission.
- Obtaining a program does not widen what the agent may do with it.
  Actions it enables, such as posting to an external service, still need
  their own authorisation.
- When none of these applies, report the missing tool and continue with
  work that does not need it.
