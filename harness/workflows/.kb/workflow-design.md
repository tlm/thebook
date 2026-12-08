# Preface

This document guides contributors creating or modifying reusable workflow
definitions. It describes design properties to consider, not additional
instructions consumers must load when executing a workflow.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Contracts and Scope

Follow [Workflow Operating Context](../CONTEXT.md) for the shared execution
and storage contract. Keep workflow-specific instructions in the workflow
definition and execution state in the work-item record. Do not duplicate
shared rules or introduce conflicting storage and naming conventions.

Define each step's stable name, purpose, instructions, and outcome. State
actual prerequisites and authority boundaries explicitly; list order alone
must not imply a rigid sequence. Support revisiting affected activities
without assuming that exploration or local agreement authorises execution.

## §2 - Resumption and Selective Loading

Design a path for a fresh agent to find the goal, current user direction,
active artefact versions, outstanding work, and next action without relying
on conversation history or reading every historical file.

Specify what to read first and when to load further detail. Keep current
positions concise, link to supporting artefacts, and read prior rounds or
superseded versions when a decision, conflict, or changed input requires
it. Avoid unconditional instructions to reload all history on resumption.
Do not make unsupported claims that a workflow resumes efficiently merely
because it stores sufficient history.

## §3 - Current State and History

Keep the current operational position distinct from preserved review and
discussion history. A current position identifies the live state; history
explains decisions, revisions, and provenance. Neither should duplicate
entire findings or conversation transcripts.

Make current versions and superseded material distinguishable. When
revising working artefacts, preserve earlier versions using the shared
working-file naming convention and identify what each revision supersedes.
Update current references when outcomes change. Do not introduce a second
authoritative status document merely to provide a handover summary.

## §4 - Ownership and Reconciliation

Each step owns its state and links to the inputs it consumes and outputs
it produces. The coordinator maintains shared records. Cross-step requests
must not create competing assignment or completion records.

When evidence, proposals, or user direction change, identify affected
versions, assumptions, and conclusions. Record whether follow-up resolved
the original concern; requesting work is not completion. Revisit affected
parts while continuing independent work. Do not silently carry an earlier
approval across newly introduced behaviour or treat stale assessments as
current.

## §5 - Bounded Delegation

Consider delegating independent research, strategy assessments, interface
reviews, comparisons, and document composition when their inputs and
expected outputs can be bounded. Delegation is not a requirement to split
every activity or a substitute for managing the coordinator's context.

Supply selected current inputs, a focused question, expected output, and
action boundaries. Require the subagent to load the harness entry point
and any skill or document standard it uses, following the workflow
operating context; do not list guidance separately in each step. Do not
assume inherited context or file-writing capability. Define delivery and
persistence responsibilities before assigning work, and verify that
returned results were retained.

Keep user direction, prioritisation, reconciliation, and agreement with
the coordinator. A delegated recommendation does not establish a product
decision. Return concise conclusions and limitations with links to detail;
do not impose arbitrary brevity that removes evidence needed for the task.

## §6 - Proportionate Process and Validation

Every required record, review, and output should serve a clear continuation,
decision, evidence, or delivery need. Avoid mandatory empty artefacts,
duplicate summaries, and bookkeeping that outweighs the work itself.

Evaluate context cost as well as recoverability. Test important workflow
properties through representative executions. Do not add rules solely
because one execution failed to follow existing guidance.


# Concepts

## Resumption Evaluation

A cold-resumption trial gives a fresh agent the harness entry point, a
substantial work-item location, and a bounded continuation request. Check
whether it identifies current proposals, settled and superseded decisions,
outstanding assignments, unreconciled consequences, and a useful next
interaction without making new decisions on the user's behalf.

Assess what it had to load as well as the correctness of its answer.
Reconstructing the entire history demonstrates recoverability, not efficient
resumption. Self-reported reading is not an independent execution trace.
A small successful trial is evidence, not proof of general reliability.

## Specification and Technical Material

The feature-specification workflow produces two documents: a short
specification of what people outside the delivering team experience and
build against, and a supporting technical handover. The split exists
because technical direction accumulates in the specification when it has
no document of its own.

One substantial execution prompted it. Its draft grew from about 2,500
words to about 10,400 as settled technical rounds were written into it.
Close to 60% of the later draft described a boundary between two parts
delivered together. Four causes were identified:

- The inclusion rule asked whether something was a contract that
  consumers observe or depend on, not who builds against it. A well
  defined internal interface passed.
- Settled technical direction had no consolidated document, so the
  specification draft became the place it was written down.
- An interface's exposure changed during the work, from possibly external
  to internal, and nothing recorded the change or moved the content.
- Open issues mixed questions about behaviour with feasibility unknowns.

Guidance to keep internal architecture out already existed and did not
hold. The remedy is therefore structural: a destination for technical
material and a recorded exposure decision, not further prohibitions.

