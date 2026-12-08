# Introduction

This file is the reusable entry point to the full harness for agents
working on software projects.

Use the routing convention below to discover and read the guidance
required for the current task.

## Loading Convention

Use the same routing convention at every entry point in this harness.
Each guidance entry provides a document link, its applicability, and a read
policy. These policies are instructions for the agent, not standard
`AGENTS.md` metadata or automatic imports. They govern which guidance to
read, not instruction precedence.

- **Default:** read whenever the containing entry point is activated,
  before starting the task or work governed by that entry point.
- **Conditional:** read before work matching the entry's applicability.
  Conditional guidance is mandatory when applicable, not optional advice.
- Determine applicability from the requested work and relevant project
  context. A language's presence in the repository does not by itself make
  its guidance applicable to every task.
- When a linked document is another entry point, evaluate its guidance
  entries using this same convention. Defaults apply within that active
  entry point; they do not require loading every module in the harness.
- Re-evaluate conditional entries as the task develops or its scope changes.

- Report missing or unreadable required guidance rather than silently
  treating it as inapplicable.

## Guidance

| Guidance | Applies to | Read policy |
| --- | --- | --- |
| [Project](project/GUIDANCE.md) | Work within a consuming project | Default |
| [Security](security/GUIDANCE.md) | All agent work | Default |
| [Language](language.md) | Written language, spelling, and style | Default |
| [Judgement](judgement.md) | All agent work | Default |
| [Source control](source-control/GUIDANCE.md) | Planning how changes are divided into commits and pull or merge requests; staging, committing, amending or rebasing, handling unreachable commits, or drafting, creating, editing, or commenting on pull or merge requests | Conditional |
| [Go](go/GUIDANCE.md) | Designing, writing, changing, or reviewing Go code, tests, or docs | Conditional |
| [Fusion](fusion/GUIDANCE.md) | Operating Autodesk Fusion to inspect, create, or change designs | Conditional |
| [Markdown](documents/markdown.md) | Writing or modifying Markdown | Conditional |
| [Tools](tools.md) | A program or integration the task needs is unavailable | Conditional |

## Workflows

Workflows are reusable orchestration guides for substantial areas of
development work. They define how work progresses towards an outcome,
including collaboration, decision points, and validation. Workflows may
span multiple context windows and may be combined to achieve a larger
goal.

Each workflow is a Markdown file in `workflows/`, with YAML frontmatter
containing a `name` and `description`, followed by its instructions.

Read a workflow only when the user asks to execute it, or when its index
entry matches the current task and you judge it suitable. An index entry
alone does not activate a workflow. Once selected, follow its
instructions within the task's scope and the applicable harness guidance.

### [New project initialisation](workflows/new-project-initialisation.md)

- **Applies to:** initialising a new project and its working conventions,
  only when the user asks for initialisation.
- **Read policy:** Conditional.

### [Feature specification](workflows/feature-specification.md)

- **Applies to:** developing a feature idea into a lightweight
  specification of its user-facing behaviour and contract, before
  implementation planning.
- **Read policy:** Conditional.

### [Delivery planning](workflows/delivery-planning.md)

- **Applies to:** arranging agreed work, such as an approved feature
  specification, into a definition of done and a breakdown of epics,
  stories, and tasks, before the work is performed.
- **Read policy:** Conditional.

### [Delivery execution](workflows/delivery-execution.md)

- **Applies to:** taking one plan task selected by the user through to
  completion and meeting its definition of done.
- **Read policy:** Conditional.

### [Code implementation](workflows/code-implementation.md)

- **Applies to:** preparing a Git worktree, researching implementation
  context, and developing an implementation approach for one delivery task
  involving code changes.
- **Read policy:** Conditional.

## Skills

Skills are bounded instructions for a specific task. Each is a `SKILL.md`
file in `skills/<skill-name>/`, with YAML frontmatter containing a `name`
and `description`.

This index lists skills intended to be invoked directly. Skills used only
within a workflow are listed in the step that uses them.

Read a skill only when the user asks for it, a workflow step directs it,
or its index entry matches the current task and you judge it suitable.
An index entry alone does not activate a skill.

### [Grilling](skills/grilling/SKILL.md)

- **Applies to:** grilling the user about a plan, design, or decision until
  you reach a shared understanding, when the user asks to be grilled or to
  stress-test their thinking, or a skill or workflow step directs it.
- **Read policy:** Conditional.

### [Harness feedback](skills/harness-feedback/SKILL.md)

- **Applies to:** reporting a problem with, or an improvement to, this
  harness to its maintainers, when the user asks to give feedback on
  harness guidance, a workflow, or a skill.
- **Read policy:** Conditional.
