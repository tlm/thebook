# Preface

This document records the reasoning behind the consumer Go guidance in
`harness/go/`, for contributors changing it.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Reaching Patterns

Reach a pattern in `patterns/` from the section of the Go guide whose
subject it serves, such as a section of `design.md`, and name there
when the pattern applies. Do not also route it from `GUIDANCE.md`. The
guide is already loaded for that work, and a routing row repeats the
same trigger where an agent reads it before recognising the situation.


# Concepts

## Composed Types

The [composed types pattern](../patterns/composed-types.md) came from a
design review. An agent modelled two alternative groups of
configuration keys as one flat struct of optional fields, leaving the
rules between them to validation. The owner supplied a design built
from a part for each group. Nothing in the design guidance led there.

- The pattern is reached from the Types Built from Parts section of
  `design.md`, under §1. The agent in that review did not recognise
  the situation it was in, and the signs listed there are what catch it.
- The choice between embedding a part and naming it is a question
  about the domain, with consequences to weigh, not a default. A draft
  that made named fields the default and embedding the exception was
  rejected as inflexible and not how an agent should think about the
  problem.
- Embedding does not by itself keep an external representation flat.
  `encoding/json` flattens embedded structs, but `gopkg.in/yaml` needs
  the `,inline` tag. The pattern says so rather than promising a flat
  encoding.
- The pattern does not limit grouping for other reasons. A part can
  also stand for a domain concept or match an external representation;
  the pattern covers grouping driven by rules between fields only.

## Constant Sentinel Errors

The [constant sentinel error pattern](../patterns/constant-errors.md)
was first routed both from `GUIDANCE.md` and from the Error Contracts
section of `design.md`. The routing row was removed under §1. The
Design routing covers adding and changing error contracts, so the
pattern is still reached when sentinels are defined.
