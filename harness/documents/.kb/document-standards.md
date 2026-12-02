# Preface

This document describes the purpose of `harness/documents/` and how to
maintain its reusable document standards. Paths such as `documents/` below
are relative to the harness source root.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Content Boundaries

Keep reusable document standards in `documents/`. Standards define the
intended audience, structure, editorial expectations, and completion
checks for documents produced by agents.

Keep workflow definitions, skill instructions, and generated work-item
documents in their respective locations, not in this directory. Keep
contributor knowledge about maintaining standards in `documents/.kb/`.

## §2 - Responsibility

The invoking workflow or skill explicitly links to the relevant standard.
A document standard does not execute a workflow or select output storage.
The invoking workflow owns output paths, versioning, progress, and
completion status for its documents.

## §3 - Maintenance

Keep standards independent of a particular workflow where practical.
Preserve consistent required structure while allowing topic-specific
composition. When changing a standard's contract, check its callers for
conflicting instructions and update them where necessary.

Link to authoritative standards rather than duplicating their rules in
knowledge-base documents.


# Concepts

## Markdown Writing

[Markdown Writing](../markdown.md) provides shared source-formatting,
linking, and validation guidance. The root harness routes to it when
writing or modifying Markdown. Document-specific standards retain their
own structure and conventions.

## Research Briefing

The [Research Briefing Guide](../research-briefing.md) defines the standard
for human-first research consolidation. It helps humans understand the
research and provide further direction without reading execution logs.
Agents use the briefing for orientation and follow its links for deeper
research and review context.

The guide is authoritative for the briefing's structure, editorial
standards, traceability, and completion review. The
[Research Consolidation step](../../workflows/feature-specification.md#research-consolidation)
in the feature-specification workflow invokes it and manages the produced
document's lifecycle.

## Specification

The [Specification Guide](../specification.md) defines the structure,
export-friendly Markdown format, editorial standard, and completion review
for feature specifications. Its structure follows a common specification
template: metadata table, abstract, rationale, specification, further
information, and changelog. Drafts are written in Markdown for users to
export to their own document system, so the guide favours constructs that
convert cleanly over exact source formatting.

The guide limits the specification to what people outside the delivering
team experience or build against within its scope. Technical precision
does not exclude content; who builds against it does. An exit status that
others script against belongs in the specification, while an internal
boundary stays out even when it is designed and versioned like a public
contract. The earlier wording, "where consumers observe or depend on
them", admitted such boundaries. The guide does not say where excluded
material goes; the invoking workflow routes it.

A draft may present unsettled approaches as labelled options, each tied to
an open issue, so it can serve as a discussion piece before approval.
Approval still requires every open issue, including each option choice,
to be resolved. Open issues concern behaviour; a technical unknown appears
only as the behaviour it puts at risk.

Keep the guide free of organisation-specific identifiers, internal links,
and people. User-supplied templates and examples take precedence for a
particular specification. The
[Specification Drafting step](../../workflows/feature-specification.md#specification-drafting)
invokes the guide and manages draft versions and review status.

## Technical Handover

The [Technical Handover Guide](../technical-handover.md) defines the
standard for consolidating the technical material a specification leaves
out: technical direction, internal interfaces, obligations, alternatives
set aside, and open technical questions. Its reader later writes a
technical specification with the feature specification in hand.

The handover supports a specification and is not one. It has no metadata,
status, or approval. It stays in the work item, so unlike a specification
it may link to work item records and working files.

The dependency runs one way. The handover guide links to the
specification guide's content test; the specification guide does not
mention the handover. Keep it that way so the specification standard
remains usable without a handover. The
[Technical Consolidation step](../../workflows/feature-specification.md#technical-consolidation)
invokes the guide and manages handover versions.

## Delivery Plan

The [Delivery Plan Guide](../delivery-plan.md) defines the standard for
the plan that arranges agreed work: plan items at up to three levels,
what each item states, the document's structure, and its completion
review. It is the authority for rules about plan items; the workflow
links to it and does not restate them.

Like the handover, the plan stays in the work item and may link to its
records. Once its items are published to a planning tool, that tool
holds the current state and the plan remains the record of what was
agreed.

Done criteria are the one part of an item that does not point to the
inputs. Published items are read in a planning tool apart from the
inputs, and a criterion that cites a section or a number cannot be
judged there. Pointers to the inputs belong in **Known**.

The guide names no planning tool. Guidance for a particular tool lives
in `trackers/`. The
[Plan Drafting step](../../workflows/delivery-planning.md#plan-drafting)
invokes the guide and manages plan versions and agreement.
