# Preface

This document records the reasoning behind the consumer Go guidance in
`harness/go/`, for contributors changing it.

IMPORTANT: Read the `.kb/agents.md` file.


# Concepts

## Composed Types

The [composed types pattern](../patterns/composed-types.md) came from a
design review. An agent modelled two alternative groups of
configuration keys as one flat struct of optional fields, leaving the
rules between them to validation. The owner supplied a design built
from a part for each group. Nothing in the design guidance led there.

- The pattern is reached from the Types Built from Parts section of
  `design.md`, not from a routing row in `GUIDANCE.md`. `design.md` is
  already loaded whenever types are designed or changed, and the agent
  did not recognise the situation it was in. The signs listed there
  catch that case; a routing row would rely on recognising it first.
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
