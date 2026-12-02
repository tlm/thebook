---
name: harness-feedback
description: >-
  Reporting a problem with, or an improvement to, this harness to its
  maintainers, when the user asks to give feedback on harness guidance, a
  workflow, or a skill.
---

# Harness Feedback

## Operating Context

Before executing this skill, read and follow
[Skill operating context](../CONTEXT.md).

## Scope

Turn something noticed while using the harness into a report its
maintainers can act on, and file it with the user's approval.

A report is evidence for the maintainers' decision. It is not a change:
do not edit harness files as part of this skill, even where a local copy
can be written.

Loading this skill does not authorise posting anything. The tracker is
public, and each report needs the user's approval before it is filed.

## Instructions

### Establish the Observation

- Identify the harness document and section concerned, by its path within
  the harness and its heading.
- Establish what happened: what the guidance says, what it led the agent
  or user to do, and what would have served better. Use events from the
  current session as evidence where they exist. Ask the user only for
  what they alone know, such as what they expected.
- When the user offers only a fix, ask what prompted it. Maintainers need
  the problem to judge the fix.
- Check that the harness is the cause. If project instructions or the
  agent host produced the behaviour, tell the user instead of reporting
  it against the harness.
- Note the harness version where known: the content version in
  `version.txt` on the published site, or the revision of a local copy.
  Otherwise record it as unknown. Do not guess.
- Keep each report to one observation. Offer separate reports for
  separate observations.

### Draft the Report

- Write for a reader who has the harness but not this session or
  project. Use the report format below.
- Describe the situation in harness terms. Reports MUST NOT contain
  project or organisation names, source code, paths outside the harness,
  hostnames, credentials, or anything else that identifies the project.
  Describe the work generally, such as "adding a table test to a Go
  package".
- Lead with evidence. Quote the harness wording concerned where it is
  short.
- A suggested change is optional. Where the user wants one, work out with
  them what it might look like and label it as a sketch. Someone using
  the harness cannot see the constraints its maintainers work within.
- State whether the user or the agent noticed the problem.

### Check for an Existing Report

- Where the tracker can be read, search its open issues for the same
  document and problem.
- If one exists, tell the user and propose adding the new evidence as a
  comment instead. A comment needs the same approval as a new report.

### Get Approval

- Show the user the complete report as it would be posted: destination,
  title, body, and label.
- Ask for approval of one report in a message of its own, with no other
  report and no question from other work in progress. An answer to
  several things at once does not show which of them the user approved.
  Say what else is waiting on the user, and take it up once the report
  is settled.
- Agents MUST NOT file a report until the user has approved that text.
  Approval covers that report only. Show the report again if its text
  changes.
- If the user declines, stop.

### File the Report

- The destination is the harness issue tracker:
  <https://github.com/tlm/thebook/issues>.
- Create the issue with the `feedback` label. If the label cannot be
  applied, file without it and say so. Apply no other label; the rest
  belong to the maintainers.
- When no GitHub tooling is available, filing fails, or the user prefers
  to post it themselves, save the report to a file the user names or
  present it in the conversation. Do not describe it as filed.

## Report Format

```text
Title: <harness document or area>: <the problem, in one line>

## Harness document

`<path within the harness>`, section "<heading>".
Version: <content version, revision, or unknown>.

## What happened

<What the guidance says and what it led to.>

## Why it matters

<The cost: a wrong result, wasted work, or a question left unanswered.>

## Suggested change (sketch)

<Optional. Written without sight of the harness's design constraints.>

## Source

Noticed by <the user | the agent> while <the kind of work, in general
terms>.
```

Omit the suggested change section when there is none.

## Output

Tell the user the outcome: filed, added to an existing report, saved or
presented for them to post, or not filed. Include the issue link where
one exists, and say whether the label was applied.

This skill keeps no record of its own and does not follow the report
after filing.
