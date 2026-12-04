---
name: code-implementation
description: >-
  Preparing a Git worktree and researching implementation context for one
  delivery task involving code changes.
---

# Code Implementation

## Operating Context

Before executing this workflow, read and follow
[Workflow operating context](CONTEXT.md).

## Goal

Establish the working location and factual context for implementing one
delivery task. Return the task worktree, research findings, and outstanding
questions to the coordinating workflow or user.

## Inputs

- The task reference, expected outcome, and done criteria.
- The repository identity, with a local path or remote reference when
  known, and the work item location when one already exists.
- Relevant specification, technical context, and agreed delivery approach.
- Any previous implementation progress and current user direction.

## Approach

- Select or reuse the work item following the shared operating context,
  and maintain this workflow's own record.
- Use Git and Worktrunk to establish a worktree for the task's code
  changes. Keep the work item at its existing location when changing the
  working directory.
- Load supporting material and applicable guidance as the work needs it.
- Keep task ownership and planning status with the caller.

## Records and Resumption

Read the work item's goal, workflow index, and this workflow's record
first when resuming. Keep each step's current position clear, identifying
the task, relevant decisions and inputs, outstanding work, and next action.

Use the `working-location` section to find the repository and task
worktree. Record enough information to find partial changes and validation
results. Check the actual working state before continuing, and follow
links to further context as needed.

## Steps

Begin with [Establish Working Location](#establish-working-location),
then [Establish Implementation Context](#establish-implementation-context).
End this workflow after implementation context. Return the established
working location, a concise account of the findings, links to the durable
research, and outstanding questions. If blocked, report what was completed
and what is needed to continue. Revisit the affected step when its inputs
or working state change.

### Establish Working Location

**Name:** `working-location`

**Purpose:** locate or obtain the repository and establish the Git
worktree where the task's code changes will be made.

**Instructions:**

- Resolve and record the work item's absolute location before changing
  working directory. Continue reading and writing its records and
  artefacts there, including when it is inside another worktree. Retain
  any worktree holding that authoritative context.
- Identify the repository from the task and available context. Check
  whether the current directory is inside that repository, verifying its
  identity rather than assuming any Git checkout is the right one. Look
  at supplied or previously recorded local paths when it is elsewhere.
- If a local checkout is needed, establish the source remote and clone
  destination from the inputs, local conventions, or the user, then clone
  it. Ask when the repository or destination cannot be established.
- Read the repository's project guidance and
  [Worktrunk worktrees](../source-control/worktrunk.md) before setting up
  the worktree. Inspect existing worktrees, branches, and local changes.
  Reuse a worktree already associated with this task, including on
  resumption. If task code changes exist in another checkout, establish
  how they will be continued. New worktrees do not automatically carry
  uncommitted changes, untracked files, or ignored files across; continue
  using the original work item location for durable workflow context.
- For a new worktree, select the base reference from the agreed delivery
  approach and project guidance. Resolve an unclear base with the user.
- When basing a new worktree on an upstream branch, fetch the relevant
  remote first. Resolve the starting commit from the refreshed
  remote-tracking reference, such as `origin/main`, and use that reference
  as the base. Fetching does not update the corresponding local branch.
  If fetching fails, report it and settle the starting revision with the
  user before proceeding with a cached revision.
- When creating a worktree, choose the task branch using project
  conventions and create it through Worktrunk from the selected base.
  Let its configured template determine the path and use the location it
  returns. Follow the linked guidance for setup and verification.
- Verify the worktree's repository, branch, and working state. Use this
  worktree as the working directory for subsequent code operations.
- Record the repository identity, absolute local repository and worktree
  paths, task branch, base reference and starting commit, and the retained
  work item location in this step's section. On resumption, verify the
  recorded worktree and continue its current state; report missing or
  conflicting state before creating a replacement.

**Outcome:** an identified repository and a task worktree ready for
implementation, with the locations and branch context recorded for
resumption, or a blocker identifying what is needed to establish them.

### Establish Implementation Context

**Name:** `implementation-context`

**Purpose:** establish an account of the relevant system and its history,
supported by evidence, to inform later implementation decisions.

**Instructions:**

- Delegate this research to a dedicated subagent using
  [Context research](../skills/establish-implementation-context/SKILL.md),
  keeping detailed exploration in a separate context. Pass the skill's
  location and require the subagent to load it and the harness guidance
  under the shared delegation contract. The coordinator can invoke the
  skill from the settings below without first loading its procedure.
  Supply these caller settings:
  - **Research brief:** the selected task, its expected outcome, done
    criteria, and scope.
  - **Repository:** the established task worktree.
  - **Supporting context:** relevant specification, technical material,
    decisions, and any prior findings.
  - **Output destination:** allocate a working file using the shared
    naming convention before delegation. Establish whether the subagent
    writes it or returns findings for the coordinator to persist, following
    the shared persistence contract.
- Require a concise return summary identifying significant findings,
  limitations, incomplete research, and the findings location. Verify that
  findings were persisted and read supporting detail selectively when
  assessing the result.
- The coordinator records the assignment and its outcome in this step's
  section. Maintain its current position with key findings, limitations,
  supporting links, and the next action. Keep unresolved facts distinct
  from decisions about how to implement the task.
- When continuing with a replacement subagent, supply the current brief,
  prior findings, and outstanding research questions. Continue from durable
  records rather than relying on the previous subagent's conversation.
- If the host cannot run a suitable subagent, report that limitation and
  perform the same assignment inline. Load the skill at that point and
  retain the same findings destination and recording responsibilities.

**Outcome:** a factual account of the current behaviour, relationships,
data model and constraints, historical rationale, and existing test
contracts, with supporting evidence and open questions.