## Delivery Planning

Six choices in the delivery-planning workflow are deliberate:

- It has no research loop. A technical gap becomes an investigation task
  and a specification gap a specification change task, so a plan can be
  agreed and published while some items state unknown effort. Planning
  does not solve what the work itself will resolve.
- After publication the planning tool is the current state of the plan.
  People edit the tool directly, so the plan document is not kept in
  step with it and remains the record of what was agreed.
- Published items do not point to the work item that holds their
  context. The planning tool is outside the harness, and the workflow
  does not try to bridge the two.
- It does not relate plan items to commits or pull requests. A task may
  produce several changes or none, and how changes are divided and
  submitted is the delivering team's practice.
- Its Definition of Done step offers
  [suggested criteria](../../planning/done-criteria-suggestions.md) for
  each level. Left to compose criteria from the step alone, an agent
  listed work products, which are easier to name than outcomes. They are
  suggestions and nothing is included until the user chooses it, so one
  list does not shape every plan. They have their own file because the
  workflow is read in full on every run and they serve one step.
- Its input comes from one of two places: the user, as a document or a
  description of the work, or the work item's released documents, such
  as the output of the feature-specification workflow. It uses that
  output when it exists and does not need that workflow to have run.
  With no input from either it asks. A plan built on an inferred
  description of the work looks as settled as one built on an agreed
  one.

## Delivery Execution

Delivery execution takes on one plan task per invocation. It reuses the
work item that holds specification and planning context when available,
but neither those earlier workflows nor their records are prerequisites.
Readiness is checked before assignment and the transition to a started
state, so the status reflects work that can begin.

The planning system holds current task content, ownership, and status.
For local planning, use the existing task record; when the only input is
a released plan, execution ownership and status belong in the execution
record rather than edits to the released document. Repeated invocations
may concern different tasks in the same work item, so step records
identify the task and preserve earlier outcomes.

The perform-work step routes tasks involving code changes to Code
Implementation after readiness and ownership are established. It supplies
the current task, repository, authoritative work item location, and
selected supporting context. Both workflows use the same work item and
maintain their own records. Delivery Execution links to the implementation
record, assesses returned evidence against the task's done criteria, and
retains ownership and planning status. It respects the invoked workflow's
stopping point and records remaining work; preparation, research, and an
implementation approach do not complete a task requiring code changes.

## Code Implementation

Code implementation has its own workflow definition so its procedure is
loaded only when selected. It uses the shared work item selection contract,
reusing the task's work item when supplied by a coordinating workflow or
user, and maintains its own progress record. The result identifies the
working location, research findings, implementation approach and its
status, and outstanding questions. The workflow ends after approach
development; task ownership and planning status remain with the caller.

The first step establishes the Git repository and task worktree before
implementation context is gathered. It verifies the current checkout,
uses another local checkout or clones the source when needed, and selects
the base from the delivery approach. For a new worktree based on an
upstream branch, it fetches the selected remote and uses the refreshed
remote-tracking reference; the local branch may still lag. Repository,
worktree, branch, and starting revision are recorded so resumption can
reuse the task's working state. The work item retains its authoritative
location when code operations move to the worktree.

Worktrunk determines worktree placement from its configured template;
command details live in a guide loaded by the working-location step.
Resolve the work item's absolute location before changing directories.
Untracked or ignored workflow material stays at that location, and a
worktree holding it must be retained. Worktrunk copying hooks can affect
other files but do not change which work item location is authoritative.

The implementation-context step delegates its research skill to a dedicated
subagent so detailed exploration stays outside the coordinator's context.
The coordinator supplies the skill location, task brief, established
worktree, selected inputs, and an allocated findings destination. It uses
the calling contract in the step without needing to preload the research
procedure. Guidance loading and persistence follow the shared delegation
contract.

The researcher returns a concise summary pointing to durable findings.
The coordinator verifies persistence, reads detail selectively, and owns
the workflow record. A replacement researcher receives the existing
findings and outstanding questions. Hosts without suitable subagent
support use an explicit inline fallback with the same output contract.
The returned findings establish context for subsequent implementation
decisions, keeping research distinct from design.

The implementation-approach step invokes the paired design skill after
worktree setup and context research. The workflow coordinator runs the
pairing process with two participants, supplying the brief, source
worktree, current findings, agreed delivery approach and boundaries, and any
caller model pool or effort overrides. Working files use the step's name
and the shared allocation and persistence contracts; the step record
identifies current inputs, model selections, approach and peer assessments,
outstanding concerns, and next action.

The skill owns the collaboration procedure and design output format,
including the composition of commits and pull or merge requests within the
task. The workflow owns records and reconciliation across steps. Corrections
to findings about the existing system return to implementation-context,
while implementation-approach records which findings it used and reassesses
affected decisions. Its returned status describes approach readiness, not
task completion, and preserves partial or blocked outcomes for resumption.
