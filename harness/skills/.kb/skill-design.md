# Preface

This document guides contributors creating or modifying reusable skill
definitions in `harness/skills/`. It records authoring conventions, not
instructions consumers load when executing a skill.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Interaction Formats

A skill may define a conversational format for interacting with the user,
including emoji, such as a question layout. Present such a template as
conversational output, for example in a fenced block, so it is not read
as documentation style.

The Markdown guidance's prohibition on emoji applies to documentation
prose and persisted records, including documents a skill produces. The
The runtime permission lives in the
[Skill operating context](../CONTEXT.md#interaction-formats).

## §2 - Composition

A skill meant to be reused by other skills or workflow steps declares
the settings its callers may supply, each with a default for direct
invocation. Caller settings take precedence. The base skill must not name
or special-case its callers; see harness-structure.md§5. Callers state
their settings where they invoke the skill rather than restating its
procedure.

## §3 - Adapted Material

When a skill adapts third-party material, credit its origin in a short
attribution section in `SKILL.md`. Keep the full licence notice in a
sibling `LICENSE` file stating that it covers that directory only, so the
notice travels with the material without adding to the agent's context.


# Concepts

## Approval Requests

Harness feedback asks for approval of one report in a message of its
own. Its approval leads to a public post, and an answer to several
things at once does not show which the user approved.

Pacing is otherwise left to Grilling's caller setting. There is no rule
of one question per message for every skill and workflow: a caller or
the user may ask for questions together, and the operating contexts are
read before every skill and workflow.

## Implementation Context Research

The implementation context skill supplies a factual landscape for later
decisions: current behaviour, relationships, data model and constraints,
historical rationale, and existing test contracts. Its research follows
relevant dependencies and history so superficial matches do not become
unsupported conclusions.

Data model research explains representable states, valid states, and the
assumptions surrounding code relies on. It covers application, storage,
and message representations and traces each significant constraint's
origin, enforcement, and consumers. Explicit contracts, implementation
restrictions, and unverified assumptions remain distinguishable, so a
current restriction is not automatically treated as permanent. History
and tests provide evidence about model evolution and invariant enforcement.

It keeps implementation proposals out of its findings. Tests describe
contracts and the limits of their evidence, not extension points for new
coverage. Historical explanations distinguish recorded intent from
inference and check whether later changes superseded the original reason.

Significant historical findings explain what was established and its
current relevance, with supporting commit SHAs and pull request references
beside the claim. The report identifies its repository and baseline commit
separately from relevant local changes. This lets future agents verify
individual points and reassess changed context without repeating the
whole investigation.

The caller supplies the brief, repository, supporting context, and any
findings destination. Shared workflow records remain with the caller.
The skill is reached from its invoking step and loads only when needed.
