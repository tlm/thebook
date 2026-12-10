# Knowledge Base

IMPORTANT: Read the `.kb/agents.md` file.

- [.kb/agents.md](.kb/agents.md) - Structure and rules of the knowledge base.
  You MUST read this file.
- [.kb/harness-publication.md](.kb/harness-publication.md) - Publication
  exclusions, build commands, link validation, section publication, and
  content versioning.
- [.kb/issue-labels.md](.kb/issue-labels.md) - Meaning of the issue
  tracker labels and who may apply each.
- [harness/.kb/harness-structure.md](harness/.kb/harness-structure.md) -
  Consumer and contributor boundaries, entry-point roles, and publication.
- [harness/documents/.kb/document-standards.md](harness/documents/.kb/document-standards.md) -
  Purpose, responsibilities, and maintenance of reusable document standards.
- [harness/go/.kb/go-guidance.md](harness/go/.kb/go-guidance.md) -
  Reasoning behind the Go guidance and its patterns.
- [harness/skills/.kb/skill-design.md](harness/skills/.kb/skill-design.md) -
  Conventions for authoring skills: interaction formats, composition, and
  adapted material.
- [harness/workflows/.kb/workflow-design.md](harness/workflows/.kb/workflow-design.md) -
  Workflow-authoring properties: resumption, context loading, ownership,
  reconciliation, delegation, and proportionate validation.
- [profile/.kb/personal-profile.md](profile/.kb/personal-profile.md) -
  Role, content limits, and distribution of the owner's personal agent
  rules file.

## Contributor Guidance

References to `.kb/agents.md` in contributor knowledge documents refer to
that file at the repository root, including from nested `.kb/` directories.

This entry point governs development of this repository. It is not the
consumer harness entry point.

Before starting any work in this repository, read and follow the local
[Agent Harness](harness/HARNESS.md), using its loading convention to load
default and applicable conditional guidance.

Read relevant contributor knowledge before changing the area it describes,
and maintain that knowledge when durable understanding changes.

Use the local harness source, not the published website. Loading the
harness does not by itself select a workflow or authorise additional
actions.

If harness guidance points back to project instructions already loaded,
reuse that context rather than repeatedly traversing the same entry points.

## Project Skills

Skills for maintaining this repository live in `skills/`. They are not
part of the consumer harness and are not published. Read one only when
the user asks for it or its entry matches the current task.

### [Issue triage](skills/issue-triage/SKILL.md)

- **Applies to:** going through the open issues on this repository's
  tracker with the user, judging each on its merit and labelling those
  taken on, when the user asks to triage issues or to review incoming
  feedback on the harness.
- **Read policy:** Conditional.

### [Issue resolution](skills/issue-resolution/SKILL.md)

- **Applies to:** taking one accepted issue on this repository's tracker
  through to a finished change, when the user asks to work on or resolve
  an issue.
- **Read policy:** Conditional.
