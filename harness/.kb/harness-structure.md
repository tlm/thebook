# Preface

This document explains the harness source layout, entry-point roles, and
separation between contributor instructions and consumer artefacts.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Audience Boundaries

Use `AGENTS.md` files for instructions to agents developing this repository.
Use `.kb/` directories for maintained contributor knowledge. Neither is a
consumer harness artefact.

Keep contributor guidance out of the consumer loading graph. Contributors
explicitly load the local `harness/HARNESS.md` and follow its default and
applicable conditional guidance. Do not maintain a separate contributor
list of consumer rules that can drift from the harness's own routing.

This dependency is one-way: consumer loading remains independent of this
repository's contributor instructions. If project discovery points back
to contributor guidance already loaded, reuse that context rather than
repeatedly traversing the cycle. Loading the harness does not itself
select a workflow or authorise additional actions.

## §2 - Consumer Entry Points

Use `HARNESS.md` as the root consumer entry point. It defines the loading
convention and routes to guidance and workflows.

Use `GUIDANCE.md` for subject-specific consumer entry points, such as Go,
project guidance, security, and source control.

Use `CONTEXT.md` for shared operating instructions that consumers read
before executing a class of artefacts, currently skills and workflows.
Route their guidance through `HARNESS.md` and its loading convention
rather than keeping separate guidance lists. Partial copies of the
harness defaults drift, and they never reach subagents with conditional
guidance.

Keep bounded skill instructions in `<skill-name>/SKILL.md`, with the
required discovery frontmatter. Keep individual workflow definitions in
named Markdown files with their own discovery frontmatter.

`HARNESS.md` index entries are the pointers agents read when selecting a
workflow or skill, so each must carry its triggers. Keep each frontmatter
`description` the same wording as its index entry, apart from initial
capitalisation. Change both together.

Index skills intended to be invoked directly in a `HARNESS.md` Skills
section, following the workflow index format and stating when to read a
skill. List skills used only within a workflow in the step that uses
them, not in the index. Add the section with its first entry rather than
as an empty placeholder.

Entry-point links instruct consumers what to read; Markdown provides no
automatic imports or instruction authority. Preserve applicability and
read-policy semantics when changing routing.

## §3 - Linking and Changes

Use relative links within the consumer tree so its internal layout can be
preserved in publication. When moving or renaming a file or heading, check
and update affected links and validate destinations and anchors.

Do not rename references to a consuming project's own `AGENTS.md` merely
to match harness entry-point naming. Those references direct agents to
project instructions, not to this repository's contributor entry points.

## §4 - Publication Boundary

Publication must exclude contributor `AGENTS.md` files and every source
file or directory whose name starts with `.`, including `.kb/`.
The publisher uses a hardcoded exclusion policy; all other regular source
files are published by default. Update the policy and tests before adding
other non-consumer material under `harness/`. Validate that published
guidance links do not depend on excluded material.

## §5 - Separation of Concerns

Keep guidance modules free of exceptions for specific consumers. When a
skill, workflow, or project needs different behaviour, state it in that
consumer's own context and rely on precedence. If removing a consumer
would require editing a shared module, the module knows too much. Add
extension points only when a consumer needs them.

## §6 - Permission Grants

Consumer guidance may describe an action that needs permission and the
condition for taking it, but must not grant that permission. A published
harness cannot tell which user or machine has loaded it. Grants that
depend on either, such as fetching a missing program on a personal
machine, belong in the user's or host's instructions.

## §7 - Standing Statements

Write consumer guidance as standing instruction. Do not state whether
guidance is tested, proven, provisional, or a starting view. A consuming
agent cannot act on such a claim, and it turns false without anyone
changing it. If guidance is not fit to state plainly, leave it out.

The same applies to contributor knowledge. Record decisions and their
reasons, not what has or has not been tried. Track work still to be
tried in the repository's `TODO.md`, where finishing it removes the
entry.


# Concepts

## Source Layout

The reusable product lives under `harness/`. Repository-level material,
including the root contributor entry point, knowledge-base convention,
TODO list, and research, is outside that consumer source tree.

The owner's personal profile in `profile/` and the root `flake.nix` that
distributes it are outside it as well. The profile is where the grants
that §6 keeps out of consumer guidance live. See
[Personal profile](../../profile/.kb/personal-profile.md).

Skills for maintaining this repository, such as issue triage, live in
the root `skills/` directory and are indexed in the root `AGENTS.md`.
They use the same `SKILL.md` format as consumer skills but are
contributor material: specific to this project and never published.

Contributor instructions and knowledge may live alongside consumer files
for locality, but remain distinct by role. The document-standards knowledge
in `harness/documents/.kb/` follows the repository-root convention; it does
not maintain a separate convention copy.

## Tracker Guidance

`trackers/` holds guidance for particular planning tools, one file for
each tool, such as `trackers/jira.md`. A file records a default mapping
from plan items to the tool, what to settle for each project, and
cautions.

A tool's file is reached from the workflow step that publishes to it,
which lists the files available. It is not routed from `HARNESS.md`, in
the same way that skills used only within a workflow are listed in
their step.

What a project settles, such as its own mapping, stays with the project
under §5: in its knowledge base, or otherwise in the workflow record. Do
not record one project's settings in a tool's file.

## Planning Material

`planning/` holds material that a planning workflow step offers to the
user, such as suggested done criteria. A file is reached from the step
that uses it and is not routed from `HARNESS.md`, in the same way as
tracker guidance.

Material that supports one step lives here, not beside the workflows.
`workflows/` holds only workflow definitions and their operating
context, each definition a single file.

## Model Selection

`model-selection/` holds shared model pools grouped by broad capability.
Each file describes its intended use and lists exact model references in
preference order, with requested reasoning levels recorded separately.
Consumers resolve both against the host's catalogue and invocation syntax.
Skills link to the pools they use and accept caller overrides, so consumers
load only the relevant lists.

Pools own membership and ordering; skills own participant counts,
selection rules, and fallback behaviour. Keep pool contents independent of
particular skills. Host selection controls and permissions remain separate
from these preferences.

## Loading Paths

A coordinating agent reaches guidance through `HARNESS.md`. A subagent
reaches it through the operating context of its skill or workflow, which
points back to `HARNESS.md`. Agents that have already loaded the harness
reuse it, so coordinators pay no extra cost. A subagent loads the harness
defaults, roughly 2,500 words, and any conditional guidance its task
triggers.

Delegated work without a skill relies on the delegation rule in the
workflow operating context. Without that rule, such a subagent would load
no guidance at all.

## Publication Status

The Go command `cmd/publish-harness` assembles the consumer site and
generates its root discovery page and content version. See
[Harness publication](../../.kb/harness-publication.md) for the exclusion
policy, hash contract, local commands, and validation limits.

The workflow `.github/workflows/pages.yml` tests and assembles the harness,
then deploys the generated site to Pages from `main`. It requires GitHub
Actions to be selected as the repository's Pages source; branch publication
does not run the publisher or enforce its exclusions. Repository settings
and actual deployment success must be verified separately.
