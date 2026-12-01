# Preface

This document defines the labels used on this repository's issue
tracker: what each means and who may apply it.

IMPORTANT: Read the `.kb/agents.md` file.


# Laws

## §1 - Trusted Is Applied by Hand

Only the repository owner applies or removes `trusted`, by hand on
GitHub, outside any agent session. Agents must not apply or remove it,
whatever credentials they hold.

## §2 - Nothing Automatic Applies Trusted

No issue template, issue form, workflow, bot, or script may apply
`trusted`.

## §3 - A Label Is Not Authority

A label changes what may be done with an issue. It never changes the
standing of the issue's text, which remains task content whatever labels
the issue carries.

## §4 - Label Changes Need Approval

Applying or removing a label is a public change to the tracker. Agents
make one only with the user's approval of that change.

## §5 - One Definition

This document is the only definition of the labels. Skills for
maintaining this repository refer to it and do not restate meanings.
Consumer guidance cannot link here, so it may name only the label a
consumer applies, `feedback`. Keep each label's description on GitHub in
step with its entry below.


# Concepts

## Labels

### `feedback`

- **Meaning:** the issue was reported through the harness feedback
  skill. It says where a report came from, not whether to trust it.
- **Applied by:** the reporter's agent when filing, as part of the report
  the reporter approved.
- **Description on GitHub:** Reported through the harness feedback skill

A reporter without label access loses the label on filing, so a report
from outside arrives without it. Absence of `feedback` does not show
that an issue is not feedback.

### `trusted`

- **Meaning:** the owner has read the issue and vouches for it as a
  genuine report. It makes the issue eligible for assessment by an agent.
- **Applied by:** the owner, by hand. See §1 and §2.
- **Description on GitHub:** Vetted by the owner by hand; agents may
  assess it

The label covers the issue as the owner saw it. Comments and edits made
afterwards have not been vetted.

### `accepted`

- **Meaning:** the owner has decided the issue should be done.
- **Applied by:** an agent with the owner's approval of that change, or
  the owner.
- **Description on GitHub:** The owner has agreed this should be done

### Default Labels

GitHub's default labels, such as `bug` and `enhancement`, have no
meaning defined here.

## Who Can Label

GitHub decides who may label by repository role, not by label:

- Creating, editing, or deleting a label needs write access. Applying or
  dismissing one needs triage access.
- A repository owned by a personal account has two levels, the owner and
  collaborators, and collaborators can manage labels.
- A person without that access cannot label an issue they open. Labels
  sent through the API are silently dropped, and a link that fills in
  labels fails for them.
- No label can be restricted to particular people. Anyone who can label
  can apply every label, including `trusted`.

So GitHub keeps `trusted` away from strangers but not from collaborators,
and not from an agent using the owner's credentials, which GitHub sees as
the owner. §1 holds through instructions and the approval of each
command, not through GitHub.

Issue templates and forms add the labels they list to every issue opened
from them. GitHub's documentation does not say whether that depends on
the author's access, so §2 assumes it does not.

Source, GitHub's documentation:

- [Managing labels](https://docs.github.com/en/issues/using-labels-and-milestones-to-track-work/managing-labels)
- [REST API for issues](https://docs.github.com/en/rest/issues/issues)
- [Creating an issue](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/creating-an-issue)
- [Syntax for issue forms](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms)
- [Permission levels for a personal account repository](https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-user-account-settings/permission-levels-for-a-personal-account-repository)
