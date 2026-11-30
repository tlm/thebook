# Technical Handover Guide

## Purpose and Audience

Produce a technical handover that preserves the technical material
developed alongside a feature specification, so later technical
specification can start from it. The handover carries what the
specification leaves out.

The reader is whoever takes the feature into technical specification:
someone who has the specification but not the conversations that produced
it. Agents can use the handover to get their bearings, then follow links
to strategy artefacts, research, and workflow records for deeper context.

The handover supports a specification; it is not one. It has no metadata
table, status, or approval, and it does not replace a technical
specification or an implementation plan. It stays with the work item
rather than being exported, so it may link to work item records and
working files.

## Relationship to the Specification

- The specification is authoritative for what consumers experience and
  build against. The handover explains how that behaviour is expected to
  be delivered. It must not introduce, change, or settle that behaviour.
- Content that fails the test in
  [What the Specification Covers](specification.md#what-the-specification-covers)
  belongs here: internal interfaces, mechanisms, and the evidence and
  unknowns behind them.
- Identify the specification version the handover reflects, with a link.
- Use the specification's terms for anything the specification names, and
  refer to its behaviour rather than restating it. Define terms that are
  internal to the design here, and keep them here.

## Document Structure

Use the following top-level headings in this order, beneath a descriptive
document title. Omit optional sections when they add nothing; do not
create boilerplate to fill the template.

### At a glance

Required. Name the feature and the specification version this handover
reflects. Summarise the technical direction in a few sentences: what is
settled, what is still a candidate, and the unknowns that matter most.

### Technical direction

Required. Describe how the feature is expected to work end to end at the
system level. Identify the components and external systems involved,
their responsibilities, and which mechanisms exist today and which are
proposed. Use numbered sequences, diagram source, or concise comparisons.

Relate mechanisms to the behaviour in the specification they deliver, so
a reader can move between the two documents. Organise by the
specification's journeys or areas where that helps.

### Internal interfaces

Optional. Describe boundaries between parts the delivering team builds.
For each, state its purpose, the parties on each side, its operations,
the data exchanged, its limits, and how it fails. Include formats and
worked examples where the work produced them.

State who builds against each interface now and whether it is expected to
open to others later. An interface that later becomes external moves into
a specification, so write its description to survive that move.

### Obligations and constraints

Optional. Record the engineering obligations the direction creates, such
as security, isolation, compatibility, lifecycle, and operation. Identify
which obligations evidence shows can be met and which have only been
named.

### Alternatives set aside

Optional. Record technical strategies that were considered and set aside,
with the reason for each. Link to the strategy artefacts rather than
reproducing them.

### Open technical questions

Optional. Record unknowns, untested assumptions, and feasibility
questions. For each, state what is unknown, what depends on it, and what
would settle it.

Identify any question that puts behaviour in the specification at risk.
The specification raises that risk as an open issue, stated as the
behaviour affected; the detail stays here.

### Further detail

Required. Provide descriptive links to the strategy artefacts, contract
definitions, and research used, and to the workflow record for current
status and outstanding work. Resolve links relative to the handover's
actual storage location.

## Editorial Standard

- Write in direct, neutral, professional Australian English.
- State the current direction coherently. Leave the history of how it was
  reached to the workflow record and linked artefacts.
- Make the standing of each substantive statement clear: agreed with the
  user, a candidate, or an assumption.
- State the evidence behind each feasibility claim: tested, with what and
  which version; inspected in source or documentation; or untested. Do not
  present source inspection as runtime verification.
- Do not describe a mechanism that has not been built as an available
  capability.
- Keep the detail the work reached, so settled design is not lost. Do not
  impose a fixed length, and do not add code structure, task breakdowns,
  or implementation plans the work did not produce.
- Link substantive claims to the artefacts and sources that support them.
  Use descriptive Markdown links.
- Keep paragraphs short. Prefer numbered sequences, tables, and worked
  examples over abstract description.
- Omit process narration, round history, and assignment status.

## Completion Review

Before presenting a handover, check:

- Can a reader holding the specification and this handover understand the
  technical direction without the conversations that produced it?
- Does the handover identify the specification version it reflects, and
  is it consistent with that version?
- Does it avoid introducing or changing behaviour the specification owns?
- Is the standing of each substantive statement clear, and the evidence
  behind each feasibility claim stated?
- Does each internal interface say who builds against it now?
- Are open technical questions that put specified behaviour at risk
  identified as such?
- Are substantive claims traceable through links, with no new direction
  introduced during composition?
- Has unnecessary repetition and process narration been removed?

Revise composition problems before presenting the handover. Return gaps
in technical direction to the responsible workflow step rather than
filling them during composition.
