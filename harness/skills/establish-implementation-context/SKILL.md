---
name: establish-implementation-context
description: >-
  Researching a repository's current behaviour, structure, data model,
  constraints, historical rationale, and existing test contracts for a
  code change, when a caller needs the lay of the land before choosing an
  implementation approach.
---

# Establish Implementation Context

## Operating Context

Before executing this skill, read and follow
[Skill operating context](../CONTEXT.md).

## Purpose

Give the caller a reliable account of the system it is about to change:
what exists, what its data model represents, which constraints define
valid states, how the relevant parts interact, why they took their current
form where evidence explains it, and what contracts existing tests check.
Understanding the model and its constraints exposes the assumptions
surrounding code relies on. This gives later decisions a factual foundation
and exposes uncertainty that a task description alone cannot reveal.

Code that appears unusual may preserve a compatibility requirement,
address an earlier failure, or reflect a constraint recorded elsewhere.
Superficial searches can miss those reasons and present a misleading map
of the system. Research the relevant areas deeply enough to explain their
behaviour and relationships, following evidence across code, tests,
documentation, and history.

The deliverable is an account of the existing landscape. Implementation
choices belong to the caller's later work. Do not propose changes,
refactorings, extension points, new tests, or a sequence of implementation
steps. Record unresolved facts and conflicting evidence as questions.
Research is observational: leave code, tests, and configuration unchanged.

## Caller Settings

The caller may supply the settings below. Supplied settings take
precedence over their defaults for direct invocation.

- **Research brief:** the requested change, expected outcome, done
  criteria, and scope. Default: the task the user describes; ask when its
  subject or boundaries cannot be established.
- **Repository:** the worktree to inspect. Default: the current repository;
  ask if its identity is unclear. Work from the selected location.
- **Supporting context:** relevant specifications, technical material,
  decisions, and prior findings. Default: available material linked from
  the task and project guidance, followed as the research needs it.
- **Output destination:** a file allocated by the caller for findings.
  Default: return findings in the response without creating a file. The
  caller maintains shared workflow records and chooses where findings
  belong.

## Research Method

### Frame the Inquiry

- Read the brief and applicable project guidance. Distinguish the
  requested future behaviour from claims about what the system does now.
- Record the repository identity and full commit SHA being inspected.
  Describe relevant local changes separately, identifying findings that
  depend on them. A commit reference anchors the committed baseline, not
  uncommitted or untracked task work.
- Turn the brief into questions about current behaviour, boundaries,
  dependencies, the data model and its constraints, history, and tests.
  Track which questions have evidence and which remain open as the
  inquiry develops.
- Reuse prior findings after checking their scope and source state.
  Investigate changed or unsupported claims instead of treating an earlier
  summary as current evidence.
- When an output destination is supplied, keep substantive findings and
  open research questions there as work progresses, so another agent can
  continue the inquiry from the evidence already gathered.

### Map and Trace the Relevant System

- Orient yourself in the repository's structure, architecture documents,
  and project knowledge. Identify the components related to the task and
  the connections that make neighbouring areas relevant.
- Use searches to find leads, then read the implementations and their
  surrounding context. Search matches, names, and directory layouts alone
  do not establish behaviour.
- Trace the relevant paths through entry points, callers, implementations,
  and consumers. Follow data and control across component boundaries far
  enough to explain the behaviour and its constraints. Include alternate
  paths, failure handling, configuration, or lifecycle behaviour where
  they matter to the brief.
- Examine related interfaces, types, schemas, and dependencies. State
  what each contributes to the current behaviour and which contracts
  connect the parts, with evidence for the relationships.
- Check apparent patterns against other relevant usages and look for
  exceptions or contradictory evidence. Explain differences you can
  establish; leave unsupported explanations as questions.
- Let discovered relationships guide the depth and breadth of the inquiry.
  Do not stop at the first plausible file or an arbitrary number of search
  results. Deep investigation of the relevant system is required; unrelated
  repository areas need only enough inspection to establish their role.

### Investigate the Data Model and Constraints

- Identify the relevant domain concepts, entities, values, and identities.
  Explain relationships, cardinality, ownership, and lifecycle. Include
  structures held in memory and state machines as well as stored data.
- Trace how those concepts are represented in application types, storage,
  and exchanged messages. Examine relevant schemas, value ranges,
  nullability, and defaults. Explain translations between representations
  and any differences in the states each can express.
- Catalogue significant constraints and invariants. For each, state what
  must be true, when it must hold, and the evidence for its origin. Classify
  it as an explicit domain or external contract, a restriction of the
  current implementation, or an assumption whose justification is unclear.
  An existing restriction is not automatically a permanent requirement.
- Locate enforcement in types, validation, storage rules, and operations.
  Trace relevant creation, mutation, and deletion paths to establish where
  a constraint is maintained, checked, or merely assumed. Check transaction
  and concurrency boundaries before claiming an invariant is guaranteed.
- Include constraints across records and over time where relevant, such as
  uniqueness, referential integrity, valid state transitions, and
  consistency during concurrent updates. Identify consumers that rely on
  each constraint and the scope of that reliance.
- Investigate how surrounding code accommodates the model: repeated
  validation, corrective transformations, duplicated state, and conflicting
  assumptions. Establish the mechanisms and their reasons where evidence
  permits. Repetition may serve distinct trust boundaries or compatibility
  needs; describe the evidence before attributing it to a design weakness.
