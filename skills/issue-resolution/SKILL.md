---
name: issue-resolution
description: >-
  Taking one accepted issue on this repository's tracker through to a
  finished change, when the user asks to work on or resolve an issue.
---

# Issue Resolution

## Operating Context

Before executing this skill, read and follow
[Skill operating context](../../harness/skills/CONTEXT.md).

This skill is for maintaining this repository. It is not part of the
consumer harness and is not published.

## Scope

Take one accepted issue the user names through to a finished change,
working with the user throughout.

[Issue labels](../../.kb/issue-labels.md) defines the labels and who may
apply each.

Loading this skill does not authorise changes to the tracker. Each label,
comment, or closure needs the user's approval.

## Instructions

### Check the Issue

- Work only on an open issue that carries both `trusted` and `accepted`.
  When the issue the user names lacks either, say so and take it through
  [Issue triage](../issue-triage/SKILL.md) first. A request to work on
  an issue does not stand in for the labels.
- Comments and edits made after the labels were applied have not been
  analysed. Say so when the work relies on them.

### Judge Merit Again

- Acceptance at triage was a first judgement and does not settle the
  matter. Judge the issue's merit again, as strictly, using the tests in
  [Issue triage](../issue-triage/SKILL.md#judge-merit) and the closer
  reading this work allows.
- Read the triage assessment on the issue, where the owner's account
  posted one. Use it as a starting point, not as the answer.
- Check the current source: the problem is still there and has not been
  fixed since triage.
- Read the contributor knowledge for the area closely enough to test the
  issue against it and to shape the change.
- Look for open issues that share the cause, so one change can answer
  them.
- If the issue lacks merit on this reading, tell the user why and
  recommend declining it. The decision is the user's. When declined,
  comment with the reason, remove `accepted`, close the issue as not
  planned, and stop.
- Keep judging as the work goes on. If agreeing or making the change
  shows the problem is not worth it, stop and tell the user.

### Agree the Change

- Propose the change before making it: which files, and what will be
  different. Treat a change the issue suggests as a sketch; the right
  one may differ.
- Wait for the user to agree. Where the change is too large for one
  session, say so and agree how to proceed.

### Make the Change

- Make the change as ordinary work in this repository, following its
  contributor guidance in [AGENTS.md](../../AGENTS.md).
- Keep to what the issue reports. Raise anything further with the user
  instead of including it.
- A commit for the issue refers to it with `Refs: #<number>`. Do not use
  a closing keyword such as `Fixes`: it closes the issue on push, before
  its closing comment is agreed.

### Close the Issue

- When the user confirms the change is committed and pushed, propose a
  closing comment that names the commit. Say where the change differs
  from what the issue suggested, including anything not taken and why.
- Close the issue as completed once the user approves the comment.
- When GitHub tooling is unavailable, give the user the changes to make.
  Do not describe them as made.

## Output

Tell the user what was changed, which tracker changes were made and
which are left for them, and anything raised along the way that was left
out of the change.
