---
name: delivery-execution
description: >-
  Taking one plan task selected by the user through to completion and
  meeting its definition of done.
---

# Delivery Execution

## Operating Context

Before executing this workflow, read and follow
[Workflow operating context](CONTEXT.md).

## Goal

Take one task supplied by the user through to completion, meeting its
definition of done. The task will usually come from delivery planning
and be identified by a link or reference in a planning system.

A plan task is distinct from the harness work item that holds workflow
context and artefacts. Several tasks may belong to the same work item;
each invocation of this workflow takes on one task.

## Approach

- Use the same work item as the specification and planning workflows
  when continuing their work. Their outputs and records provide context.
- Support starting from a task without those earlier workflows or their
  records. Establish the context needed from the task and available
  supporting material.
- When the task is in a planning system, treat that system as the current
  source of its content, ownership, and status. Earlier planning documents
  explain what was agreed; they may no longer describe the current task.
- When planning is local, use the existing local task record. If the task
  exists only in a released plan, retain that document and record task
  ownership and status in this workflow's `take-ownership` section.

## Records and Resumption

Read the work item's goal, workflow index, and this workflow's record
first when resuming. Keep each step's current position and next action
clear, identifying the task they concern. Preserve earlier task outcomes
when taking on another task in the same work item.

Follow links to relevant inputs and earlier workflow decisions as needed;
do not require the full specification and planning history to begin.
Recheck the task's current state before resuming work or changing it.

When work continues through another workflow, use the `perform-work`
section to find its record and read the current position for this task.
Resume that work from its recorded and actual state.

## Steps

Begin with [Task Intake](#task-intake), then
[Readiness Check](#readiness-check). [Take Ownership](#take-ownership)
requires a task that is ready to start. Continue with
[Perform the Work](#perform-the-work) once ownership and started status
are confirmed. Revisit the affected step when the task or its context
changes.

### Task Intake

**Name:** `task-intake`

**Purpose:** identify the task to complete and find the context needed
to work on it.

**Instructions:**

- Resolve the user's link or reference to one task in the planning
  system or local plan. Read its current description and done criteria.
- Reuse the associated harness work item when available. Otherwise,
  select or create one following the operating context.
- Use the workflow index to find relevant specification and planning
  outputs and records. Read the material the task relies on, including
  relevant decisions, dependencies, and technical context. Prior
  workflow records are useful inputs, not prerequisites.
- Establish where the task's current content, ownership, and status are
  maintained. Record its reference and links to the context being used
  in this step's section, along with any missing information.

**Outcome:** one identified task, its source of current state, and the
available context for assessing whether it can start.

### Readiness Check

**Name:** `readiness-check`

**Purpose:** establish whether work on the selected task can begin now.

**Instructions:**

- Check that the expected outcome and done criteria are clear enough to
  act on, the required inputs are available, and dependencies permit
  starting. Check assumptions and shared technical decisions that the
  task relies on before work can begin.
- Judge readiness for the task's kind. An investigation can start with
  unanswered questions that it is intended to resolve.
- Check the task's current status. If it is already complete, report
  that rather than starting it again.
- If something prevents starting, record the blocker and what is needed
  to resolve it, and tell the user. Revisit readiness when it is resolved.
- Record the readiness conclusion and its basis in this step's section.

**Outcome:** a task ready to start, or a recorded reason it cannot start
and the next action needed.

### Take Ownership

**Name:** `take-ownership`

**Purpose:** assign the ready task to the current user and record that
work has started.

**Instructions:**

- Begin once the readiness check establishes that the task can start.
- For a planning system, identify the current user's account. The user
  is the person requesting the work; an integration's account may be
  different. Ask if the intended account cannot be established.
- Read the current owner and status before updating them. In a planning
  system, assign the task to the current user, then move it to the status
  that means work has started, using the project's mapping and available
  transitions. In Jira this is commonly `In Progress`; do not require
  that exact name.
- For local planning, record the same owner and started state in the
  local task record, or in this step's section when the input is a
  released plan. Identify the task and the user explicitly.
- Verify the resulting owner and status. Retain values already correct
  rather than repeating an update. If an update fails, record what
  succeeded and what remains, and report the blocker to the user.
- Record the confirmed outcome and next action in this step's section.

**Outcome:** the task is assigned to the current user and recorded as
started, or the outstanding ownership or status update is identified.

### Perform the Work

**Name:** `perform-work`

**Purpose:** carry out the selected task through an appropriate workflow
or method, retaining responsibility for its done criteria.

**Instructions:**

- Begin after readiness, ownership, and started status are established.
  Determine the work needed from the task's current scope and done criteria.
- For a task involving code changes, read and execute
  [Code implementation](code-implementation.md) for that work. Supply:
  - The task reference, expected outcome, scope, and done criteria.
  - The repository identity and known local path or remote reference.
  - The authoritative work item's absolute location.
  - Relevant specification, technical context, and agreed delivery approach.
  - Previous implementation progress and current user direction.
- Reuse the same work item. Let Code Implementation maintain its own
  workflow record, and link to that record from this step's section.
  Identify the task and inputs passed so resumption can find the correct
  work when several tasks share the work item. Keep task ownership and
  planning status with Delivery Execution.
- For other kinds of work, select an applicable workflow or method using
  the task and project guidance. Record the selected route and resolve an
  unclear route with the user. Load applicable guidance as that work needs it.
- Follow the selected workflow's scope and stopping conditions. When it
  returns, verify its outputs are available and assess the result against
  the task's done criteria. Worktree preparation, context research, and an
  implementation approach do not complete a task that requires code changes.
- Record the returned outcome, links to supporting records and artefacts,
  outstanding criteria, blockers, and next action in this step's section.
  Report the result and remaining work to the user. Keep detailed progress
  in the producing workflow's record rather than copying it here.

**Outcome:** task progress with supporting evidence and an explicit account
of remaining work, or a blocker and the next action needed.