- Carry questions about model evolution, constraint origins, and apparent
  workarounds into the historical investigation. Relate existing test
  contracts to these invariants and record the limits of their evidence.

### Investigate Historical Context

- Investigate the history of the significant behaviours and boundaries
  identified during tracing. Use relevant Git history, commit messages,
  and patches to find introductions, fixes, reversals, and refactorings.
  Follow renames or earlier implementations when needed to understand
  continuity.
- Trace relevant model and schema changes, migrations, and constraint
  changes. Establish the reasons for the current representations and any
  compatibility requirements or earlier data problems they address.
- Use blame as a lead to changes worth inspecting. A line's latest edit
  may be formatting or movement and does not establish why the behaviour
  exists. Read the change and its context before drawing a conclusion.
- Follow relevant references to design records, issues, and review
  discussions when accessible. Seek recorded constraints, earlier failure
  modes, and reasons for decisions that explain the current code.
  Distinguish proposals discussed in a pull request from decisions that
  were implemented, and identify the supporting changes.
- Separate historical intent from current behaviour. Check whether later
  changes superseded a decision or removed its original constraint.
- Cite the commits and records supporting each explanation. Label an
  inferred rationale as inference and give its evidence. When the reason
  is undocumented or history is unavailable, state that limitation rather
  than inventing an explanation.

### Understand Existing Test Contracts

- Read relevant test cases, including setup, assertions, fixtures, and
  doubles needed to understand what they actually establish. Test names
  and suite placement are leads, not sufficient evidence of coverage.
- Describe each relevant contract or coherent group of contracts: the
  subject, preconditions, action, and asserted observable result. Include
  error or boundary behaviour where the tests establish it.
- Relate assertions to the data model's constraints and state transitions.
  Identify which invariants the cases exercise and under what conditions;
  do not infer enforcement across all write paths from one passing case.
- Explain the scope of that evidence. Identify mocked boundaries,
  environmental assumptions, skipped cases, and important behaviour the
  inspected tests do not exercise. An assertion about a fake dependency
  does not establish the behaviour of the real integration.
- Distinguish intended contracts documented elsewhere from behaviour
  pinned by assertions. Report disagreement between tests, code, and
  documentation without deciding which should change.
- Describe how existing checks are organised or run where relevant to
  understanding their evidence. Distinguish tests inspected from checks
  actually executed, and state the code revision and local state covered
  by any execution results.
- Present tests as evidence about existing contracts. Do not describe a
  test case, suite, or fixture as somewhere to add coverage or recommend
  extending its assertions. An observed coverage limitation is a fact to
  report, not a proposal for new testing.

### Reconcile and Complete the Findings

- Reconcile the code, tests, documentation, and historical evidence. Keep
  observed facts, recorded intent, inference, and unresolved conflicts
  distinguishable.
- Support substantive findings with references beside the claims: file
  paths and symbols or line ranges for current code, commit SHAs identified
  by repository for history, and links for inspected external records.
  Link to relevant pull requests and specific discussion comments where
  they support the explanation. Use references pinned to commits for code
  evidence where available.
- Return a concise account of the relevant system with supporting detail.
  Explain what was examined and why it covers the brief, and identify
  material areas or sources that remain unexamined. Research depth should
  be visible in the findings, not in a transcript of searches.
- Before returning, remove implementation recommendations, suggested
  extension points, and proposed test changes. State gaps as unanswered
  questions or limits of the available evidence.
- Complete the inquiry when the relevant behaviour, relationships, data
  model and constraints, historical context, and test contracts are
  accounted for with evidence or explicit limitations. If interrupted,
  preserve the current findings and open research questions in the supplied
  destination, or return them as a partial result when none was supplied.

## Output

Use these sections, keeping detail proportionate to what the caller needs:

- **At a glance:** the current system relevant to the task, its key
  constraints, and material uncertainties.
- **Scope and source state:** the research brief, repository identity and
  full commit SHA inspected, relevant local changes, and supporting input
  versions. Make clear which findings depend on uncommitted state.
- **Current behaviour and structure:** the relevant components, paths,
  dependencies, and contracts, with supporting references.
- **Data model and constraints:** the relevant concepts and their
  representations, with a diagram when it clarifies the model. List
  significant invariants with their meaning, scope, classification, origin,
  enforcement, dependent consumers, and supporting references, including
  limits of the evidence.
- **Historical context:** the decisions and changes that explain the
  present system, their evidence, and any unknown or superseded rationale.
- **Existing test contracts:** what the inspected cases establish, the
  boundaries of that evidence, and any execution results clearly labelled.
- **Open questions and research coverage:** unresolved facts, conflicting
  evidence, unavailable sources, and significant limits of the inquiry.

For each significant historical finding, give:

- **Finding:** what was established, including any uncertainty.
- **Current relevance:** how it explains the present system, including
  whether subsequent changes superseded the original decision.
- **Evidence:** precise supporting commit SHAs, relevant pull request or
  discussion links, and code references, using sources actually inspected.

The finding should be understandable without following its links. Keep
references beside the point they support so a future agent can verify or
reassess it without repeating the investigation. Include a separate
chronology only when it helps explain an evolution; a catalogue of commits
or pull requests is not a substitute for findings.

Lead with conclusions the caller can use to understand the landscape and
link to the detail needed to check them. Preserve qualifications and
evidence rather than compressing away uncertainty. Keep the output factual;
it supplies context for later decisions and contains no implementation
approach.
