---
name: feature-specification
description: >-
  Developing a feature idea into a lightweight specification of its
  user-facing behaviour and contract, before implementation planning.
---

# Feature Specification

## Operating Context

Before executing this workflow, read and follow
[Workflow operating context](CONTEXT.md).

## Goal

Develop a shared understanding of a feature within a product and capture
how it will work for the product's users. The specification describes
what those users experience and build against, not how the feature is
built. Technical material the work produces is consolidated in a
supporting technical handover for later technical specification. Design
at the level of code, implementation planning, and production
implementation remain outside this workflow.

## Approach

- Start with the problem, who experiences it, and what they need to
  achieve. Reach a shared understanding with the user through
  [Problem Framing](#problem-framing) before research begins.
- Explore ideas with the user. Research existing products, capabilities, or
  alternatives when it helps resolve a question; do not research by default.
- Work through concrete examples of how someone will use the product.
  Describe interactions, UX elements, requirements on users, and observable
  outcomes, including important failure cases.
- Identify scope, constraints, and unresolved questions. Ask rather than
  silently turning assumptions into requirements.
- Refine a lightweight specification with the user as decisions become
  clear. Keep research out unless it is needed to understand the contract.
- Keep the specification short and readable by anyone who knows the
  product. Give technical material its own document, the technical
  handover, so it does not accumulate in the specification.

## Grilling

Steps use the [Grilling skill](../skills/grilling/SKILL.md) for decision
rounds with the user. Read it when a step first needs one. Apply these
settings in every step; each step states only its subject, round focus,
and recommendation policy.

- **Fact-finding:** a lookup is a single direct check of the environment
  or work item, such as reading a file, running a command, or consulting
  a record. Perform lookups inline and note them in the round entry.
  Route anything else, such as outside sources, comparisons, or assessing
  evidence, to [Research Framing](#research-framing) as a request. Mark
  the dependent branch as waiting on research and continue with
  independent branches.
- **Output and destination:** keep the step's open frontier, deferred
  questions with what they wait on, and settled decisions in its
  section's `Current position`. Record each grilling round in the step's
  existing numbered `Round` or `Review` entries. Number questions within
  each step's record, continuing across executions.
- **Completion:** the user's confirmation settles decisions within the
  invoking step only. It does not approve behaviour owned by other steps,
  declare the specification complete, or authorise implementation.

## Steps

Begin with [Problem Framing](#problem-framing). The user must confirm its
framing before [Research Framing](#research-framing) begins, unless the
user directs otherwise. Revisit problem framing when later evidence or
user direction shows the framing is wrong.

[Research Framing](#research-framing),
[Research Execution](#research-execution), and
[Research Synthesis](#research-synthesis) form an iterative loop, not
sequential phases. Execute a brief only when it is ready, and synthesise
findings when they are available; neither requires all other work in a
step to finish. Synthesis may request corrections or further research
while other assignments continue. Revisit the relevant steps as questions,
evidence, and the feature's needs change.

The usual progression is research context, then
[UX Exploration](#ux-exploration), then
[Technical Strategy Exploration](#technical-strategy-exploration).
These activities are revisitable, not gates requiring every detail to be
settled. Both exploration steps can request research, and technical choices
can introduce or change UX options. Route consequences to the responsible
step with links to affected versions and assumptions. Reconsider affected
parts rather than restarting the entire workflow, and do not treat earlier
agreement as approval of newly introduced behaviour.

[Interface Contract Definition](#interface-contract-definition) runs
alongside these activities as public boundaries emerge. It records their
semantics, compatibility, security expectations, and operating limits;
it is not an exhaustive prerequisite to starting research or exploration.
It also records each interface's exposure: whether anyone outside the
team delivering the feature builds against it. Exposure decides whether
an interface belongs in the specification or the technical handover.

[Technical Consolidation](#technical-consolidation) composes the
technical handover from the current technical direction, so that
direction has a document of its own. It may begin once a candidate
direction exists and is revisited as that direction changes.
Consolidation records direction; it does not decide it.

[Specification Drafting](#specification-drafting) composes the
specification document from the current agreed direction of the other
steps. It may begin with an early draft once a candidate direction exists
and is revisited as that direction changes. Drafting records behaviour;
it does not decide it.

[Specification Release](#specification-release) places the
specification the user has declared ready, and the technical handover
that matches it, at fixed locations in the work item. It runs again
each time a later draft is declared ready.

### Problem Framing

**Name:** `problem-framing`

**Purpose:** reach a shared understanding with the user of the feature
being developed, separating what is known, assumed, and unknown, before
research begins.

**Instructions:**

- Read the user's initial prompt and any existing work-item context,
  including `goal.md` and this step's current position. Restate your
  understanding of the feature before asking questions, so misreadings
  surface early.
- Grill the user with these settings:
  - **Subject:** the problem, who experiences it, the outcomes they need,
    constraints, scope, and preferences the user already holds.
  - **Round focus:** the whole frontier.
  - **Recommendation policy:** recommended answers.
- Leave UX and technical choices to the steps that own them. Mark those
  branches as waiting for [UX Exploration](#ux-exploration) or
  [Technical Strategy Exploration](#technical-strategy-exploration)
  rather than deciding them here. Route unknowns that need evidence to
  [Research Framing](#research-framing) as research leads.
- Classify what the interview establishes as known, with its source;
  assumed, labelled as an assumption and attributed; or unknown, with the
  step it is routed to.
- Refine `goal.md` when understanding changes, keeping it to a brief
  description of the goal.
- Maintain the workflow record's `problem-framing` section with a
  `Current position` subheading and numbered `Round 001`, `Round 002`, and
  subsequent round subheadings, continuing across executions.
- Keep the current position to: the problem statement, affected users,
  needed outcomes, constraints, scope in and out, what is known, assumed,
  and unknown with its routing, the open frontier, and the next action.
- When revisiting the framing, record what changed and identify affected
  research, proposals, and contracts so their steps can reconcile them.

**Outcome:** a user-confirmed framing of the feature, with known facts,
labelled assumptions, and routed unknowns. Its unknowns and research
leads inform [Research Framing](#research-framing); it does not establish
UX, technical, or contract decisions.

### Research Framing

**Name:** `research-framing`

**Purpose:** identify what needs to be learned to inform the feature and
turn the initial problem statement into bounded research briefs.

**Instructions:**

- Start from the current position of [Problem Framing](#problem-framing):
  its problem statement, intended outcomes, unknowns, and research leads.
  Identify additional areas that could materially inform the feature,
  distinguishing user-provided leads from agent suggestions.
- Keep each brief focused on one primary question that can be investigated
  independently within a single subagent context. Its result should inform
  a specific aspect of the feature, not survey an entire domain.
- For each brief, state the question, its relevance to the feature, what is
  in and out of scope, and the expected result. Include enough context for
  another agent to investigate it independently.
- Break broad areas into multiple narrow assessments intended for separate
  subagents using appropriate research skills. Avoid unnecessary overlap;
  prefer the smallest set of assessments that covers the relevant questions,
  rather than creating assignments merely to increase parallelism.
- Suggest additions or ask questions when useful. Resolve ambiguities that
  would materially change an assignment through grilling, with round focus
  limited to those ambiguities, but do not require user approval of the
  briefs. Ready briefs may pass to
  [Research Execution](#research-execution) while
  questions about other briefs remain open.
- When revisiting framing, read existing briefs first and add or refine
  only what is needed.
- Record prepared briefs in working files using the shared naming
  convention. Link them from the workflow record's `research-framing`
  section. Write additions or revisions to new working files, preserving
  earlier versions. Identify which earlier material a revision replaces.
- Keep delegation and research completion out of the framing section;
  those belong to research execution. If no research is needed, record
  that outcome rather than inventing assignments.

**Outcome:** new or refined research briefs based on the information
currently available, with unresolved questions recorded, or a record that
no research is currently needed. Framing may be revisited as findings or
other context become available; it does not need to finish before research
execution can proceed.

### Research Execution

**Name:** `research-execution`

**Purpose:** investigate prepared briefs and collect evidence-backed
findings that inform the feature.

**Instructions:**

- Read the prepared briefs and existing research-execution records before
  assigning work. Identify new or revised briefs that need investigation;
  do not repeat completed or outstanding assignments without a reason.
- Start with ready briefs;
  [Research Framing](#research-framing) does not need to finish first.
  Return questions that cannot be investigated within their scope to that
  step.
- Select a skill from the list below that fits each brief. Read its
  instructions before use. If no skill fits, report the gap rather than
  silently substituting an unrelated skill.
- Allocate a findings file using the shared working-file naming convention
  before delegation. Ensure its parent directory exists, but do not
  pre-create the findings file. Check whether the selected subagent can
  write to that location before choosing delivery instructions.
- If the subagent can write the findings file, supply its output path.
  Otherwise, omit the skill's output path and request findings through the
  subagent's response channel. The coordinator then persists the returned
  findings to the allocated file, preserving references, qualifications,
  and attribution without silently rewriting the research. Do not repeat
  an investigation solely because the researcher could not write a file.
- Give each subagent its brief, the selected skill's location, the chosen
  delivery instructions, and enough context to work independently. Require
  it to load the skill and its operating context; do not assume it inherits
  the coordinating agent's conversation or guidance.
- Delegate independent briefs in parallel when supported. Keep assignments
  bounded to one primary question each. If delegation is unavailable,
  execute them directly using the same skill and recording conventions.
- Decide whether each assignment needs scratch storage before starting it.
  When needed and permitted, allocate a separate scratch directory for the
  assignment and supply its path explicitly. The researcher may create
  that directory if missing. Otherwise, state that no scratch directory
  is supplied; the researcher must not use temporary storage and must
  report a blocker if it becomes necessary.
- Keep durable findings in the assigned output file, never only in scratch
  storage. Scratch contents have no preservation guarantee.
- Maintain assignment status in the workflow record's `research-execution`
  section, linking each consumed brief and expected findings file. Record
  the skill used, delivery method, and subagent identifier when available.
  Record who produced the findings and who persisted them. Only the
  coordinator maintains the shared workflow record.
- On receiving a result, verify that findings are persisted in the
  allocated file, whether written by the researcher or the coordinator.
  Confirm they address the brief, with supporting references and material
  limitations. Record receipt and persistence separately if saving fails;
  retain the result for persistence rather than repeating the research.
  Record completion, blockers, or failure accurately; an assigned output
  path is not proof that research completed.
- Preserve earlier findings when further investigation is needed. Allocate
  a new attempt for a repeated assignment, or return a changed question to
  [Research Framing](#research-framing) for a revised brief. Record the
  reason and relevant links.
- Summarise material implications and unresolved questions in the execution
  section, linking to findings rather than copying them. Keep research
  evidence distinct from agreed feature requirements.
- If there are no ready briefs, record that outcome rather than inventing
  research work.

**Available skills:**

- [Research question](../skills/research-question/SKILL.md): investigate one
  bounded question from a prepared brief and produce concise,
  evidence-backed findings. Use for the research briefs defined above.

Listing a skill does not activate it. Load the selected skill when its
assignment is ready to execute.

**Outcome:** findings linked to their briefs, with assignment status,
material implications, and remaining gaps recorded. Execution may be
revisited as further briefs become ready; research findings do not by
themselves establish agreed feature requirements.

### Research Synthesis

**Name:** `research-synthesis`

**Purpose:** assess whether research is fit to inform the feature,
integrate usable findings, and identify necessary follow-up.

**Instructions:**

- Start with the current position and linked current briefs and findings.
  Read prior review entries when needed to resolve a decision, conflict,
  changed assumption, or provenance question. Identify new or revised
  inputs, outstanding concerns, and affected earlier conclusions.
- Review findings against their briefs and the feature decisions they are
  intended to inform. Assess whether the question was answered, evidence
  supports the claims, and scope and depth are sufficient for that use.
  Check material assumptions, source suitability, relevant dates and
  versions, uncertainty, and conflicting evidence.
- Review proportionately. Inspect underlying sources when consequential
  or questionable claims need checking; do not treat reading a report as
  independent verification or repeat every investigation by default.
- Integrate findings across assignments. Identify agreement, contradiction,
  gaps, and implications for intended users and outcomes. Distinguish
  evidence from inference, proposed choices, and agreed requirements.
- Return inadequate answers to
  [Research Execution](#research-execution) for correction or further
  investigation against the existing brief. Return new, changed, or overly
  broad questions to [Research Framing](#research-framing) for new or
  revised briefs. Record the reason and relevant links; the receiving step
  owns its resulting
  briefs, assignments, and status.
- Bring product choices to the user through grilling, presenting options
  with any recommendation labelled as the agent's, rather than treating
  research as a decision on their behalf. Record limitations that cannot
  reasonably be resolved and explain how they constrain use of the
  findings.
- Maintain the workflow record's `research-synthesis` section with a
  `Current position` subheading and numbered `Review 001`, `Review 002`,
  and subsequent review subheadings. Continue numbering across executions.
  Update the current position with usable conclusions and supporting
  findings links, material limitations, and outstanding concerns and
  follow-up.
  Append review entries; preserve earlier assessments and their context.
- In each review entry, record:
  - Exact brief and findings-file versions reviewed, with links, and any
    underlying sources inspected directly. Identify relevant claims or
    sections where needed; do not log every reading action.
  - Prior conclusions and review entries used as context. Attribute
    earlier reviews by step and number, such as
    `research-synthesis / Review 001`.
  - Which findings are usable, usable with limitations, or insufficient for
    their intended use, with concise reasons.
  - Which findings support each synthesis conclusion. Distinguish material
    reviewed from material actually used to support conclusions.
  - Follow-up requested, unresolved concerns, and links to any resulting
    briefs or assignments once available. A request is not a resolution.
  - Earlier concerns or conclusions resolved, qualified, contradicted,
    superseded, or carried forward, with references to their prior entries.
  - Changes made to the current position, with supporting findings links,
    or a statement that no change was needed and why.
- Reconcile new evidence with affected earlier conclusions, not just newly
  arrived files. Check whether follow-up resolves the original concern.
  Reuse prior assessments when unaffected; reconsider them when briefs,
  evidence, intended use, or source limitations materially change.
- Keep ongoing synthesis conclusions in the current position and attribute
  changes through the numbered reviews. Do not compile a standalone
  research document during each review;
  [Research Consolidation](#research-consolidation) owns that document.
- Do not rewrite research reports or briefs in synthesis. Route corrections
  through the responsible step, preserving earlier artefacts. Do not
  maintain other steps' execution state in the synthesis section.
- Work with partial results when useful. Stop requesting research when the
  evidence is sufficient for the current feature questions and material
  limitations are understood, not when no further questions can be imagined.

**Outcome:** a current research position identifying what can inform the
feature now, material limitations, choices requiring user discussion, and
research follow-up needed. The current position and review history allow
later executions to reconcile new evidence without losing earlier
assessments or mistaking outstanding work for resolved concerns.

### Research Consolidation

**Name:** `research-consolidation`

**Purpose:** compile reviewed research into a coherent, standalone
research document for subsequent feature exploration.

**Instructions:**

- Begin when [Research Synthesis](#research-synthesis) establishes that
  research is sufficient for the
  current feature questions and no outstanding research work is necessary
  before proceeding. Record remaining limitations explicitly; do not
  require every conceivable question to be answered.
- Read the current research position, relevant review entries, supporting
  findings, and any existing consolidation. Do not treat unreviewed results
  as established findings or silently resolve research concerns here.
- Read and follow the
  [Research Briefing Guide](../documents/research-briefing.md).
  Use its document structure, editorial standard, and completion review to
  produce a human-first briefing that supports discussion and direction.
  Agents should be able to get their bearings and follow links for deeper
  context. Research does not establish agreed feature requirements.
- Link substantive findings to their supporting research and sources.
  Explain the research coherently without requiring readers to reconstruct
  the review history. Keep assignment status and review-process narration
  in the workflow record rather than the research document.
- Write the document using the shared working-file naming convention, with
  `research-consolidation` as the step component. Preserve earlier versions
  when revising it and identify which document the new version supersedes.
- In the workflow record's `research-consolidation` section, record the
  scope, synthesis review entries and findings used, why research is ready
  to consolidate, and a link to the document produced. Identify the current
  version and retain links to earlier versions. Record the completion
  review outcome and any unresolved issues; do not mark consolidation
  complete until the briefing meets the guide.
- If compilation reveals a material gap or contradiction, return it to
  [Research Synthesis](#research-synthesis) for review and follow-up rather
  than silently filling it.
  Record whether the issue blocks consolidation or limits the document's
  use. If later evidence or scope changes undermine a published conclusion,
  mark the affected document as needing revision in the consolidation
  record, return to the research loop, and consolidate again when ready.
- If no research was needed, record that outcome without creating an empty
  research document.

**Outcome:** a source-linked research document representing the reviewed
research for the current feature scope, with limitations explicit and its
inputs and current version recorded, or a record that consolidation was
blocked or unnecessary. Consolidation provides context for
[UX Exploration](#ux-exploration), not specification-ready behaviour.

### Interface Contract Definition

**Name:** `interface-contract-definition`

**Purpose:** identify the feature's public interfaces and progressively
establish contracts consumers can use without relying on undocumented
implementation decisions.

**Instructions:**

- Read the current problem context, available UX proposals, technical
  strategies, relevant research, and prior contract records. Begin as
  interfaces emerge, including during research; consolidation is not a
  prerequisite. Grow and revisit the inventory rather than demanding an
  exhaustive list before other work can proceed.
- Initially identify consumers, public boundaries, existing contracts, and
  familiar product patterns. Develop semantics, examples, security
  behaviour, failures, and limits through
  [UX Exploration](#ux-exploration) and
  [Technical Strategy Exploration](#technical-strategy-exploration).
  Before specification agreement, assess coverage, consistency, and
  consequential unknowns. Placement in this list does not require complete
  contracts before exploration begins.
- Identify interfaces introduced or extended by the feature, and existing
  contracts it uses or must not break. For each, name the human or system
  consumer, purpose, public boundary, and affected journeys. Identify
  authoritative existing contracts and distinguish unchanged dependencies
  from behaviour this feature needs to define or clarify.
- Specify the boundary the consumer actually uses. A public CLI needs its
  command contract, not its internal API, unless that API is independently
  exposed to an identified consumer. Include configuration, protocols,
  events, and persisted formats where they form consumer-facing contracts;
  do not inventory every internal call or implementation detail.
- Establish each interface's exposure: who builds against it within this
  specification's scope. It is external when someone outside the team
  delivering the feature does, and internal when only that team does. A
  boundary between parts delivered together is internal, however
  carefully it is designed or versioned, and even when it is expected to
  open to others later. Exposure is a product decision: settle it with
  the user rather than inferring it from how well defined the interface
  is, and record it as undecided until then.
- Treat external interfaces as contracts for the specification. Keep
  internal interfaces in the inventory, marked internal, so their
  exposure stays visible. Their design is technical direction owned by
  [Technical Strategy Exploration](#technical-strategy-exploration) and
  composed into the handover by
  [Technical Consolidation](#technical-consolidation).
- When an interface's exposure changes, record the decision and identify
  the specification draft sections and handover sections that depend on
  it, so [Specification Drafting](#specification-drafting) and Technical
  Consolidation can move the material between the two documents.
- Examine existing product-family patterns before designing extensions or
  new interfaces. Reuse suitable terminology, syntax, configuration shapes,
  defaults, output conventions, and interaction patterns so consumers can
  transfer prior learning. Check behavioural compatibility separately from
  look-and-feel consistency. Similar presentation must not conceal different
  semantics; explain and discuss justified departures with the user.
- Develop accepted inputs, defaults, validation, operation meanings,
  observable effects, outputs, state transitions, and lifecycle semantics
  as relevant. Distinguish human-readable presentation from stable
  machine-consumable output. Address repetition, concurrency, interruption,
  or partial completion where consequential to consumer expectations.
- Use concrete normal, failure, and recovery examples with
  [UX Exploration](#ux-exploration). Examples illustrate the contract but
  do not replace explicit semantics. Identify gaps along complete journeys,
  including interactions between interfaces, not just isolated operations.
- Define operating limits and consequential classes of supported failure:
  observable responses, side effects, retry safety, and recovery paths.
  Distinguish supported guarantees, explicit non-guarantees, and unresolved
  questions. Do not turn an unanswered question into an unsupported case
  merely because its behaviour has not been designed.
- Treat security as part of each applicable interface contract. Identify
  actors, authority, affected resources, sensitive data, and relevant trust
  boundaries. Develop legitimate-user denial, expiry, revocation, and
  recovery behaviour alongside relevant malicious-input, unauthorised-use,
  impersonation, and compromised-participant scenarios. Define required
  protective behaviour and its limits without prescribing unnecessary
  internal mechanisms or claiming protections are already established.
- Ask [Technical Strategy Exploration](#technical-strategy-exploration)
  to assess whether proposed guarantees and protections can be delivered.
  Route evidence gaps through [Research Framing](#research-framing).
  Return proposed user-facing changes to [UX Exploration](#ux-exploration)
  for discussion. Contract definition records the resulting semantics;
  it does not silently choose product behaviour or maintain other steps'
  assignments and discussion histories.
- Reconcile changed evidence, strategies, and user direction with dependent
  contracts and examples. Identify affected versions, flag stale
  assumptions, and record revisions and reasons. Earlier agreement does
  not approve newly introduced behaviour. Continue unaffected work while
  consequential questions are investigated.
- Maintain the authoritative interface and contract inventory in the
  work-item's `feature-specification.md` workflow record, under
  `interface-contract-definition` / `Current position`. Update it as
  interfaces are discovered, changed, or excluded. Do not keep it only in
  conversation or scattered proposal files. `workflow.log` remains the
  workflow index, not the inventory or review history.
- For each inventory entry, record:
  - The interface, its consumers and relevant journeys, and whether it is
    new, extended, or an existing contract dependency.
  - Why its contract is relevant: the consumer need, journey, compatibility
    obligation, or security boundary that warrants inclusion.
  - Its origin: who identified it and the user direction, exploration,
    research finding, or existing contract that prompted it. Link the
    relevant round, review, or artefact. Use an agent role or assignment
    identifier when known; do not invent attribution or require model
    metadata. State when the origin cannot be established.
  - Scope status: proposed for inclusion, confirmed in scope, excluded, or
    superseded, with the reason and supporting decision reference.
  - Exposure: external, internal, or undecided within this
    specification's scope, who builds against the interface, and the
    supporting decision reference.
  - Contract status, a link to its current definition or authoritative
    reference, supporting UX and technical artefacts, dependencies, and
    open questions or coverage gaps.
- Distinguish identifying an interface from agreeing its scope or behaviour.
  Agents may add proposed entries to expose gaps; that does not establish
  user approval. Do not count silence as agreement. Preserve excluded or
  superseded entries and their decision history rather than silently
  deleting them.
- Keep numbered `Review 001`, `Review 002`, and subsequent review subheadings
  under `interface-contract-definition`, continuing across executions.
  Keep rationale concise in the current inventory and detailed decision
  history in these reviews.
- Append concise review entries identifying exact inputs and contract
  versions reviewed, coverage gaps, user direction, assessments, changes,
  and cross-step follow-up. Preserve previous conclusions and identify
  which concerns were resolved or carried forward. Keep detailed contracts
  in linked working files using `interface-contract-definition` as the
  filename's step component. Preserve earlier versions and identify what
  revisions supersede; attempt numbers are independent of review numbers.
- Settle questions about semantics, guarantees, and limits with the user
  through grilling, with round focus limited to the current interface or
  journey.
- Assess readiness against consumer use and coverage of important journeys.
  Unresolved questions block agreement when they affect promised behaviour,
  safety or security, an important journey, or existing-contract
  compatibility. Other uncertainties may remain explicit if they do not
  undermine the offered contract. Record the reason for that assessment;
  do not declare the whole feature ready while consequential interfaces
  remain undefined.

**Outcome:** a versioned inventory and linked public contracts covering
consumer semantics, product consistency, compatibility, security, and
operating limits, with each interface's exposure recorded, proposed and
agreed behaviour distinguished, and remaining gaps explicit. External
contracts support specification drafting and internal interfaces support
technical consolidation; neither implies implementation or technical
verification is complete.

### UX Exploration

**Name:** `ux-exploration`

**Purpose:** collaboratively develop candidate user experiences through
research-informed variations, concrete examples, and repeated discussion
with the user.

**Instructions:**

- Start with the current UX position and linked current proposals, problem
  statement, user direction, and consolidated research. Read prior rounds
  when needed to resolve a decision, conflict, changed assumption, or
  provenance question. Use research to inform the experience, not to limit
  it to existing products or mechanisms. If research was unnecessary, use
  the available context.
- Explore the desired experience before optimising for implementation
  convenience. Respect agreed product constraints and established safety
  or hard external constraints. Distinguish those constraints from current
  mechanism limitations, implementation difficulty, and unverified
  assumptions; the latter do not by themselves justify compromising UX.
- Treat multiple approaches as valid candidates. Present meaningfully
  different experiences or variations with their user-facing benefits and
  trade-offs. Do not make the first or easiest-to-build option the default
  winner, manufacture alternatives, or require a fixed number of options.
  Let the user combine elements, reject options, or redirect exploration.
- Express proposals through concrete examples that convey the look and
  feel of using the feature. Use numbered actions and system responses,
  flows, CLI sessions with output and prompts, configuration fragments,
  screen sketches, or API exchanges as appropriate to the product.
  Abstract pattern descriptions alone are insufficient.
- Show what the user needs to know, what they do, what the product shows or
  does, and what happens next. Expose setup, terminology, choices,
  permissions, ongoing maintenance, and important failure and recovery
  interactions where relevant, rather than showing only a happy path.
- Feed discovered public boundaries and concrete examples into
  [Interface Contract Definition](#interface-contract-definition). Use
  existing product patterns where appropriate, and reconcile contract
  questions with the affected journeys rather than leaving semantics to
  implementation.
- Label candidate commands, configuration formats, interactions, and
  capabilities as illustrative proposals, not existing functionality.
  Distinguish agent suggestions, user preferences, explicitly agreed
  behaviour, and assumptions requiring validation. Continued discussion or
  silence is not approval.
- Iterate with the user through multiple rounds as needed. Present concrete
  proposals, gather feedback, revise examples, and explain meaningful
  changes. Preserve alternatives until deliberately set aside and record
  why. Do not turn discussion into a one-shot approval gate or require
  every detail to be agreed before independent exploration continues.
- Settle decisions arising from proposals through grilling, with round
  focus limited to the current topic. Present choices between candidates
  as options, with any recommendation labelled as the agent's. Proposals
  lead the discussion; grilling does not replace concrete examples.
- Treat agreement on one aspect as progress within exploration, not
  completion of the step. After incorporating and recording feedback,
  select the next related topic from the frontier and the user's goals.
  When context is sufficient, continue in the same response with a
  concrete proposal or meaningful variations and invite feedback. Merely
  naming the next topic or offering to continue is insufficient; do not
  require the user to request each transition.
- Keep transitions focused on one useful discussion topic. Briefly connect
  it to settled direction without reopening decisions unnecessarily or
  presenting every remaining question. Advancing discussion does not
  authorise choosing an option, declaring the specification complete, or
  beginning implementation.
- Respect requests to pause, change direction, or perform a bounded action
  such as saving or committing work. Ask a focused question when material
  ambiguity prevents a useful proposal. If evidence blocks one topic,
  consider independent topics before pausing for research; do not invent
  assumptions merely to keep the conversation moving.
- When the UX frontier is empty, summarise the agreed
  candidate experience, remaining assumptions, and feasibility questions,
  and establish the next action with the user. Do not invent more topics
  or imply that technical validation or specification completion follows
  from local agreement.
- Return questions needing evidence to
  [Research Framing](#research-framing), allowing the research loop to
  inform revisions. Record requests and their links without maintaining
  research assignment status here. Continue independent UX work while
  research is outstanding and reconcile returned findings with affected
  proposals and earlier user direction.
- Bring technical assumptions and implementation difficulties to
  [Technical Strategy Exploration](#technical-strategy-exploration).
  Do not claim feasibility without evidence or silently change the desired
  experience to fit current mechanisms. Review technical consequences with
  the user here, including newly enabled interactions as well as proposed
  compromises. Reconcile them with affected UX versions and earlier user
  direction; mark proposals needing reconsideration until reviewed.
  This step does not perform implementation planning or establish a
  completed specification.
- Maintain the workflow record's `ux-exploration` section with a
  `Current position` subheading and numbered `Round 001`, `Round 002`, and
  subsequent round subheadings. Continue numbering across executions.
  Keep the current position linked to the latest proposals and examples,
  user goals and preferences, agreed direction, viable alternatives, open
  choices, research requests, feasibility assumptions, and next action.
  Distinguish settled direction, the topic currently being explored, and
  the next likely topic with a brief reason it follows. Update that next
  topic as user direction or evidence changes; it is not a fixed sequence.
- Append a concise record for each round: the exact proposal versions and
  research discussed, user feedback and direction, changes and reasons,
  decisions, unresolved questions, and follow-up. Reference earlier rounds
  when revising direction. Preserve outcomes, not conversation transcripts,
  so another agent can resume without repeating settled discussion.
- Store proposals and examples in working files using the shared naming
  convention with `ux-exploration` as the step component. Write revisions
  to new attempts, link them from the round record, and identify which
  earlier material they supersede. File attempt numbers are independent
  of round numbers; one round may discuss several artefacts.

**Outcome:** user-shaped candidate experiences expressed through concrete
examples, with meaningful variations, user direction, open choices, and
feasibility assumptions recorded. The current position and round history
support continued exploration and later validation without implying that
the proposals are implemented, technically validated, or a final contract.

### Technical Strategy Exploration

**Name:** `technical-strategy-exploration`

**Purpose:** explore and compare system-level strategies for delivering
candidate user experiences, making their mechanisms, trade-offs, security
obligations, and unresolved feasibility questions explicit.

**Instructions:**

- Start with the current strategy position and linked current strategies,
  UX proposals, user direction, and reviewed research. Read prior rounds
  when needed to resolve a decision, conflict, changed assumption, or
  provenance question. Identify the exact versions and assumptions being
  considered. Start when enough UX context exists for useful exploration;
  do not require every interaction to be settled first.
- Develop meaningfully different strategies where useful, without requiring
  a fixed number or manufacturing alternatives. Compare them against the
  same UX goals, scenarios, and constraints. Explain which interactions
  each supports, constrains, or newly enables.
- Describe how important operations work end to end using system-level
  diagrams, numbered sequences, or concise comparisons. Identify the
  components and external systems involved, their responsibilities, and
  existing mechanisms versus proposed additions. Do not describe an
  unimplemented mechanism as an available capability.
- Identify data ownership, trust boundaries, identity, permissions,
  lifecycle, compatibility, and operational concerns where relevant.
  Explain failure, recovery, and fallback behaviour. State the guarantees
  and engineering obligations a strategy would require; naming isolation
  or authorisation does not establish that those problems are solved.
- Keep exploration at the system-strategy level. Do not map changes to
  functions, packages, or files, produce implementation task breakdowns,
  or write production code. Targeted source inspection may answer a
  decisive capability question, but must not become a broad codebase dive.
  Establish scope and authorisation before executing probes or using
  infrastructure; merely proposing a strategy does not authorise either.
- Distinguish established evidence, candidate designs, assumptions, and
  unresolved risks. Match feasibility claims to what the evidence actually
  supports. Do not present source inspection as runtime verification or
  claim that an unresolved security obligation has been satisfied.
- Explore credible ways to preserve the desired experience before proposing
  compromises. Distinguish current implementation difficulty from genuine
  constraints and unknowns. Discuss benefits, costs, and limitations with
  the user rather than selecting the easiest implementation by default.
- Iterate through concrete strategies and variations with the user. Keep
  agent proposals, user preferences, and explicitly agreed direction
  distinct. Agreement on one aspect is not approval of all its consequences
  or permission to implement. Preserve alternatives until deliberately set
  aside and record why.
- Settle decisions arising from strategies through grilling, with round
  focus limited to the current topic. Present choices between strategies
  as options, with any recommendation labelled as the agent's.
- After incorporating and recording feedback, continue with the next
  related topic from the frontier when context permits, presenting a concrete
  strategy or meaningful variations in the same response. Do not merely
  offer to continue. Keep transitions focused, respect pauses and bounded
  requests, and ask when material ambiguity prevents useful exploration.
  When the strategy frontier is empty, summarise the current strategies and
  outstanding obligations and establish the next action with the user.
- Send evidence gaps to [Research Framing](#research-framing), identifying
  the bounded question, affected strategy, and why the answer matters.
  Use the existing research loop rather than an untracked parallel
  investigation. Link requests and resulting work; research steps retain
  ownership of briefs, assignments, and evidence review.
- Return user-facing consequences to [UX Exploration](#ux-exploration),
  including new opportunities, approval flows, lifecycle interactions,
  and recovery behaviour as relevant. Technical agreement does not approve
  those interactions on the user's behalf. UX Exploration owns their
  examples and user-facing direction.
- Assess the guarantees and limits proposed in
  [Interface Contract Definition](#interface-contract-definition). Return
  unsupported assumptions and newly discovered public boundaries there;
  technical choices must not silently change a consumer's contract.
- Reconcile returned evidence and changed UX or technical choices with
  affected strategy versions and assumptions. Record which conclusions
  remain supported, change, or need reconsideration. Identify when an
  assessment applies to an older UX version rather than silently treating
  it as current. Continue unaffected work while follow-up is outstanding.
- Maintain the workflow record's `technical-strategy-exploration` section
  with a `Current position` subheading and numbered `Round 001`,
  `Round 002`, and subsequent round subheadings. Continue numbering across
  executions. Link the current UX versions, research, and strategy files;
  distinguish settled direction, viable alternatives, open choices,
  technical and security obligations, research requests, affected UX
  proposals, the current topic, next likely topic, and next action.
- Append concise round entries recording exact inputs and strategy versions
  discussed, user feedback and direction, assessments, changes and reasons,
  cross-step consequences, and follow-up. Reference earlier rounds when
  revising conclusions. Do not maintain other steps' state here or copy
  conversation transcripts into the record.
- Store strategy artefacts using the shared working-file naming convention
  with `technical-strategy-exploration` as the step component. Preserve
  earlier versions, link revisions from their round entries, and identify
  what they supersede. Attempt numbers are independent of round numbers.
- When direction settles or changes, identify it for
  [Technical Consolidation](#technical-consolidation) with a link to the
  round. Do not use the specification draft as the place where technical
  direction is written down.

**Outcome:** one or more user-discussed, evidence-informed technical
strategies, linked to the candidate UX, with trade-offs, obligations,
assumptions, and outstanding questions explicit. The record supports
continued research and UX refinement; it is not a detailed implementation
plan or a declaration that unresolved feasibility or security concerns
have been resolved.

### Technical Consolidation

**Name:** `technical-consolidation`

**Purpose:** compose the technical direction, internal interfaces, and
open technical questions the work has produced into a technical handover
that supports the specification and can be carried into later technical
specification.

**Instructions:**

- Begin once a candidate technical direction exists. An early handover
  gives settled direction somewhere to land; it does not require every
  strategy question to be answered. Revisit it as direction settles or
  changes.
- Start with this section's current position and the current handover.
  Then read the current positions of
  [Technical Strategy Exploration](#technical-strategy-exploration) and
  [Interface Contract Definition](#interface-contract-definition), and the
  current specification draft. Load linked strategy artefacts, contract
  definitions, and earlier rounds only for the content being composed or a
  question being resolved.
- Read and follow the
  [Technical Handover Guide](../documents/technical-handover.md). Use its
  structure, editorial standard, and completion review.
- Compose from what the responsible steps have recorded: strategies from
  Technical Strategy Exploration, interfaces marked internal in the
  contract inventory, and material routed from
  [Specification Drafting](#specification-drafting). Preserve the standing
  of each statement: agreed, candidate, or assumed, and tested or
  untested.
- Do not introduce or settle technical direction during composition, and
  do not introduce behaviour the specification owns. Return gaps,
  conflicts, and undecided choices to the responsible step, linking the
  affected handover version.
- Identify open technical questions that put behaviour in the
  specification at risk. Return them to Specification Drafting to raise
  as open issues, stated as the behaviour affected.
- When an interface's exposure changes, move its material between the
  handover and the specification draft rather than leaving it where it
  was first written. Record what moved and why.
- Write each handover as a working file using the shared naming
  convention, with `technical-consolidation` as the step component, such
  as `technical-consolidation-team-invitations-001.md`. Write revisions to
  new attempts, preserving earlier versions, and identify what each
  supersedes.
- State which specification draft version the handover reflects. When
  that draft or the technical direction changes, identify the handover
  sections that depend on the change and mark the current handover as
  needing revision until reconciled.
- Consider delegating composition when its inputs can be bounded. Supply
  the guide, the current inputs to use, the allocated output path or
  return instructions, and the instruction not to introduce direction or
  behaviour. Review the result against the guide's completion review.
- In the workflow record's `technical-consolidation` section, record the
  strategy rounds, contract reviews, and specification draft version used,
  and a link to the handover produced. Identify the current version and
  retain links to earlier versions. Record the completion review outcome,
  sections needing revision, questions returned to other steps, and the
  next action.
- The handover states current direction. It does not replace the
  `technical-strategy-exploration` current position, which remains the
  live state of that step.
- The handover has no document status and is not approved. Offer it to
  the user for review when it changes materially, and treat their
  corrections as direction for the responsible step.
- If the work produced no technical material beyond what the
  specification states, record that outcome without creating an empty
  handover.

**Outcome:** a versioned technical handover following the guide, linked
to the specification draft and technical direction it reflects, with the
standing of its statements explicit and open technical questions
identified, or a record that none was needed. It supports the
specification and later technical specification; it does not authorise
implementation or imply that feasibility is established.

### Specification Drafting

**Name:** `specification-drafting`

**Purpose:** compose the agreed feature behaviour and contracts into a
standalone specification document, and refine it with the user until they
are ready to export it.

**Instructions:**

- Begin once the problem and a candidate direction exist. An early draft
  can expose gaps and structure discussion; it does not require every
  step to be settled. Readiness for approval is assessed separately.
- Start with the drafting section's current position and current draft.
  Then read the current positions of
  [UX Exploration](#ux-exploration),
  [Interface Contract Definition](#interface-contract-definition), and
  [Technical Strategy Exploration](#technical-strategy-exploration), and
  any current research consolidation. Load linked artefacts and earlier
  rounds only for the content being drafted or a question being resolved.
- Read and follow the [Specification Guide](../documents/specification.md).
  Use its format, structure, editorial standard, and completion review.
- If the user supplies their own specification template or an earlier
  specification as an example, record its location and follow its
  structure, metadata, and vocabulary. Read large examples selectively;
  skip embedded images and read only the sections needed for structure
  and tone.
- Ask the user for metadata the guide requires, such as index, type,
  authors, and reviewers, through grilling. Mark unknown values `TBD`; do
  not invent them.
- Compose the body from agreed direction. Draw examples from current UX
  proposals and semantics from contracts whose exposure is recorded as
  external. Apply the guide's test for what the specification covers to
  every contract, interface, and mechanism.
- Compose an interface into the specification only once its exposure is
  recorded as external. While exposure is undecided, raise it as an open
  issue and keep the interface's definition in its own artefacts.
- Do not use the draft as the place where technical direction is written
  down. Route internal interfaces, mechanisms, and feasibility evidence
  to [Technical Consolidation](#technical-consolidation), linking the
  affected draft version, rather than dropping them or keeping them in
  the draft.
- When the user has not settled between viable alternatives, present them
  in the draft as options, following the guide, so the draft can support
  discussion. Draw options from the alternatives preserved by the
  exploration steps; do not manufacture options to fill the draft. An
  early draft may contain several sets of options.
- Do not introduce or settle behaviour during composition. Raise other
  unagreed proposals and unresolved consequential questions as open issues
  in the draft. Return gaps, conflicts, and newly proposed behaviour to the
  responsible step, linking the affected draft version. That step owns
  the discussion and resulting direction, including choices between
  options.
- Raise a technical or feasibility unknown as an open issue only when it
  puts behaviour in the draft at risk, stated as the behaviour affected.
  Its detail stays with
  [Technical Strategy Exploration](#technical-strategy-exploration) and
  the handover.
- Write each draft as a working file using the shared naming convention,
  with `specification-drafting` as the step component, such as
  `specification-drafting-team-invitations-001.md`. Write revisions to new
  attempts, preserving earlier drafts, and identify what each supersedes.
- Present drafts to the user for review. Incorporate their feedback and
  explain material changes. Treat feedback that changes behaviour as user
  direction for the responsible step, record it there, and reflect the
  outcome in the next draft.
- When upstream direction, contracts, exposure, or strategies change,
  identify which draft sections depend on them and mark the current draft
  as needing revision until reconciled. Earlier review of a draft does not
  approve behaviour introduced later.
- Consider delegating composition of a draft when its inputs can be
  bounded. Supply the guide, the current inputs to use, any user template,
  the allocated output path or return instructions, and the instruction
  not to introduce behaviour. Review the result against the guide's
  completion review before presenting it.
- Before presenting a draft, consider a cold read by a subagent given
  only the draft, without the workflow record or conversation. Ask it to
  report terms used before they are explained and statements it cannot
  follow. Set aside reports that are product knowledge the reader has
  and revise the rest.
- Maintain the workflow record's `specification-drafting` section with a
  `Current position` subheading and numbered `Review 001`, `Review 002`,
  and subsequent review subheadings, continuing across executions.
- Keep the current position to: the current draft and its document status,
  any user template or example used, the upstream positions, rounds,
  reviews, and artefact versions it reflects, options presented and their
  open issues, other open issues, sections needing revision, and the next
  action.
- Append a concise review entry for each user review of a draft: the draft
  version reviewed, feedback and direction, options chosen or set aside,
  changes made or routed to other steps with links, open issues resolved
  or carried forward, and any status change the user made. Preserve
  outcomes, not transcripts.
- Only the user changes the document status or declares the specification
  ready. Before they do, grill the user over the remaining open issues,
  with round focus on all of them and choices between options presented
  as options. Check that no open issue affects promised behaviour, safety
  or security, an important journey, or existing-contract compatibility.
- The Markdown draft is the work product. Do not publish or upload it to
  external document systems unless the user explicitly asks and the action
  is authorised. Do not proceed to implementation.

**Outcome:** a versioned specification draft following the guide, linked
to the upstream direction it reflects, with unsettled approaches presented
as options, open issues explicit, and the user's review status recorded.
Agreement on a draft does not authorise implementation or imply technical
verification is complete.

### Specification Release

**Name:** `specification-release`

**Purpose:** place the approved specification and its matching technical
handover at fixed locations in the work item, so people and later
workflows find the current approved documents without reading the
workflow record.

**Instructions:**

- Begin when the user has declared a specification draft ready in
  [Specification Drafting](#specification-drafting). Do not release a
  draft the user has not declared ready.
- Check that the current technical handover states that it reflects
  that draft and is not marked as needing revision. If it does not,
  return to [Technical Consolidation](#technical-consolidation) before
  releasing. When the work produced no handover, release the
  specification alone.
- Copy the draft to `specification.md` at the root of the work item, and
  the handover to `technical-handover.md` beside it. Replace earlier
  released copies; the numbered working files keep every version.
- Copy the specification unchanged. In the handover, correct relative
  links so they resolve from its new location, and change nothing else.
- Do not edit released copies. Make a change as a new draft in the
  responsible step, then release again once the user declares it ready.
- In the workflow record's `specification-release` section, keep a
  `Current position` naming the released draft and handover versions,
  and append an entry for each release with its date, the versions
  released, and what it replaced.
- List the released documents in `workflow.log` as the workflow
  operating context requires.
- Releasing places files in the work item only. Sending a document to
  an external document system remains as Specification Drafting states.

**Outcome:** the approved specification and its matching technical
handover at fixed locations in the work item, with the workflow record
identifying the versions they came from.

## Output

A concise specification document produced by
[Specification Drafting](#specification-drafting) following the
[Specification Guide](../documents/specification.md), describing:

- The problem and intended users.
- The proposed solution and its scope.
- User journeys and examples showing the public-facing behaviour.
- Requirements on users and guarantees the product provides.
- Interface contracts that people outside the delivering team build
  against, including compatibility with relevant existing contracts,
  consistency with the product family, operating limits, supported
  failure and recovery behaviour, and security expectations.
- Any unresolved questions that prevent agreement on that behaviour.

Use only the structure and detail the feature needs. Technical detail
belongs in the specification only when people outside the delivering team
build against it.

The specification is written in Markdown for the user to export to their
own document system once satisfied. Distinguish agreed behaviour from open
questions, and do not proceed to implementation as part of this workflow.

When the work produced technical material, the workflow also produces a
supporting technical handover, composed by
[Technical Consolidation](#technical-consolidation) following the
[Technical Handover Guide](../documents/technical-handover.md). It
carries the technical direction, internal interfaces, and open technical
questions for later technical specification. It is not a specification
and is not approved. Implementation plans and design at the level of code
remain outside this workflow.

Once the user declares the specification ready,
[Specification Release](#specification-release) places it at
`specification.md` and its matching handover at `technical-handover.md`
in the work item, where people and later workflows find the current
approved documents.
