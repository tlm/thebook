# Worktrunk Worktrees

Use this guidance when establishing a Git worktree through Worktrunk
(`wt`). Let its configured path template determine the worktree location.

## Preparation

- Check the installed program's help for `switch`, `list`, and
  `config show` before using them. If Worktrunk is unavailable, follow
  [Tools](../tools.md) guidance.
- Inspect the applicable configuration with `wt config show` from the
  selected repository, including its path template and creation or switch
  hooks. Use the existing configuration for placement.
- Establish the repository, task branch, and base reference before
  creation. The base comes from the delivery approach; pass it explicitly.

The examples below use `repository`, `task_branch`, and `base_reference`
for those selected values.

## Discover and Reuse

Inspect existing worktrees and their locations:

```sh
wt -C "$repository" list --format=json
```

When resuming, verify the recorded worktree's repository, branch, and
working state, then use its existing path. A missing recorded worktree
needs reconciliation before creating a replacement. Switching is not
needed merely to discover the path, and can run hooks.

## Create a Worktree

For a new task branch:

```sh
wt -C "$repository" switch \
  --create "$task_branch" \
  --base "$base_reference" \
  --no-cd \
  --format=json
```

For an existing branch that needs a worktree, omit `--create` and `--base`:

```sh
wt -C "$repository" switch "$task_branch" --no-cd --format=json
```

Leave path and configuration overrides unset so Worktrunk applies its
configured template. Resolve path or branch conflicts while preserving
existing work.

## Use the Result

- Read the resulting path from the structured output and verify the
  worktree's Git state. Record the actual path rather than reconstructing
  it from the template.
- Set subsequent tools' working directory, or the agent session location
  where supported, to that path. `--no-cd` avoids relying on shell
  integration; a directory change in one shell command may not persist
  into later commands or other tools.
- Account for configured hooks. Some setup hooks run in the background;
  verify any setup required by subsequent work before relying on it.
- If creation or setup fails, inspect the resulting worktree and report
  what succeeded and what remains before retrying.

## Files Carried Across

A new Git worktree contains the tracked files at its starting commit.
Staged and unstaged edits, ordinary untracked files, and ignored files
remain in the source worktree unless a separate operation transfers them.

Worktrunk's `wt step copy-ignored` copies ignored files when invoked
directly or by a configured hook. It does not transfer ordinary untracked
files or changes to tracked files. Its default source is the primary
worktree, which may differ from the worktree the agent started in. Check
the installed command's help and configured hooks when copying matters.

## Reference

- [Worktrunk switch documentation](https://worktrunk.dev/switch/)
