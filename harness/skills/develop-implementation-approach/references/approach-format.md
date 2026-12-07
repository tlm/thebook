# Implementation Approach Format

The approach should let an implementer begin without repeating the
significant design decisions. Use the sections below with detail
proportionate to the task. Combine related material where clearer, and
omit inapplicable subsections rather than inventing content to fill them.

Distinguish existing facts from proposed changes. Support consequential
choices with their rationale and relevant evidence. Reference the source
research where useful instead of copying its full account of the system.

## Outcome and Scope

- Identify the task, required outcome, scope, and done criteria.
- State the approach's status: ready, blocked, or partial, with the reason.
- Identify the repository, full baseline commit SHA, relevant local
  changes, and the versions of inputs and approach being assessed.
- Identify any work belonging to later delivery activities so it remains
  visible without expanding the current design assignment.

## Chosen Approach

Explain the solution, how its parts fit together, and why it fits the
task. Include a small diagram when relationships or flows are clearer
visually. The explanation should stand on its own; links provide evidence
and detail rather than replacing it.

## Code Structure and Interfaces

Identify relevant existing and proposed files, modules, components, and
their responsibilities. Explain how the change fits the repository's
established structure and which boundaries it crosses.

Settle significant names for domain concepts, types, functions, fields,
and public surfaces using project conventions. Define important inputs,
outputs, error behaviour, ownership, and contracts between components.
Use type definitions or interface signatures where precision helps.

Routine local variables and mechanically derivable code can be settled
during implementation. An exhaustive inventory of future symbols is not
required.

## Data and Behaviour

Where relevant, describe:

- Proposed representations, relationships, identity, ownership, and
  lifecycle of the data involved, including storage and exchanged messages.
- Significant invariants, when they must hold, where they are enforced,
  and the paths or consumers relying on them.
- Important control and data flows, state transitions, algorithms, and
  translations between representations.
- Failure handling, boundary cases, transactions, concurrency, and resource
  lifecycle where these affect correctness.
- Compatibility consequences for existing consumers, data, configuration,
  and deployment, including migrations or transitions the task needs.

Explain which existing constraints remain and which are deliberately
changed. Give evidence for current behaviour and rationale for proposed
behaviour; do not present an unverified property as a guarantee.

## Implementation Sequence

Describe meaningful increments and their dependencies. Identify enough
detail to begin work and recognise progress: affected areas, intended
changes, and the checks useful at each increment. Include documentation
changes where the task affects documented behaviour or contracts.

Keep this sequence focused on the task. It is an implementation guide,
not a command transcript or a replacement for the caller's delivery plan.

## Verification

Relate each done criterion to the change or delivery activity that will
satisfy it and the evidence that will demonstrate satisfaction. Include
relevant existing contracts that the change must preserve.

Specify observable results, important failure or boundary cases, and the
appropriate checks. Identify existing tests to retain or change and new
coverage where the proposed behaviour warrants it. Describe environment,
fixture, or integration requirements that affect whether those checks
provide meaningful evidence.

Distinguish planned verification from checks already executed, identifying
the source state covered by any actual result. Passing tests on the
existing code do not demonstrate that a proposed change works.

## Decisions and Remaining Concerns

For consequential choices, record the decision, rationale, supporting
evidence, and meaningful alternatives considered. Preserve material peer
concerns and their dispositions without copying the discussion transcript.

Reference applicable guidance where it materially determines a design
choice. For any permitted departure, explain its justification and
consequences.

Make the status of design detail clear:

- **Chosen:** implementation should follow this decision and its rationale.
- **Illustrative:** a sketch communicates intent; its exact spelling or
  structure remains flexible.
- **Unresolved:** a decision or fact remains open; state its consequences
  and what would settle it.

Label code sketches accordingly. Record assumptions, what would invalidate
them, residual limitations, and any blockers. Identify both final peer
assessments and the approach version they cover, including any missing
assessment or unresolved dissent. A later implementation discovery can
justify revising a chosen decision; record the evidence and update the
affected approach rather than silently diverging from it.
