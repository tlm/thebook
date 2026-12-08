---
name: develop-implementation-approach
description: >-
  Developing a concrete implementation approach for a code change through
  collaboration between two agents, using repository evidence and the
  task's done criteria to settle significant technical decisions.
---

# Develop Implementation Approach

## Operating Context

Before executing this skill, read and follow
[Skill operating context](../CONTEXT.md).

## Purpose

Produce an implementation approach that settles the significant structural,
behavioural, interface, and data model decisions needed to implement a task.
Plan how the work is divided into commits and pull or merge requests.
Include concrete names and code sketches where they remove ambiguity, and
explain the evidence and trade-offs supporting consequential choices.

Two agents develop the approach together. Both investigate, propose,
challenge, and revise; both share responsibility for finding a workable
solution. Independent initial assessments give the collaboration different
starting perspectives. Subsequent exchanges improve one shared approach.
Agreement is useful, but the result must stand on its evidence and coverage
of the task.

This is a design activity. The coordinator and participants MUST stay within
the supplied scope and decision boundaries and MUST leave product code,
tests, and configuration unchanged. Produce the approach and supporting
findings. Planned changes and verification are part of the output, not
evidence of completed work.

## Caller Settings

The caller may supply the settings below. Supplied settings take precedence
over their defaults for direct invocation.

- **Design brief:** the task reference, expected outcome, scope, and done
  criteria. Default: the task the user describes. Establish missing detail
  from available context; ask only when it blocks a defensible approach.
- **Repository:** the worktree to inspect. Default: the current repository;
  establish its identity before relying on its contents.
- **Supporting context:** implementation-context findings, specifications,
  technical material, agreed delivery approach, decisions, and previous
  approaches or concerns. Default: available material linked from the task
  and project guidance.
  Prior research is useful input, not a prerequisite for this skill.
- **Decision boundaries:** choices already settled and choices reserved for
  the caller or user. Default: settle ordinary technical decisions within
  the requested scope and existing direction. The coordinator and
  participants MUST NOT silently redefine the required behaviour, done
  criteria, external contracts, or agreed delivery boundaries.
- **Model pools:** ordered references to shared lists of candidate models.
  Default: [Deep reasoning](../../model-selection/deep-reasoning.md).
  Caller-supplied pools replace the default. Pool order takes precedence,
  followed by candidate order within each pool.
- **Output and working material:** the approach destination and destinations
  or an allocation convention for participant findings and revisions.
  Default: return the approach in the response without creating files.
  When storage is supplied, use the caller's recording and naming rules.
- **Effort limit:** any caller limit on time or exchanges. Default: continue
  while work resolves material questions or improves the approach, using
  the convergence checks below. An exhausted limit produces a partial
  result when the completion conditions remain unmet.

## Responsibilities

The agent executing this skill is the **coordinator**. It runs the pairing
process, reconciles results, and maintains the current approach. When a
workflow invokes the skill, its coordinating agent can perform this role.
The caller retains ownership of shared workflow records and task status.

The **two participants** work in separate agent contexts under the shared
[participant instructions](references/participant.md). Give each the same
brief, source baseline, decision boundaries, and relevant supporting
material. Their assignments identify the current phase and expected output.
They do not create further pairs or take over shared records.

The coordinator MUST use two distinct contexts even when the host runs their
assignments in sequence. Keep the participants available for follow-up
assignments when the host supports it. Direct communication between them is
not required: the coordinator can relay findings, proposals, and questions
faithfully.

## Procedure

### Frame the Assignment

- Read the brief, applicable project guidance, supporting context, and
  [approach format](references/approach-format.md). Establish which decisions
  are open and which existing requirements constrain them.
- Record the repository identity, full commit SHA, and relevant local
  changes. Check whether supplied research describes that state. Identify
  gaps or changed facts for targeted investigation by the pair.
- Identify the significant questions the approach must settle. Relate them
  to the task's done criteria, including any criteria that later delivery
  activities must address.

### Select the Participants

- Read the supplied model pools and resolve their candidates, including
  variants, against the host's available models and permitted selection
  mechanisms. Skip unavailable candidates and record the reasons. Pool
  membership expresses a preference; it does not grant permission to select
  models.
- In the supplied order, select the first two available candidates with
  distinct underlying models. Different provider routes or variants of the
  same underlying model do not count as different models. If only one
  candidate is available, use it in two separate contexts and report that
  reuse. If none is available, return a blocked result identifying the
  selection constraint. The coordinator MUST keep selections within the
  supplied pools.
- Record the exact model reference and variant selected for each
  participant. If the host cannot apply the selection, the coordinator MUST
  report the limitation and return a partial result rather than claiming
  the requested models were used.
- Establish output ownership before assigning work. The coordinator owns
  the consolidated approach. Each participant MUST write only its allocated
  findings file, or return findings for the coordinator to retain. Verify
  file-writing capability and persistence rather than assuming either.
- Give each participant the shared instructions, input locations, action
  boundaries, and expected output. Require it to load the operating context
  linked from those instructions; do not assume inherited guidance.
- If two suitable agent contexts are unavailable, the coordinator MUST
  report that limitation and return any useful approach as partial,
  identifying the missing peer assessment. It MUST NOT represent one context
  acting out both roles as an independent pair.

### Obtain Independent Initial Assessments

- Ask each participant to inspect the inputs and form an initial view
  before receiving the other's proposal. The coordinator MUST keep these
  assignments independent and MUST NOT expose or ask them to read each
  other's initial findings yet.
- Request a concise candidate approach, the constraints supporting it,
  significant decisions, and uncertainties that could change it. Important
  claims should be checked against underlying sources. A complete duplicate
  design document is not required from each participant.
