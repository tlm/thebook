# Preface

This document covers the personal agent profile in `profile/`: its role,
what it may contain, and how it reaches the machines that use it.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Role and Location

`profile/agent-rules.md` is the repository owner's personal instruction
file. It is installed as the global instructions of their agent hosts and
tells the agent to load the harness. It is neither consumer guidance nor
contributor guidance for this repository.

Keep it outside `harness/`, where the publisher never reads it. Do not
name it `AGENTS.md`, `CLAUDE.md`, or any other name a host loads by
directory. It must apply only where it has been installed, not to every
agent that opens this repository.

## §2 - One-Way Dependency

The profile points to the harness. No consumer file under `harness/` may
link to, mention, or depend on the profile. The harness must stay usable
by people who do not have it.

## §3 - Content

The profile holds only what the harness cannot or does not say:

- permission grants, which harness-structure.md§6 keeps out of consumer
  guidance;
- rules specific to the owner's machines;
- personal preferences that other consumers of the harness may not share.

Do not repeat harness guidance in the profile. When a rule would suit any
consumer, put it in the harness. Rules about how the harness is loaded or
read also belong to the harness. The profile takes precedence over it, so
a loading rule stated there can override the loading convention.

## §4 - Changes

The profile grants permissions, so an agent that edits it can grant
permissions to itself. Add, widen, or remove a rule only when the owner
asks for that change. Propose anything else and wait.

## §5 - Public Content

This repository is public. Never put secrets, hostnames, employer detail,
or anything else that identifies a machine in the profile.


# Concepts

## Distribution

The root `flake.nix` exposes the file to other flakes as
`lib.agentRules`. The value is a path, because the file is installed as
is and nothing is built. The flake has no inputs, so it has no lock file
and gives consumers nothing to follow.

The owner's system configuration takes this repository as a flake input
and installs the path as each host's global instruction file. That
configuration lives outside this repository. Its lock pins the revision,
so a change to the profile reaches a machine only after it is pushed and
that input is updated.

Installing the file is what switches its grants on. There is one file,
with no variation between machines.

## Checking the Flake

Nix sees only files that Git tracks, so stage a new file before
evaluating:

```sh
nix flake check
nix eval --raw .#lib.agentRules --apply builtins.readFile
```

Use the default Git reference, as above. A `path:` reference copies the
whole directory into the Nix store, including untracked files.

## Harness Loading

The profile loads the harness from the published root page,
`https://tlm.github.io/thebook/`, which names the entry point. Keep the
trailing slash; without it the site answers with a redirect.

Loading from the URL is a trial. A local copy of the harness installed by
Nix was considered and set aside until the trial shows a need for it.

The profile and the harness can be at different revisions. The profile is
pinned by the lock of the flake that installs it, while the harness is
whatever the site serves, since the site has no immutable URLs.

The profile defers to project instructions that name a harness location.
This repository's `AGENTS.md` does so, which is why contributors here
load the local source and not the site.

Some fetch tools summarise pages. The request to read loaded documents in
full sits on the harness root page, not in the profile. See
[Harness publication](../../.kb/harness-publication.md).