- Retain both assessments. Identify common ground, differences, unsupported
  assumptions, and gaps in coverage of the done criteria. Treat matching
  claims as claims to evaluate, not independent proof of their truth.

### Develop the Approach Together

- Exchange the assessments with their evidence and qualifications. Create a
  working proposal and identify the decisions or concerns to address next.
  Make clear which parts are selected and which remain tentative.
- Work through consequential questions using this cycle:

  **Propose → examine → investigate → revise → assess.**

- Assign one participant to drive a proposal and the other to examine it.
  Both can investigate and suggest improvements. Switch responsibilities
  where useful, particularly when the other participant develops an
  alternative. Neither participant is permanently only a critic.
- Give follow-up assignments a concrete question, the current proposal,
  relevant peer findings, and an expected contribution. Investigations may
  proceed independently when their inputs are settled. Exchange substantive
  results before relying on them in the shared approach.
- Follow the participant instructions for evidence and constructive
  challenge. Compare credible alternatives where a decision warrants it;
  do not invent competing designs merely to populate a comparison.
- Settle the significant code structure, names, interfaces, data model,
  behaviour, compatibility consequences, implementation sequence, and
  verification using the approach format. Include how changes are divided
  into commits and pull or merge requests. Keep routine coding detail
  flexible where it does not affect the contract or feasibility of the
  design.
- Keep new findings about existing behaviour distinguishable from proposed
  changes. If they contradict supplied research, identify the affected
  claim and supporting evidence for the caller to reconcile.
- Maintain a clear disposition for each material concern: resolved by a
  change, answered by evidence, retained as an explicit assumption or
  limitation, or still blocking. Record the reason and affected proposal.
  Revisit dependent decisions when an input or conclusion changes.

### Resolve Decisions Autonomously

- Resolve technical questions through inspection and collaboration within
  the assignment. Do not turn ordinary implementation choices into a
  series of requests for the user's preference or approval.
- Evaluate choices against the task's requirements, correctness,
  compatibility, project conventions, maintainability, implementation
  effort, and ability to verify the result. Prefer the simplest approach
  that fully meets the requirements and relevant constraints.
- When several approaches remain valid, select one and explain the
  consequential trade-off. The coordinator MAY settle a technical choice
  within the decision boundaries and MUST retain material dissent and its
  basis. Neither a vote nor confidence substitutes for supporting evidence.
- Use explicit assumptions when they are defensible and their consequences
  are understood. Identify what would invalidate them. Do not use an
  assumption to conceal a contradiction or bypass a required outcome.
- Ask the caller or user only when progress requires information or a
  decision the pair cannot establish within its assignment. State the
  precise blocker, what was investigated, and the answer needed. The pair
  MAY continue independent parts of the approach.

### Converge and Assess the Final Version

- After each substantive exchange, check what new evidence, resolved
  concern, or meaningful revision it produced. When discussion repeats,
  identify a discriminating investigation or make a supported choice among
  valid options. If neither is possible, record the unresolved issue and
  conclude with the appropriate result status.
- Consolidate the approach. The coordinator MUST give both participants the
  same exact version for final assessment. Identify it by its allocated
  filename or an explicit revision label when working in the conversation.
- Ask each to assess coverage of the done criteria, technical consistency,
  supporting evidence, feasibility, and adherence to applicable harness and
  project guidance. Identify unresolved conflicts, explain any departures
  permitted by that guidance, and assess the disposition of material
  concerns. Require remaining objections to identify the affected decision
  and its consequence. A generic statement of agreement is insufficient.
- Reconcile their assessments. A material revision MUST receive renewed
  assessment of the affected parts against the new version. A changed source
  baseline also requires reconsidering dependent findings and decisions.
- The coordinator MUST NOT return **ready** unless the approach settles the
  significant decisions, accounts for the done criteria and verification,
  follows applicable harness and project guidance, and has both peer
  assessments reconciled with no unresolved blocker to implementation. An
  unresolved guidance conflict affecting implementation is a blocker.
  State residual assumptions and limitations. Ready describes the
  approach; it does not mean the task has been implemented or verified.
- Return **blocked** when a necessary fact or decision remains unavailable.
  Return **partial** when work or peer assessment is incomplete, including
  interruption, participant failure, or an exhausted effort limit. Preserve
  useful conclusions and identify the next action. The coordinator and
  participants MUST NOT force agreement or weaken a requirement to declare
  the approach ready.

## Persistence and Resumption

When the caller supplies durable storage, retain meaningful findings and
approach revisions as work progresses. Follow its allocation convention,
preserve superseded versions, and verify that returned work was persisted.
The coordinator MUST be the sole writer of the consolidated approach; peer
contributions propose revisions rather than concurrently editing it.

Return or record enough information for the caller to maintain its current
position: active input and approach versions, participant assignments and
their model references and variants, outcomes, supporting-file links,
outstanding concerns, and next action.
Keep detailed findings in their allocated files. Do not create another
authoritative workflow status record or retain a full conversation
transcript as the design rationale.

Resume from the current brief, source state, approach, and open concerns.
Read superseded material when a conflict or changed input requires it.
Give replacement participants those records and a bounded continuation
assignment. Retain completed findings, but obtain the missing assessment
rather than inferring agreement from a previous participant's silence.

## Return Contract

Produce the implementation approach using the linked format. Return a
concise summary containing its status, chosen approach, significant
decisions, assumptions or blockers, and next action. Link to the persisted
approach and supporting findings when present; otherwise include the
approach in the response. Identify the selected models and variants, any
model reuse or selection limitation, and missing investigation or peer
assessment. Completion returns control to the caller.
